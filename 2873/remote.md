## Problem

Scoped research dispatches (snea-phonetics workspace, 2026-12-18 → 2026-12-21) restated card-owned discipline in dispatch prompts across three successive rounds instead of routing the child session to the governing cards. Round 1 paraphrased the `playwright-cli` posture matrix; the fresh-context child ran its fetch-first prior against walled academic surfaces and returned snippet-class evidence, costing a full run plus a developer round-trip. The corrected pattern was then embedded as a near-verbatim 6-clause posture block copied run-to-run — a drift-prone restatement of card content (R1's paraphrase already omitted provisioning/profile specifics). The deck states the discipline everywhere except the transfer point: `playwright-cli` owns the posture matrix, `research` routes walled surfaces through it, `dispatch-allocation` governs allocation, the floor governs dispatch bounds — but no surface states the rule a dispatch author needs at composition time: when dispatched work is governed by an existing card, the prompt names the card instead of restating it. Not playwright-specific: any card-governed dispatched work (notation SOP, OCR runbook, gb/gh CLI classes, test-discipline tiers) hits the same gap.

Search-before-filing (ran 2026-12-20, trunk d13a2ed4f): no surface on the deck trunk carries a routing-transfer rule; `dispatch-allocation` governs allocation/chains/prompt-content hygiene but not card-name routing; `research` routes browser work to the posture matrix without a dispatch-prompt naming duty.

## Scope

Deck content — `dispatch-allocation` card (the routing rule), with one-line pointers from `research`'s dispatch section and the floor's *Dispatched sub-agent scope* section. Change flows through the deck governance card's admission gate and a human-merged PR in the deck repository.

## Success criteria

- SC-1 (structural): `dispatch-allocation` on the deck trunk carries the routing-transfer rule, and `research`'s dispatch section plus the floor's *Dispatched sub-agent scope* section carry one-line pointers to it; instrument: grep sweep of the trunk files showing the clause and both pointers.
- SC-2 (behavioral): a session composing a dispatch for card-governed work names the governing card(s) in the prompt and adds only run-specific content, and the fresh-context sub-agent loads the named card and executes the mechanics without mechanic re-teaching; instrument: the dispatch prompt text and the child session's run record.

## Out of scope

Any change to the `playwright-cli` posture matrix itself, the research card's browser-first posture, dispatch unit-sizing or bounds (existing #2832/#2850 content), and enforcement mechanisms or scripts — intent stays with the composing session's judgment.

## Approach

A routing-transfer clause in `dispatch-allocation`: a dispatch whose work an existing card governs names the governing card(s) as the child's loaded discipline, scoped to the dispatched work; the prompt carries only run-specific targets, bounds, and interaction needs. Card mechanics are never restated in the prompt — a fresh-context child loads the named card at full fidelity, eliminating both failure shapes (paraphrase loss in R1, verbatim-block drift R2→R3).

> Full spec and plan artifacts: https://github.com/michael-conrad/.opencode/tree/issues-data/2873/
> Artifacts pointer (AI-facing, branch-relative): `2873/` on the `issues-data` branch.
