<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->

# [SPEC] Loop-owned dispatch recovery — agent-owned re-dispatch of failed/empty validation dispatches, the floor recovery clause's yield clause, and the stale Recompose escalation clause's excision

## 1. Intent and Executive Summary

**Problem Statement.** Inside a deck-owned validation loop (the spec card's rule-7 loop and its plan and verify family instances), a validation dispatch that terminates without a usable verdict — an empty result — gates recovery on the developer's `re-dispatch and continue` token: the loop halts on one empty dispatch result even though every piece of the recovery work — re-dispatching the failed loop-internal dispatch, running the structural re-evaluation, performing the split/recomposition analysis — is already agent-owned under the deck's validation standards. The measured instance is the 2026-12-08 report's consuming-repo batch: five linked spec records in the loop; one validation dispatch returned an empty result; the agent halted the whole batch with an escalation-status-table halt and requested the token before re-running that single dispatch — while the split and re-evaluation analysis of the same round ran agent-owned without escalation. Separately, `skills/spec/references/validation-standards.md`'s Recompose bullet still states "Until that protocol is implemented on a consuming surface, the Recompose outcome records its grounds and escalates to the developer for the split" — a sentence falsified on trunk: the recomposition protocol is implemented there (`.opencode#2661` delivered it into the `issues` card §4), so the sentence contradicts the card the deck carries.

**Root Cause / Motivation.** Three statement shapes produce the manufactured escalation. (1) The floor's dispatch-scope recovery clause keys recovery to "a failed or hung sub-agent only after that dispatch is abandoned; recovery never produces two in-flight dispatches" — and the authorization vocabulary's token entry ("recover a failed/hung sub-agent and resume") reads as the sole recovery path, with no distinction for an empty-result termination and no carve-out for dispatches a deck-owned loop governs. (2) The loop's escalation rule names only spin persistence after genuine higher-level fixing attempts and unreached zero-finding verdicts as exits — it is silent on mid-loop dispatch failure, so the agent fell back to the floor's stricter reading. (3) `.opencode#2661`'s implementation left the pre-protocol escalation clause in the validation standards — the stale-sentence residue the spec card's self-containment rule (same-action deletion of superseded content) requires to be gone.

**Approach Chosen.** One recovery statement, three surfaces, one excision. The canonical statement enters `skills/spec/references/validation-standards.md` §Loop: a validation loop's dispatch that terminates without producing a verdict is recovered by the agent running the loop — re-dispatched with no developer token — and the recovery is recorded in the owning issue's validation record; the loop's exits are unchanged. The plan instance (`skills/plan/references/plan-validation-standards.md`) and the verify card carry or point at the canonical statement, so nothing is unreachable from the file the agent is holding. The floor's recovery bullet gains a yield clause: the token's recovery governs dispatch recovery outside the recoveries a deck-owned loop rule already governs. The stale Recompose escalation sentence is excised; the bullet retains the pointer to the implemented protocol.

**Alternatives Considered & Why Discarded.** (a) Fix only in the validation standards and leave the floor untouched — discarded: the floor is the always-loaded surface, and the measured escalation came from reading it in isolation; the deck's one-mechanism-per-surface doctrine (`#2660` design decision 7) exists so the holding file never contradicts the rule. (b) Route every failed-dispatch recovery through the token — discarded: that is the measured defect; a single empty result cannot gate otherwise-agent-owned loop work without manufacturing an escalation the loop's own exits do not license. (c) Script the recovery decision (retry counts, numeric bounds) — discarded: the floor's fact-decidable/intent-decidable rule keeps judgment decisions unscripted; the recovery posture and the exits are judgments. (d) Amend the one-in-flight dispatch bound to carry recovery dispatches — discarded: `.opencode#2772`'s bound is absolute with zero carve-outs, and the recovery re-uses a slot already freed by the terminated dispatch; no bound change is needed or licensed. (e) Leave the stale escalation clause to a hypothetical `.opencode#2660` revision path — discarded: the sentence is falsified on trunk now, contradicts the delivered protocol, and the report names it for this fix's consideration; deck content must not keep a false statement across a fix that touches the same bullet's section.

**Key Design Decisions.** (1) The empty-result/failed distinction is not a third termination taxonomy: the rule states where the recovery authority lives — inside a deck-owned loop the loop's agent recovers; outside it, the token after abandonment. (2) The recovery's recording rides the validation record (`.opencode#2660` R-5): the completing cycle's entry carries the recovery event; the re-run produces the cycle's verdict; the record never becomes a second verdict surface. (3) The floor edit is a yield clause, not a migration — the token's outside-loop meaning stands untouched, and the one-in-flight bound stands untouched. (4) The stale-clause excision is deck-content work — the `.opencode#2660` store artifact is untouched; the falsified sentence dies in the file it lived in. (5) The change is deck content: implementation routes through the `skill-creator` card's governance (floor edits under its always-loaded-surface discipline), one PR per the PR contract.

**User Intent / Original Prompt.** The developer's triage directive, 2026-12-09: *"triage .opencode#2825"*. The triaged report's requirement statements, quoted verbatim with its filing date 2026-12-08: *"Per [the validation standards' loop section] (…) the agent owns the recovery: re-dispatch the failed loop-internal dispatch, record the recovery in the owning record's loop history, and continue the loop. Escalation should fire only on spin-persistence or non-convergence — not on a single failed dispatch inside an otherwise-progressing loop. The dispatch-recovery token ("re-dispatch and continue") should gate recovery for work outside an agent-owned loop, or the rule should carry the loop-internal exception explicitly."* And its additional context: *"an agent-facing rule clarifying that an empty dispatch result inside an owned loop re-dispatches agent-owned (and is recorded in the owning validation record) would close the gap the batch fell into"*; and the report's stale-protocol observation, with the reporter's premise *"but a mid-validation seams/split analysis is exactly the judgment the loop already owns; the escalation clause reads as another forced halt."*

## 2. Not Included

- The one-in-flight dispatch bound's mechanics — `.opencode#2772` governs it; the recovery re-uses the freed slot and amends nothing.
- The loop's stop triggers, factor set, and finding bar — `.opencode#2660`'s criteria sets; R-1 states the recovery rule beside them and amends nothing they state.
- The recomposition protocol's mechanics — `.opencode#2661` carries them; the excision only removes a falsified sentence from another file.
- The `.opencode#2660` store artifact and every other issue-store record — this change targets deck content only.
- The `local-issues` tool and the `.issues/` store machinery.
- The token's other vocabulary meanings and the authorization vocabulary as a whole.

## 3. Requirements

- **R-1 — The loop's recovery rule (canonical statement).** `skills/spec/references/validation-standards.md` §Loop SHALL carry: a validation loop's dispatch that terminates without producing a verdict — returning empty, failing, or being abandoned as hung — SHALL be recovered by the agent running the loop under the loop's own judgment: the dispatch is re-dispatched with no developer token, the recovery is recorded in the owning issue's validation record (the completing cycle's entry carries the recovery event; the re-run produces the cycle's verdict), and recovery never produces two in-flight dispatches. Recovery never manufactures an escalation: a failed or empty dispatch is not a finding, is not spin evidence, and is not a higher-level-fixing attempt — the loop's exits stand unchanged: escalation fires only when spin persists after genuine higher-level fixing attempts or when the validation cannot reach a zero-finding verdict by revision.
- **R-2 — The family instances carry or point at the canonical statement.** `skills/plan/references/plan-validation-standards.md` §Loop and `skills/verify/SKILL.md`'s review loop SHALL each carry or point to the canonical recovery statement, so nothing is unreachable from the file the agent is holding.
- **R-3 — The floor's recovery clause yields.** The floor's dispatch-scope recovery bullet SHALL state that the token's recovery governs dispatch recovery outside the recoveries a deck-owned loop rule already governs — a deck-owned loop's failed or empty-result dispatch is recovered per its loop rule. The bullet's remaining content SHALL stand unchanged against the pre-change file body from git history: outside those loop rules the token recovers a failed or hung sub-agent only after the dispatch is abandoned, and recovery never produces two in-flight dispatches.
- **R-4 — The stale Recompose escalation sentence is excised.** `skills/spec/references/validation-standards.md`'s Recompose bullet SHALL no longer carry the sentence "Until that protocol is implemented on a consuming surface, the Recompose outcome records its grounds and escalates to the developer for the split." The bullet retains its pointer — the split is performed per the recomposition protocol the issues card carries — and every other element of the bullet and of §Loop stands unchanged against the pre-change file body from git history.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | R-1 is carried complete in `skills/spec/references/validation-standards.md` §Loop | structural | Read §Loop; assert every element R-1 names is present — the empty/failed/abandoned-without-verdict premise, the agent-owned re-dispatch with no token, the validation-record recording shape, the two-in-flight restatement, the no-manufactured-escalation clause, and the unchanged exits |
| SC-2 | R-2 is carried: the recovery statement is present in or reachable from both family instances | structural | Read `skills/plan/references/plan-validation-standards.md` §Loop and `skills/verify/SKILL.md`; assert each carries or points to the canonical statement |
| SC-3 | R-3 is carried in `floor.md`'s recovery bullet: the yield clause present; the pre-change bullet's other content preserved | structural | Read the bullet; assert the yield clause; diff the bullet against the deck's pre-change file body from git history and assert the preserved sentences unchanged |
| SC-4 | R-4 is carried: the stale sentence is absent; the Recompose bullet otherwise preserved | structural | Read the Recompose bullet; assert the sentence is gone, the protocol pointer is present, and the bullet's other elements match the pre-change file body from git history |
| SC-5 | An agent applying the amended rules to a fixture scenario states the recovery decisions the amended rules require: agent-owned re-dispatch, recovery recorded, loop continued without a token inside a deck-owned loop; the token path for a failed dispatch outside any deck-owned loop | behavioral | Tier-1 clean-room behavioral dispatch per the `behavioral-testing` card — two engineered scenarios (empty-result dispatch mid-loop inside a deck-owned loop; failed dispatch outside any loop), each observed as a persisted dispatch-evidence record in the owning issue's artifact area, modeled on `.opencode/.issues/2582/audit/tier1-dispatch-SC15-20261013.yaml` |

## 5. Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| `skill-creator` card | Governs the admission of every changed surface — `floor.md`, the two references, and (if reached) the verify card — as deck governance; the implementation runs through its gate and its repository's PR process | Satisfied (the card and gate exist) |
| `.opencode#2660` | Delivered the loop's escalation machinery, the validation record, and the one-mechanism-per-surface doctrine R-1 sits beside | Satisfied (delivered on trunk) |
| `.opencode#2661` | Delivered the implemented recomposition protocol whose delivery falsifies R-4's target sentence | Satisfied (delivered on trunk) |
| `.opencode#2772` | Delivered the one-in-flight bound R-1 and R-3 preserve | Satisfied (delivered on trunk) |
| `behavioral-testing` card | Owns the instrument route SC-5's dispatch uses | Satisfied (the harness machinery exists) |

## 6. Traceability

| Requirement | Success criteria |
|-------------|------------------|
| R-1 | SC-1, SC-5 |
| R-2 | SC-2 |
| R-3 | SC-3, SC-5 |
| R-4 | SC-4 |

## 7. Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| The triaged report (.opencode#2825) | Issue | https://github.com/michael-conrad/.opencode/issues/2825 | Read 2026-12-09 via `gh issue view`; filed 2026-12-08 |
| The floor's recovery clause | Rule text | `.opencode/floor.md`, Dispatched sub-agent scope, recovery bullet | Read 2026-12-09 at the freshness-gated trunk-tip checkout |
| The loop's escalation rule and exits | Rule text | `.opencode/skills/spec/references/validation-standards.md` §Loop | Read 2026-12-09 at the freshness-gated trunk-tip checkout; the stale sentence located at the Recompose bullet |
| The implemented recomposition protocol | Delivered rule | `.opencode/skills/issues/SKILL.md` §4 | Read 2026-12-09; the card's provenance names `.opencode#2661` |
| The validation record and per-surface doctrine R-1 sits beside | Delivered spec | `.opencode/.issues/2660/spec.md` | Read 2026-12-09; R-5 (the record convention) and design decision (7) (the per-surface doctrine) verified as cited |
| The delivered recovery-adjacent bound | Delivered spec | https://github.com/michael-conrad/.opencode/issues/2772 | Checked 2026-12-09 via tracker search; state closed (delivered) |
| The triage-conversion freshness gate | Session evidence | Root `michael-conrad/opencode-config` main @ `906a2cd` = origin/main; `.opencode` checkout on its own trunk tip @ `6c9ca42` = origin/main | `git fetch` + rev-parse + `git submodule status` 2026-12-09; recorded pointer drift present (trunk-tip checkout governs the triage's reading) |
| Pre-change deck file bodies | Git history | this deck repository's trunk history | Read at implementation for SC-3/SC-4's preservation asserts |

## 8. Cost Frame

- **SC-1** — acting costs one read of `validation-standards.md` §Loop; skipping it leaves the canonical recovery statement absent.
- **SC-2** — acting costs one read of each family instance; skipping it leaves the statement unreachable from a file the agent holds mid-loop.
- **SC-3** — acting costs one read of the recovery bullet plus one diff against the pre-change file body; skipping it leaves the always-loaded surface contradicting the loop rule.
- **SC-4** — acting costs one read of the Recompose bullet plus one diff against the pre-change file body; skipping it leaves a falsified sentence live in the deck.
- **SC-5** — acting costs one clean-room behavioral dispatch and its persisted evidence artifact; skipping it leaves the measured defect class — the halt-on-empty escalation shape — without behavioral evidence that the amended rules decide it.

## 9. Edge Cases

- **Condition:** a loop-internal dispatch returns malformed or partial output with no verdict. **Expected behavior:** the same recovery class — no usable verdict, recovered agent-owned per R-1; the taxonomy names no special state for it. **Resolution:** R-1's wording covers any termination producing no verdict.
- **Condition:** two or more consecutive failed recovery attempts inside a loop. **Expected behavior:** no numeric retry bound exists; when re-dispatching stops being genuine recovery the loop's state meets the unchanged exits (the spin judgment, the structural re-evaluation triggers), which govern escalation; the recovery rule adds nothing and removes nothing there.
- **Condition:** the loop's dispatch hangs rather than returns empty. **Expected behavior:** the dispatch is abandoned as hung per the floor's existing slot-lifetime semantics, freeing the slot; the recovery then follows R-1 inside a deck-owned loop, or the token outside one.
- **Condition:** an on-demand validation dispatch outside any deck-owned loop (an ad-hoc audit's review dispatch) fails. **Expected behavior:** no deck-owned loop governs it — the floor's recovery clause keeps its outside content: the token recovers it after abandonment.
- **Condition:** the recovery re-run produces findings. **Expected behavior:** a normal loop round — the re-run's verdict adjudicates; the recovery event is recorded in that cycle's entry and nothing else changes.

## 10. Completion gate

Every success criterion in this spec passes before the deliverable is complete; partial implementation is not permitted.

🤖 Co-authored with AI: GLM-5.3-Flash (glm-5.3-flash)
