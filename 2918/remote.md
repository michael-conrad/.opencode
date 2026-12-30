## 1. Intent and Executive Summary

**Problem Statement** — On 2026-12-29, an agent filed `michael-conrad/inform7-godot-dev#16`, a parent-repo PR consisting only of a submodule pointer bump, in violation of the `git-workflow-pr` card's pre-create gates: §2(e) (no pointer-only parent PRs — the ground the rejection names), §2(f) (submodule-PR ordering: `inform7-godot#10` was filed and unmerged), §2(d-2) (tag-pushed gate: pointer `e843c59` carried no pushed hash-permanence tag at filing), §2(b)/(c) (no green test-suite run, no fresh-context verify PASS recorded), §3 (out-of-spec second-PR verdict — the raise was never made), §4 (body contract sections absent), and §6 (post-create observation never run). The developer rejected and closed the PR. The card's rules existed and were present in the checkout; they were bypassed because the card was never loaded before PR creation, and the deck's load-only-what-matches model carries no mechanical backstop.

**Root Cause / Motivation** — Card loading is a compliance act with no enforcement backstop: every PR-creation gate lives only in the `git-workflow-pr` card, so an agent that omits the load runs zero gates. `.opencode#2839` — the prior text-fix record on this same surface — amended the card's text and explicitly deferred mechanical enforcement, discarding both a hook-based gate and a floor-level rule at a time when no incident had materialized. This incident is that deferred enforcement gap materializing: a rejected PR, a wasted filing cycle, and the ordering state left for the developer to repair are exactly what the gates exist to prevent.

**Approach Chosen** — Floor-level always-bound obligations. The floor is the always-injected instruction surface: obligations stated there bind every session regardless of card loading, closing the omission path this incident exposed. The four creation-act gates are stated in the floor as always-bound obligations independent of card loading, each carrying its fact-decidable check: (1) the §2(f) submodule-PR-ordering block, (2) the §2(d-2) tag-pushed gate, (3) the §2(e) pointer-only prohibition, (4) the §3 second-PR raise. The `git-workflow-pr` card keeps the detailed procedure, untouched (R-5); the floor carries the binding obligation. The incident record remains this issue's evidence, never baked into the deck (R-5).

**Alternatives Considered & Why Discarded**
- *Hook-based mechanical gate (pre-commit/pre-push):* discarded — the creation act is a platform-CLI invocation (`gh pr create` / `gb create`), not a git operation; a PR created from a branch pushed before the violating condition arose fires no hook, so the gate is bypassable at the exact act it must bind. `.opencode#2839` additionally recorded the deck's no-new-hook posture and build-tooling exclusivity as grounds for rejecting hook enforcement, and the current floor's hook inventory is report-only. This alternative contradicts a delivered record and would still leak.
- *Creation-time instrument inside the card (the card mandates running the checks before creation):* discarded — load-dependent; a card never loaded runs no instrument. This is the incident's exact failure mode; re-stating the obligation in the card adds text without closing the omission path.
- *No change:* discarded — reproduces the incident. The developer's rejection directive ("analyze and file a bug report upstream with .opencode/ via github api") names the fix requirement.
- *Moving the rules' full content into the floor:* discarded — dual-sourcing the procedure invites floor/card divergence; the card stays the procedure's home, and the floor states only the binding obligation and its fact-decidable check.

**Key Design Decisions**
- The floor sentences state obligations, not procedures: each names its blocked condition fact-decidably and the card stays the mechanics authority — the card's text is untouched (R-5).
- Each floor sentence states the obligation as independent of card loading, in the floor's own existing vocabulary of always-bound obligations (its card-loading sentence is the precedent: an obligation that binds without a load).
- No hook posture change, no tooling change, no other floor rule change (R-5's scope boundary).
- The floor sentences cover the creation act only; `.opencode#2839`'s open-state clause and §3's delivered text stay card-governed and unchanged.

**User Intent / Original Prompt**
- 2026-12-30 04:28Z (developer, verbatim, comment on `inform7-godot-dev#16`): "rejected, submodule only bump PR is a violation of deck skills. this implies you are now intentionally ignoring the skill cards. analyze and file a bug report upstream with .opencode/ via github api"
- 2026-12-30 (developer, this session): "triage .opencode#2918" — the triage directive whose work-entry conversion produced this spec.
- Observed failure: `inform7-godot-dev#16` (closed unmerged; rejection comment above; violation set enumerated in the incident analysis, verified against the card text at checkout `bb0bebf` on 2026-12-30).

## 2. Not Included

- Changes to the `git-workflow-pr` card's text — the card is unchanged; the floor states the always-bound obligation (R-5).
- Changes to any other card's rule text or any other floor rule — R-5.
- Hook enforcement, new tooling, or any hook-posture change — `.opencode#2839`'s no-new-hook posture stands; the floor's hook inventory stays report-only.
- Always-bound floor obligations for the remaining violated gates — §2(b)/(c) evidence gates, §4 body contract, §6 post-create observation: the report's scope names the creation-act enforcement path (§2(e)/(f)/(d-2) and the §3 raise) as the fix surface; the evidence gates are session-evidence duties, not creation-act ordering facts.
- `.opencode#2839`'s open-state clause and §3's out-of-spec second-PR verdict text — they remain as delivered; this spec covers the creation act only.
- The incident's downstream recovery (refiling the parent pointer-bump PR now that `inform7-godot#10` has merged, 2026-12-30 04:27Z) — a separate workflow, not this deliverable.
- Baked incident narrative in the deck — the incident record lives on this issue only (R-5's evidence-retention arm).

## 3. Requirements

Each requirement is a single-arm obligation per the Approach Chosen. The behavior-space negation enumeration is the requirement set itself: R-1 through R-4 name the must-not-happen conditions (the forbidden creation states), and R-5 names the unchanged-behavior preservation set (every other card rule and floor rule stays as it is).

- **R-1 (structural):** The floor SHALL state the submodule-PR-ordering block as an always-bound obligation independent of card loading: parent-repo PR creation is blocked while any registered submodule PR is filed and unmerged on that submodule's tracker. Fact-decidable check: `gh pr list` (or the platform equivalent) on the registered submodule trackers shows a pending PR.
- **R-2 (structural):** The floor SHALL state the tag-pushed gate as an always-bound obligation independent of card loading: PR creation that carries a submodule pointer bump is blocked until each recorded pointer SHA's hash-permanence tag — a tag whose commit or peel equals the recorded SHA — is verifiably on the submodule's remote (one `git ls-remote --tags` invocation).
- **R-3 (structural):** The floor SHALL state the pointer-only prohibition as an always-bound obligation independent of card loading: a parent-repo PR whose diff is exactly gitlink changes is forbidden; release PRs keep their existing exemption.
- **R-4 (structural):** The floor SHALL state the §3 second-PR raise as an always-bound obligation independent of card loading: PR creation in a repository other than the one the authorization named, or a second PR for one authorization scope, without a recorded developer statement naming head, base, and sequencing, blocks creation pending the raise.
- **R-5 (structural):** The change SHALL NOT alter any other card's rule text or any other floor rule, SHALL NOT change any tooling contract, and SHALL NOT bake the incident narrative into the deck — the incident record SHALL remain this issue's evidence.

## 8. Cost Frame

- SC-1 through SC-4: bounded reads of `floor.md` — minutes; skipping them leaves the omission path open, and each reproduced violation costs a rejected PR, a wasted filing cycle, and developer repair time (the incident's materialized cost).
- SC-5 through SC-7: diff inspection — minutes; skipping them risks silent rule regressions — the class this incident belongs to.
- Acting on the verification costs minutes of reading; skipping it costs the incident repeating.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | The floor states the submodule-PR-ordering block as always-bound, independent of card loading, with its pending-PR condition | structural | Bounded read of `floor.md`: a sentence states that parent-repo PR creation is blocked while any registered submodule PR is filed and unmerged, and states the obligation as independent of card loading |
| SC-2 | The floor states the tag-pushed gate as always-bound, independent of card loading, with its SHA-to-tag condition | structural | Bounded read of `floor.md`: a sentence states that PR creation carrying a pointer bump is blocked until each recorded SHA's tag (commit or peel equal to the SHA) is verifiably on the submodule's remote, and states the obligation as independent of card loading |
| SC-3 | The floor states the pointer-only prohibition as always-bound, independent of card loading, with the release exemption preserved | structural | Bounded read of `floor.md`: a sentence states that a parent-repo PR whose diff is exactly gitlink changes is forbidden, names the release-PR exemption, and states the obligation as independent of card loading |
| SC-4 | The floor states the second-PR raise as always-bound, independent of card loading, with its cross-repo/second-PR condition | structural | Bounded read of `floor.md`: a sentence states that PR creation in a repository other than the one the authorization named, or a second PR for one authorization scope, without a recorded developer statement naming head, base, and sequencing, blocks creation pending the raise, and states the obligation as independent of card loading |
| SC-5 | No existing floor rule is altered — the floor diff is additions only | structural | `git diff` of the change against trunk, limited to the floor file(s): every hunk is an addition; no pre-existing floor line is modified or deleted |
| SC-6 | No card, tooling, or hook file is altered — every changed file is the floor's own | structural | `git diff` of the change against trunk: no file under `skills/`, `guidelines/`, `hooks/`, `tools/`, or `reference/` appears in the diff |
| SC-7 | The deck gains nothing beyond the four always-bound obligations, and carries no baked incident narrative | structural | Bounded read of the added floor text: the additions are exactly SC-1 through SC-4's sentences, with no incident dates, PR numbers, or repository names; the incident evidence lives on `.issues/2918/` |

> Full spec and plan artifacts: https://github.com/michael-conrad/.opencode/tree/issues-data/2918/
> Artifacts pointer (AI-facing, branch-relative): `2918/` on the `issues-data` branch.
