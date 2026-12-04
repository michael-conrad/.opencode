## Summary

The `pr merged` cleanup trigger has no target-binding procedure when the developer names no repository and no PR, the verification scan that precedes cleanup can present a silently filtered/truncated query result as the full "most recent merges" set, and the flow has no enumeration for post-merge artifact omissions (release tags, leftover branches). Three concrete failures in one session: a wrong recent-merge report, a clarification halt the floor already forbids, and a merged release (v1.2.1) that had sat for 12 days without its release tag while post-merge artifacts were invisible to every flow that ran.

## Environment

- deck: `.opencode` checkout HEAD `dc9be95d` ("Merge pull request #2804 from michael-conrad/2803-remote-body-currency")
- opencode: v2.3.0 (local), client TUI, model `huggingface/zai-org/GLM-5.3-Flash`
- OS: Linux 6.8.0-151-generic x86_64
- shell: /bin/bash
- Active plugins: `./plugins/vacuum-retention.ts`
- Workspace: Gradle multi-project root with 11 registered submodules (session-init enumerates the full repo map: root repo + 11 submodule repos, all on one GitBucket instance)

## Reproduction

1. Developer: `check PRs`. Agent ran `gb pr list --repo <owner>/<repo>` for all 12 session-enumerated repos — zero open PRs in each. (Result correct.)
2. Developer: `pr merged`. Agent re-queried `repos/{owner}/{repo}/pulls?state=closed` for all 12 repos, parsed `merged_at`, then **piped the per-repo output through a `grep 2026-11` display filter** before presenting a "most recent merges" table. The table showed the newest merges as `rss#28` and `jwktl-newsrx#21` (both 2026-11-20) — the 2026-12 merges were filtered out of the visible set. Per-repo output was additionally truncated to `[:3]`.
3. Agent halted with a clarification request: "Which repo and PR (or merge) should I clean up?" — treating the target set as unfixed.
4. Developer corrected: the session's repo and its submodules are the only sources of PRs that impact it.
5. Unfiltered resweep immediately found the actual referent: `DaoCore2` PR#59 `feature/58-pool-acquire-retry` → master, merged 2026-12-03T17:57:20Z (same day, ~2 hours before the check; `sort=updated` was not trusted — client-side sort on `merged_at`), plus `jwktl-newsrx#23` merged 2026-12-02. Neither appeared in the step-2 table the agent acted on.
6. During the cleanup flow for #59, the agent ran a mechanical per-repo branch census (`git ls-remote --heads origin` per repo). It showed `DaoCore2#59`'s and `jwktl-newsrx#23`'s feature branches already deleted, but **8 leftover remote branches across 2 repos** that no prior flow had ever enumerated (details below), and a tag check on the release branch showed the v1.2.1 release tag missing entirely.

## Expected Behavior

Per the floor's target-entity scoping (zero-repo floor, #2730's enumerated/card-bounded ruling), the halt branch must never fire here: the session-enumerated repo set (root + registered submodules) is fixed by session-init, so an untargeted `pr merged` should bind to that set and resolve the referent itself — the pending-cleanup merge, identified by an **unfiltered** verification scan (all closed/merged PRs per repo, no date filter, no per-repo truncation; a bounded window only when it is explicitly stated in the report). The cleanup flow should then run — merge verification, branch deletion, closure sync, trunk sync — and additionally sweep the artifact classes it can leave behind: (a) **post-merge release tags** (a merged release PR must end with its annotated v-prefixed tag pushed and verified on the remote), and (b) **leftover remote branches** (a full `ls-remote --heads` census per repo, each non-trunk branch classified by verified merge-ancestry into merged-residue vs unmerged-content, deleting only the verified-merged class). The floor's existing target-entity rules already make the clarification halt unwarranted (zero-repo floor: the root repo is always a fixed candidate; #2739) — the cleanup card just never operationalizes this surface.

## Actual Behavior

Four distinct failures:

1. **Card gap (procedural):** `git-workflow-cleanup` assumes the PR is known and states no rule binding the untargeted token to the session-enumerated repo set or telling the agent how to resolve the referent merge. The agent consequently invented its own sweep procedure and then chose the unsure branch — a halt the floor's existing target-entity rules should have blocked.
2. **Accuracy defect (verification):** the sweep's output was passed through a date-string filter and per-repo truncation and then reported AS the answer ("most recent merges across the estate"), without disclosing the filter or the truncation. The reported set was false — it omitted the 2026-12 merges — and every downstream decision (the halt, the clarification request) inherited that false picture.
3. **Artifact omission — release tag (post-merge):** `rss#28` ("Release v1.2.1... version bump", merged 2026-11-20T19:52:11Z) left **no pushed release tag anywhere in the repo** — `git ls-remote --tags origin` had no entry matching `1.2.1`. The release-promoter post-merge tagging step either never ran after the human merge or left no executed verification, and `git-workflow-cleanup`'s tag-if-untagged backstop (rule 2, opencode#2683) scopes only "submodule commits the branch's work recorded" — it never asks whether the repo's **own** merged release commit is tag-covered, so the omission is invisible to every cleanup run. Remediated in-session (2026-12-03): annotated tag `v1.2.1` created at `980573d` (the release commit, ancestry-verified `MERGED-into-master` before deletion consideration), pushed, verified on the remote (`refs/tags/v1.2.1 → 6676dcc...`).
4. **Enumeration gap — leftover branches:** the cleanup flow never enumerates non-trunk remote branches, so stale residue accumulates across merged PR generations. The same-session census found: rss `email-support` (tip 2020, merged), `feature/gradle-9.7-upgrade` (merged PR#22, 2026-08-15), `release/20261120-v1.2.1` (merged PR#28, tag now applied); SHARED-EMAIL `feature/37-enable-native-access` (merged PR#5), `feature/add-agents-md` (merged PR#1), `search-only-licensing-2` (merged, 2020), `searchonly_licensing` (merged, 2020) — seven verified fully-merged into the pushed trunk → safe deletion. One branch is **not residue and must not be deleted**: SHARED-EMAIL `fix/gradle9-junit-launcher` (tip `67576c2`, 2026-08-09, "Guard failOnNoDiscoveredTests for dual-version Gradle compat") is **not merged into master** — it is the only capture path for that content and was reported to the developer for a decision, not deleted.

## Additional Context

- Consequence of the filter/truncation: cleanup for the same-day merge did not run at the time of the utterance; the developer had to correct twice ("check the repo and its submodules"; then explicitly re-verify the full set). Branch deletions and closure syncs are destructive steps — a scan that can silently understate the recent-merge set makes them depend on a false picture.
- Consequence of the artifact-omission gap: a tagged release is the anchor every later verification and release flow reads; 12 days untagged means any release-referencing work in that window (e.g. release-promoter's drift re-checks) had no anchor to verify against.
- The `sort=updated&direction=desc` parameter cannot substitute for a full unfiltered `merged_at` enumeration: GitBucket's closed-PR listing must be fetched completely (`per_page` sized) and sorted client-side on `merged_at`. Also noted: GitBucket returns `merge_commit_sha: null` on merged PRs — reachability must be verified against the pushed head/base refs, never against that field.
- Verified in-tree during the same flow (for the referent PR): tracker closure fired correctly — DaoCore2#58 and DaoCore2#60 both `closed` via the PR body's closing-keyword forms.
- Floor sites that already cover parts of this: target-entity scoping + zero-repo floor (#2739), enumerated-target act-and-record disposition (#2730, #2739), closed-set token precedence (#2740). What's missing is entirely inside `git-workflow-cleanup` (and its release-flow neighbor): the target-binding and referent-resolution rule for the untargeted `pr merged` token, an exactness clause bounding any "recent set" scan, a post-merge tag-verification step, and a leftover-branch enumeration with the merged-ancestry gate.
- Frequency: first two failures deterministic on the observed sequence (session reproduction); the filter was introduced by the agent mid-report, i.e. the deck's silence on sweep procedure let it happen. Failures 3–4 are found-state, not reproducible from the session alone.

🤖 Co-authored with AI: OpenCode (huggingface/zai-org/GLM-5.3-Flash)


---

## Update 2026-12-03 — closure reconciliation executed, estate sweep findings

The workflow's remaining faces were swept and reconciled in-session after filing (all facts below evidence-verified against the live tracker).

### Face 5 — closure reconciliation never touches the store mirror or associated records

`git-workflow-cleanup` rule 3 (verify-and-sync closure) checks only the PR body's referenced issue numbers. The store-wide drift it leaves behind, found by enumerating all 12 trackers + all 12 local stores:

- **30 records: tracker-closed, mirror-open.** Delivery merges auto-closed the tracker months earlier; the mirror was never synced (rss#20; CharsetUtils#4; DaoCore2#7/#8/#13/#15/#17/#19/#21/#23/#24/#28/#31; ProcessFinishedNotify#20/#28/#29; SHARED-EMAIL#3; jwktl-newsrx#5; xBaseJ#79/#85/#88/#89/#92/#95/#97/#101/#128; xBaseJ-annotations#6; xBaseJ-annotations-processor#6; NewsRxUI#15). Each record individually re-verified, then closed locally `--reason completed`.
- **12 records: tracker-closed, no local record at all** (DaoCore2#10/#36/#37; ProcessFinishedNotify#1/#8/#18/#24; SHARED-EMAIL#2; DbfShared#2; HttpClient#10; xBaseJ-annotations#2; xBaseJ-annotations-processor#2). Mirror-repaired via `create --number` + tracker body mirror + status closed.
- **2 records: the reverse face — locally closed by delivered work, tracker left open** (DaoCore2#47, #48; both delivered by DaoCore2#49 per the store's own history, executed evidence in the delivery commits). Closed on the tracker with evidence-backed comments; verified via readback.
- Stale `needs-approval` labels: removed from the delivered-closed records (DaoCore2#47/#48); remote tracker labels verified empty; jwktl-newsrx#22's mirror label flagged in the same class for that record's store pass.

### Store validator repairs executed (artifacts-content-defect class)

Two `comments.yaml` structural defects (schema-violation classes) repaired with content byte-preserved and canonical shape restored, committed through `sync-file`.

### Estate `validate-yaml` sweep — two unfixable-without-the-deck classes, recorded for upstream

The sanctioned per-store sweep (the unqualified invocation is cwd-scoped and does not reach child stores — itself a discovery worth its own line) returned **406 findings**:

- **204 `missing-remote-identity`** — storewide identity anchors are missing wholesale. Mass-anchoring is **blocked by a tool defect inside the deck**: `_TRACKER_ISSUE_URL_RE` (the identity regex) parses only `https://host/owner/repo/issues/N`, while the tool's own `url` command emits the GitBucket context path `https://<mapped-base>/<owner>/<repo>/issues/N` from the committed host-maps entry. The tool's validator rejects the tool's own canonical URL — every record anchored in this session carries the class. Requires an upstream fix (the consuming checkout is deck-read-only).
- **202 `invalid-yaml` artifact files** — sampled corpus is evidence artifacts captured as plain CLI output / prose under `.yaml` names (e.g. `plan-output.yaml` containing the `up` planning engine's ANSI-escaped console dump). Converting or renaming is a content-format decision at estate scale — recorded for authorizing direction, not silently transformed.
- Cosmetic-but-real: unqualified/child invocations label every store's findings with the root qualifier (`rss/...` for NewsRxUI#2439 etc.) — corroborates a store-qualifier resolver bug in the same tool surface.

Not defects: NewsRxUI#2439 is a legacy pre-deck store record (tracker has no issue #2439) — left intact deliberately.

🤖 Co-authored with AI: OpenCode (huggingface/zai-org/GLM-5.3-Flash)

