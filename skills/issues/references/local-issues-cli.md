<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, .opencode#2543; local-only boundary statement, .opencode#2382 -->

# local-issues CLI reference

`./.opencode/tools/local-issues <command> [flags]` — the script's `--help`
remains the flag-level source of truth. All numbers use the qualified
`repo#N` form; bare numbers are rejected with the available-qualifier list.

## Commands

| Command | Flags | Behavior |
|---|---|---|
| `init` | `--adopt <child>` (optional) | Bootstrap `issues-data` worktrees in all store-holding repos. Store hosts are evidence-gated (#2642): the root unconditionally; a registered child only when the store already exists on it (its origin carries a live-verified `issues-data` ref, or local store evidence exists). A registered child with neither evidence is a non-host — it receives no store, no fetch, and no push; `--adopt` is its explicit provisioning path (worktree, branch, establishment push; exits non-zero naming the failed establishment when the push does not take effect). A repository classified pull-only (effective `http`/`https` origin) is excluded from both the sweep and adoption — no store, no fetch, no push (#2667) |
| `sync` | — | Per repo: commit pending, pull-rebase, push. Reports per-repo status (`ok`, `no_worktree`, `no_remote`, `conflict`, …). Scope: `pull_result: up_to_date` asserts only the `issues-data` store branch's git currency — a record's `status` is workflow-local (sync/init do not read or map tracker ticket state), and record↔tracker reconciliation belongs to the issues card's closure/ticket-state-hygiene flow (#2771) |
| `sync-file` | `--file`, `--message` | Commit + push one file into the correct repo's issues worktree; prints status/commit SHA/file URL |
| `create` | `--number repo#N` (required), `--title`, `--labels` | Registers the local `{N}/` folder after the remote-first reservation; duplicate in the target repo exits 1; uniqueness is per-repo only |
| `read` | `--number`, `--type full\|comments\|labels\|links\|all` | Read an issue as YAML |
| `read-comments` / `read-labels` / `read-sub-issues` | `--number` | Read one record kind |
| `update` | `--number`, `--title`, `--status`, `--phase`, `--labels`, `--body-file`, `--github`, `--remote-url` | Update metadata/body **in the local store only** — `--github`/`--remote-url` write the local `github_url` / `remote_url` metadata fields and never contact any remote issues-system API on any platform; remote issue-body edits go through the platform-appropriate card (gh-cli / gb-cli) |
| `comment` | `--number`, `--type internal\|stakeholder`, `--body` | Append a comment (short text only) |
| `close` | `--number`, `--reason completed\|not_planned\|duplicate`, `--duplicate-of` | Close with reason |
| `delete` | `--number`, `--force` | Delete an issue directory; blocked when links exist without `--force` |
| `search` | `--query` | Search all repos' stores |
| `list` | — | List all issues across repos |
| `link` | `--number`, `--sub N ...`, `--type` | Link sub-issues to a parent |
| `renumber` | `--from repo#N`, `--to repo#M` | Rename the directory; rewrites matching links |
| `url` | `--number repo#N`, `--artifacts` | Emit the platform-correct issue URL; `--artifacts` emits the branch-root artifacts URL (`tree/issues-data/N/`) |
| `doctor` | — | Per-repo health markers (read-only): branch state, merge-base delta, worktree presence |
| `validate-yaml` | `--number` (optional) | Validate YAML across issue directories; `**/*.yaml` subtree sweep; scoped mode on a remote-only issue prints `no-local-records` and exits 0. On a tracker-host store (the repo's `origin` resolves to `github.com` or a host-mapped tracker base, .opencode#2769), each numeric record additionally carries one record-identity divergence class from its stored `remote_url`: `missing-remote-identity` (field absent, empty, or unparseable as a tracker issue URL), `remote-number-mismatch` (the URL names an issue number other than the folder number), `remote-repo-mismatch` (the URL names an owner/repo slug other than the origin's). Every identity predicate is a locally stored fact — origin, host-maps conf, record fields; no remote issues-system API is contacted, and non-tracker-host stores skip the identity classes. The findings this validator names are the evidence instrument of the issues card §7 artifact-content-defect trigger — they are repaired on discovery per that trigger, never reported to the developer and awaited |

### Host→browser-base mapping (`url`)

`url` derives the https browser base from the repo's `origin` remote. When the
web face is not derivable from the remote URL — the ssh host differs from the
web host, or the URL carries a non-standard port — a committed mapping table
ships beside the tool at `.opencode/tools/local-issues-host-maps.conf`:
`hostname[:port] = https://browser-base` per line. Matching is on the hostname
only and is scheme-independent — every origin form (ssh://, git+ssh://,
scp-form, https) carrying a mapped hostname resolves to the mapped base. Hosts
with no entry convert to same-host `https://host/owner/repo`; a malformed
config line is warn-and-skipped on stderr (the tool's warn-and-skip taxonomy)
and never crashes the command. Family platforms add their entry to that file —
the file ships with the deck to every mount.

## Store semantics

- Store hosts are evidence-gated (#2642): the workspace root is an
  unconditional store host; a registered child hosts a store only when its
  origin carries a live-verified `issues-data` ref or local store
  evidence (`.issues/` worktree or local branch) exists. Provisioning a
  child's store goes only through `init --adopt <child>`.
- Mutation commands naming a non-host child are refused: the diagnostic
  names the non-store-host classification and the opt-in path. Passive
  paths (sync, sync-file, mutation pushes) never push toward a child
  origin whose ref is verified absent.
- Numbers are per-repo: `michael-conrad/.opencode#2543` and
  `opencode-config#2543` are distinct issues; the qualified form disambiguates.
- Issue directories are `{N}/` holding `issue.yaml`, `comments.yaml`,
  `links.yaml`, `spec.md`, plus artifact subdirectories.
- For folder-backed records with a remote identity, the record set
  carries **`remote.md`** — the exec-summary mirror derived from
  `spec.md` via `local-issues sync-remote-body --number repo#N`
  (.opencode#2874): one-way derivation (`spec.md` → `remote.md` → the
  remote body), idempotent; the summary never overrides the spec; a
  record without a remote body gains no mirror, and a spec with no
  summary-extractable material fails honestly with nothing written.
  Record-set semantics defer to the
  [remote-body-format reference](../../../skills/spec/references/remote-body-format.md).
- YAML validation taxonomy: `malformed-frontmatter`, `invalid-yaml`,
  `schema-violation` — canonical three files get schema checks, other YAML in
  the directory tree is parse-validated. On tracker-host stores the
  record-identity classes join the report (.opencode#2769):
  `missing-remote-identity`, `remote-number-mismatch`, `remote-repo-mismatch`
  — one per numeric record, decided from locally stored facts only
  (origin, host-maps conf, record `remote_url`); never a remote API contact,
  never emitted on non-tracker-host stores.
