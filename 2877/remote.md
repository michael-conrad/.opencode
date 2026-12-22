## 1. Intent and Executive Summary

**Problem Statement.** The deck's validation-record emission guidance
(`skills/spec/references/validation-standards.md`, paired with the
issues card §7 artifact-content-defect trigger) is prose-only, and the
`local-issues` tool's mutation and sync paths commit store artifacts with no
emitted-YAML integrity gate. A writing session that follows the guidance can
still emit a plain scalar carrying an embedded `key:`-pattern
(a verdict line with `word:` followed by a space), and the record —
unparseable YAML — is committed into `issues-data` history by the mutation's
auto-commit. Field reproduction (consuming repo `NewsRx/hermes-ingest-pubmed`,
ticket #370, December 2026): the same defect was committed twice across
validation rounds, each round re-creating the unparseable
`validation.yaml` and pushing it to the store. The store's discovery-side
repair trigger (the validator sweep) catches the artifact only after the
commit; it does not prevent the write.

**Root Cause / Motivation.** The #2755 deliverable bound two halves: a
discovery-side repair trigger (validator findings repaired on discovery) and
an emission-side quoting guidance (prose scalars carrying `key:`-patterns
emitted quoted or folded). Neither half is mechanical at the write moment:
guidance is instruction the writer may still silently violate, and the
validator runs only on explicit sweep. The defect now has two dated field
recurrences on one record, so the next layer is a mechanical gate in the
write path itself: an emitted record that does not parse must not commit.

**Approach Chosen.** Gate the `local-issues` mutation path: before a
mutation's auto-commit lands an emitted YAML artifact (frontmatter, spec,
plan, audit/validation records), the flow parse-validates the record's YAML
(safe-load, the same scanner the store's own validator uses) and, on scanner
error, refuses the commit — reporting the violating file and the scanner
error — leaving the artifact in the working tree for the authoring session to
repair and retry. The sync path carries the same gate: a sync whose staged
store diff introduces an unparseable artifact commits nothing and reports.
The prose emission guidance stays unchanged; the gate is its mechanical
backstop.

**Alternatives Considered & Why Discarded.**
- *Mechanical fold-only constraint (report's option b): every record-writing
  flow always block-folds plain scalars unless proven colon-free.* Discarded:
  it relocates the check into each writing flow's authoring behavior —
  precisely the surface that already failed twice under prose guidance —
  instead of the one code path every record passes through; a scalar can also
  be malformed in ways folding does not prevent.
- *Extending the validate-yaml sweep trigger to run on every session end.*
  Discarded: session-end timing still commits the defect first and repairs
  after; the gate must sit before the commit, not after it.
- *Amending the delivered #2755 spec in place.* Discarded under the issues
  card's delivered-target naming gate: the bug report names the failure and
  the desired gate, not the delivered record; the requirement defauls to the
  creation flow, and the converted record (#2877) is that flow's filing.

**Key Design Decisions.**
- Gate at the auto-commit boundary rather than inside each mutation command's
  authoring step: one choke point covers every mutation class
  (create, update, comment, close, sync-file, sync) and leaves the YAML's
  shape to the writing flow.
- Block, not auto-fix: the gate never rewrites the writer's content; it
  surfaces the scanner error so the authoring session repairs the artifact
  and retries — mechanical rewriting of record content by the tool would
  risk silently altering verdict prose.
- Refuse the commit, not the mutation's non-store side effects: the remote
  interaction (where a mutation class has one) is not fabricated — the gate
  scopes to what commits to `issues-data`, and the pre-commit state of the
  tool's existing behavior is otherwise unchanged.

**User Intent / Original Prompt.**
Developer triage directive: *"triage .opencode#2877"* (2026-12-22). The bug
report itself (.opencode#2877, filed 2026-12-22) states, verbatim: *"The
`.issues` store therefore carried a broken YAML artifact across a sync"* and
*"Expected behavior: the spec card rule 6 / validation-standards emission
guidance should mechanically prevent this: either (a) an emitted-record lint
step that validates the YAML at write time (e.g. `local-issues validate-yaml`
invoked on the record after each mutation by the same workflow that writes
it, gating the commit), or (b) the guidance states a mechanical constraint
the writer cannot violate silently."* Observed failures anchoring the
requirement: two commitments of the same unparseable-record class on
`NewsRx/hermes-ingest-pubmed` ticket #370 across validation rounds 7–9
(December 2026), with the store history carrying a repair commit named
"370: quote the trailing verdict scalar (embedded key: pattern was
unparseable)" before the defect was re-created.

## 3. Requirements

- **R-1:** The `local-issues` mutation flow SHALL parse-validate every YAML
  artifact in the mutation's would-be-committed store diff (safe-load
  semantics, including the scanner's embedded-`key:`-pattern detection) and
  SHALL refuse the auto-commit when any staged artifact fails to load,
  reporting the file and the scanner error.
- **R-2:** The `local-issues` sync flow (including the `sync` and
  `sync-file` commands' commit step) SHALL carry the same gate on its staged
  store diff and SHALL commit nothing when an unparseable artifact is
  present.
- **R-3 (must-not-happen):** After the gate lands, the mutation/sync paths
  MUST NOT produce a state where an unparseable YAML artifact enters
  `issues-data` commit history through a successful `local-issues` mutation
  or sync command.
- **R-4 (unchanged behavior):** Mutations and syncs whose store diff contains
  only parseable artifacts SHALL proceed exactly as before the change — a
  well-formed record commit succeeds with no added step, prompt, or output
  beyond the gate's silent pass; the existing `validate-yaml` command, the
  discovery-side repair triggers, and the emission-side prose guidance are
  each unchanged.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | A `local-issues` mutation whose staged store diff contains a YAML artifact with an embedded `key:`-pattern plain scalar (scanner-error shape) fails the auto-commit: the command reports the offending file and scanner error, and `git -C <store>` history carries no new commit containing that artifact. | behavioral | Tier-2 tests-v2 behavioral scenario with a fixture store and a mutation seeding the field defect shape; the session flow's `session.yaml` shows the refused commit and the clean history read against the criterion. |
| SC-2 | A `local-issues sync` whose staged store diff introduces an unparseable artifact commits nothing and reports the gate failure; the `issues-data` branch tip is byte-identical before and after the refused sync. | behavioral | Tier-2 behavioral scenario running the `sync` command with the seeded artifact, comparing branch-tip hashes across the run. |
| SC-3 | A mutation of a parseable YAML artifact succeeds without added gate friction: the commit lands as before the change, with no gate output other than silent pass. | behavioral | Tier-2 behavioral scenario running the same mutation flow with a well-formed record; standard clean-room evaluator dispatch reads `session.yaml` — commit succeeds, history carries the record. |
| SC-4 | The store's existing `validate-yaml` command and the emission-side prose guidance (`validation-standards.md` L401-405) are content-unchanged by the fix. | structural | Diff check of the shipped change: no hunks touching `cmd_validate_yaml` or the guidance passage. |

> Full spec and plan artifacts: https://github.com/michael-conrad/.opencode/tree/issues-data/2877/
> Artifacts pointer (AI-facing, branch-relative): `2877/` on the `issues-data` branch.
