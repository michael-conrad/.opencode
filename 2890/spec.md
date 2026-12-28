<!-- Provenance: AI-authored; work-entry conversion of the developer's feature request `.opencode#2890` (filed 2026-12-28, michael-newsrx) under the issues card's conversion mechanics — triage verdict: actionable work, converted in place into the governing spec -->

# [SPEC] Testing-split compliance: mis-scoped tests must produce a follow-up re-grouping spec (test-discipline card)

## 1. Intent and Executive Summary

**Problem Statement** — The `test-discipline` card states the tier vocabulary (`ephemeral`, `pr-validation`, `smoke`, `regression`, `heavy-regression`), the mark-on-creation duty, the run placements, and — since `.opencode#2891` — the testing split and the per-spec tagging rule. It does not state the compliance side of the split: what happens when tests in a repository are detected as not scoped correctly. Three failure shapes observed in practice (2026-12-28): (1) a code-specific change test riding the default run — proving one ticket's change but not tagged per spec, so every ticket's default test execution runs code-change tests for code that has not changed; (2) a smoke test gated behind PR opt-in — seconds-scale and network-free, yet excluded from the default gate, weakening the light-default gate the card exists to establish; (3) a general regression test unmarked or mis-tiered — exercising shared behavior with no tier marker, or carrying a tier heavier than the change allows, with no enforcement path. The paradigm is indicated incompletely: tiers are defined, but the re-grouping duty that keeps repositories in compliance with them is absent.

**Root Cause / Motivation** — The card states classification and placement but carries no detection-and-remediation duty: a detected mis-scoping produces nothing, so nothing brings the mis-scoped tests back into their correct scope. The observed instance (2026-12-28, consuming-repo session): the developer directed per-spec `pr-validation-<repo><N>` tagging so that a ticket running a PR test for its own work does not run PR tests for code that has not undergone changes. That direction exposed the gap: the deck supports naming the tags but states no duty to detect and re-group tests already sitting in the wrong scope.

**Approach Chosen** — Amend `skills/test-discipline/SKILL.md` in place: add the compliance duty as a rule passage on the card that owns tier definitions and run placements. The rule states the obligation — tests detected as not scoped correctly SHALL result in the agent filing a follow-up spec identifying the tests and the re-grouping needed to bring them into compliance with the paradigm — and states that the detection itself is judgment-decided, never scripted. The follow-up spec carries the test identities and their re-grouping. One file, one card.

**Alternatives Considered & Why Discarded** — (a) Script the detection (a validator, heuristic, or checker that flags mis-scoped tests): discarded — the detection is intent-decidable; the floor's fact-decidable/intent-decidable rule and the deck-governance card's predicate classification forbid scripts on intent-decidable judgment, and the request's placement detail states the detection is not scripted. (b) State the duty on a directive surface (implement, implementation-workflow) instead of the card: discarded — the card owns tier definitions and run placements by its own mandate, the request names the card as the surface, and a directive-surface restatement duplicates what the card owns. (c) Fold the duty into `.opencode#2891` (the division spec): discarded — `.opencode#2891` is closed with delivered work, the delivered-record naming gate requires the developer to name a delivered record for in-place revision, the developer named `.opencode#2890`, and `.opencode#2891`'s own Not Included defers this follow-up to `.opencode#2890`. (d) State the duty without naming the detection's posture: discarded — without the judgment-decided posture the rule reads as a scripted detector, which R-4 forbids.

**Key Design Decisions** — (1) The rule states the obligation (the follow-up spec filing), not the detection mechanics — the detection is judgment-decided. Tradeoff: the rule is a duty statement rather than a detector; detection quality rides the agent's judgment, which is the deck's standing disposition for intent-decidable classes. (2) The duty's scope names the three split classes — code-specific change tests, smoke tests, general regression testing — so each observed failure shape maps to a class of the duty. Tradeoff: the duty couples to the division's vocabulary; the division owns that vocabulary (the card's section 2), so the coupling is single-sourced. (3) The follow-up spec's content is named — the tests' identities plus the re-grouping needed — rather than left open. Tradeoff: naming the content constrains the follow-up spec's shape; the request names it.

**User Intent / Original Prompt** — The developer's session authorization (2026-12-28): "`.opencode#2890` approved for triage and spec". The developer's feature request `.opencode#2890` body (filed 2026-12-28), verbatim: "**Outcome sought:** the deck's testing-split paradigm should include the detection-and-remediation rule that is currently missing — when tests are detected as not scoped correctly (code-specific change tests vs smoke tests vs general regression testing), the agent must file a follow-up spec identifying the tests and the re-grouping needed to bring them into compliance with the paradigm." The request's three failure shapes, verbatim: "1. **Code-specific change tests riding the default run** — a test that proves a specific ticket's change but is not tagged per-spec, so every ticket's default test execution runs code-change tests for code that has not changed. 2. **Smoke tests gated behind PR opt-in** — seconds-scale, network-free tests excluded from the default gate, weakening the light-default gate the card exists to establish. 3. **General regression tests unmarked or mis-tiered** — tests that exercise shared behavior but carry no tier marker, or carry a tier heavier than the change allows (the card's granularity rule, with no enforcement path)." The request's rule form, verbatim: "> Any tests detected as not being scoped correctly — code-specific change tests, smoke tests, or general regression testing — SHALL result in the agent filing a follow-up spec identifying the tests and the re-grouping needed to come into compliance with the paradigm." The request's placement detail, verbatim: "this is an intent-decidable detection (judgment decides whether a test's scope is wrong), so the detection itself is not scripted; the rule's obligation is the follow-up spec filing, and the spec then carries the test identities and their re-grouping." Conversion provenance (triage run 2026-12-28): the pre-triage freshness gate ran — the root repository and the `.opencode` submodule each fetched and sit at their remote trunk tips (`0/0` behind/ahead on both), `git submodule status` checked; the recorded pointer drift (`+21247f146` — parent gitlink 81ac6934 vs submodule trunk tip 21247f146) is recorded here and not resolved by the gate, and the submodule's trunk-tip checkout governed the triage's reading; the record's remote comment set was read via `gh` (zero comments); the search-before-filing sweep of the deck store's specs and the remote tracker found no open spec covering the re-grouping duty — delivered `.opencode#2724` and `.opencode#2725` carry the tier vocabulary and run placements only, delivered `.opencode#2891` states the division and defers this follow-up to this record, and `.opencode#2845` governs a different class (deferred work in implement and plan cards).

## 2. Not Included

- The testing split itself and the per-spec tagging rule — delivered by `.opencode#2891`; excluded from this record.
- A description-line rewrite of the card — the request does not ask for it.
- Edits to directive surfaces (implement, implementation-workflow, systematic-debugging, plan) — excluded; they cite the card and stay unchanged.
- A scripted or mechanical detection mechanism for mis-scoping — excluded by R-4; the detection stays judgment-decided.
- Behavioral instrumentation of the rule (a tests-v2 harness scenario observing the filing behavior) — excluded; the request asks for the rule, and its behavioral verification surface is work the request does not name.
- Any change to the tier vocabulary, the tiers' run placements, the granularity rule, the novelty disclosure, the run-real-code anchor, or the light-default/heavy-on-demand policy — excluded; preserved unchanged (R-5).

## 3. Requirements

- **R-1.** The card SHALL state the compliance duty: tests detected as not scoped correctly SHALL result in the agent filing a follow-up spec identifying the tests and the re-grouping needed to bring them into compliance with the paradigm.
- **R-2.** The duty's scope SHALL name all three classes of the testing split — code-specific change tests, smoke tests, and general regression testing — so each failure shape the request records falls under the duty: a code-specific change test riding the default run, a smoke test gated behind PR opt-in, and a general regression test unmarked or carrying a tier heavier than the change allows.
- **R-3.** The card SHALL state what the follow-up spec carries: the identities of the mis-scoped tests and the re-grouping needed to bring them into compliance with the paradigm.
- **R-4.** The detection SHALL remain intent-decidable judgment: the card SHALL state the obligation — the follow-up spec filing — and SHALL NOT state a scripted or mechanical detection mechanism for mis-scoping; the detection itself is judgment-decided, never scripted.
- **R-5.** The addition SHALL preserve the card's existing content with its current substance unchanged: the tier vocabulary and each tier's run placement, the testing-split division and the per-spec tagging rule, the mark-on-creation duty, the granularity rule, the novelty disclosure with its refresh trigger, the run-real-code anchor, the light-default/heavy-on-demand policy, and the directive-surfaces closing paragraph.
- **R-6.** The delivered change SHALL touch exactly one deck surface — `skills/test-discipline/SKILL.md`; no other deck file SHALL be modified.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | The card states the compliance duty — a passage stating that tests detected as not scoped correctly SHALL result in the agent filing a follow-up spec | structural | Read `skills/test-discipline/SKILL.md`: the duty passage is present and states the filing obligation with the SHALL mandate |
| SC-2 | The duty's scope names all three classes of the testing split — code-specific change tests, smoke tests, and general regression testing | structural | Read the card: the duty passage names each of the three classes as falling under it |
| SC-3 | The card states the follow-up spec's required content — the identities of the mis-scoped tests and the re-grouping needed to bring them into compliance | structural | Read the card: the duty passage states that the follow-up spec identifies the tests and the re-grouping needed |
| SC-4 | The card states no scripted or mechanical detection mechanism; the detection is judgment-decided and the rule's obligation is the filing | structural | Read the card: the duty passage carries the judgment-decided posture for the detection, states the filing as the obligation, and no mechanism, validator, heuristic, or check for detecting mis-scoping is stated |
| SC-5 | The card's existing content survives with its current substance — the tier vocabulary and each tier's run placement, the testing-split division and per-spec tagging rule, the mark-on-creation duty, the granularity rule, the novelty disclosure with its refresh trigger, the run-real-code anchor, the light-default/heavy-on-demand policy, and the directive-surfaces closing paragraph | structural | Read the card: each named passage remains present with its current substance, and the delivered diff adds only the duty passage |
| SC-6 | The delivered change touches exactly one deck surface — `skills/test-discipline/SKILL.md` — and no other deck file | structural | `git diff --name-only` of the delivered change names exactly `skills/test-discipline/SKILL.md` |

## 5. Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| `.opencode#2891` | Delivered the testing-split division (the card's section 2) whose compliance side this spec adds — this spec's premise | satisfied |
| `.opencode#2724` | Delivered the `test-discipline` card — the surface the requirements touch | satisfied |
| `.opencode#2725` | Delivered the tier rows and run placements the division maps onto | satisfied |
| `skills/test-discipline/SKILL.md` (deck checkout, trunk tip 21247f146) | The file the requirements touch; its current content is the baseline the addition extends | satisfied |
| `skills/skill-creator/SKILL.md` | Deck-governance card: the implementation's rule admission passes its gate (predicate classification — the detection is intent-decidable, scripts forbidden) | satisfied (the card is the governance surface; the gate runs at implementation) |

## 6. Traceability

| Requirement | Success criteria |
|-------------|------------------|
| R-1 | SC-1 |
| R-2 | SC-2 |
| R-3 | SC-3 |
| R-4 | SC-4 |
| R-5 | SC-5 |
| R-6 | SC-6 |

## 7. Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| Developer's feature request `.opencode#2890` | issue (GitHub tracker) | https://github.com/michael-conrad/.opencode/issues/2890 | `gh issue view` read 2026-12-28; comment set: zero comments as of the 2026-12-28T16:21:56Z filing |
| `test-discipline` card, current content | deck card | `.opencode/skills/test-discipline/SKILL.md` | Full read 2026-12-28 at submodule trunk tip 21247f146 |
| `floor.md` — the fact-decidable/intent-decidable rule | deck surface (always-injected) | `.opencode/floor.md` | In context 2026-12-28 — the rule-of-record surface for the detection's determination class |
| `skill-creator` card — predicate classification | deck card | `.opencode/skills/skill-creator/SKILL.md` | Read 2026-12-28 — the governance surface for the deck rule's admission |
| `.opencode#2891` spec record | issue-store spec | `.opencode/.issues/2891/` | Read 2026-12-28 during the search-before-filing sweep |
| `.opencode#2724`, `#2725`, `#2845` records | issue-store records | `.opencode/.issues/{2724,2725,2845}/` | Bounded search-sweep read 2026-12-28 |

## 8. Cost Frame

- SC-1 through SC-5: acting costs one bounded read of the card (about 110 lines) at verification time. Skipping leaves the paradigm's compliance side unstated, so mis-scoped tests keep running in the wrong placement — the three failure shapes the request records — and consuming-repo sessions keep re-deriving the re-grouping duty per ticket.
- SC-6: acting costs one `git diff --name-only` at delivery. Skipping risks the change wandering onto directive surfaces, breaking the single-surface scope the request states.

## 9. Edge Cases

| Condition | Expected behavior | Resolution |
|-----------|-------------------|------------|
| Detection surfaces in a session whose ticket is unrelated to the mis-scoped tests | The duty fires on detection regardless of which ticket's work surfaced it | The agent files the follow-up spec as a new record per the deck's spec-creation flow, naming the tests; the filing is its own record |
| The mis-scoped tests belong to a delivered or closed record | The follow-up spec is a new filing naming the tests and their re-grouping — the creation flow | The delivered-record naming gate (issues card §5) governs in-place revision of a delivered record; the developer has not named that record for revision, so the new filing never revises the delivered record in place |
| Multiple mis-scoped groups are detected at once | The rule's obligation is one follow-up spec identifying the tests (the set) and the re-grouping needed | The filing's shape follows the deck's spec-creation flow; the issues card's recomposition protocol governs a set that warrants more than one spec |
| A filed follow-up spec's re-grouping proves unnecessary on closer examination | The record's later life follows the deck's existing closure flow — an evidence-backed triage verdict closes it as moot | The rule itself states nothing about this; the issues card's closure triage owns the disposition |

## 10. Completion gate

Every success criterion passes before the deliverable is complete; partial implementation is not permitted.
