# [SPEC] Part 1 — Spec card: cap the spec stage's reads, state its prohibitions, bound the validation dispatch

## Intent and Executive Summary

| Field | Content |
|-------|---------|
| **Problem Statement** | The spec card that owns the spec stage states no boundary on the writing session's reads and gives the validation dispatch a charter with no prohibition. A spec-writing session therefore searches the codebase for facts its requirements never named, and its fresh-context reviewer adjudicates the spec by executing commands against the implementation tree — `git show` on an implementation branch, `git diff --name-only` against it, `git log -S` history archaeology. This part fixes the card's share of the drift; the pricing of harness runs and byte-exact checks (Parts 2 and 4) and the families that ask for codebase answers (Part 2) are separate parts. |
| **Root Cause / Motivation** | `skills/spec/SKILL.md` carries no work boundary. Its rule 7 applies the criteria source to the draft before any dispatch runs, and dispatches a reviewer whose charter names no prohibition — so both the writer and the reviewer are free to run whatever check the criteria suggest. The deck already carries the doctrine the card lacks: the `dispatch-allocation` card's atomic units and the floor's dispatched-scope bounds. The spec card never binds them to its own stage. |
| **Approach Chosen** | State the cap in the spec card: the writing session reads only what the requirements name, plus the stage's governing documents and the spec's own named dependencies; a fact it does not hold is obtained by one bounded dispatch, and the fact's own source then enters the in-scope set. State the matching prohibitions, with the two carve-outs the card's own duties require. Give the validation dispatch a reviewer charter that forbids running the deliverable and reading the implementation tree, and a prompt that carries three fields and nothing else. Leave the card's existing duties intact. |
| **Alternatives Considered & Why Discarded** | (a) State the boundary only in the criteria source — discarded: the writer reads the card, and the card's rule 7 is what sends the writer into the criteria source in the first place. (b) Bound the dispatch by prompt alone — discarded: the writer's own pre-dispatch pass applies the criteria before any prompt exists, so prompt-only repair leaves the writer unbounded. (c) Leave the charter to the verify card's shape — discarded: the verify card's reviewer is a different actor deciding a different thing; the spec-stage validation dispatch needs its own charter. |
| **Key Design Decisions** | DEC-1: the cap's in-scope set is a closed list — the requirements' own files, the stage's three governing documents, and the spec's Dependencies-named files — so a reader can decide membership without judgment; the tradeoff is that a spec whose subject is the deck's own content must name the deck files it needs as requirements or dependencies rather than sweeping to find them. DEC-2: a fact obtained by a bounded dispatch enters the in-scope set under the source it names, so the route does not become a widening hole; the tradeoff is that the source a fact names is read without the requirement's author having named it first. DEC-3: the prohibition list and the cap are two faces of one rule — the cap names what may be read, the prohibition names what may not be run; the tradeoff is that the card now states two rules over the same session, and a reader must apply both. DEC-4: the reviewer charter lives in the card that owns the dispatch, so the session that runs the dispatch loads it; the tradeoff is that the charter's prohibitions bind only this dispatch, and the verify card's reviewer is governed by its own charter. |
| **User Intent / Original Prompt** | Developer statement, 2026-12-17, verbatim: "the spec writer appears to have been damaged or lobotomized. creating specs now descends into checking bytes, checking this, checking that, running tests, doing full code-base sweeps for non-relevant items for the spec, doing other non-spec work. brainstorm a fix spec." and "or the agent is over-loading the sub-agent with excessive context and not providing correctly narrowly scoped instructions." and "always dispatch sub-agents with a narrow scope so that unbounded work does not happen." |

## Not Included

- The criteria source's content — Part 2. The plan stage's criteria source — Part 3. The spec structure standard — Part 4.
- The cap and the prohibitions state what the spec stage may read and run. They say nothing about the card's existing duties, which R-4 preserves.

## Requirements

- **R-1 (research cap):** The spec card SHALL state a cap on the writing session's reads: the session reads only the files, symbols, and documents the requirements themselves name, together with the stage's governing documents — the spec card, the spec structure standard, and the spec stage's criteria source — and the files the spec's own Dependencies section names. A codebase question the session cannot answer from a named source SHALL be answered by naming the source, never by widening the search; where the named source does not answer the question, or where no source is named yet, the session obtains the fact by dispatching one bounded question to a scoped sub-agent whose scope names that question, and the fact's own source then enters the in-scope set. The cap SHALL bind a spec whose subject is the deck's own content as it binds any other.
- **R-2 (prohibitions):** The spec card SHALL state the writing session's prohibitions as a named list: the session SHALL NOT execute a verification instrument, compare against an implementation branch, run history archaeology, or sweep the codebase for code and files. The prohibition SHALL NOT reach the spec card's search-before-filing mandate, and a scoped sub-agent dispatched under R-1 SHALL be bound by the same list for its one named question, except that it may read the files that question names.
- **R-3 (reviewer charter and bounded prompt):** The spec card's rule-7 dispatch paragraph SHALL carry a reviewer charter: the dispatch's subject is the artifact under review, and the reviewer reads that artifact and the files it names, and executes no check that runs the deliverable under specification; the reviewer SHALL NOT read a branch carrying an implementation, run history archaeology, or sweep the repository; a codebase question the reviewer cannot answer from the artifact's own citations SHALL be reported as a finding against the artifact's sourcing. The same paragraph SHALL state the validation dispatch's bounded prompt, carrying exactly three fields — the artifact path, the in-scope criteria, and the provenance field, where the in-scope criteria are the criteria from the criteria source that the dispatch applies to the artifact under review, named by their class or section — and carrying none of the whole standards page, store contents, or repository material.
- **R-4 (preservation):** The change SHALL NOT alter the spec card's rule-1 scope-creep guard, its rule-4 subject-matter and byte-exactness paragraphs, its single-repo scope rule, or its search-before-filing mandate. *(the card's existing duties survive the edit; the cap and the prohibitions are added beside them, not in place of them.)*

## Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | The spec card states the research cap: the in-scope set (the requirements' files, the stage's governing documents, and the spec's Dependencies-named files), the name-the-source disposition, and the bounded-dispatch route with the fact's own source entering the in-scope set. | structural | read `skills/spec/SKILL.md` at the changed tip and confirm the cap clause states all of them |
| SC-2 | The spec card states the four prohibitions — no instrument execution, no implementation-branch comparison, no history archaeology, no codebase sweep. | structural | read `skills/spec/SKILL.md` at the changed tip and confirm the prohibition clause names all four |
| SC-3 | The spec card states that the prohibition does not reach the search-before-filing mandate, and that a sub-agent dispatched under the cap is bound by the same list for its one named question. | structural | read the prohibition clause at the changed tip and confirm both qualifications |
| SC-4 | The spec card's rule-7 dispatch paragraph states the charter's four prohibited actions and the sourcing-not-research disposition. | structural | read rule 7 at the changed tip and confirm the charter clause |
| SC-5 | The spec card's rule-7 dispatch paragraph states the bounded prompt's three fields and its three exclusions. | structural | read the prompt clause at the changed tip and confirm all six |
| SC-6 | The spec card's rule-1 scope-creep guard, rule-4 subject-matter and byte-exactness paragraphs, single-repo scope rule, and search-before-filing mandate are stated at the changed tip exactly as they were at the pre-change tip. | structural | the change branch's diff against the base commit, read against those four provisions; confirm no line of any of them is changed |

## Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| `skills/spec/SKILL.md` (rule 7 and its dispatch paragraph; the new research-cap clause and prohibition clause) | Edit target of R-1, R-2, R-3 | satisfied (at-tip checkout) |
| `skills/spec/SKILL.md` (rule 1, rule 4's subject-matter and byte-exactness paragraphs, the single-repo scope rule, the search-before-filing mandate) | The provisions R-4 preserves | satisfied (at-tip checkout) |
| `skills/spec/references/validation-standards.md` | The stage's criteria source, which the cap names and the charter bounds; its content is Part 2's | satisfied (at-tip checkout) |
| `skills/spec/references/spec-structure-standards.md` | The stage's governing document the cap names; its content is Part 4's | satisfied (at-tip checkout) |
| `skills/dispatch-allocation/SKILL.md` | The deck's existing atomic-unit doctrine the bounded dispatch carries | satisfied (at-tip checkout) |
| `.issues/2848/audit/validation.yaml`, `.issues/2845/audit/validation.yaml`, `.issues/2843/audit/validation.yaml` | The observed failures the Problem Statement rests on; inside R-1's in-scope set by this Dependencies entry | satisfied (at-tip checkout) |
| Umbrella `#2851` | The seams this part builds on — the four-file set, the per-part ownership, the ordering constraint | satisfied |

## Traceability

| Requirement | SCs |
|-------------|-----|
| R-1 | SC-1 |
| R-2 | SC-2, SC-3 |
| R-3 | SC-4, SC-5 |
| R-4 | SC-6 |

## Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| `skills/spec/SKILL.md` | deck card | rules 1–7, lines 25–191; rule 7's dispatch paragraph | read, dated 2026-12-17 |
| `skills/spec/references/validation-standards.md` | deck reference | section headings: Verdict contract 13, Defect classes 45, Analysis families 140, Negative-space check 227, Extraction-completeness walk 256, Repo-boundary containment 280, Loop 298, Criteria invariance 406 | read, dated 2026-12-17 |
| `skills/spec/references/spec-structure-standards.md` | deck reference | §1–§11 | read, dated 2026-12-17 |
| `skills/dispatch-allocation/SKILL.md` | deck card | unit sizing and the atomic-unit bound | read, dated 2026-12-17 |
| `.issues/2848/audit/validation.yaml` | store artifact | the validation rounds | read, dated 2026-12-17 — "exhaustiveness yes (independent tip-wide grep corroborated both deck-wide claims)" |
| `.issues/2845/audit/validation.yaml` | store artifact | the validation record's `executed_instruments` | read, dated 2026-12-17 — the reviewer ran `git show` and `git diff --name-only` against the implementation branch |
| `.issues/2843/audit/validation.yaml` | store artifact | the validation record's adjudication block | read, dated 2026-12-17 — the reviewer ran `git log -S` history archaeology |

## Cost Frame

| SC | Acting on the verification costs | Skipping it costs |
|----|-------------------------------|--------------------|
| SC-1 | one section read | a spec card that states no cap, leaving the writing session free to sweep the codebase |
| SC-2 | one section read | the prohibitions stay unstated, so the cap has no negative form |
| SC-3 | one section read | the carve-outs are unstated, and the card's own duties and the dispatch route are read as forbidden |
| SC-4 | one section read | the reviewer keeps researching instead of reporting, unbounded by any charter |
| SC-5 | one section read | the dispatch prompt keeps carrying the whole page, the store, and the repository |
| SC-6 | the change branch's diff, read against the four named provisions | the card's existing duties erode silently under an edit that adds clauses beside them |

## Edge Cases

- **Condition:** the writer needs a fact the requirements do not name and no source is named yet. **Expected behavior:** the session dispatches one bounded question naming that fact and does not widen its own search. **Resolution:** R-1's bounded-dispatch route; the returned fact names its own source, which the cap then governs.
- **Condition:** the reviewer cannot verify a claim from the artifact's cited sources. **Expected behavior:** the reviewer reports a finding against the artifact's sourcing and does not go research the claim. **Resolution:** R-3's sourcing-not-research disposition.
- **Condition:** a spec's subject is the deck's own content, so the enumeration it needs reaches the deck. **Expected behavior:** the cap binds it as it binds any other spec, and the enumeration is a bounded read of the files its requirements name. **Resolution:** R-1's last clause.

## Completion Gate

Every SC passes before the deliverable is complete — partial implementation is not permitted. If any SC fails, the whole change is incomplete and the deliverable does not proceed to the PR boundary.

🤖 OpenCode (minimax-m3.1-flash) ✏️ draft
