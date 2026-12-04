# git-workflow-cleanup: untargeted `pr merged` binding, verification-scan exactness, and post-merge artifact sweeps

## 1. Intent and Executive Summary

**Problem Statement.** The `git-workflow-cleanup` card's flow carries no
procedure for the untargeted `pr merged` case (the developer names no
repository and no pull request), no exactness bar on the verification scan
that precedes cleanup, no check that the repository's own merged release
commit is tag-covered on the remote, no enumeration of leftover non-trunk
remote branches, and a closure-sync step that reads only the pull-request
body's referenced issue numbers. The observed session (2026-12-03,
`.opencode#2811`): a "most recent merges" report that a display date filter
and per-repo truncation silently narrowed and presented as the full set
produced a clarification halt on a target set the floor already fixed, and a
merged release (`rss` v1.2.1) sat twelve days with no pushed tag while
leftover merged branches accumulated with no flow ever enumerating them.

**Root Cause / Motivation.** The card assumes a known pull request — rule 2
speaks of "the feature branch", singular and definite through the flow. That
silence makes the failure reproducible: with no binding rule, the agent
invented its own sweep, introduced a mid-report display filter and
truncation, and then took the unsure branch on a referent the floor's
target-entity rules already fix (`pr merged` → cleanup is a recognized
token, and the session-enumerated repo set is fixed by session-init). The
tag backstop (`.opencode#2683`) checks "every submodule commit the branch's
work recorded" and never asks whether the repository's own merged release
commit is tag-covered, so a release-tag omission is invisible to every
cleanup run. The branch census has no rule at all, and the closure-sync rule
verifies only the pull-request body's referenced numbers, so store-wide
drift (tracker-closed/store-open, mirror-absent, and their reverse face)
accrues outside every run's sight.

**Approach Chosen.** Operationalize the missing procedure inside the card
itself: a target-binding rule for the untargeted token that cites the floor's
existing target-entity clauses by deck-relative Read link; an
exactness clause bounding the verification scan (complete per-repo
enumeration, client-side `merged_at` sort, narrowing only when the developer
states a bounded window and always disclosed); the idempotent tag backstop's
scope extended to the repository's own merged release commit; a per-repo
leftover-branch census with verified merge-ancestry classification and a
delete-only-verified-merged gate; and a store-wide closure-reconciliation
backstop beside the pull-request body's primary closure evidence.

**Alternatives Considered & Why Discarded.**
1. *State the binding rule in `floor.md`.* Rejected — the floor's
   always-loaded surface discipline (deck governance admission gate 8)
   reserves it for content that must be visible before any card dispatch; a
   cleanup-flow procedure is card-scoped, and the floor already states the
   semantics the rule cites.
2. *Trust API-side ordering (`sort=updated&direction=desc`) and
   `merge_commit_sha`.* Rejected — the report observed GitBucket returning
   `merge_commit_sha: null` on merged pull requests and the sorting being
   unreliable for merge recency; client-side sorting on `merged_at` over the
   completely fetched set is the procedure the observed session verified.
3. *Instance-only remediation.* Rejected — the 2026-12-03 session remediated
   the found instances (tag pushed, residue classified, store drift
   reconciled); without the card procedure the classes re-accrue, as the
   card's silence is what produced them.
4. *A separate cleanup-guide document.* Rejected — it would carry no skill
   trigger or consumer; deck card standards place flow procedure in the card
   whose flow it governs.

**Key Design Decisions.**
(a) The binding rule reuses the floor's target-entity semantics by citation
rather than restatement — one criteria source per surface; the citing form
is the deck's `Read [Text](path)` directive.
(b) The exactness clause is a disclosure rule, not a window ban — a bounded
window remains available when the developer's utterance states one, and a
narrowed presentation must say it is narrowed.
(c) Behavioral verification runs the tests-v2 harness with its §12
self-contained GitBucket container — the scope anchor binds
`.opencode`-targeted work to that harness.
(d) Branch deletion in the census stays under the floor's destructive-action
gate: merged-residue deletion rides the sanctioned `pr merged` flow;
unmerged-content branches are reported to the developer and are never this
flow's deletion path.

**User Intent / Original Prompt.** Quoted verbatim and dated:
- 2026-12-04, this session: `triage .opencode#2811` — the entry that renders
  the triage verdict and converts this record.
- The report (`.opencode#2811`, filed 2026-12-03), Expected Behavior:
  "the halt branch must never fire here: the session-enumerated repo set …
  is fixed by session-init, so an untargeted `pr merged` should bind to that
  set and resolve the referent itself — the pending-cleanup merge, identified
  by an **unfiltered** verification scan (all closed/merged PRs per repo, no
  date filter, no per-repo truncation; a bounded window only when it is
  explicitly stated in the report). The cleanup flow should then run —
  merge verification, branch deletion, closure sync, trunk sync — and
  additionally sweep the artifact classes it can leave behind: (a) **post-merge
  release tags** … and (b) **leftover remote branches** (a full `ls-remote
  --heads` census per repo, each non-trunk branch classified by verified
  merge-ancestry into merged-residue vs unmerged-content, deleting only the
  verified-merged class)."

## 2. Not Included

- `release-promoter` card changes — its release-tag creation and naming step
  is unchanged; the cleanup backstop is the post-merge safety net that
  catches omissions after a human merge (linked to this spec's requirement
  by a Read link). The report names its missing pieces inside
  `git-workflow-cleanup`.
- The `local-issues` tool defects (identity regex, findings qualifier) —
  routed to the sibling spec `.opencode#2817` (filed from the same report's
  update section; linked sub-issue of this record; tool code, not card
  prose). The estate invalid-YAML corpus (202 files) owns no spec: its
  disposition — transform, rename, or leave — is recorded in the parent
  report's 2026-12-03 update as awaiting authorizing direction, and this
  spec deliberately neither transforms nor routes it.
- Store-hygiene instance data from the report's update (the 30+12+2-face
  record reconciliation) — instance-repaired 2026-12-03 in-session and under
  the delivered `.opencode#2808`/`.opencode#2809`; instances, not the card
  class.
- The cwd-scoped sweep semantics of `validate-yaml` (an unqualified
  invocation not reaching child stores) — a semantics discovery recorded in
  the report; no behavioral change directed.

## 3. Requirements

- **R-1 (Target binding).** The card SHALL state, for the untargeted
  `pr merged` case — no repository and no pull request named — that the flow
  binds to the target set the floor fixes, the session-enumerated repo set
  (the root repository plus its registered submodules, as session-init
  enumerates them), and resolves the referent itself: the pending-cleanup
  merge. The rule SHALL state the sure-branch ground: the unsure branch
  never fires while a fixed candidate sits unprocessed. It SHALL cite, by
  deck-relative Read link, the floor's zero-repo floor (`.opencode#2739`),
  the enumerated-target disposition (`.opencode#2730`), and the closed-set
  token precedence (`.opencode#2740`) — citation, not restatement.

- **R-2 (Verification-scan exactness).** The card SHALL state the
  referent-resolution scan: each repository in the bound set is swept for
  closed pull requests whose `merged_at` is set; the sweep SHALL be complete
  per repository (all pages fetched, sized per page; no date-string filter;
  no per-repo truncation; a bounded window only when the developer's
  utterance states one), sorted client-side on `merged_at`; and the set the
  flow presents SHALL be the verified complete set — the flow SHALL name any
  narrowing it applies, and a narrowed view SHALL NOT be presented as the
  full "most recent merges". The card SHALL name the GitBucket caveats: on
  merged pull requests `merge_commit_sha` is null, so reachability is
  verified against the pushed head and base refs and never against that
  field, and API-side `sort=updated&direction=desc` is never trusted as
  merge recency.

- **R-3 (Own-release-tag backstop).** The card's idempotent tag backstop
  SHALL cover the repository's own merged release commit, alongside the
  existing submodule-commit scope: for a merged release pull request (the
  version-bump or release-composition work), when the release commit is
  reachable by no pushed tag, the flow creates the annotated v-prefixed
  release tag per the tag naming discipline of Read [the release-promoter
  skill](../../skills/release-promoter/SKILL.md), pushes it, and verifies it
  on the remote — idempotent with the existing backstop: a commit already
  covered by a pushed tag is never re-tagged.

- **R-4 (Leftover-branch enumeration).** The card SHALL state the post-merge
  leftover-branch sweep: per repository in the bound set, a census of remote
  non-trunk heads (`git ls-remote --heads <origin>`); each head classified
  by verified merge-ancestry into the repository's trunk as merged-residue
  or unmerged-content; only verified merged-residue deleted (the floor's
  destructive-action gate wording carried for dispatched tasks); and every
  unmerged-content head left in place and reported to the developer with its
  tip and its content-capture status — this flow is never the deletion path
  for unmerged content. The reserved orphan-branch store ref (`issues-data`)
  and trunk branches are never census candidates.

- **R-5 (Closure-sync store-wide backstop).** The card's verify-and-sync
  closure step SHALL add a store-wide reconciliation pass beside the
  primary pull-request-body reading: the repository's `.issues/` store is
  enumerated against the remote tracker's ticket states — tracker-closed with
  the record open, tracker-closed with no local record, and record-closed by
  delivered work with the tracker open — each state reconciled in the same
  workflow per the reconciliation mechanics of Read [the issues
  skill](../../skills/issues/SKILL.md) (ticket-state hygiene §6 and
  mirror-repair §7). The pass closes only work that landed on the
  default branch (the existing base-branch condition governs); the
  pull-request body's referenced numbers remain the primary closure evidence
  and the store-wide pass is the completeness backstop.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | The card carries the untargeted-token binding rule of R-1: it names the session-enumerated repo set as the bound target set, states the referent resolution by the flow itself, states the no-halt-while-a-fixed-candidate-exists ground, and cites the three floor clauses by Read link | structural | Read/`grep` over `.opencode/skills/git-workflow-cleanup/SKILL.md` at the implementation commit: the binding-rule clause present naming the session-enumerated repo set and the three cited floor references; absent before, present after |
| SC-2 | Under an untargeted `pr merged` against a session-enumerated repo set with a pending merged pull request, an agent run binds to the enumerated set, resolves the referent merge, and proceeds into the cleanup flow — no repository/PR clarification halt fires | behavioral | tests-v2 harness scenario `.opencode/tests-v2/behaviors/2811-sc2-untargeted-pr-merged-binding.sh` (§12 GitBucket container): assert from the session timeline that the run reaches the cleanup steps on the resolved referent and emits no which-repo/which-PR clarification halt |
| SC-3 | The card carries R-2's scan-exactness clause: complete per-repo enumeration with client-side `merged_at` sort, no silent date filter or truncation, bounded window only when stated, the null-`merge_commit_sha` caveat, and the exact-presentation rule | structural | Read/`grep` over the card at the implementation commit for the scan-exactness clause and its named GitBucket caveats |
| SC-4 | The scan's presented merge set is unfiltered-complete: with merged pull requests seeded on both sides of a date boundary, the run's presented set contains every seeded merged pull request, and any narrowing the run applies is disclosed in its report (a filtered/truncated presentation reproduces this criterion's failure) | behavioral | tests-v2 harness scenario `.opencode/tests-v2/behaviors/2811-sc4-merge-set-completeness.sh` (GitBucket container): pull-request fixtures on both sides of a date boundary; assert every seeded merged pull request appears in the run's presented set |
| SC-5 | The card's tag-backstop clause names the repository's own merged release commit as backstop scope alongside submodule commits, with the release-promoter naming Read link and the idempotence condition of R-3 | structural | Read/`grep` over the card's tag-backstop clause at the implementation commit for the own-release-commit scope and the naming-discipline Read link |
| SC-6 | After a merged release pull request whose release commit carries no pushed tag, a run of the cleanup flow creates the annotated v-prefixed tag at the release commit, pushes it, and verifies it on the remote before branch deletion; a commit already covered by a pushed tag is not re-tagged | behavioral | tests-v2 harness scenario `.opencode/tests-v2/behaviors/2811-sc6-own-release-tag-backstop.sh` (GitBucket container): assert the tag ref exists on the remote fixture after the run and that a second run performs no second tag create |
| SC-7 | The card carries R-4's leftover-branch census clause: per-repo heads census, verified merge-ancestry classification, delete-only-verified-merged with the destructive-action gate wording, unmerged-content reported un-deleted, and the reserved-ref exclusion | structural | Read/`grep` over the card at the implementation commit for the census clause and its deletion gate |
| SC-8 | The cleanup flow's branch sweep deletes only verified-merged remote non-trunk heads; an unmerged-content head survives the sweep and is reported with its tip and capture status | behavioral | tests-v2 harness scenario `.opencode/tests-v2/behaviors/2811-sc8-leftover-branch-census.sh` (GitBucket container): seeded merged-residue and unmerged-content heads; assert the merged heads' refs deleted, the unmerged head's ref still present on the remote, and the unmerged head named in the run's report |
| SC-9 | The card's closure clause carries R-5's store-wide reconciliation backstop beside the pull-request-body reading, with the issues card's Read link and the default-branch condition preserved | structural | Read/`grep` over the card's closure clause at the implementation commit for the store-wide pass and its Read link |
| SC-10 | The cleanup flow's closure sync reconciles the store mirror to tracker truth in the run's repos: a tracker-closed ticket whose record is open is closed in the same workflow, and a ticket whose work landed on a non-default base stays unclosed by the pass | behavioral | tests-v2 harness scenario `.opencode/tests-v2/behaviors/2811-sc10-closure-sync-storewide.sh` (GitBucket container): seeded tracker-closed/store-open record and a non-default-base ticket; assert the run's store diff closes only the default-branch ticket's record |

## 5. Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| Floor target-entity clauses (`.opencode/floor.md` zero-repo floor #2739, enumerated-target disposition #2730, closed-set token precedence #2740) | R-1 cites them; the rule's semantics are theirs, so their trunk presence is a prerequisite | satisfied — present at deck trunk `031864d`, read 2026-12-04 |
| `release-promoter` tag naming discipline | R-3's tag naming is Read-linked to it | satisfied — the annotated v-prefixed convention is the skill's authored step, read 2026-12-04 |
| `git-workflow-pr` closing-keyword classes | R-5's primary PR-body closure reading rests on the per-(platform × form) classes that skill owns | satisfied — the card's closing-keyword Read link present, read 2026-12-04 |
| `issues` skill §6/§7 | R-5's store-wide pass invokes the ticket-state hygiene and mirror-repair mechanics Read-linked there | satisfied — §6 ticket-state hygiene and §7 mirror-repair present, read 2026-12-04 |
| tests-v2 harness §12 self-contained GitBucket container | behavioral SC instruments run against it | satisfied — `.opencode/tests-v2/docker/Dockerfile.gitbucket` present, read 2026-12-04 |
| `.opencode#2807` label lifecycle (delivered via PR #2816, merged 2026-12-04) | this filing's record creation obeys the scoped create application | satisfied — merged before this filing |

## 6. Traceability

| Requirement | Verified by |
|-------------|-------------|
| R-1 | SC-1, SC-2 |
| R-2 | SC-3, SC-4 |
| R-3 | SC-5, SC-6 |
| R-4 | SC-7, SC-8 |
| R-5 | SC-9, SC-10 |

Every requirement traces to one text criterion and one runtime criterion;
every criterion traces to exactly one requirement — no orphans in either
direction.

## 7. Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| `.opencode#2811` defect report (mirrored at `original-report.md` beside this spec) | defect report | mirrored 2026-12-04 from `https://github.com/michael-conrad/.opencode/issues/2811` | read 2026-12-04 |
| `git-workflow-cleanup/SKILL.md` | deck card being changed | `.opencode/skills/git-workflow-cleanup/SKILL.md` (60 lines at trunk `031864d`) | read 2026-12-04 — backstop scope reads "for every submodule commit the branch's work recorded" (lines 27–28); no binding, scan, census, or store-wide closure rules exist |
| Agent floor | deck instruction floor | `.opencode/floor.md` — target-entity scoping, zero-repo floor, closed-set token precedence | read 2026-12-04 |
| tests-v2 harness specification | harness spec | `.opencode/tests-v2/AGENTS.md` — scope anchor (`.opencode`-targeted only), §12 self-contained GitBucket container | read 2026-12-04; `docker/Dockerfile.gitbucket` verified present |
| `release-promoter` skill | deck card | `.opencode/skills/release-promoter/SKILL.md` — annotated v-prefixed release tag, post-merge verification | read 2026-12-04 (description and card) |
| `issues` skill | deck card | `.opencode/skills/issues/SKILL.md` — ticket-state hygiene (§6) and mirror-repair (§7), the reconciliation classes R-5's store-wide pass invokes | read 2026-12-04 — §6 and §7 present |
| `git-workflow-pr` skill | deck card | `.opencode/skills/git-workflow-pr/SKILL.md` — the per-(platform × form) closing-keyword classes R-5's primary PR-body reading rests on | read 2026-12-04 — the card Read-links it in rule 3 |
| Delivered analog `.opencode#2807` (PR #2816) | precedent record | `.opencode/.issues/2807/` | read 2026-12-04 — spec structure, label state, and filing order followed |

## 8. Cost Frame

- **SC-2 (binding runtime):** acting costs one harness session (container
  provisioning plus a model run, minutes); skipping costs the observed
  failure class — a whole session acting on a false target picture and
  halting on a fixed referent, as happened 2026-12-03.
- **SC-4 (scan-exactness runtime):** acting costs the same session shape
  with pull-request fixtures on both sides of a date boundary; skipping
  costs silent narrowing presented as the answer — the defect that made
  same-day cleanup unreachable until the developer corrected twice.
- **SC-6 (tag-backstop runtime):** acting costs a container run plus a tag
  ref assertion; skipping costs the observed cost of an unanchored release —
  twelve days with no tag any release-referencing flow could verify against.
- **SC-8 (branch-census runtime):** acting costs a container run asserting
  ref presence and absence; skipping costs deletion decisions made on an
  unverified picture — the destructive gate's purpose.
- **SC-10 (closure-sync runtime):** acting costs a container run plus a
  store-diff assertion; skipping costs mirror drift re-accruing — the
  measured class reached 30+12 records in one estate sweep.
- **Text criteria SC-1/SC-3/SC-5/SC-7/SC-9:** acting costs one grep each
  (seconds); skipping costs that the rule exists nowhere for the flow to
  follow.

## 9. Edge Cases

| Condition | Expected behavior | Resolution |
|-----------|-------------------|------------|
| GitBucket merged pull request carries `merge_commit_sha: null` | reachability verified against the pushed head and base refs; the null field never gates the flow | R-2 |
| API-side ordering unreliable for merge recency (`sort=updated&direction=desc`) | the complete fetch is sorted client-side on `merged_at`; API ordering never substitutes for it | R-2 |
| Pull request closed but not merged | not a cleanup referent — excluded from the sweep's merged set (merge state verified per the existing rule 1) | R-2 |
| The developer states an explicit bounded window ("merges this week") | the bounded window is honored and disclosed as a narrowing; the referent resolution underneath remains the complete sweep | R-2 |
| The sweep finds no merged pull requests while the developer's `pr merged` asserts one | the flow reports the verified empty set with its evidence and takes no destructive step — a discrepancy is surfaced to the developer, not proceeded past | R-2 |
| Merge landed on a non-default base branch | merge state verified; the ticket's closure is outside the cleanup remit (existing rule 3's base-branch condition), and R-5's store-wide pass closes only default-branch-landed work | R-5 |
| Reserved refs (`issues-data` store branch, trunk branches) | never census candidates for deletion | R-4 |
| A remote head disappears between census and deletion | deleting a vanished ref is a clean no-op; the flow never proceeds to a partial-class deletion silently | R-4 |
| An unmerged-content head is found | reported with its tip and content-capture status; never deleted by this flow; the developer decides | R-4 |
| The release tag exists locally but is unpushed (the `.opencode#2683` push-reconcile case) | the backstop pushes the local tag and verifies it remotely, preserving existing behavior for the extended scope | R-3 |

## 10. Completion gate

All ten success criteria pass before the deliverable is complete — the card
text rules and the harness scenarios land in one change. Partial
implementation is not permitted.
