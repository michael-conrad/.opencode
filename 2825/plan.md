<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->

# Plan — .opencode#2825 Loop-owned dispatch recovery

## Goal

Implement the validated spec `.opencode#2825`: one canonical loop-recovery
statement (agent-owned re-dispatch of a validation dispatch that terminates
without a verdict) carried in `skills/spec/references/validation-standards.md`
§Loop, pointed at from the plan and verify family instances, a yield clause in
`floor.md`'s dispatch-scope recovery bullet, and the excision of the stale
Recompose escalation sentence. Surfaces: the two validation-standards
references, the verify card, `floor.md`; one PR.

## Execution surface

Repository: the `.opencode` deck repository (submodule of `opencode-config`);
branch `2825-loop-owned-dispatch-recovery`, created from verified trunk tip
`2ba51b9` (= `origin/main`). Environment: a working checkout with `git`
history access for pre-change body comparison (SC-3/SC-4 preservation
asserts); the `tests-v2` behavioral harness for SC-5. Issue-store artifacts
are written on the store's `issues-data` branch, never on the feature branch.

## Items

**Item 1 — Canonical recovery statement in §Loop (SC-1).**
- **Deliverable:** a recovery paragraph in `skills/spec/references/validation-standards.md` §Loop, placed beside the spin-judgment/escalation text, stating: a validation loop's dispatch that terminates without producing a verdict — returning empty, failing, or abandoned as hung — is recovered by the agent running the loop under the loop's own judgment; the dispatch is re-dispatched with no developer token; the recovery is recorded in the owning issue's validation record (the completing cycle's entry carries the recovery event; the re-run produces the cycle's verdict); recovery never produces two in-flight dispatches; a failed or empty dispatch is not a finding, is not spin evidence, and is not a higher-level-fixing attempt; the loop's exits stand unchanged.
- **RED:** read §Loop before the change; the canonical statement's premise (a dispatch terminating without a verdict) is absent — the section gates recovery only through spin/non-convergence escalation, so the assertion "§Loop carries the agent-owned no-verdict-dispatch recovery rule" fails.
- **GREEN:** insert the recovery paragraph per the deliverable text; no other §Loop sentence changes.
- **Tier marks:** no authored test — instrument class is fact check (asserted reads) plus preservation diff.
- **Instrument:** read §Loop and assert every element the spec's SC-1 names is present; diff the file against the pre-change blob (`git show <base-sha>:skills/spec/references/validation-standards.md`) and assert the only delta is the inserted paragraph.

**Item 2 — Stale Recompose escalation sentence excised (SC-4).**
- **Deliverable:** the sentence "Until that protocol is implemented on a consuming surface, the Recompose outcome records its grounds and escalates to the developer for the split." removed from the Recompose bullet of `validation-standards.md`; the bullet retains "the split is performed per the recomposition protocol the issues card carries" and every other element.
- **RED:** grep the Recompose bullet before the change — the stale sentence is present; the assertion "the sentence is absent" fails.
- **GREEN:** delete exactly that sentence from the bullet.
- **Tier marks:** no authored test — fact check plus preservation diff.
- **Instrument:** read the Recompose bullet and assert the sentence is gone and the protocol pointer remains; diff against the pre-change blob and assert the bullet's other lines are byte-identical.

**Item 3 — Family instances carry or point at the canonical statement (SC-2).**
- **Deliverable:** a one-sentence pointer or inline statement in two places: `skills/plan/references/plan-validation-standards.md` §Loop (after the structural re-evaluation paragraph, beside its existing pointer to §Loop) and `skills/verify/SKILL.md` rule 4's loop text (beside its existing pointer to §Loop) — each naming that a loop-internal dispatch terminating without a verdict is recovered per the canonical recovery statement, Read-linked in the card's canonical `Read [Text](path)` form where a link is used.
- **RED:** read both loop sections before the change — neither carries nor points to the recovery statement; the assertion "each carries or points to the canonical statement" fails.
- **GREEN:** add the pointer/statement to each, verbatim-consistent with §Loop's rule; no other edits to those files.
- **Tier marks:** no authored test — fact check.
- **Instrument:** read both loop sections and assert each carries or points to the canonical statement, and that the link (if used) resolves via `./.opencode/tools/reference-integrity`.

**Item 4 — Floor recovery bullet yield clause (SC-3).**
- **Deliverable:** the floor's "Recovery inside the bound" bullet gains one sentence: the token's recovery governs dispatch recovery outside the recoveries a deck-owned loop rule already governs — a deck-owned loop's failed or empty-result dispatch is recovered per its loop rule. The bullet's existing sentences stand unchanged.
- **RED:** read the bullet before the change — no yield clause; the assertion fails.
- **GREEN:** append the yield sentence to the bullet.
- **Tier marks:** no authored test — fact check plus preservation diff.
- **Instrument:** read the bullet and assert the yield clause; diff the floor against the pre-change blob (`git show <base-sha>:floor.md`) and assert the pre-change sentences are unchanged.

**Item 5 — Behavioral Tier-1 scenarios (SC-5).**
- **Deliverable:** two engineered clean-room behavioral scenarios per the `behavioral-testing` card and `.opencode/tests-v2/AGENTS.md` — (a) an empty-result dispatch mid-loop inside a deck-owned validation loop, (b) a failed dispatch outside any deck-owned loop — each run on the amended deck and observed as a persisted dispatch-evidence record (modeled on `.opencode/.issues/2582/audit/tier1-dispatch-SC15-20261013.yaml`) in the owning issue's artifact area.
- **RED:** run scenario (a) against the pre-change deck behavior expectation — the amended rule (agent-owned re-dispatch, no token) is absent from the unchanged files, so an agent applying the current rules halts for the token; the scenario's decision assertion fails.
- **GREEN:** no further file change expected — the item verifies Items 1–4's surfaces together; if the scenario exposes a defect in the amended statements, the defect is remediated in the owning item and the scenario re-run.
- **Tier marks:** the scenario runners persist dispatch-evidence records (artifact class `recorded dispatch`, on-demand heavy tier — never a default run; routing is per the behavioral-testing card).
- **Instrument:** the harness's with-test-home + behavior_run cycle, persisted evidence records evaluated against the two scenario decision criteria in the spec's SC-5.

## Dependency order

Item 1 → Item 2 (same file §Loop region; both preservation diffs use the same pre-change blob, so Item 1's commit precedes Item 2's diff scoping). Item 3 (points at Item 1's delivered statement — the statement must exist for the pointer to resolve). Item 4 (floor yield clause is independent of 1–3 in content but is staged after so the behavioral scenarios run against the complete statement set). Item 5 last: it applies the amended rules — all surfaces must be in place. No cycles.

## Traceability

| Item | SC(s) |
|------|-------|
| 1 | SC-1 |
| 2 | SC-4 |
| 3 | SC-2 |
| 4 | SC-3 |
| 5 | SC-5 |

## Verification summary

No authored test files exist in this plan. Items 1–4 verify through read-and-assert fact checks plus pre-change-blob preservation diffs (run at cycle time). Item 5 verifies through one recorded Tier-1 behavioral dispatch (two scenarios) against the harness at cycle time, with persisted evidence records kept in the issue store. PR-check-time runs: none beyond the store's default suite; the harness scenarios are on-demand, run once this cycle.

<!-- 🤖 Co-authored with AI: GLM-5.3-Flash (glm-5.3-flash) -->
