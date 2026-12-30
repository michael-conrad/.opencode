---
name: git-workflow-pr
description: "Load before opening any pull request, preparing work for review, or updating an existing PR — in any repo, whenever PR-boundary authorization arrives or the work reaches the review boundary. PRs are for completed and fully tested work; partial PRs require explicit special authorization. Squash the branch's work to one reviewable commit per issue, write a PR body with summary and executed-test evidence, then HALT — humans merge, never the agent."
license: MIT
provenance: AI-authored, .opencode#2490; submodule discipline rules, .opencode#2563; PR-body contract, .opencode#2615; scope-boundary provision, .opencode#2639; agent-owned scoped branch rewrite, .opencode#2665; pointer currency at the PR, .opencode#2679; tag-pushed gate + bump tag naming + release carve-out, .opencode#2683; closing-keyword contract, .opencode#2658; dirty-pointer disposition gate, .opencode#2656; tag-naming deferral, .opencode#2759; not-done-default state determination on PR-boundary authorization, .opencode#2741, stacked-PR term anchor, precedent stance, same-scope enumeration, companion disposition, .opencode#2760; remote-trunk re-verification + post-create observation/repair mandate, .opencode#2820; artifact-creation report bind, .opencode#2843; approved-partial scope under explicit developer approval files through, .opencode#2897
---

<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, .opencode#2490; submodule discipline rules, .opencode#2563; #2509 stacked-PR definition; #2519 PR-completion invariant; release PRs are parent-repo artifacts, .opencode#2592; PR-body contract, .opencode#2615; scope-boundary provision, .opencode#2639; merge+approval boundary and completion-gate check, .opencode#2668; agent-owned scoped branch rewrite, .opencode#2665; pointer currency at the PR, .opencode#2679; issues-data remediation-first clause, .opencode#2681; tag-pushed gate + Submodule-bump tag naming + release carve-out, .opencode#2683; closing-keyword contract, .opencode#2658; dirty-pointer disposition gate, .opencode#2656; tag-naming deferral, .opencode#2759; not-done-default state determination on PR-boundary authorization, .opencode#2741, stacked-PR term anchor, precedent stance, same-scope enumeration, companion disposition, .opencode#2760; remote-trunk re-verification + post-create observation/repair mandate, .opencode#2820; approved-partial scope under explicit developer approval files through, .opencode#2897 -->

# git-workflow-pr

1. **PR-completion invariant.** PRs are only for COMPLETED and FULLY TESTED
   work. **Not-done default (.opencode#2741):** when PR-boundary authorization
   arrives, the agent's starting assumption is that the work has **not** been
   completed yet — completeness is never presumed, it is established by
   checking evidence (the branch's commits, the session's executed test
   records, the recorded verify PASS). The authorization implies one of two
   operations, selected by that evidence-first state determination, never by
   the assumption:
   - **Complete the workflow** — the post-spec pipeline work (implementation,
     verification, PR prep) has not reached its end state: the agent performs
     the remaining stages in order and opens the PR only at full scope
     completion and verification.
   - **Resume the workflow** — the work is partially delivered across earlier
     sessions: the agent re-establishes the state from the record (open
     feature branch, delivered commits, captured test and verify records) and
     continues from where it actually stands.
   The state "already completed for PR" is a natural result of the completion
   checks themselves — reached only when the checks establish the issue's
   full assigned scope implemented and verified. When the checks find scope
   incomplete, continue or resume implementation and open the PR only at full
   scope completion and verification. Exceptions: (1) the developer **explicitly** states the PR
   is partial — stage-gate phrases (`approved for pr`, `go`, `proceed`) never
   qualify; (1a) a developer authorization that **explicitly covers the
   partial state** — where the developer's approval names a scope the agent
   authored as partial — is that explicit authorization: the PR files through
   this card's existing partial-PR procedure with the partial state
   documented in the PR body; no additional halt sits between the developer's
   approval and the filing on the ground that the partial scope is
   agent-authored, and the partial-merge closure semantics (rule 3's hazard
   guard) stand unchanged (`.opencode#2897`). (2) the spec defines merge-boundary workflow and this PR covers
   exactly its spec-assigned scope — the invariant still applies to the final
   PR. Also required: verify pass PASS on the deliverable's SCs; structural
   checks (lint/typecheck/build) ran clean. On the short path, where no spec
   artifact exists, the assigned scope and the deliverable's SCs are the
   scope statement's scope and its check. Not ready → `verify` first, not a
   PR. **Stacked-PR term anchor:** a card-scoped token reading "stacked PR"
   ("approved for stacked PR", `pr_strategy: stacked`, equivalents) carries
   the definition rule 3 defines — one PR against the trunk carrying one
   squashed commit per issue in the scope — and never the wider ecosystem's
   per-layer reading; that reading does not govern the token.
2. **Pre-create checklist — every item before `gh pr create` / `gb` create.**
   (a) every item assigned to this PR by the spec or by recorded special
   authorization has an implementation commit or an explicit N/A — on the
   short path, the assignment is the scope statement; (b) the full test
   suite ran **green** this session with captured output — red output blocks
   PR creation until every failure is remediated or dispositioned via a filed
   fix issue; "the failures pre-existed" is a defect to file, never a
   pass-through (#2553). A failure whose remedy is issue-store hygiene
   (workspace-local repair of issue-store data on the store's `issues-data`
   branch — YAML validity, record fields, store metadata; the store's
   workspace guide authorizes it agent-owned and authorization-free) routes
   remediate-in-place: repair the store in the same working session via the
   store's own tooling, and the blocked gate proceeds on that repair. Filing
   a fix issue never substitutes for an available, in-scope hygiene repair.
   The filed-fix-issue branch stays the route for failures whose remedy
   requires implementation authorization — any change outside the issue
   stores; (c) fresh-context `verify` PASS recorded against the issue's
   spec — on the short path, the PASS is recorded against the scope
   statement. Any failure → halt and
   report the gap — never create the PR anyway.
   (d) **Dirty-pointer disposition gate (.opencode#2656):** before creating a
   parent-repo PR — a PR in a repository that consumes registered submodules,
   the repository whose PRs record the submodule gitlinks — the creating
   agent enumerates every dirty submodule pointer and accounts for each with
   exactly one of the two dispositions below. **Enumeration instrument:** the
   parent repository's `git submodule status` listing — each row whose
   recorded SHA differs from the checked-out HEAD (the `+` rows) is a dirty
   pointer. A content-dirty submodule (working-tree changes only, no HEAD
   move) is a file state, not a pointer fact — it is outside this gate's
   enumeration. **Zero-unaccounted requirement:** at PR creation, every
   enumerated dirty pointer carries a disposition — the PR's
   staged-and-recorded pointer set equals the workspace's dirty-pointer set
   at creation time; any unaccounted dirty pointer blocks creation.
   **Dispositions — exactly two; no third:**
   - **include (default):** the pointer is staged and recorded into the PR's
     per-issue commit content. Inclusion satisfies the existing
     staged-pointer machinery — (d-2)'s tag-pushed gate, the
     `git-workflow-commit` card's tagged-SHA duty — and the composed-state
     verification.
   - **halt for developer clarification:** when a dirty pointer's lineage
     cannot be established from the session's record and the submodules'
     recorded state, the creating agent halts with an open-ended
     clarification request (the floor's standing formula) and creates no PR.
     Doubt establishes nothing and routes here.
   **No residue category.** A dirty pointer left out of a parent-repo PR is
   a regression regardless of which session or sub-agent introduced the
   dirty state; "pre-existing residue" names no disposition and no deck
   category — no deck text exempts a pointer from this gate on the ground of
   its pre-dating the session.
   **No checkout-away cleanup:** drift is never resolved by reverting a
   submodule's checkout to its recorded gitlink — that destroys promotions
   the workspace carries; the only paths are the two dispositions above.
   **Composition with the deferral rule:** deferred drift
   (`git-workflow-branch` rule 2(c)) lands in the next real parent change's
   PR — the session preparing that PR performs the inclusion at creation
   time under this gate; the deferral is a destination, never an exemption.
   Zero-unaccounted holds over the set assembled at creation; pointer
   movement between the branch's capture and the PR's creation stays under
   (g)'s window.
   (d-2) **Tag-pushed gate (restored, .opencode#2683; naming
   deferral, .opencode#2759):** PR creation that
   carries submodule pointer bumps is blocked until each recorded pointer
   SHA's hash-permanence tag — named per the
   `git-workflow-branch` rule 3 discipline (that rule owns the name: the
   issue-number component with its branch-slug fallback when the recording
   work has no issue number) — is verifiably on the
   submodule's remote — evidence is one `git ls-remote --tags` invocation
   listing a tag whose commit (or peel) is the recorded SHA. A bump whose
   recorded SHA carries no pushed tag blocks creation until the tag is
   created, pushed, and verified.
   (e) **No pointer-only parent PRs:** a parent-repo PR consisting only of
   pointer bumps is forbidden; release PRs are exempt because their
   changelog, version, and tag-prep content is the real content.
   (f) **Submodule-PR ordering gate:** parent-repo PR creation is blocked
   while any submodule PR is pending (filed and unmerged on the submodule's
   tracker) — this applies to every parent PR, including unrelated changes.
   The positive ordering: a multi-repo change files its **submodule PRs
   first**, and the parent PR is filed only **after the submodule trunks
   carry the merged pointers the parent PR bumps** — never the parent first.
   The gate's block is the enforcement of that order, not the order itself.
   Mis-ordering is expensive on GitBucket: an out-of-order parent PR cannot
   be closed by the filing agent there (`gb`'s close/edit fallback needs the
   developer's terminal), so the error stands open until the developer
   removes it. After the submodule PRs merge, the parent PR carries the
   pointer to the merged submodule trunk tip, re-synced with the parent's
   verification re-run against the composed state before creation.
   **Open-state clause (.opencode#2839):** the ordering binds the *open
   state* of parent-repo PRs, not only the creation act: while a submodule PR
   is filed and unmerged on the submodule's tracker, no parent-repo PR
   remains open — this applies to every parent PR, including one filed
   earlier (before the submodule PR existed) or otherwise unrelated to it. A
   parent-repo PR already open when the submodule PR is filed is brought into
   the ordering in the same workflow that files the submodule PR, with the
   disposition reported: the default disposition is **close-and-refile after
   the submodule PR merges** (the parent's pointer cannot advance to the
   submodule's merged tip before the merge); the alternative — holding the
   parent PR open across the pending window — requires the developer's
   explicit authorization, recorded on the PR body or the store record, and
   the agent may not self-authorize either a closure or a hold (closing a
   filed PR is a developer's gated action). When the submodule PR closes
   without merging, or the parent repository has no registered submodule,
   the pending condition ends and no disposition applies.
   (g) **Pointer currency at the PR (.opencode#2679):** a parent-repo PR
   always carries the submodule pointer the parent's state actually
   references — the bump's existence is (d)'s fact (checked-out HEAD past the
   recorded gitlink), carrying it with the parent's real content is mandatory,
   and (e)'s pointer-only exclusion stands. Submodule pointer currency has no
   stale window while a parent PR exists: a pointer move while the parent PR
   is open — or between the parent branch's pointer capture and the PR's
   creation — obliges the PR's update to the moved pointer, with the parent's
   verification re-run against the composed state before the update; a PR
   representing a stale pointer is the defect this rule names (bitrot).
   **Merge-trigger note (.opencode#2839):** the trigger of this
   pointer-update obligation is the submodule PR's merge — when the
   submodule PR merges, the parent PR's pointer is updated to the merged
   submodule trunk (re-synced and re-verified against the composed state per
   the sentences above); while the submodule PR is pending, the concurrent
   window does not form, because §2(f)'s open-state bound keeps no
   parent-repo PR open across it.
   (h) **Same-scope enumeration (.opencode#2760):** before creating any PR,
   the agent enumerates the repository's open pull requests intersecting the
   authorization scope — by head or base branch, by closing-keyword
   reference to a scope issue, or by stacked-chain membership with the
   scope's branches — using the platform CLI (`gh pr list` / `gb`
   equivalent); each intersecting PR is resolved against rule 3's provisions
   (the term contrast, the precedent stance, the scope boundary, the
   companion disposition) before creation, and PR creation is blocked until
   every intersecting PR is dispositioned.
   (i) **Remote-trunk-tip re-verification (on every filing):** before the
   create command, on every filing, the creating agent fetches the base
   (trunk) branch's remote tip from the origin remote (`git fetch origin`),
   compares it against the branch's base state — the trunk tip the branch was
   created or last rebased on — and on drift either blocks creation, halting
   with the drift evidence, or rebases the branch onto the fetched tip before
   creating. A branch whose base sits behind a moved trunk at the file moment
   is never the state a PR is created from.
   **Evidence re-establishment on rebase:** a rebase under this item
   re-establishes the checklist's evidence against the re-based state — the
   test-suite run (item (b)) is re-executed after the rebase, red blocking
   creation under item (b)'s own rule — and no checklist item's recorded
   evidence is carried across a state change that invalidates its subject
   matter: the filing's evidence reflects the branch state at the create
   command, not at an earlier step.
3. **Shape.** A stacked PR is **one PR against the trunk containing one
   squashed commit per issue ticket** — the body closes every stacked issue.
   **Term contrast:** the wider ecosystem's "stacked pull requests" pattern —
   a series of pull requests where each pull request targets the branch of
   the pull request below it, forming a chain that lands on the trunk (the
   shape GitHub's own documentation defines) — is the per-layer shape this
   rule names as the violation; this card's definition, not that pattern,
   governs every "stacked PR" token this card reads.
   Squash WIP to one commit per issue at PR creation; a stacked branch chain
   rides in that one PR, never as one PR per stacked layer.
   **Agent-owned per-issue squash on a published branch.** The producing agent —
   holding the authorization to prepare a PR from its own feature branch —
   produces the per-issue squash itself and pushes the rewritten branch with
   `git push --force-with-lease origin <branch>`; the agent performs the squash
   and the push itself and does not solicit a developer's force-push decision;
   the PR body states that the branch was rewritten (the squash of the branch's
   per-issue commits to one commit per issue). **Scoped branch rewrite.** This
   authorization binds to the producing agent's own feature branch, and before
   the push the agent establishes each of three conditions: (1) the branch was
   created by this agent for the work in hand — not created by another party;
   (2) the branch has not been merged into the trunk; (3) no other party holds
   the branch — another party holds it when that party created it, commits to
   it, or works from it, and the producing agent's own push of the branch to
   the origin remote to carry the PR is not a hold by another party. A branch
   failing any one of the three conditions falls under the floor's general
   gate — the developer's explicit naming of the action and its target. The
   agent-owned authorization covers `git push --force-with-lease` only: an
   unleased `git push --force` proceeds only under the floor's general gate. Issues authorized
   together share that one branch and that one PR — N branches / N PRs for one
   authorization scope is the violation. **Precedent stance:** an existing
   open per-layer PR in a repository — including one filed by an earlier
   agent session of the same repo — is a shape violation under this rule,
   not precedent or house style; when the creating agent discovers one, the
   agent halts for developer direction on that PR's disposition rather than
   imitating its shape or closing it agent-side. **Scope boundary.** The
   authorization scope is the developer directive that produced the work —
   the single message covering it — never a per-item decomposition of that
   directive. A later message that adds work while that scope's PR is open
   extends that scope: its commits ride the scope's open branch and PR,
   never a second branch or PR. A commit with no issue ticket rides in the
   scope's stacked PR — it never justifies its own PR. When in doubt, one
   PR; splitting into multiple PRs requires the developer to have named the
   split. **Companion disposition:** a second PR-shaped deliverable that the
   approved spec explicitly names as its own deliverable — stating its head,
   base, and sequencing — is the developer's named split: permitted as a
   distinct deliverable, not a stacked-PR layer, and filed per the
   sequencing the spec states; a spec requirement that does not explicitly
   name the second PR's head, base, and sequencing, and any PR-shaped work
   outside a spec mandate, defaults to the one-PR rule, and PR-adjacent
   phrasing without that naming is raised for developer direction rather
   than filed as a second PR. **Out-of-spec second-PR verdict
   (.opencode#2839):** the raise covers a second PR-shaped deliverable that
   neither the approved spec nor the developer's statement names as its own
   deliverable — including one whose content the approved spec's boundary
   excluded, or whose surface nothing named — and it is raised **before**
   the second PR is filed, never filed under a content-level reading of the
   developer's utterance; a content-level authorization names the content,
   not the PR vehicle. Reading such an utterance as covering the second PR
   is this card's instance of the floor's target-entity scoping (the named
   surface governs); the raise, not the reading, is the disposition. The mandate is universal: it applies
   to all PRs, including release PRs. **Hazard guard:**
   the single PR for an issue exists only at that PR's assigned-scope
   completion — a partial-scope PR that merges closes the linked issue as
   completed (exception (2) merge-boundary workflow above applies).
   **Release PRs are parent-repo artifacts only.** In a parent/submodule
   repository family, a submodule repository never hosts its own release PR,
   changelog release section, version bump, or tag — its content ships via
   the parent's pointer capture, and the release PR's verification runs in
   the parent's composed checkout: the clean-room gate clones the parent
   repository and resolves every submodule through the parent's recorded
   pointers (the release-promoter card owns the gate mechanics).
   **Two-way carve-out (.opencode#2683):** the "never hosts … or tag"
   prohibition targets release artifacts; hash-permanence discipline tags on
   submodule commits (`git-workflow-branch` rule 3) are agent duty, not
   release artifacts, and are expected on the submodule's remote.
4. **Body.** A fixed contract — closing lines at the top, then the sections
   below; no other sections are added (release PR bodies follow the release
   composition the `release-promoter` card states).
   - **Closing lines (body top).** Uniform keyword `Closes`. Form selection
     follows where the referenced issue lives: same repository as the pull
     request → `Closes #N`; a different repository → `Closes owner/repo#N`,
     always owner-qualified. `Refs #N` for references that must not
     auto-close. Prohibited: a bare `#N` reference carrying no closing
     keyword, and the owner-less qualified `repo#N` form in a
     closing-keyword position — neither closes anything; the owner-qualified
     `owner/repo#N` form is a distinct form that closes on GitHub. Closing
     keywords close the referenced issue when the pull request is merged
     into the repository's default branch — the developer's merge, per this
     card's human merge gate, is what fires the close. Per (platform ×
     form): GitHub closes both forms; GitBucket closes the same-repo form
     only — the cross-repo form on GitBucket closes nothing. Read [the
     cases the keywords leave open, and where closure happens, in the
     git-workflow-cleanup skill](../git-workflow-cleanup/SKILL.md). Cleanup
     verifies and syncs from the closure state the keywords produced.
   - `## Summary` (required) — 2–4 sentences, executive voice, sourced from
     the authorizing spec/issue intent; implementation-detail narration is
     the defect form.
   - `## Changes` (optional) — short bullets; omitted for single-purpose PRs.
   - `## Evidence` (required) — real executed output: test results with
     actual numbers, the fresh-context verify verdict, structural gate
     results. Assertions in place of output are not accepted.
   - `## Submodule bump` — required exactly when the PR carries pointer
     bumps, omitted otherwise. Per bump: the old→new SHA, the pushed
     hash-permanence tag naming the new SHA — named for each bump,
     per the `git-workflow-branch` rule 3 discipline (that rule owns the
     name: the issue-number component with its branch-slug fallback when the
     recording work has no issue number), the submodule
     PRs/issues it delivers (one line each), and the effect on the project.
   - `## Provenance` — spec path, verify record; on the short path, the
     scope statement's content in place of the spec path, because the work
     record is transient and the cleanup card deletes it; byline footer.
   - **Anti-bloat:** no attestation boilerplate, no evidence-taxonomy
     tables, no artifact-chain output. A normal body fits ~30 lines;
     longer requires justification (release PRs exempt as
     changelog-bearing).
5. **Create via the platform CLI** (`gh pr create` / `gb` equivalent) —
   authenticated tooling, never raw API calls.
6. **HALT after creation — merge and approval actions withheld.**
   **Creation report.** The chat message announcing the PR's creation to the
   developer carries the artifact-creation report — Read
   [the artifact-creation report](../../reference/artifact-creation-report.md).
   PR merge
    is a human gate: no `gh pr merge`, `gb pr merge`, merge API submission,
    or auto-merge enablement, ever. The gate extends to merge approvals: no
    approving review is submitted (`gh pr review --approve` and
    equivalents), no approving review is created in pending form — a pending
    approving review discovered is deleted, not submitted. Comment-only and
    request-changes reviews remain permitted. These are structural
    boundaries: no authorization reaches them.
   **Post-create observation mandate:** promptly after the create command
   succeeds, the filing agent polls the filed PR's merge state through the
   platform CLI — on GitHub, `gh pr view <N> --json mergeable,mergeStateStatus,statusCheckRollup`
   (mergeable, mergeStateStatus, and checks) or the platform's equivalent
   fields — and reports the observed state to the developer: the state is
   reported from the executed poll, never assumed from the filing. After any
   follow-up push to the PR's branch, the poll is re-run and the observed
   state reported again.
   **Repair on a defective observed state:** a defective observed state —
   mergeable `CONFLICTING`, mergeStateStatus `DIRTY`, or a red check — opens
   the named repair path, run on the filing agent's own filed PR before the
   notify-and-stop, in order: (1) rebase the branch onto the fetched trunk
   tip; (2) re-run the invalidated pre-create checks per rule 2's evidence
   re-establishment duty; (3) update the branch with
   `git push --force-with-lease` under rule 3's scoped branch rewrite
   conditions (the agent's own branch, unmerged, no other party holding it);
   (4) update the PR body where its stated state changed; (5) re-poll the
   merge state and report the observed post-repair state. The defective
   observation is the third permitted update trigger under this rule's
   freeze — alongside review feedback and submodule pointer movement —
   opening exactly the named steps, no others. Notify and stop; update
    the PR only on review feedback, on submodule pointer movement under
    §2(g)'s currency rule, or under the defective-state repair above —
    the three permitted update triggers, no others.
7. **Completion-gate check.** At work completion — before the PR-prep step —
    audit the session record: the work's own record shows no performed merge,
    no submitted approving review, and no pending approving review left
    standing (a discovered pending approving review is deleted). Any hit is a
    boundary violation: report it, and do not proceed to PR prep until the
    record is clean.
8. **PR title version token.** The version token leads the PR title: bare
    `vX.Y.Z` on release PRs (the release indicator), `vX.Y.Z-dev.N` on dev
    PRs (the dev indicator). The remainder of the title follows the
    commit-message shape `type(#issue): summary` — Read [the commit-message
    shape in git-workflow-commit](../git-workflow-commit/SKILL.md) — applied
    to PR titles.

