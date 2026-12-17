# [SPEC] Part 2 — Criteria source: relocate the codebase-inspecting families out of the spec stage

## Intent and Executive Summary

| Field | Content |
|-------|---------|
| **Problem Statement** | The spec stage's criteria set makes codebase inspection and instrument execution a spec-stage duty. The Feasibility family asks whether the spec references surfaces that do not exist; Research adequacy asks whether alternatives were ruled out and current-state claims verified against the code; Blast radius asks whether the impact enumeration is complete. The Negative-space check's negation-claim exhaustiveness prong asks whether every negation claim's exhaustiveness is verified by its evidence — evidence that in practice is a repository-wide search. The Fabricated-claims family conditions on a current-state assertion "never checked against the artifact or code it describes", and the Loop section lets a validation cycle exit on executed evidence that the deliverables are already delivered. |
| **Root Cause / Motivation** | `skills/spec/references/validation-standards.md` is the single criteria source every spec validation dispatch applies, and four of its families ask questions whose answers come from the implementation tree rather than from the artifact. The plan stage is where a criterion binds to a concrete instrument and where an impact enumeration belongs — the plan stage's own criteria source already carries a Feasibility class and a negative-space family, which is where these questions belong. The delivered-work exit belongs to no stage: it is implement and verify work that the spec loop performs. |
| **Approach Chosen** | Remove the three codebase-inspecting families and the exhaustiveness prong from the criteria source's analysis-families list and Negative-space check, leaving the four questions to be stated in the plan stage's criteria source (Part 3). Narrow the Fabricated-claims family to sourcing. Strike the delivered-work exit. Close the dangling references the removals leave, and state in the analysis-families list where the relocated questions now live, so the plan stage's citation into this page still resolves. |
| **Alternatives Considered & Why Discarded** | (a) Keep the families and scope them — discarded: the observed drift is not that these questions are asked too widely but that the spec stage asks them at all; scoping by judgment is the wording the deck already carries and the drift shows it did not hold. (b) Duplicate the families into the plan stage's criteria source — discarded: the plan stage already states a Feasibility class and a negative-space family; duplicating them creates two bars for one question. (c) Leave the delivered-work exit in place — discarded: it is the one clause in this source that lets a spec review execute implementation-completion evidence, which is the behavior the developer named. |
| **Key Design Decisions** | DEC-1: the removals are complete rather than scoped — a family left in the source with a narrower subject is a family the spec stage still applies. DEC-2: the plan stage's existing entries carry the relocated questions rather than new entries beside them, so one question has one home. DEC-3: the Fabricated-claims family is narrowed by deleting its conditioning on verification against the implementation tree, leaving the cited-source requirement it always had. DEC-4: the delivered-work exit is struck whole rather than re-scoped; no re-scoped form of it belongs in a spec review. DEC-5: the analysis-families list states where the relocated questions now live, because the plan stage's criteria source cites that list. |
| **User Intent / Original Prompt** | Developer statement, 2026-12-17, verbatim: "the spec writer appears to have been damaged or lobotomized. creating specs now descends into checking bytes, checking this, checking that, running tests, doing full code-base sweeps for non-relevant items for the spec, doing other non-spec work. brainstorm a fix spec." and "always dispatch sub-agents with a narrow scope so that unbounded work does not happen." |

## Not Included

- The plan stage's criteria source, which is the relocated questions' destination — Part 3.
- The spec card's cap, prohibitions, and charter — Part 1.
- The spec structure standard — Part 4.
- The criteria source's defect classes, its verdict contract, its Extraction-completeness walk, its Repo-boundary containment, and its Criteria invariance section: the change removes four analysis families and one prong, and narrows one family; it does not restructure the source.

## Requirements

- **R-1 (removals):** The criteria source's analysis-families list SHALL state no Feasibility family, no Research adequacy family, and no Blast radius family; its Negative-space check section SHALL state no negation-claim exhaustiveness prong.
- **R-2 (no dangling references):** The removal SHALL leave no reference to what was removed: the Fabricated-claims family's reference to the exhaustiveness question and the Negative-space check's stated count of its own question classes SHALL be amended to match the removal; the analysis-families list SHALL state where the relocated questions are now stated.
- **R-3 (fabricated claims narrowed):** The Fabricated-claims family SHALL condition on the absence of a cited source, and SHALL NOT condition on verification against the implementation tree.
- **R-4 (delivered-work exit struck):** The criteria source SHALL NOT contain a clause, in any section, that lets a validation cycle exit, or reconcile the owning ticket, on the basis of executed evidence showing that the owning issue's deliverables are already delivered.

## Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | The criteria source's analysis-families list states none of the three removed families, and its Negative-space check section states no exhaustiveness prong. | structural | read both sections of `skills/spec/references/validation-standards.md` at the changed tip |
| SC-2 | No sentence in the criteria source refers to the removed exhaustiveness prong, the Negative-space check's stated count of its question classes equals the number of classes it lists, and the analysis-families list states where the relocated questions are now stated. | structural | read the criteria source at the changed tip and confirm all three |
| SC-3 | The Fabricated-claims family conditions on the absence of a cited source and names no verification against the implementation tree. | structural | read the Fabricated-claims family at the changed tip |
| SC-4 | No clause in the criteria source lets a validation cycle exit, or reconcile the owning ticket, on executed evidence that the owning issue's deliverables are already delivered. | structural | read the whole criteria source at the changed tip end to end |

## Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| `skills/spec/references/validation-standards.md` (analysis-families list, Fabricated-claims family, Negative-space check section, Loop section) | Edit target of R-1, R-2, R-3, R-4 | satisfied (at-tip checkout) |
| `skills/plan/references/plan-validation-standards.md` | The relocated questions' destination — Part 3; the pointer sentence R-2 requires names it | pending (Part 3) |
| Umbrella `#2851` | The seams this part builds on — the four-file set, the per-part ownership, the ordering constraint | satisfied |

## Traceability

| Requirement | SCs |
|-------------|-----|
| R-1 | SC-1 |
| R-2 | SC-2 |
| R-3 | SC-3 |
| R-4 | SC-4 |

## Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| `skills/spec/references/validation-standards.md` | deck reference | analysis families lines 140–225; Negative-space check lines 227–255; Loop section lines 298–405 | read, dated 2026-12-17 — the Feasibility family at lines 185–190, Research adequacy at 203–206, Blast radius at 207–210, the exhaustiveness prong at 239–241, the Fabricated-claims family at 169–176, and the delivered-work exit at 305–310 |
| `skills/plan/references/plan-validation-standards.md` | deck reference | Feasibility defect class 9, lines 47–49; plan-side negative-space analysis family, lines 90–114 | read, dated 2026-12-17 — the plan side already states a Feasibility class and a negative-space family, and neither carries the exhaustiveness prong |
| `.issues/2848/audit/validation.yaml` | store artifact | the validation rounds | read, dated 2026-12-17 — "exhaustiveness yes (independent tip-wide grep corroborated both deck-wide claims)" |

## Cost Frame

| SC | Acting on the verification costs | Skipping it costs |
|----|-------------------------------|--------------------|
| SC-1 | two section reads | the three families and the prong stay spec-stage duties, so the drift survives the change |
| SC-2 | one whole-file read | the removals leave dangling references and a false count, and the plan stage's citation resolves to nothing |
| SC-3 | one family read | the Fabricated-claims family keeps sending reviewers into the implementation tree |
| SC-4 | one whole-file read | the spec loop keeps executing implementation-completion evidence inside a spec review |

## Edge Cases

- **Condition:** the removals leave the plan stage's criteria source's citation into the analysis-families list pointing at a list that no longer names those families. **Expected behavior:** the analysis-families list states where the relocated questions now live. **Resolution:** R-2's pointer sentence; Part 3 states the questions.
- **Condition:** the Feasibility family carries a second prong about criteria that are each satisfiable alone but jointly impossible. **Expected behavior:** that prong moves with the family. **Resolution:** Part 3 states question (a) with both prongs.

## Completion Gate

Every SC passes before the deliverable is complete — partial implementation is not permitted. If any SC fails, the whole change is incomplete and the deliverable does not proceed to the PR boundary.

🤖 OpenCode (minimax-m3.1-flash) ✏️ draft
