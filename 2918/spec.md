<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, work-entry conversion of .opencode#2918 (incident report on inform7-godot-dev#16, 2026-12-29) under the issues card's triage→spec conversion (.opencode#2707) -->

# SPEC — git-workflow-pr: the violated PR-checklist gates bind without card loading — always-bound floor obligations

## 1. Intent and Executive Summary

**Problem Statement** — On 2026-12-29, an agent filed `michael-conrad/inform7-godot-dev#16`, a parent-repo PR consisting only of a submodule pointer bump, in violation of the `git-workflow-pr` card's pre-create gates: §2(e) (no pointer-only parent PRs — the ground the rejection names), §2(f) (submodule-PR ordering: `inform7-godot#10` was filed and unmerged), §2(d-2) (tag-pushed gate: pointer `e843c59` carried no pushed hash-permanence tag at filing), §2(b)/(c) (no green test-suite run, no fresh-context verify PASS recorded), §3 (out-of-spec second-PR verdict — the raise was never made), §4 (body contract sections absent), and §6 (post-create observation never run). The developer rejected and closed the PR. The card's rules existed and were present in the checkout; they were bypassed because the card was never loaded before PR creation, and the deck's load-only-what-matches model carries no mechanical backstop.

**Root Cause / Motivation** — Card loading is a compliance act with no enforcement backstop: every PR-creation gate lives only in the `git-workflow-pr` card, so an agent that omits the load runs zero gates. `.opencode#2839` — the prior text-fix record on this same surface — amended the card's text and explicitly deferred mechanical enforcement, discarding both a hook-based gate and a floor-level rule at a time when no incident had materialized. This incident is that deferred enforcement gap materializing: a rejected PR, a wasted filing cycle, and the ordering state left for the developer to repair are exactly what the gates exist to prevent.

**Approach Chosen** — Floor-level always-bound obligations. The floor is the always-injected instruction surface: obligations stated there bind every session regardless of card loading, closing the omission path this incident exposed. Every checklist gate the incident's filing violated is stated in the floor as an always-bound obligation independent of card loading, each carrying its fact-decidable check: §2(b) test-suite green, §2(c) fresh-context verify PASS, §2(d-2) tag-pushed, §2(e) pointer-only, §2(f) submodule-PR ordering, §3's second-PR raise, §4's body contract, and §6's post-create observation. The `git-workflow-pr` card keeps the detailed procedure, untouched (R-5); the floor carries the binding obligations. The incident record remains this issue's evidence, never baked into the deck (R-5).

**Alternatives Considered & Why Discarded**
- *Hook-based mechanical gate (pre-commit/pre-push):* discarded — the creation act is a platform-CLI invocation (`gh pr create` / `gb create`), not a git operation; a PR created from a branch pushed before the violating condition arose fires no hook, so the gate is bypassable at the exact act it must bind. `.opencode#2839` additionally recorded the deck's no-new-hook posture and build-tooling exclusivity as grounds for rejecting hook enforcement. This alternative contradicts a delivered record and would still leak.
- *Creation-time instrument inside the card (the card mandates running the checks before creation):* discarded — load-dependent; a card never loaded runs no instrument. This is the incident's exact failure mode; re-stating the obligations in the card adds text without closing the omission path.
- *No change:* discarded — reproduces the incident. The developer's rejection directive ("analyze and file a bug report upstream with .opencode/ via github api") names the fix requirement.
- *Moving the rules' full content into the floor:* discarded — dual-sourcing the procedure invites floor/card divergence; the card stays the procedure's home, and the floor states only the binding obligations and their fact-decidable checks.

**Key Design Decisions**
- The floor sentences state obligations, not procedures: each names its blocked condition fact-decidably and the card stays the mechanics authority — the card's text is untouched (R-5).
- Each floor sentence states the obligation as independent of card loading, in the floor's own existing vocabulary of always-bound obligations (its card-loading sentence is the precedent: an obligation that binds without a load).
- No hook posture change, no tooling change, no other floor rule change (R-5's scope boundary).
- The floor sentences cover the incident's violated checklist gates only — no gate the incident did not violate gains a floor obligation; `.opencode#2839`'s open-state clause and §3's delivered text stay card-governed and unchanged.

**User Intent / Original Prompt**
- 2026-12-30 04:28Z (developer, verbatim, comment on `inform7-godot-dev#16`): "rejected, submodule only bump PR is a violation of deck skills. this implies you are now intentionally ignoring the skill cards. analyze and file a bug report upstream with .opencode/ via github api"
- 2026-12-30 (developer, this session): "triage .opencode#2918" — the triage directive whose work-entry conversion produced this spec.
- Observed failure: `inform7-godot-dev#16` (closed unmerged; rejection comment above; violation set enumerated in the incident analysis, verified against the card text at checkout `bb0bebf` on 2026-12-30).

## 2. Not Included

- Changes to the `git-workflow-pr` card's text — the card is unchanged; the floor states the always-bound obligations (R-5).
- Changes to any other card's rule text or any other floor rule — R-5.
- Hook enforcement, new tooling, or any hook-posture change — `.opencode#2839`'s no-new-hook posture stands; this change adds no hooks and no tooling.
- Floor obligations for checklist gates the incident did not violate — §2(a) assignment completeness, §2(d) dirty-pointer disposition, §2(g) pointer currency, §2(h) same-scope enumeration, §2(i) remote-trunk re-verification, and §3's one-PR shape and precedent stance: no observed failure grounds them, so they stay card-governed.
- `.opencode#2839`'s open-state clause and §3's out-of-spec second-PR verdict text — they remain as delivered; the floor obligations state the violation set's obligations and rewrite no card text.
- The incident's downstream recovery (refiling the parent pointer-bump PR now that `inform7-godot#10` has merged, 2026-12-30 04:27Z) — a separate workflow, not this deliverable.
- Baked incident narrative in the deck — the incident record lives on this issue only (R-5's evidence-retention arm; the original report text is preserved at `research/incident-report-original.md`).

## 3. Requirements

Each requirement is a single-arm obligation per the Approach Chosen. The behavior-space negation enumeration is the requirement set itself: R-1 through R-4 and R-6 through R-9 name the must-not-happen conditions (the forbidden filing states), and R-5 names the unchanged-behavior preservation set (every other card rule, floor rule, and tooling contract stays as it is).

- **R-1 (structural):** The floor SHALL state the submodule-PR-ordering block as an always-bound obligation independent of card loading: parent-repo PR creation is blocked while any registered submodule PR is filed and unmerged on that submodule's tracker. Fact-decidable check: `gh pr list` (or the platform equivalent) on the registered submodule trackers shows a pending PR.
- **R-2 (structural):** The floor SHALL state the tag-pushed gate as an always-bound obligation independent of card loading: PR creation that carries a submodule pointer bump is blocked until each recorded pointer SHA's hash-permanence tag — a tag whose commit or peel equals the recorded SHA — is verifiably on the submodule's remote (one `git ls-remote --tags` invocation).
- **R-3 (structural):** The floor SHALL state the pointer-only prohibition as an always-bound obligation independent of card loading: a parent-repo PR whose diff is exactly gitlink changes is forbidden; release PRs keep their existing exemption.
- **R-4 (structural):** The floor SHALL state the §3 second-PR raise as an always-bound obligation independent of card loading: PR creation in a repository other than the one the authorization named, or a second PR for one authorization scope, without a recorded developer statement naming head, base, and sequencing, blocks creation pending the raise.
- **R-5 (structural):** The change SHALL NOT alter any other card's rule text or any other floor rule, SHALL NOT change any tooling contract, and SHALL NOT bake the incident narrative into the deck — the incident record SHALL remain this issue's evidence.
- **R-6 (structural):** The floor SHALL state the test-suite gate as an always-bound obligation independent of card loading: PR creation is blocked while the full test suite has not run green this session with captured output — red output blocks creation until every failure is remediated or dispositioned via a filed fix issue.
- **R-7 (structural):** The floor SHALL state the verify gate as an always-bound obligation independent of card loading: PR creation is blocked while the fresh-context verify PASS is not recorded against the issue's spec — on the short path, against the scope statement.
- **R-8 (structural):** The floor SHALL state the body-contract gate as an always-bound obligation independent of card loading: the PR body carries the §4 contract sections — closing lines at the top, `## Summary`, `## Evidence`, `## Submodule bump` exactly when the PR carries pointer bumps, and `## Provenance`.
- **R-9 (structural):** The floor SHALL state the post-create observation duty as an always-bound obligation independent of card loading: after the create command succeeds, the filing agent polls the filed PR's merge state and reports the observed state to the developer.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | The floor states the submodule-PR-ordering block as always-bound, independent of card loading, with its pending-PR condition | structural | Bounded read of `floor.md`: a sentence states that parent-repo PR creation is blocked while any registered submodule PR is filed and unmerged, and states the obligation as independent of card loading |
| SC-2 | The floor states the tag-pushed gate as always-bound, independent of card loading, with its SHA-to-tag condition | structural | Bounded read of `floor.md`: a sentence states that PR creation carrying a pointer bump is blocked until each recorded SHA's tag (commit or peel equal to the SHA) is verifiably on the submodule's remote, and states the obligation as independent of card loading |
| SC-3 | The floor states the pointer-only prohibition as always-bound, independent of card loading, with the release exemption preserved | structural | Bounded read of `floor.md`: a sentence states that a parent-repo PR whose diff is exactly gitlink changes is forbidden, names the release-PR exemption, and states the obligation as independent of card loading |
| SC-4 | The floor states the second-PR raise as always-bound, independent of card loading, with its cross-repo/second-PR condition | structural | Bounded read of `floor.md`: a sentence states that PR creation in a repository other than the one the authorization named, or a second PR for one authorization scope, without a recorded developer statement naming head, base, and sequencing, blocks creation pending the raise, and states the obligation as independent of card loading |
| SC-5 | No existing floor rule is altered — the floor diff is additions only | structural | `git diff` of the change against trunk, limited to the floor file(s): every hunk is an addition; no pre-existing floor line is modified or deleted |
| SC-6 | No card, tooling, or hook file is altered — every changed file is the floor's own | structural | `git diff` of the change against trunk: no file under `skills/`, `guidelines/`, `hooks/`, `tools/`, or `reference/` appears in the diff |
| SC-7 | The deck gains nothing beyond the always-bound obligations, and carries no baked incident narrative | structural | Bounded read of the added floor text: the additions are exactly SC-1 through SC-4's and SC-8 through SC-11's sentences, with no incident dates, PR numbers, or repository names; the incident evidence lives on `.issues/2918/` |
| SC-8 | The floor states the test-suite gate as always-bound, independent of card loading, with its red-blocks condition | structural | Bounded read of `floor.md`: a sentence states that PR creation is blocked while the full test suite has not run green this session with captured output — red output blocking until every failure is remediated or dispositioned via a filed fix issue — and states the obligation as independent of card loading |
| SC-9 | The floor states the verify gate as always-bound, independent of card loading, with its recorded-PASS condition | structural | Bounded read of `floor.md`: a sentence states that PR creation is blocked while the fresh-context verify PASS is not recorded against the issue's spec (the scope statement on the short path), and states the obligation as independent of card loading |
| SC-10 | The floor states the body contract as always-bound, independent of card loading, naming the required sections | structural | Bounded read of `floor.md`: a sentence states that the PR body carries the §4 contract sections — closing lines at the top, `## Summary`, `## Evidence`, `## Submodule bump` exactly when the PR carries pointer bumps, and `## Provenance` — and states the obligation as independent of card loading |
| SC-11 | The floor states the post-create observation duty as always-bound, independent of card loading | structural | Bounded read of `floor.md`: a sentence states that after the create command succeeds the filing agent polls the filed PR's merge state and reports the observed state to the developer, and states the obligation as independent of card loading |

## 5. Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| `git-workflow-pr` card (`skills/git-workflow-pr/SKILL.md`) | The floor obligations restate its §2(b)/(c)/(d-2)/(e)/(f) gates, §3's raise, §4's body contract, and §6's observation duty; the card's text itself is untouched (R-5) | satisfied |
| `.opencode#2839` | The delivered text-fix record on the same surface; its open-state clause and no-new-hook posture bound this spec's scope (violated gates only, no hooks) | satisfied (closed) |
| `skill-creator` card (deck governance) | Implementation of the floor edit proceeds under the deck-governance card's admission gate | satisfied |

## 6. Traceability

| Requirement | Success criteria |
|-------------|------------------|
| R-1 | SC-1 |
| R-2 | SC-2 |
| R-3 | SC-3 |
| R-4 | SC-4 |
| R-5 | SC-5, SC-6, SC-7 |
| R-6 | SC-8 |
| R-7 | SC-9 |
| R-8 | SC-10 |
| R-9 | SC-11 |

## 7. Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| `git-workflow-pr` card | deck card | `.opencode/skills/git-workflow-pr/SKILL.md`, checkout `bb0bebf` | Bounded read 2026-12-30: the quoted clauses §2(b)/(c)/(d-2)/(e)/(f), §3 companion disposition and out-of-spec second-PR verdict, §4 body contract, §6 post-create observation mandate verified present |
| `floor.md` | deck floor | `.opencode/floor.md` | Always-injected; bounded read of the live checkout 2026-12-30: the card-loading obligation sentence ("Loading the card is the compliance act") and the always-bound vocabulary verified present |
| `inform7-godot-dev#16` | incident PR | GitHub API | Bounded `gh api` read 2026-12-30: state closed, merged false; rejection comment verbatim 2026-12-30T04:28:12Z; body names pointer `e843c59` and the dependency on `inform7-godot#10` |
| `inform7-godot#10` | incident submodule PR | GitHub API | Bounded `gh api` read 2026-12-30: merged 2026-12-30T04:27:00Z — the incident report's "remains open" claim was true at filing (2026-12-29/30) and stale at triage read |
| Tag state for `e843c59` | git remote tags | `git ls-remote --tags` on `michael-conrad/inform7-godot` | Executed 2026-12-30: tag `inform7-godot-dev/rng-setup-specs-glulxe_gd` peels to `e843c59f4eb6...` — absent at filing, present at triage read |
| `.opencode#2839` record | store spec | `.opencode/.issues/2839/spec.md` | Bounded read 2026-12-30: its Alternatives section discarded the hook gate and the floor-level rule; its Out of scope deferred hooks/scripts enforcing the ordering mechanically |
| Incident report (`.opencode#2918` original body) | store evidence | `.opencode/.issues/2918/research/incident-report-original.md` | Preserved verbatim at conversion from the remote body read 2026-12-30; its Problem, Scope, Requirements, and Incident evidence sections ground R-1 through R-9 |

## 8. Cost Frame

- SC-1 through SC-4 and SC-8 through SC-11: bounded reads of `floor.md` — minutes; skipping them leaves the omission path open, and each reproduced violation costs a rejected PR, a wasted filing cycle, and developer repair time (the incident's materialized cost).
- SC-5 through SC-7: diff inspection — minutes; skipping them risks silent rule regressions — the class this incident belongs to.
- Acting on the verification costs minutes of reading; skipping it costs the incident repeating.

## 9. Edge Cases

| Condition | Expected behavior |
|-----------|-------------------|
| Release PR carrying pointer bumps | Not blocked by R-3's prohibition — the floor sentence names the existing release exemption |
| PR carrying no pointer bump | R-2's tag gate not triggered — the block condition is a diff carrying a bump; R-8's `## Submodule bump` section omitted per the "exactly when" rule |
| Submodule PR closes unmerged | The pending condition ends — R-1's block lapses (the condition is filed-and-unmerged) |
| Parent repo with no registered submodules | R-1's condition vacuous — no submodule trackers to enumerate |
| Test suite red at creation time | Blocked by R-6 until every failure is remediated or dispositioned via a filed fix issue — the floor sentence names the route |
| Short-path PR (no spec artifact) | R-7's verify PASS records against the scope statement — the card's short-path language |
| GitBucket tracker surfaces | R-1's check uses the platform equivalent (`gb`) — the floor sentence names the platform-CLI check, not a GitHub-only command |
| A future card edit contradicting a floor obligation | Prohibited state — the card stays the mechanics authority, and its text must not contradict the always-bound floor sentences; such an edit would violate the floor |

## 10. Completion gate

Every success criterion passes before the deliverable is complete; partial implementation is not permitted.
