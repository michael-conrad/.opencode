---
name: git-workflow-branch
description: "Always load before creating any git branch or starting any work on a task in any repo — however small the task seems. Branch naming, trunk-freshness checks, submodule sync, provenance recording. Never commit directly to the trunk-identified primary branch; the feature branch exists before the first file modification."
license: MIT
provenance: AI-authored, .opencode#2490; submodule discipline rules, .opencode#2563; scope-boundary provision, .opencode#2639; tagged-SHA pointer discipline, .opencode#2683; issue-number fallback, .opencode#2759; artifact-creation report bind, .opencode#2843; hosted-remote origin mandate + freshness defect classification, .opencode#2887
---

<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, .opencode#2490; submodule discipline rules, .opencode#2563; scope-boundary provision, .opencode#2639; tagged-SHA pointer discipline, .opencode#2683; issue-number fallback, .opencode#2759; PR-filed foreclosure (branch-side complete-at-filing), .opencode#2768 -->

# git-workflow-branch

1. **Branch before files.** Create the feature branch before any modification:
   `feature/<issue>-<slug>` (or `<issue>-<slug>` for parent-repo submodule work).
   **Creation report.** The chat message announcing the branch's creation to
   the developer carries the artifact-creation report — Read
   [the artifact-creation report](../../reference/artifact-creation-report.md).
   Issues sharing an authorization scope share **one** feature branch — name it
   after the scope's primary issue; one branch per issue is the violation.
   **Scope boundary.** The authorization scope is the developer directive that
   produced the work — the single message covering it — never a per-item
   decomposition of that directive. A later message that adds work while that
   scope is unfinished extends that scope: its commits land on the scope's
   open branch, and no new branch opens.
   **PR-filed foreclosure.** A filed-but-unmerged pull request leaves its
   authorization scope unfinished — "PR filed" is not scope closure, and the
   complete-at-filing reading does not govern this rule's "unfinished"
   predicate: merging is a human gate, so the scope stays open until the
   scope's PR merges or the developer names a split. Until then, a later
   work directive that adds work to that scope is scope-extension: its
   commits land on the scope's open branch, no new branch opens, and the
   scope's open PR is amended into the stacked-PR shape — one PR carrying
   one squashed commit per issue in the scope, the body closing every
   stacked issue — rather than a parallel PR. Read [the stacked-PR
   definition in the git-workflow-pr card, rule 3](../git-workflow-pr/SKILL.md)
   when resolving the extension: stacked-worded approval or stacked work
   read on the branch side means that definition's shape — never a second
   branch or PR.
2. **Trunk freshness.** **Hosted-remote mandate.** An origin for a
   repository or submodule this deck manages that is recorded in tracked
   config (`.gitmodules` `url`, `remote.*.url`) SHALL resolve to a hosted
   remote (a forge URL); a local-filesystem cross-link (a `url` pointing at
   a sibling checkout, or any `~/…`, `/home/…` path, or `file://` remote)
   MUST NOT be created or left in tracked config absent a special
   instruction from the dev in the session — a sibling-directory origin
   satisfies every fetch-based freshness check while tying the workspace to
   one machine. Where existing tracked config already records a non-hosted
   origin, the configuration is a defect to report and remediate work, never
   a sanctioned pattern: this deck's shipped guidance does not demonstrate,
   endorse, or leave such a configuration un-flagged. **Origin-hostedness
   classification on the freshness pass.** The executed freshness pass
   classifies each recorded origin it acts on (the parent repo's
   `remote.*.url` and every registered submodule's `.gitmodules` `url`) as
   hosted or non-hosted — a `file://` remote is non-hosted: a filesystem
   cross-link by another name. A repository or submodule whose recorded
   origin does not resolve to a hosted remote is a **recorded defect
   surfaced on the freshness pass**: the pass's output names the
   repository/submodule, the offending origin value, and the remediation
   (repoint to a hosted remote), and the pass itself continues — it does not
   halt on the defect; remediation is work, and the report makes it
   actionable. A successful fetch from a non-hosted origin is never
   freshness evidence — the classification above answers the evidence
   question, never fetch success. Hosted-origins trees produce no
   origin-defect report, and
   the classification adds reporting only: every existing duty of this step
   continues to run and produce its outcomes where all origins are hosted.
   Before any work in the repo: (a) pull the parent
   repo's trunk to its remote tip; (b) sync each submodule's pointer to that
   submodule's remote trunk tip — the tracked-branch tip per `.gitmodules`,
   fetched from the remote, **not** the recorded pointer (syncing to the
   recorded pointer reproduces possibly-stale state, which is the bitrot trap
   itself) — using the **executed per-submodule remote-tip comparison** as
   the sync's evidence instrument. Per registered submodule: (a') fetch the
   submodule's origin (`git -C <submodule> fetch origin`); (b') resolve the
   tracked branch, in order of availability — the `submodule.<name>.branch`
   field of the parent repo's `.gitmodules` (read from the parent repo; a
   branch key read inside the submodule via `git config --get branch` is a
   recorded failure mode and is not the instrument); when no branch field
   exists, the submodule's current checked-out branch (valid only while HEAD
   is symbolic); when the checkout is detached, the submodule remote's
   default branch (`refs/remotes/origin/HEAD`); (c') compare the checkout's
   HEAD SHA against the fetched remote-tracking tip of the resolved branch
   (guard ref existence before comparing); (d') record one of three
   outcomes per submodule: `at-tip`, `behind`, `no-remote-tip`. The
   outcomes drive the sync: a `behind` checkout is synced
   to the resolved remote tip (the step 2(b) mandate); `at-tip` needs no
   action; `no-remote-tip` is synced to the tracked-branch tip only when a
   branch resolves, else recorded as the instrument's own outcome. A
   pointer-state caveat binds the whole step: `git submodule status`
   output is pointer-state only — checkout vs the parent's recorded
   gitlink — and is never evidence that a submodule equals its
   tracked-branch remote tip; this step's freshness evidence is the
   executed comparison above, never the status listing. (c) when the parent has nothing to contribute beyond pointer
   bumps, create no branch and make no commit — the drift rides with the next
   real parent change. **Release carve-out (.opencode#2750):** this deferral
   does NOT apply while the session is preparing a release — release
   preparation is itself the real parent change that carries the drift; the
   `release-promoter` card's composition phase performs the same executed
   comparison in the release entry path, and on the release path the
   comparison is governed by that phase's mandate, not this rule's general
   posture: every registered submodule is promoted to its remote trunk tip —
   always, all registered repos at trunk tips in a release PR, no partial
   composition — and a registered submodule whose remote trunk tip cannot be
   resolved or fetched blocks composition for developer direction (an
   unresolvable tip is never recorded-and-continue in a release). The
   release path's resolution chain diverges deliberately from this rule's
   general chain above: it resolves the trunk branch through the parent's
   `submodule.<name>.branch` field, else the submodule remote's default
   branch (`refs/remotes/origin/HEAD`), and never resolves the tip from the
   submodule checkout's current checked-out branch — a feature-branch
   checkout is never promoted into a release. Verify the trunk tip before branching — sync and rebase
   if the trunk moved; state the verified tip in this step's own output —
   verified live at execution time, never written to a record file for a
   later step to read back — and carry it into the PR body's Provenance
   section at PR preparation.
   When scanning
    branches, `issues-data` is a reserved orphan-branch issue-store ref, checked
   out in a linked worktree (the `+` marker in `git branch -a`) — never a
   feature-branch naming or cleanup candidate (#2548 C8). **Registration
   scope:** this sync applies to *registered* submodules — entries git's own
   submodule mechanism tracks. A checkout the workspace root does not track
   (a gitignored or otherwise unregistered sub-repository) is not a
   submodule: it has no pointer to sync. A tip this step stages for pointer
   capture follows the tagged-SHA pointer discipline (rule 3).
   **Bounded verification.** Trunk-freshness verification is bounded and
   read-only: verify the working repo's trunk tip against its remote (fetch
   and compare) and proceed to the branch decision on that evidence. The
   per-submodule remote-tip comparison runs as part of the same pass, and
   its per-submodule outcomes are stated in this executed pass's output
   (rule 5). A
   recorded-not-remediated outcome of that executed comparison — an
   unresolvable branch, an unreachable submodule remote, or an execution
   failure such as a fetch failure — is recorded, not remediated, on this
   pass, and does not block the branch decision; this is the permit's
   whole scope, and it names exactly the states where recording is the
   only available act: it never covers a `behind` checkout, which the
   step 2(b) sync mandate syncs to its remote trunk tip (a session that
   records a `behind` result without performing that sync has not
   completed this step), and it never covers the reachable-tip
   composition-failure state below.
   **Reachable-tip composition failure (`.opencode#2847`).** When a
   submodule checkout synced to its remote trunk tip makes the consuming
   repo's suite fail, the session converts that state, in the same
   workflow and before the branch decision proceeds, into a mandatory
   tracked follow-up work order — an issue filed in the consuming
   repository's issue store, linked back to the parent work, naming the
   failing checks and the remediation required. The conversion is never
   self-authorized remediation: authorization for the consuming repo's
   implementation work follows the ordinary pipeline stages; this step's
   deliverable is the tracked work order, not the remediation. The
   conversion never triggers on the reachable-tip predicate's absence: a
   tip the session cannot resolve or fetch (`no-remote-tip` / execution
   failure) keeps the comparison-outcome permit posture above. **Recurrence
   bound:** a later session encountering the same reachable-tip
   composition-failure state while that follow-up work order still exists
   open MUST NOT record-and-continue again — it halts the branch decision
   for developer direction; the second re-recording of the same drift is a
   loud defect, never a sanctioned green delivery. (When the work order was
   closed as delivered between encounters — the remediation landed — the
   open-order trigger does not fire; the session proceeds on the ordinary
   re-composition.)
   If
   the working repo's own trunk tip cannot be verified because its remote is
   unreachable, record the failure and halt the branch decision for
   developer direction rather than branch on unverified freshness.
3. **Submodules — real-work sequence.** When the parent repo has real content
   beyond pointer bumps, work proceeds in this fixed order: sync (per rule 2)
   first, then feature-branch creation, then an immediate pointer-capture
   commit — **pointer-only commits are sanctioned at branch level as capture
   commits** — and only then commence work. At the review surface the
   pointer-only prohibition applies (see `git-workflow-commit` #5 and
   `git-workflow-pr`): the pointer rides with real changes in the squashed
   per-issue commit, never as a standalone parent PR. All submodule
   operations in this step — sync's per-submodule fetch/compare and any
   pointer capture — are per-path and non-recursive (rule 3's
   No-`--recursive` prohibition carries the floor-owned wording).
   **No-`--recursive` prohibition (floor-owned wording, .opencode#2728).**
   Every submodule operation this card plans — sync, pointer capture, deinit
   remediation — is per-path and non-recursive by construction: any
   `--recursive` form of a git submodule command (including `git clone
   --recursive`, `git submodule update --init --recursive`, and
   `git submodule --recursive`) is forbidden at the severity class the
   floor's Build-tooling exclusivity bullet states — no utterance authorizes
   the recursion.
   **Tagged-SHA pointer discipline (restored, .opencode#2683; issue-number
   fallback, .opencode#2759).** Before a parent commit records a submodule
   pointer, the recorded SHA carries a pushed annotated hash-permanence tag
   `<parent-repo>/<issue-number>-<submodule-dir>` in the submodule
   repository — the issue-number component falls back to the recording
   work's **branch slug** (the branch name's final path component:
   `feature/<slug>` → `<slug>`, `release/v{semver}` → `v{semver}`) when the
   recording work has no issue number, so the tag names as
   `<parent-repo>/<branch-slug>-<submodule-dir>`: no issue number is needed
   to name a tag, and the agent never halts to ask the developer for a
   tag-naming decision or mints an issue to name one. This rule owns the
   tag's name (issue-number component, branch-slug fallback, no-issue
   trigger); every other deck site that names the hash-permanence tag defers
   here by reference and restates no form of its own: create the tag if the
   commit is untagged
   (idempotent — a present tag is verified, never re-created; a name that
   exists pointing elsewhere is reported, never silently re-created),
   push it to the submodule's remote, and verify it on the remote
   (`git ls-remote --tags`). The tag targets the commit the gitlink records —
   not the submodule working tree's HEAD when the two differ. Every recorded
   pointer stays name-reachable through branch cleanups and release flows;
   `git-workflow-pr` §2 blocks a PR whose bumps carry unverified pointers,
   and `git-workflow-cleanup` runs the idempotent tag-if-untagged backstop
   before branch deletion. Push failure on a pull-only origin (#2667) is
   reported per that rule — no silent omission.
   **Registration scope:**
   the pointer-capture commit applies to *registered* submodules only; a
   checkout the workspace root does not track is not a submodule — it has no
   pointer to capture, and the agent does not move its HEAD to a remote trunk
   tip.
   **Pull-only delivery (#2667).** A registered submodule whose origin is
   pull-only — an `http`/`https` origin, so that a push to it cannot succeed —
   receives no branch creation in it, no commit in it, and no push to it: the
   agent does not attempt a push it knows cannot succeed. The handling is the
   agent's judgment — deliver the change from a repository it can push to
   (such as a fork or clone of that repository), or report to the developer
   that the change cannot be delivered from this workspace. Nothing here
   forbids delivering the change from a repository the agent can push to.
4. **Submodule deinit remediation.** False-modified submodule status (a
   phantom ` M <submodule>` in the parent) caused by divergent nested
   submodule state is remediated with, run from the parent repo root:

   ```
   git submodule foreach git submodule deinit --all --force
   ```

   The deinit mandate is a special carve-out whose purpose is removing
   unwanted recursive-checkout residue that causes agent-behavior issues and
   bitrot. Caveat: `--force` destroys uncommitted content in nested submodule
   worktrees — safe under the no-recursion rule (`ci-boundary`), because
   agents never legitimately hold uncommitted content in nested submodule
   worktrees. The card prescribes no restore path: restoring nested submodule
   worktrees is not an agent operation.
5. **Provenance.** State the branch, the base tip, and the issue in the PR
   body's Provenance section at PR preparation, alongside the verified tip
   the trunk-freshness step stated in its output, so the chain is
   verifiable from the cycle's own persistent surface — no record file
   holds it. **When the work has no issue, state branch and base tip
   only** — never create an issue, or initialize an issue store, to
   satisfy provenance; provenance is input to PR prep, not a checklist
   that summons new machinery.
6. **Trunk protection.** The trunk commit/push check is enforced mechanically;
   the agent treats any block as the hard boundary it is. The
   check is the prohibition's backstop, not its source: the branch-first
   prohibition — never commit directly to the trunk-identified primary
   branch — holds unconditionally in every repository; the absence of the
   hook (or of any mechanical check) is not a trunk-commit exemption, and
   the discipline does not depend on the block firing.

