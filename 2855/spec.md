# [SPEC] Part 4 — Structure standard: instrument shape, cost frame, Documentation Sources verification duty

## Intent and Executive Summary

| Field | Content |
|-------|---------|
| **Problem Statement** | A spec's success criteria must carry a verification instrument, and the standard that defines them requires the instrument to be "a check the agent can run — never prose recall" — a rule that licenses the concrete executed checks and byte-exact comparisons spec sessions have been pricing as spec-stage work. The cost frame states the verification economics without barring the pricing of deliverable-execution. The Documentation Sources section requires each row to state "how the claim was verified, stated concretely: read, grep, live call, dated" — wording that licenses the write-time codebase sweep the spec stage's cap (Part 1) forbids. |
| **Root Cause / Motivation** | `skills/spec/references/spec-structure-standards.md` states the instrument requirement and the documentation-sources duty, and both are written as permissions — a runnable check, a live call — rather than as bounds on what the spec stage may do. Part 1's cap and prohibitions say the spec stage may not run a deliverable or sweep the codebase; this standard says the instrument is a check the agent can run and the source row's verification is a grep or a live call. Two live deck requirements, contradictory in the same session. |
| **Approach Chosen** | Require each instrument to name the check's shape, drawn from the Class column's own vocabulary, and the subject it observes, and bar an instrument that executes the deliverable under specification. Bar the pricing of such execution in the cost frame. Require a Documentation Sources row to state a bounded read of the source it names, or a bounded dispatch that read it, dated, and record a claim the writer could not verify within that bound as unverified rather than asserting it. |
| **Alternatives Considered & Why Discarded** | (a) Leave the instrument requirement alone and let Part 1's cap govern — discarded: the cap bounds the session's reads; the standard still licenses a runnable check as the instrument, which is what a spec writer reaches for. (b) Bar all runnable instruments — discarded: a behavioral criterion needs a runtime instrument; the bar is on executing the deliverable under specification, not on the instrument being runnable. (c) Leave §7 alone and rely on Part 1 — discarded: §7's "grep, live call" wording is what a writer reads when filling a Documentation Sources row, and it survives the cap as a competing instruction. |
| **Key Design Decisions** | DEC-1: the shape vocabulary is the Class column's own two values — `behavioral` and `structural` — so the instrument requirement adds no new taxonomy the spec's own table does not already carry. DEC-2: the bar is on executing the deliverable, not on runnability: a fact check over files the artifact names stays permitted. DEC-3: the cost frame's bar is on pricing such execution, which is what a spec's Cost Frame section does when it names a harness run. DEC-4: the §7 duty keeps a verification requirement — a row must say how its claim was verified — and bounds it, rather than dropping the duty, which would leave load-bearing claims unbacked. DEC-5: an unverifiable claim is recorded as unverified rather than asserted, which keeps the artifact honest where the cap prevents verification. DEC-6: the requirement binds specs authored after the change; earlier artifacts keep their layout under the standard's own adoption posture. |
| **User Intent / Original Prompt** | Developer statement, 2026-12-17, verbatim: "the spec writer appears to have been damaged or lobotomized. creating specs now descends into checking bytes, checking this, checking that, running tests, doing full code-base sweeps for non-relevant items for the spec, doing other non-spec work. brainstorm a fix spec." and "always dispatch sub-agents with a narrow scope so that unbounded work does not happen." |

## Not Included

- The spec card's cap, prohibitions, and charter — Part 1.
- The spec stage's criteria source and the plan stage's criteria source — Parts 2 and 3.
- The standard's §1–§3, §5, §6, §9, §10, and §11: the change amends the instrument requirement, the verification duty, and the cost frame; the section inventory and every other section are untouched.

## Requirements

- **R-1 (instrument requirement):** The success-criteria requirement SHALL state that each instrument names the shape of the check — the Class column's own vocabulary, `behavioral` for a runtime effect and `structural` for a fact-decidable or content check — and the subject it observes, and SHALL NOT require or permit an instrument that executes the deliverable under specification. The existing "never prose recall" prohibition SHALL be retained unchanged. This requirement SHALL bind specs authored after the change; a spec authored before it SHALL keep its layout under the standard's adoption posture and SHALL NOT be retro-converted.
- **R-2 (cost frame):** The cost frame SHALL state that the economics a criterion's instrument carries never price the execution of the deliverable under specification.
- **R-3 (documentation-sources verification):** The Documentation Sources requirement SHALL state how the claim was verified — a bounded read of the source the row names, or a bounded dispatch that read it, dated — and SHALL NOT require a write-time search beyond the sources the spec's own requirements and Dependencies name; a claim the writer could not verify within that bound SHALL be recorded as unverified rather than asserted.

## Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | The success-criteria section requires each instrument to name the check's shape, drawn from the Class column's own vocabulary, and the subject it observes; it neither requires nor permits an instrument that executes the deliverable under specification; the "never prose recall" prohibition is retained unchanged; and the requirement binds specs authored after the change. | structural | read `skills/spec/references/spec-structure-standards.md` §4 at the changed tip |
| SC-2 | The cost frame states that the economics a criterion's instrument carries never price the execution of the deliverable under specification. | structural | read §8 at the changed tip |
| SC-3 | The Documentation Sources section states the bounded verification and the unverified-record disposition, and states no requirement for a write-time search beyond the spec's own named sources. | structural | read §7 at the changed tip |

## Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| `skills/spec/references/spec-structure-standards.md` (§4, §7, §8) | Edit target of R-1, R-2, R-3 | satisfied (at-tip checkout) |
| `skills/spec/SKILL.md` | The card whose rule 4 states the instrument requirement to the session; it is Part 1's | satisfied (delivered at PR #2856, 2026-12-18) |
| Umbrella `#2851` | The seams this part builds on — the four-file set, the per-part ownership, the ordering constraint | satisfied |

## Traceability

| Requirement | SCs |
|-------------|-----|
| R-1 | SC-1 |
| R-2 | SC-2 |
| R-3 | SC-3 |

## Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| `skills/spec/references/spec-structure-standards.md` | deck reference | §4 success criteria, lines 66–79; §7 documentation sources, lines 96–102; §8 cost frame, lines 104–108; §11 adoption posture | read, dated 2026-12-17 — §4's current wording is "Each instrument is a check the agent can run — never prose recall"; §7's is "how the claim was verified, stated concretely: read, grep, live call, dated" followed by "A claim the writer could not verify at write time is a finding regardless of its truth"; §8's is "Cost frames anchor reasoning; they never become reduction targets — a numeric threshold is never a pass condition" |
| `skills/spec/SKILL.md` | deck card | rule 4, lines 39–56 — the card's statement of the instrument requirement, including its byte-exactness paragraph | read, dated 2026-12-17 |
| `.issues/2848/spec.md` | store artifact | its Cost Frame section | read, dated 2026-12-17 — the spec prices "one harness run each" as its verification economics |

## Cost Frame

| SC | Acting on the verification costs | Skipping it costs |
|----|-------------------------------|--------------------|
| SC-1 | one section read | the instrument requirement keeps licensing the executed checks spec sessions price as their work |
| SC-2 | one section read | the cost frame keeps pricing deliverable-execution as a verification cost |
| SC-3 | one section read | the Documentation Sources duty keeps licensing the write-time sweep the cap forbids, and the two requirements stand contradicted |

## Edge Cases

- **Condition:** a behavioral criterion needs a runtime instrument. **Expected behavior:** the instrument remains runnable; what is barred is an instrument that executes the deliverable under specification. **Resolution:** R-1's shape vocabulary leaves `behavioral` available and bars only deliverable-execution.
- **Condition:** a spec authored before this change keeps its instrument column as it stands. **Expected behavior:** it is not retro-converted. **Resolution:** R-1's adoption-posture clause, matching the standard's own §11.

## Completion Gate

Every SC passes before the deliverable is complete — partial implementation is not permitted. If any SC fails, the whole change is incomplete and the deliverable does not proceed to the PR boundary.

## Re-Analysis Record

Re-analysis, 2026-12-17 (approved for re-analysis by the developer): the working checkout re-synced to the post-merge trunk tip (`d6266a2c0`, PRs #2856/#2857 merged). Verified against the current tree: §4 stands at line 66, §7 at 96, §8 at 104; §4's instrument wording ("a check the agent can run — never prose recall"), §7's verification wording, and §8's cost-frame wording are unchanged. No merge of Parts 2–3 touched `spec-structure-standards.md` (last change `40eb7a754`, #2829). Part 1's dependency is now satisfied (delivered at #2856). The spec's requirements and SCs hold unchanged.

🤖 OpenCode (minimax-m3.1-flash) ✏️ draft
