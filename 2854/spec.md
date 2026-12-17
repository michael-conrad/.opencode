# [SPEC] Part 3 — Plan criteria source: the relocated questions' new home

## Intent and Executive Summary

| Field | Content |
|-------|---------|
| **Problem Statement** | The Feasibility, Research adequacy, and Blast radius analysis families, and the negative-space exhaustiveness prong, are being removed from the spec stage's criteria source (Part 2). Without a new home they are lost from the deck: the plan stage is where a criterion binds to a concrete instrument, and where an impact enumeration and a feasibility question belong. |
| **Root Cause / Motivation** | The plan stage's criteria source already states a Feasibility defect class and a plan-side negative-space analysis family, but neither carries the questions in the form they had at the spec stage — the Feasibility class states the nonexistent-surface prong without the jointly-impossible-criteria-set prong, and the negative-space family states three members none of which is the exhaustiveness question. The plan card's rule 6 and the verify card's rule 9 both name this source as the criteria set for plan audits, so it is the source a plan's own questions belong in. |
| **Approach Chosen** | State the four questions in the plan stage's criteria source, each with every element it names, and place them in that source's own entries — the Feasibility defect class and the negative-space analysis family — so one question has one home and no second entry competes with them. |
| **Alternatives Considered & Why Discarded** | (a) Add four new entries beside the source's existing ones — discarded: a second Feasibility entry in one criteria source is two bars for one question, and the plan reviewer would apply both. (b) Keep the families in the spec stage's source and cite them from here — discarded: Part 2's premise is that the spec stage no longer applies these questions, and a copy the plan stage cites is a copy that drifts. (c) State the questions as prose outside the source's structure — discarded: the source's defect-class and family structure is what its reviewer reads, and prose outside it is what the spec stage's own structure standard forbids. |
| **Key Design Decisions** | DEC-1: the questions are stated as questions with their elements, not as restatements of the families they replace — the family names carry judgment the plan stage's own entries must own. DEC-2: question (a) keeps both of its prongs, so the jointly-impossible-criteria-set check is not lost in the move. DEC-3: question (d) joins the negative-space family as a member rather than a fourth sibling, because it is a negative-space question. DEC-4: no second entry carries either question, so the plan reviewer applies one bar per question. |
| **User Intent / Original Prompt** | Developer statement, 2026-12-17, verbatim: "the spec writer appears to have been damaged or lobotomized. creating specs now descends into checking bytes, checking this, checking that, running tests, doing full code-base sweeps for non-relevant items for the spec, doing other non-spec work. brainstorm a fix spec." and "always dispatch sub-agents with a narrow scope so that unbounded work does not happen." |

## Not Included

- The spec stage's criteria source, which carries the removals and the pointer sentence — Part 2.
- The spec card and the spec structure standard — Parts 1 and 4.
- The plan stage's own defect classes and analysis families other than the Feasibility class and the negative-space family: this part states the four relocated questions in their existing homes; it does not restructure the source.

## Requirements

- **R-1 (the questions):** The plan stage's criteria source SHALL state each of the four relocated questions, each with every element it names: (a) does the change reference files, functions, libraries, or capabilities that do not exist, or does it state a set of criteria that are each satisfiable alone but jointly impossible; (b) were the alternatives bearing on the design ruled out, and were the current-state claims verified against the code as it stands now; (c) is the change's impact enumeration complete; (d) is every negation claim's exhaustiveness verified by its evidence.
- **R-2 (their homes):** The questions SHALL be stated in the source's own entries: question (a) in its Feasibility defect class, which SHALL carry both of its prongs; question (d) as a member of its negative-space analysis family. The source SHALL state no further entry carrying question (a) or question (d).
- **R-3 (the citation):** The source's citation to the spec-side analysis families SHALL resolve to the spec-side analysis-families list, and that list SHALL state where the four questions are now stated.

## Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | The plan stage's criteria source states every element of each of the four questions — question (a) with both its prongs, question (b) with both its elements, and questions (c) and (d) as stated. | structural | read `skills/plan/references/plan-validation-standards.md` at the changed tip and confirm each element |
| SC-2 | The Feasibility defect class carries both of question (a)'s prongs, the negative-space analysis family carries question (d) as a member, and no further entry carries either question. | structural | read both entries and count the entries carrying each question; each count is one |
| SC-3 | The source's analysis-families citation resolves to the spec-side analysis-families list, and that list states where the four questions are now stated. | structural | read the citation, read its resolved target, and confirm the statement is there |

## Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| `skills/plan/references/plan-validation-standards.md` (Feasibility defect class, negative-space analysis family) | Edit target of R-1, R-2 | satisfied (at-tip checkout) |
| `skills/spec/references/validation-standards.md` (analysis-families list) | The citation's target; its pointer sentence is Part 2's | pending (Part 2) |
| `skills/plan/SKILL.md`, `skills/verify/SKILL.md` | This file's consumers; neither is edited, and neither cites a provision this part changes | satisfied (at-tip checkout) |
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
| `skills/plan/references/plan-validation-standards.md` | deck reference | Feasibility defect class 9, lines 47–49; plan-side negative-space analysis family, lines 90–114; the analysis-families citation at line 94 | read, dated 2026-12-17 — the Feasibility class states "the plan references files, functions, libraries, or capabilities that do not exist, or sequences work against surfaces its own RED steps show are absent", carrying neither prong of the spec-stage question (a) nor its second element; the negative-space family states three members, none of them the exhaustiveness question |
| `skills/plan/SKILL.md` | deck card | rule 7, lines 62–66 — this file is the criteria set for plan validation | read, dated 2026-12-17 |
| `skills/verify/SKILL.md` | deck card | rule 9, lines 128–134 — this file is the criteria set for plan audits | read, dated 2026-12-17 |

## Cost Frame

| SC | Acting on the verification costs | Skipping it costs |
|----|-------------------------------|--------------------|
| SC-1 | one file read | the four questions are lost from the deck with the spec stage's removals, and the plan stage inherits none of them |
| SC-2 | one file read | a plan reviewer applies two entries for one question, or the jointly-impossible-criteria-set prong is lost |
| SC-3 | one citation read and one section read | the plan source's citation resolves to a list that names no home for the questions |

## Edge Cases

- **Condition:** the source's citation into the spec-side analysis-families list names families the spec side no longer states. **Expected behavior:** the spec-side list states where the questions now live, and this source's questions are stated in its own entries. **Resolution:** R-3 with Part 2's pointer sentence.
- **Condition:** a question's elements would need a second home to be complete. **Expected behavior:** the question's elements are stated inside the entry that carries the question, not in an entry beside it. **Resolution:** R-2.

## Completion Gate

Every SC passes before the deliverable is complete — partial implementation is not permitted. If any SC fails, the whole change is incomplete and the deliverable does not proceed to the PR boundary.

🤖 OpenCode (minimax-m3.1-flash) ✏️ draft
