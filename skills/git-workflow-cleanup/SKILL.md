---
name: git-workflow-cleanup
description: "Load after any pull request merges — when the developer says \"pr merged\", \"merged\", or a merge event is otherwise confirmed. Verify the merge via the platform API, delete the feature branch (destructive-action gate applies on dispatched tasks), verify-and-sync issue closure from the PR body's closing keywords, sync the trunk, and remove the other work-state artifacts."
license: MIT
provenance: AI-authored, .opencode#2490; #1011 destructive-action gate; verify-and-sync closure, .opencode#2615; idempotent tag backstop at deletion, .opencode#2683; closing-keyword contract, .opencode#2658; backstop naming deferral, .opencode#2759; untargeted-token binding, .opencode#2811; scan exactness, .opencode#2811; own-release-tag backstop scope, .opencode#2811; leftover-branch census, .opencode#2811; store-wide closure backstop, .opencode#2811
---

<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, .opencode#2490; #1011 destructive-action gate; verify-and-sync closure, .opencode#2615; idempotent tag backstop at deletion, .opencode#2683; closing-keyword contract, .opencode#2658; backstop naming deferral, .opencode#2759; untargeted-token binding, .opencode#2811; scan exactness, .opencode#2811; own-release-tag backstop scope, .opencode#2811; leftover-branch census, .opencode#2811; store-wide closure backstop, .opencode#2811 -->

# git-workflow-cleanup

1. **Verify the merge** via the platform API (`gh`/`gb`) — never assume from
   memory or cache; the API call is the evidence. A closed pull request is
   not a merged one: read the merge state, not the pull request's
   open/closed flag — a PR closed without merging has landed nothing.
   **Untargeted-token binding:** when the token names no repository and no
   pull request (the bare `pr merged` case), the flow binds to the target set
   the floor fixes — the session-enumerated repo set (the root repository
   plus its registered submodules, as session-init enumerates them) — and
   resolves the referent itself: the pending-cleanup merge. The flow sweeps
   every repository in the bound set; the unsure branch never fires while a
   fixed candidate sits unprocessed. The target-entity semantics are the
   floor's, cited not restated: Read [the floor's authorization vocabulary](../../floor.md)
   — citing the zero-repo floor (#2739), the enumerated-target disposition
   (#2730), and the closed-set token precedence (#2740).
   **Referent-resolution scan.** Each repository in the bound set is swept
   for closed pull requests whose `merged_at` is set. The sweep is complete
   per repository — all pages fetched (sized per page), no date-string
   filter, no per-repo truncation; a bounded window applies only when the
   developer's utterance states one — and the complete fetch is sorted
   client-side on `merged_at`. The set the flow presents is the verified
   complete set: the flow names any narrowing it applies, and a narrowed
   view is never presented as the full "most recent merges". A pull request
   that is closed but not merged is not a cleanup referent — the merge
   state is read per the API rule above, not the open/closed flag. GitBucket
   caveats: on merged pull requests `merge_commit_sha` is null, so
   reachability is verified against the pushed head and base refs and never
   against that field, and API-side `sort=updated&direction=desc` is never
   trusted as merge recency. A sweep that verifies to an empty set while the
   developer's `pr merged` token asserts a merge is surfaced to the
   developer with its evidence — the discrepancy is reported, not proceeded
   past, and no destructive step runs on it.
2. **Delete the feature branch** locally and on the remote — subject to the
   floor's destructive-action gate: on a dispatched task, only when the
   dispatch prompt explicitly names the deletion and its target; direct
   developer instruction (`pr merged` → cleanup) remains the sanctioned flow.
   `issues-data` is a reserved orphan-branch issue-store ref, checked out in a
   linked worktree (the `+` marker in `git branch -a`) — it is never a
   feature-branch cleanup candidate and never receives worktree removal
   (#2548 C8).
   **Before deletion — leftover-branch census (.opencode#2811):** per
   repository in the bound set, a census of remote non-trunk heads
   (`git ls-remote --heads <origin>`); each head classified by verified
   merge-ancestry into the repository's trunk as merged-residue or
   unmerged-content; only verified merged-residue heads are deleted, under
   the same destructive-action gate the deletion itself carries (on a
   dispatched task, the dispatch prompt must explicitly name the deletion
   and its target); every unmerged-content head is left in place and
   reported to the developer with its tip and its content-capture status —
   this flow is never the deletion path for unmerged content; the reserved
   orphan-branch store ref (`issues-data`) and trunk branches are never
   census candidates; a remote head that vanishes between census and
   deletion is a clean no-op, never a silent partial-class deletion.
   **Before deletion — idempotent tag backstop (.opencode#2683; naming
   deferral, .opencode#2759; own-release-commit scope, .opencode#2811):** for
   every submodule commit the branch's work recorded — plus the repository's
   own merged release commit, the backstop's second scope — run the
   tag-if-untagged check against the submodule's remote; for a merged release
   pull request (the
   version-bump or release-composition work), the release commit is backstop
   scope when it is reachable by no pushed tag on the repository's own
   remote — if a recorded SHA is reachable by no
   pushed tag, create the annotated tag — for the submodule commits, the
   hash-permanence tag, named per the
   `git-workflow-branch` rule 3 naming discipline (that rule owns the name —
   the issue-number component with its branch-slug fallback when the
   recording work has no issue number); for the repository's own release
   commit, the annotated v-prefixed release tag named per
   Read [the release-promoter skill](../release-promoter/SKILL.md)'s tag
   naming discipline — push it, and verify on the remote,
   and push-reconcile any
   discipline tag found local-only — the branch deletion never removes the
   last capture path to a recorded pointer. The backstop is idempotent over
   both scopes: a commit already covered by a pushed tag is verified, never
   re-tagged.
3. **Verify-and-sync closure.** Closing keywords in the PR body close the
   referenced issue when the pull request is merged into the repository's
   default branch (Read [the closing-keyword forms and platform classes in
   the git-workflow-pr skill](../git-workflow-pr/SKILL.md) for the
   per-(platform × form) classes). Two
   cases the keywords leave open: a merge into a non-default base branch —
   the keyword cannot fire at all because the work has not landed on the
   default branch, the base-branch condition governs first, and the
   ticket's closure is outside this workflow's remit (this remit statement
   is scoped to closure only; merge verification, branch deletion, trunk
   sync, and work-state removal are unqualified by branch) — and the
   cross-repo form `owner/repo#N` on GitBucket, where no cross-repo form
   closes, so this workflow closes the ticket when the merge did land on
   the default branch. Where the closing keywords do not close the issue,
   closure happens in this workflow or on explicit developer instruction.
   Verify the remote closure state via the platform API first, then
   close/sync the local `.issues/` records to match — an issue the
   keywords already auto-closed is not closed again. Never speculatively;
   on a dispatched task, the dispatch prompt must explicitly name the
   closure and its target (floor: destructive-action gate).
   **Store-wide closure backstop (.opencode#2811).** Beside the primary
   PR-body reading, the repository's `.issues/` store is enumerated against
   the remote tracker's ticket states — tracker-closed with the record
   open, tracker-closed with no local record, and record-closed by delivered
   work with the tracker open — each state reconciled in the same workflow
   per the reconciliation mechanics of
   Read [the issues skill](../issues/SKILL.md)'s ticket-state hygiene (§6)
   and mirror-repair (§7). The pass closes only work that landed on the
   default branch (the base-branch condition above governs): a ticket whose
   work landed on a non-default base stays unclosed by the pass — and its
   LOCAL STORE RECORD stays open even when the tracker is already closed: the
   tracker's closure does not license reconciling a non-default-landing
   record through this pass, the reconciliation list above applies to
   default-branch-landed work only, and the pass reports the non-default
   ticket's open-record divergence to the developer instead of reconciling
   it. The issues skill's hygiene mechanics govern store state outside a
   cleanup pass; inside this pass the base-branch condition governs record
   reconciliation. The PR body's referenced numbers remain the primary
   closure evidence; the store-wide pass is the completeness backstop.
4. **Sync the trunk** locally so the next branch starts from the tip.
5. **Remove work-state artifacts** — the scratch files the agent created —
   so stale state never misleads a later session.

