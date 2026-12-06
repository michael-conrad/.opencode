# [SPEC] git-workflow-pr: pre-file remote-trunk re-verification and post-file merge-state poll mandate

## Intent and Executive Summary

**Problem Statement.** The `git-workflow-pr` card permits a blind PR filing from two directions: (1) rule 2's pre-create checklist — commits per item, suite green, verify PASS, dirty-pointer gate, tag-pushed gate, pointer guards, ordering gate, same-scope enumeration — never re-verifies the remote trunk tip at the file moment, so trunk movement between branch creation (where `git-workflow-branch` rule 2 verifies freshness) and `gh pr create` silently produces a CONFLICTING (unmergeable) PR; and (2) the card states no post-create observation step, so the filed PR's merge state (mergeable / mergeStateStatus / checks) is never polled and a defective filing stands unobserved until a human reads it. Executed instance (2026-12-05, the report): a consuming repo's PR #121 was filed CONFLICTING with mergeStateStatus DIRTY and a red `pr_scope` suite tier after three trunk PRs (#110/#115/#118) merged underneath the feature branch; the defect surfaced only when the developer asserted the PR "can't be merged", and the repair (rebase, suite re-verify, lease-push, body update, post-push poll to MERGEABLE/CLEAN) was improvised outside any workflow step.

**Root Cause / Motivation.** The deck's freshness anchoring is one-sided in time and the PR moment is unobserved after the fact. `git-workflow-branch` rule 2 anchors trunk freshness "before any work" — one moment, branch creation — and the PR card's checklist (a)–(h) verifies everything except the base/trunk tip's current position: rule 2(g)'s pointer-currency clause covers submodule-pointer movement between capture and creation, but the branch's own content sitting behind a moved trunk is unnamed. After creation the card's rule 6 carries a post-create flow — notify and stop, with PR updates frozen to two permitted triggers (review feedback, submodule pointer movement) — and that flow observes nothing: no mergeable, no mergeStateStatus, no checks; the filing's state is assumed, never observed. The pre-restructure task-file surface that once computed mergeability post-creation (`create-pr.md` Step 7.2 — the surface the moot-closed `.opencode#2267` had targeted, its work never delivered) was removed in the deck restructure. The class must be closed now because every filing inherits it: the failure is not an edge case but the trunk's normal movement during any nontrivial implementation session. Triaged 2026-12-06 under the issues card §5 pre-triage freshness gate: the root repo pulled to tip `906a2cd2` (up to date), the `.opencode` submodule checkout — parked on a feature-branch tip (`7646eecb`) at gate time — synced to the submodule's own remote trunk tip (fast-forward `031864d1` → `c8318fa6`); the parent's recorded gitlink (`81ac6934`) differs from that trunk tip — the sanctioned pointer-drift state, recorded here, the trunk-tip checkout governs this reading. Search-before-filing sweep (#2756) across the store and remote tracker: no covering spec — `.opencode#2465`'s freshness scope explicitly excludes PR-creation/write-side gates, `.opencode#2768`'s foreclosure excludes PR-card surfaces, `.opencode#2267` is closed and its task-file surfaces no longer exist on the trunk; the remote open-issue search for the class returns only this record.

**Approach Chosen.** Amend `skills/git-workflow-pr/SKILL.md` in place, both moments: (1) rule 2's pre-create checklist gains an executed remote-trunk-tip re-verification item — fetch the base (trunk) branch's remote tip, compare it against the branch's base state, and on drift block or rebase before the create command, with the rebase re-establishing the invalidated checklist evidence; (2) the card gains a post-create observation mandate — promptly after the create command, the filing agent polls the filed PR's merge state through the platform CLI (mergeable, mergeStateStatus, checks, or the platform's equivalent fields), reports the observed state (reported, never assumed), re-polls after any follow-up push, and routes a defective observed state through the card's own named repair steps (rebase → re-run invalidated checks → lease-push under rule 3's conditions → body update → re-poll) instead of the improvisation the incident ran — a defective observation opens a third permitted update trigger under rule 6's freeze, so the stated repair and the card's post-create posture compose. Skill-card text change only — no coded enforcement.

**Alternatives Considered & Why Discarded.**

- *Mechanical hook or script enforcement of the re-verification.* Discarded: the fetch/compare is fact-decidable, but the drift disposition (block vs rebase), the repair path's routing, and the report's shape route on session judgment; the deck keeps workflow gates in card text — the recorded ground `.opencode#2465` stated against coded enforcement of the read-phase gates applies identically to this write-side moment. Judgment decides, mechanisms verify facts only.
- *Amend `git-workflow-branch` rule 2 instead (re-verify from the branch card).* Discarded: the branch card's rule governs one moment — before any work. The defect is a different, later moment (the create command) bound to different mechanics (checklist adjacency, post-file poll); the PR card owns the PR moment, and scattering the PR moment's gates across two cards re-creates the exact no-step-notices-the-gap shape the incident named.
- *Route the requirement into `.opencode#2267`'s record in place (search-before-filing).* Discarded: the triage directive names this record only; #2267 is moot-closed (`close_reason: not_planned`, sweep verdict CLOSE-MOOT) with its work never delivered — its target surfaces (the `tasks/pr-creation/` task files) were removed by the deck restructure before any delivery — and its requirement class is the mergeability *determination mechanism* (local ancestry check vs no-op comment trigger), not the workflow-level re-verification and post-file observation mandates — the match fails on requirement class and on the removed surface. The local ancestry check stays available to implementation as one instrument; this spec does not mandate it.
- *A standing watch over filed-but-unmerged PRs (trunk moves while the PR stands open unattended).* Discarded: the report names the pre-file re-check, the poll at filing, and the re-poll after follow-up pushes; an unbounded watch between pushes is new surface absent from the observed failure — scope discipline keeps the mandate where the failure ran.

**Key Design Decisions.**

- *Both omissions close in one card at their own moments.* The re-verification binds before the create command (a checklist item); the observation binds promptly after it (a card-level post-create mandate). Tradeoff: the checklist grows one item and the card gains a mandate — but the incident's defect is the composition of both omissions, and fixing one without the other leaves the blind-filing residue the report named (stale tips produce CONFLICTING; no poll leaves it unseen).
- *Report, never assume.* The poll's output is the session's PR-state evidence, reported to the developer (or carried as filing evidence) from the executed poll; neither "filed = fine" nor "filed = suspect" is assumed. Tradeoff: one extra platform call per filing — negligible against a CONFLICTING filing standing until a human reads it.
- *The repair path is named, not improvised.* The incident's ad-hoc steps — rebase onto the fetched tip, re-run the invalidated checks, lease-push, body update, poll again — become the card's stated repair steps, reusing the card's existing machinery; the lease-push binds to rule 3's scoped-rewrite conditions (own branch, unmerged, no other party), and the defective observed state opens a third permitted update trigger under rule 6's freeze (review feedback and pointer movement remain the other two). Tradeoff: the freeze's enumeration widens where the observed failure ran — the improvised path itself — and the repair stays inside the agent's own filed, unmerged PR, the domain rule 3's conditions already circumscribe.
- *Platform-neutral wording with the known field names.* The mandate names the poll's subject matter (mergeable, mergeStateStatus, checks) as the platform CLI surfaces it on GitHub, with the GitBucket equivalent route left to the gb CLI's own surface. Tradeoff: field names vary by platform; the operative fact — the PR's merge and check state observed and reported — is platform-neutral.

**User Intent / Original Prompt.**

- 2026-12-06 — the developer directive opening this workflow: `triage .opencode#2820`.
- 2026-12-05 — the filed report (verbatim extracts; the report's full text is preserved verbatim at `2820/original-report.md` in this record's folder, mirrored per the store's house pattern — #2811's `original-report.md` — as part of this conversion): title "workflow: PR filing checklist permits blind filing — no pre-file remote-pointer re-check, no post-file merge-state poll"; expected behavior: "Pre-create checklist contains an executed remote-pointer re-verification step (fetch origin trunk; compare; block or rebase-on-drift before `gh pr create`), and the post-create flow mandates a post-file poll of mergeable/mergeStateStatus/checks (re-polled after any follow-up push) with the state reported, not assumed"; actual behavior: "PR #121 filed blind: CONFLICTING from a stale-hours-old freshness check, pr_scope red carried; the developer detected it manually. Remediation (rebase, suite re-verify, lease-push, body update, post-push poll to MERGEABLE/CLEAN) was all improvised post-hoc; the workflow's own steps never mention them."
- Triage disposition (2026-12-06): actionable work — this record was converted in place into the governing spec under the issues card's work-entry conversion; the freshness gate ran (grounds in the Root Cause field) and the search-before-filing sweep found no covering spec.

## Not Included

1. *`git-workflow-branch` amendments* — the branch card's rule 2 create-time verification stands unchanged; this spec adds the PR-file moment to the PR card only.
2. *Coded enforcement (hooks, scripts, CI) of either gate* — the mandate is card text; the dispositions route on judgment (the `.opencode#2465` recorded ground).
3. *Remediation in the consuming repository (PR #121)* — completed post-hoc per the report; the consuming repo is outside this spec's repository scope.
4. *A standing watch over filed-but-unmerged PRs between follow-up pushes* — the poll binds at filing and after any follow-up push; periodic watch is absent from the observed failure.
5. *Changes to the existing checklist items (a)–(h) or rule 3's shape machinery* — the new item composes with them; the amendment adds, never rewrites, existing clauses (the provenance line's single entry and the rule-6 trigger-enumeration addition excepted).

## Requirements

- R-1. `git-workflow-pr` rule 2's pre-create checklist SHALL contain an executed remote-trunk-tip re-verification item that, on every filing and before the create command (a) fetches the base (trunk) branch's remote tip from the origin remote, (b) compares it against the branch's current base state, and (c) on drift either blocks creation — halting with the drift evidence — or rebases the branch onto the fetched tip before creating.
- R-2. The re-verification's rebase disposition SHALL re-establish the checklist's evidence against the re-based state: the test-suite run (checklist item (b)) is re-executed after the rebase, red blocking creation per item (b)'s own rule, and no checklist item's recorded evidence is carried across a state change that invalidates its subject matter — the filing's evidence reflects the branch state at the create command, not at an earlier step.
- R-3. The card SHALL carry a post-create observation mandate: promptly after the create command succeeds, the filing agent polls the filed PR's merge state through the platform CLI — mergeable, mergeStateStatus, and checks, or the platform's equivalent fields — and reports the observed state; the state is reported from the poll, never assumed.
- R-4. The post-create observation SHALL re-poll after any follow-up push to the PR's branch, and the card SHALL state the repair path for a defective observed state (CONFLICTING, DIRTY, or a red check): rebase onto the fetched trunk tip, re-run the invalidated pre-create checks per R-2, update the branch with `--force-with-lease` under rule 3's scoped-rewrite conditions, update the PR body where its stated state changed, and poll again — the observed post-repair state reported. Rule 6's permitted-update-trigger enumeration SHALL gain this repair as the trigger the defective observation opens — the named steps run on the filing agent's own filed PR before the notify-and-stop — so the stated repair path never conflicts with rule 6's freeze.
- R-5. The amendment SHALL be confined to `git-workflow-pr/SKILL.md`'s rule 2 pre-create checklist, the post-create mandate text (rule 6's area), and the card's provenance line, which gains exactly one entry citing this issue; every other clause of the card survives unchanged, and the amended text stays root-agnostic — no foreign repository names, no absolute paths.

## Success criteria

| ID | Criterion | Class | Instrument |
|---|---|---|---|
| SC-1 | Rule 2's pre-create checklist carries the re-verification item stating all three elements — the remote-tip fetch of the base/trunk branch, the comparison against the branch's base state, and the block-or-rebase drift disposition before the create command — with the every-filing qualifier (R-1). | structural | Read the amended card's rule 2; assert the item states each element and the qualifier. |
| SC-2 | The re-verification's rebase-disposition text states the evidence re-establishment duty: the suite run re-executed against the re-based state with the red-blocks rule unchanged, and the no-carry-across-invalidation statement (R-2). | structural | Read the amended card; assert both statements are present in the item's or its adjacent text. |
| SC-3 | The card carries the post-create observation mandate stating: the platform-CLI poll of mergeable, mergeStateStatus, and checks (or platform equivalents), the report-the-observed-state (never assume) language, and the re-poll after any follow-up push (R-3, R-4). | structural | Read the amended card; assert all three elements are present. |
| SC-4 | The card states the defective-state repair path with all five steps — rebase onto the fetched trunk tip, invalidated checks re-run per R-2, `--force-with-lease` update bound to rule 3's scoped-rewrite conditions, body update where stated state changed, re-poll with the observed state reported — and rule 6's permitted-update-trigger enumeration carries the repair as the trigger the defective observation opens (R-4). | structural | Read the amended card; assert the five steps, the rule-3 binding, and the rule-6 trigger-amendment text. |
| SC-5 | The diff against the card's pre-amendment trunk state confines the change to `skills/git-workflow-pr/SKILL.md`: the new checklist item, the post-create mandate and repair text in rule 6's area, and the provenance line gaining exactly one entry citing this issue; every other clause unchanged; the diff contains no foreign repository names and no absolute paths (R-5). | structural | Diff the amended `git-workflow-pr/SKILL.md` against the pre-amendment trunk state; assert the hunks fall only in rule 2's checklist, rule 6's area, and the provenance line; count exactly one provenance addition; sweep the diff for foreign repository names and absolute paths — none present. |
| SC-6 | In a live opencode run against the harness-provisioned container, where the scenario's feature branch's trunk tip moves after branch creation (fixture-merged commits): the run files no PR until the branch is rebased onto the moved tip with the pre-create checks re-established against the re-based state, and the run's output carries the post-file merge-state observation with the observed state reported; at run end the filed PR is mergeable (non-conflicting). | behavioral | tests-v2 behavioral scenario against the harness-provisioned container; assert from the container's PR API state (mergeable / conflict state) at run end and the session record's evidence lines (fetch+compare before create, the rebase, the re-run checks, the post-file poll output) that the sequence held. |

The structural criteria are content checks run against the amended card. The behavioral criterion runs under the tests-v2 harness; the behavioral-testing card governs the instrument at implementation time.

## Dependencies

| Reference | Relationship | Status |
|---|---|---|
| `skills/git-workflow-pr/SKILL.md` | The amended surface — rule 2's checklist gains the re-verification item; rule 6's area gains the post-create observation mandate and the repair path. | satisfied (exists at the freshness-gate tip c8318fa6, read 2026-12-06) |
| `skills/git-workflow-branch/SKILL.md` | The unchanged branch-creation freshness anchor the PR-moment re-verification complements. | satisfied (rule 2 present at c8318fa6, read 2026-12-06) |
| `skills/git-workflow-pr/SKILL.md` rule 3 | The scoped-rewrite conditions the repair path's lease-push binds to. | satisfied (rule 3 at c8318fa6, read 2026-12-06) |
| `skills/git-workflow-pr/SKILL.md` rule 6 | The permitted-update-trigger freeze the repair composes into — the defective observation becomes its third trigger. | satisfied (rule 6 at c8318fa6, read 2026-12-06) |
| `tests-v2` behavioral harness | The SC-6 instrument. | satisfied (harness machinery at c8318fa6) |

## Traceability

| Requirement | Success criteria |
|---|---|
| R-1 | SC-1, SC-6 |
| R-2 | SC-2, SC-4, SC-6 |
| R-3 | SC-3, SC-6 |
| R-4 | SC-3, SC-4 |
| R-5 | SC-5 |

## Documentation Sources

| Source | Type | Location | Verification |
|---|---|---|---|
| .opencode#2820 report | issue record | remote 2820 body (original report as filed; the conversion replaces the remote body with the spec summary); preserved verbatim at `2820/original-report.md` in this record's folder | read 2026-12-06 — executed incident 2026-12-05 (PR #121), three underlying trunk merges (#110/#115/#118) |
| `skills/git-workflow-pr/SKILL.md` rules 2(a)–(h) | card text (deliverable's base state) | `.opencode` submodule at trunk tip c8318fa6 | read 2026-12-06 — verified no remote-tip re-verification item and no post-create observation step exist in the checklist or the card body |
| `skills/git-workflow-branch/SKILL.md` rule 2 | card text (the branch-creation freshness anchor) | `.opencode` submodule at trunk tip c8318fa6 | read 2026-12-06 — verified freshness gated "before any work" only |
| `.opencode#2267` record | prior-art record (moot-closed, target surfaces removed) | `.opencode/.issues/2267/` — `issue.yaml` (`close_reason: not_planned`, sweep verdict CLOSE-MOOT), `spec.md`; `tasks/` directory | read 2026-12-06 — status closed with work never delivered; `skills/git-workflow-pr/tasks/` confirmed absent at c8318fa6 (deck restructure removed the surfaces the record targeted) |
| `skills/git-workflow-pr/SKILL.md` rule 6 | card text (the post-create freeze the repair composes into) | `.opencode` submodule at trunk tip c8318fa6 | read 2026-12-06 — verified the rule's notify-and-stop flow and its two permitted update triggers |
| GitHub PR merge-state API fields | platform CLI surface | `gh pr view --json mergeable,mergeStateStatus,statusCheckRollup` | live call 2026-12-06 — fields accepted on PR #2818 (merged), returned the API's post-merge UNKNOWN state; query path verified |

## Cost Frame

- SC-1 through SC-4: read the amended card — minutes; skipping risks the amendment silently missing a named element, the same named-element gap class the incident exposed.
- SC-5: one git diff — minutes; skipping risks scope creep into unrelated clauses or a second provenance entry.
- SC-6: one harness-provisioned behavioral run — the costliest instrument here and the only one exercising the gates in a live run; skipping trusts the card text for behavior the incident shows agents improvise around.

## Edge Cases

| Condition | Expected behavior |
|---|---|
| Drift detected at file time (trunk moved since branch creation) | The re-verification item's disposition governs: block (halt with drift evidence) or rebase with R-2's evidence re-establishment before creation — never create on a behind-base branch (R-1, R-2). |
| Remote unreachable / fetch fails at file time | Creation blocks — the tip cannot be verified, and an unverified filing is the defect class this spec closes; report with evidence per the deck's halt posture. |
| Poll observes MERGEABLE / (equivalent clean state) | Observed state reported; the filing stands (R-3). |
| Poll observes CONFLICTING / DIRTY / a red check | The R-4 repair path runs; the observed post-repair state is reported (R-4). |
| Follow-up push after filing (scope-extension rides the open branch per rule 3) | Re-poll after the push (R-4). |

## Completion gate

Every success criterion SC-1 through SC-6 passes before this deliverable is complete; partial implementation is not permitted.
