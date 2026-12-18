# Spec — Submodule freshness deferral (recorded-not-composed) must not be sanction-recurring

## 1. Intent and Executive Summary

**Problem Statement.** The `git-workflow-branch` card's rule 2 syncs every registered submodule checkout to its submodule's remote trunk tip, and its *Bounded verification* clause keys a `recorded-not-remediated` outcome to the executed remote-tip comparison — "a `behind` or `no-remote-tip` result, or an execution failure such as an unreachable submodule remote" — while stating it "is recorded, not remediated, on this pass, and does not block the branch decision." The clause defines no behavior for the state the freshness mandate itself produces when the synced tip is reached and the consuming repo's suite is then run against it and fails: the remediation (updating the consuming repo's tests/data) sits nowhere in the card, no tracked work order is summoned, and no recurrence bound exists. In practice sessions extend the clause's record-and-continue permit to that composition-failure state — Observed twice on the same repo family within one day (2026-12-16): parent PR #277 (commit `02acc11a`) and parent PR #280 (commit `fd846e99`) in `Brothertown-Language/snea-phonetics`. Session #277 recorded the deferral first time — its recorded grounds name the `snea-lib` drift alone — and performed the first push of the hash-permanence tags; Session #280 re-ran the executed comparison, re-recorded the same deferral for both submodules (`algonquian-library` corpus, `snea-lib`), re-pushed the same tags, and filed green PRs over stale pins — accumulating exactly the bitrot the freshness mandate exists to prevent. The human developer was the only mechanism that escaped the deferral loop.

**Root Cause / Motivation.** The clause's permit ("recorded, not remediated… does not block the branch decision") is unconditional: its stated scope is the executed comparison's outcomes, but nothing scopes what a session does when composing the synced tip fails the consuming repo's suite — the most consequential freshness state — so the permit extends to it in practice. The remediation sits behind an implementation authorization boundary nothing triggers; the deck's own stated end ("keep tests not-bitrot") never wins because the composition-failure path has no conversion-to-work-order and no recurrence limit.

**Approach Chosen.** Amend the `git-workflow-branch` card's rule 2: (a) the clause's record-and-continue permit is bounded to its named comparison-outcome scope (an unresolvable branch, an unreachable remote, an execution failure — the states where recording is the only available act); (b) a new mandate covers the reachable-tip composition-failure state — when the synced-trunk-tip composition fails the consuming repo's suite, the session MUST convert that state, in the same workflow and before the branch decision proceeds, into a mandatory tracked follow-up work order (an issue filed in the consuming repository's issue store, linked back to the parent work) naming the failing checks and the remediation required; (c) a later session re-encountering the same composition-failure state while its follow-up work order still exists open MUST NOT record-and-continue again: the second re-recording of the same drift is a loud defect — the branch decision halts for developer direction.

**Alternatives Considered & Why Discarded.**
- *Make remediation mandatory on the sync's own pass for every red composition* — discarded: red composition can require real implementation work in the consuming repo, which needs its own authorization; forcing it under the sync step conflates stages and exceeds what the observed failure names.
- *Release-path-only fix (always compose, #2750)* — already exists and did not help: the observed deferrals happened on the ordinary work path, not a release path.
- *Delete the deferral clause entirely* — discarded: the comparison-outcome permit for unresolvable branches, unreachable remotes, and execution failures is correct (recording is the only available act there); the defect is the permit's unscoped application to the composition-failure state, not the recording duty for comparison outcomes.

**Key Design Decisions.** The conversion mandate's predicate is the composition-failure state itself (synced tip, suite red in the consuming repo) — the state the current text leaves unspecifed — not the executed comparison's outcome vocabulary; the comparison-outcome permit keeps its named scope, so the two triggers are disjoint by construction. The recurrence trigger keys on the follow-up work order's open existence — a fact the store holds, so the second encounter is fact-decidable, not judgment. The halt branch (second encounter) is loud by construction: it stops the branch decision for developer direction instead of producing another sanctioned green delivery. The work order is filed in the *consuming* repository per the spec card rule 2's single-repo scope; this spec targets only the deck card text.

**User Intent / Original Prompt.** Bug report `.opencode#2847` (filed by the developer, 2026-12-18), stating: "A synced submodule tip that fails the consuming repo's suite obliges the remediation that makes composition green — updating the consuming repo's tests/data as part of the sync's own work — or, at minimum, the first `recorded-not-composed` outcome is converted into a mandatory, tracked follow-up work order that the deck's flow itself surfaces. A second session re-recording the same drift should be a loud defect, never a sanctioned green delivery." Session token: `triage .opencode#2847` (2026-12-18). Observed failures as dated in the report (PRs #277 and #280, 2026-12-16).

## 2. Not Included

- The release path's composition mandate (`release-promoter` / #2750) — untouched; it already always composes.
- The `no-remote-tip` / unreachable-remote outcome handling — the existing record-and-halt-on-unverifiable-trunk posture is preserved unchanged.
- Any change to the consuming repositories' tests or data — this spec changes deck text only; the remediation itself is the work order's business.
- The freshness instrument itself (#2715, closed) — amended consumers land in the amended clause; the instrument's mechanics are unchanged.

## 3. Requirements

- **R-1.** The `git-workflow-branch` card's rule 2 SHALL state a conversion mandate for the reachable-tip composition-failure state: when a submodule checkout synced to its remote trunk tip makes the consuming repo's suite fail, the session converts that state into a mandatory tracked follow-up work order in the consuming repository's issue store before the branch decision proceeds. The work order names the failing checks and the remediation required, and is linked to the parent work.
- **R-2.** The card SHALL state the recurrence bound: a later session encountering the same reachable-tip composition-failure state while the follow-up work order still exists open MUST NOT record-and-continue again; it halts the branch decision for developer direction — the second re-recording of the same drift is a loud defect, never a sanctioned green delivery.
- **R-3.** The card's existing recording duty for the comparison-outcome states — an unresolvable branch, an unreachable remote, an execution failure — SHALL remain unchanged.
- **R-4.** The card's current permit wording ("is recorded, not remediated, on this pass, and does not block the branch decision") MUST be bounded to the comparison-outcome scope R-3 names: the permit MUST NOT, as it currently stands as an unconditional sentence, be extendable to the reachable-tip composition-failure state R-1 governs.
- **R-5.** Existing behaviors MUST remain unchanged: the release path's always-compose mandate, the freshness comparison's three-outcome vocabulary (`at-tip`/`behind`/`no-remote-tip`), the behind-checkout sync mandate, and the tagged-SHA pointer discipline all hold unaffected.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|---|---|---|---|
| SC-1 | The amended rule-2 clause states the R-1 conversion mandate: a reachable-tip composition failure (synced tip, consuming repo's suite red) converts into a follow-up work order in the consuming repo's store, filed before the branch decision. | structural | Read the card text at implementation (`git-workflow-branch/SKILL.md`) and inspect the bounded-verification section: the mandate's presence, its predicate, and its placement on the work path are fact-checkable text assertions. |
| SC-2 | The amended clause states the R-2 recurrence bound: an open follow-up work order on the same reachable-tip composition-failure state turns the next encounter into a branch-decision halt for developer direction. | structural | Same read: the recurrence sentence's presence and its open-work-order trigger are fact-checkable text assertions. |
| SC-3 | No unconditional permit bridging the two states remains: the comparison-outcome permit wording ("recorded, not remediated… does not block the branch decision") is explicitly bounded to the comparison-outcome scope (an unresolvable branch, an unreachable remote, an execution failure) and no longer admits the reachable-tip composition-failure state. | structural (absence) | Read the amended clause and observe the bounded wording: the unqualified unconditional sentence the current card carries no longer appears. |
| SC-4 | A session following the amended rule exhibits the mandated behavior end to end: first reachable-tip red composition → work order filed; second encounter with the order open → branch decision halted, no second green delivery; an unreachable remote → permit posture holds, no work order misfiled. | behavioral | Tests-v2 behavioral scenario script exercising the amended rule in a composed GitBucket harness container: a scripted two-session run against a parent repo with a stub consuming suite that fails on the synced tip; the scenario's outcome checks assert the work order's filing after session one, the halt after session two, and the permit posture on the unreachable-remote path. |

## 5. Dependencies

| Reference | Relationship | Status |
|---|---|---|
| `.opencode/skills/git-workflow-branch/SKILL.md` rule 2 (executed comparison + Bounded verification clause) | The amendment surface; the current text is read at lines 96–110 of the checkout at trunk tip `6cd2d1008` | satisfied |
| `.opencode#2715` (closed; freshness instrument spec) | Supplies the comparison's three-outcome vocabulary R-5 preserves | satisfied |
| `.opencode#2750` (closed; release-path always-compose) | Establishes the release carve-out R-5 preserves | satisfied |
| Tests-v2 behavioral harness (behavioral-testing card, §12 GitBucket container) | The instrument for SC-4 | satisfied |

## 6. Traceability

| Requirement | SCs |
|---|---|
| R-1 | SC-1, SC-4 |
| R-2 | SC-2, SC-4 |
| R-3 | SC-3, SC-4 |
| R-4 | SC-3, SC-4 |
| R-5 | SC-4 |

## 7. Documentation Sources

| Source | Type | Location | Verification |
|---|---|---|---|
| Bug report `.opencode#2847` | issue record (remote tracker body, reconciled into the local mirror) | https://github.com/michael-conrad/.opencode/issues/2847 · local mirror `.opencode/.issues/2847/issue.yaml` | Bounded read of the remote body, 2026-12-18; the mirror's originally empty body field was repaired in the same workflow (2026-12-18) |
| `git-workflow-branch/SKILL.md` rule 2 | deck skill card | `.opencode/skills/git-workflow-branch/SKILL.md` (~lines 40–135) | Bounded read at trunk tip `6cd2d1008`, 2026-12-18 |
| #2715 spec | store artifact | `.opencode/.issues/2715/` | Search-before-filing match analysis (requirement class differs: instrument vs. deferral sanction), 2026-12-18 |
| #2750 spec | store artifact | `.opencode/.issues/2750/` | Search-before-filing match analysis (release path only), 2026-12-18 |

## 8. Cost Frame

- **SC-1/SC-2/SC-3:** acting — one bounded read of the card text; skipping — an unbounded-deferral card defect survives review undetected, re-producing the observed green-PR bitrot.
- **SC-4:** acting — one harness scenario run; skipping — the rule's runtime behavior (conversion + halt on recurrence) ships unverified, and the deferral loop could survive an incomplete text amendment.

## 9. Edge Cases

| Condition | Expected behavior |
|---|---|
| Synced tip whose submodule remote is unreachable (`no-remote-tip` / fetch failure) | R-1's conversion does not trigger — the comparison-outcome permit posture (R-3) holds; the reachable-tip predicate requires a fetched and composed tip |
| The failing composition requires real implementation work in the consuming repo, beyond tests/data updates | The work order names the remediation classes; authorization for that work follows the ordinary pipeline stages — the conversion never self-authorizes implementation |
| The composition-failure state is re-encountered after the follow-up work order was closed as delivered (remediation landed) between encounters | The open-order trigger (R-2) does not fire; the session records `at-tip`-equivalent normal flow if composition is now green |
| Parent repo holds no issue store (pull-only or non-host) | The work order's tracked surface is the tracker available to that repo per the issues card's routing; the mandate never silently skips the conversion |
| Release path composition | Unaffected — #2750's always-compose mandate governs; the amended clause states no second rule for the release path |

## 10. Completion gate

Every success criterion passes before the deliverable is complete; partial implementation is not permitted.

## 11. Adoption posture

The standard binds new authoring wholly. This spec creates a new artifact; no revision scoping verdict applies.

---
🤖 OpenCode (ollama-cloud/glm-5.3-flash)
