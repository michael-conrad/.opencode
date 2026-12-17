# [SPEC] Spec stage stays at named-file grounding — bounded research, no execution, reviewer charter

## Intent and Executive Summary

| Field | Content |
|-------|---------|
| **Problem Statement** | Spec-writing sessions perform implementation verification instead of specifying. Their success criteria price harness runs and byte-exact diff checks as spec-stage work, and their fresh-context reviewers adjudicate the spec by executing commands against the implementation tree — `git show` on an implementation branch, `git diff --name-only` against it, `git log -S` history archaeology, tip-wide greps to corroborate repository-wide negation claims. The spec stage's job — stating what must be true — is displaced by work the plan, implement, and verify stages own. |
| **Root Cause / Motivation** | The spec card's criteria set makes codebase inspection and instrument execution a spec-stage duty. In `skills/spec/references/validation-standards.md`, the Feasibility family asks whether the spec references files, functions, libraries, or capabilities that do not exist in the codebase it targets; Research adequacy asks whether alternatives were ruled out and whether current-state claims were verified against the code as it stands now; Blast radius asks whether the change's impact enumeration is complete. The Negative-space check's negation-claim exhaustiveness prong asks whether every negation claim's exhaustiveness is verified by its evidence — and the evidence that answers it is, in practice, a repository-wide search, which is what the `#2848` reviewer ran ("independent tip-wide grep corroborated both deck-wide claims"). Fabricated claims conditions on a current-state assertion "never checked against the artifact or code it describes". The spec card's rule-7 pre-dispatch pass applies that whole page to the draft before any dispatch runs, so every one of those duties falls to the writing session; the fresh-context reviewer then applies the same page, and its charter names no boundary against doing the research itself. The stage has no stated work boundary, so "specify" is read as "specify, and prove". |
| **Approach Chosen** | Cap the spec stage at named-file grounding. The spec session reads only the files, symbols, and documents its own requirements name; a codebase question it cannot answer from a named source is answered by naming the source, never by widening the search. The three codebase-inspecting analysis families and the negative-space exhaustiveness prong move to the plan stage, where a criterion binds to a concrete instrument and the impact enumeration belongs. The Fabricated-claims family narrows from "verified against the code" to "carries a cited source". The rule-7 pre-pass applies the spec-stage criteria subset only. The reconciliation clause that lets a spec-validation cycle execute evidence of already-delivered work is struck. The validation dispatch gains an explicit reviewer charter and a bounded prompt, and the spec-stage instrument requirement narrows to instrument shape. |
| **Alternatives Considered & Why Discarded** | (a) Relocate the displaced verification entirely to the plan stage — discarded: a requirement naming a function that does not exist is broken at spec time, not plan time; deferring it lets a spec through whose criteria cannot be built, and the plan then discovers what the spec should have. (b) Keep every check in the spec stage and merely bound their scope with "reasonable" or "scoped" wording — discarded: the deck already carries that kind of wording ("scoped", "bounded", "proactive check at every dispatch") and the drift observed in `#2848`, `#2845`, and `#2843` shows it did not hold; a cap phrased as a named set of sources is checkable, a cap phrased as a judgment is not. (c) Leave the criteria families alone and fix only the dispatch prompt — discarded: the writer's own rule-7 pass applies the families before any dispatch exists, so prompt-only repair leaves the writer doing the work. (d) Reduce the SC instrument column to free text — discarded: the column is what makes a criterion decidable; the fix is what the column carries, not its removal. |
| **Key Design Decisions** | DEC-1: the boundary is drawn at *named-file grounding* rather than at *no research* — the spec author still confirms that what the requirements name exists, because that is the spec author's job; what the spec author does not do is widen the search. DEC-2: the families move rather than disappear — the plan stage already binds criteria to instruments, so impact enumeration, feasibility of the approach, alternatives-weighing, and negative-space exhaustiveness land where the instrument is chosen. DEC-3: the reviewer charter makes unanswerable codebase questions *findings against the spec's sourcing* rather than research tasks, which keeps the reviewer inside its charter without weakening the criteria set. DEC-4: the struck reconciliation clause goes entirely rather than being re-scoped — it is implement/verify-stage work, and no re-scoped form of it belongs in a spec review. DEC-5: the change is deck-content only; the criteria-source change lands through the deck governance path and a human-merged pull request. DEC-6: the changed file set is a closed enumeration of four files, and every cross-reference this change must keep resolving is resolved inside that set — the change never requires a citing page to be edited. DEC-7: each relocated family's question is enumerated in this spec, so "the scope it held at the spec stage" is a decidable comparison. DEC-8: every success criterion in this spec asserts the content of a deck file, so every criterion is classed `structural` — the class vocabulary distinguishes a runtime effect from content, and none of these criteria asserts a runtime effect. DEC-9: R-1 governs the writing session's own reads; R-9 governs how a needed fact is obtained when the session does not hold it. They are complementary, not competing. DEC-10: the reviewer charter's host is the spec card's rule-7 dispatch paragraph — the card that owns the dispatch — so the charter is loaded by the session that runs the dispatch. |
| **User Intent / Original Prompt** | Developer statement, 2026-12-17, verbatim: "the spec writer appears to have been damaged or lobotomized. creating specs now descends into checking bytes, checking this, checking that, running tests, doing full code-base sweeps for non-relevant items for the spec, doing other non-spec work. brainstorm a fix spec." and "or the agent is over-loading the sub-agent with excessive context and not providing correctly narrowly scoped instructions." and "always dispatch sub-agents with a narrow scope so that unbounded work does not happen." |

## Not Included

- No change to the `plan`, `implement`, or `verify` cards' own criteria sets: the shared criteria source they cite keeps its identity, its section structure, and every provision they cite; what changes is the content of four analysis families inside it, and the relocation target's own copy.
- No change to the success-criteria table's Instrument column's existence, header, or column set: the column stays; what the spec states in it changes from a concrete check to an instrument shape.
- No change to the spec card's rule-1 scope-creep guard, its rule-4 subject-matter discipline and byte-exactness rules, its single-repo scope rule, its search-before-filing mandate, or any section of the spec structure standard other than its §4.
- No retroactive conversion of existing store artifacts: specs already filed keep their shape (spec structure standard §11 adoption posture).
- No change to the `explore` card, the `dispatch-allocation` card, or the floor's dispatched-scope bounds: the narrow-dispatch discipline they already carry is applied here, not re-legislated.
- No mechanical enforcement of the new cap: the cap is intent-decidable, and a scripted check on intent is the deck's founding defect.

## Requirements

- **R-1:** The spec card SHALL state a research cap for the spec stage: the writing session reads only the files, symbols, and documents the requirements themselves name; a codebase question the session cannot answer from a named source SHALL be answered by naming the source, never by widening the search. *(derives from the developer's "doing full code-base sweeps for non-relevant items for the spec".)*
- **R-2:** The spec stage's success-criteria requirement — the spec structure standard's §4 and the spec card's rule 4 — SHALL require each instrument to name the shape of the check (runtime behavioral, fact-decidable structural, or artifact-content) and the subject it observes, and SHALL NOT require or permit an instrument that executes the deliverable under specification or that prices such execution in the cost frame; a fact check over files the artifact names remains a permitted structural instrument; the standard's existing "never prose recall" prohibition SHALL be retained unchanged. *(derives from the developer's "running tests" and "checking bytes".)*
- **R-3:** The spec stage's analysis-families list SHALL state no Feasibility family, no Research adequacy family, and no Blast radius family; the Negative-space check section SHALL state no negation-claim exhaustiveness prong; the plan stage's criteria source SHALL state each of the four, at the scope it held at the spec stage — each stated as the question it asks: (a) does the change reference files, functions, libraries, or capabilities that do not exist; (b) were the alternatives bearing on the design ruled out, and were the current-state claims verified against the code as it stands now; (c) is the change's impact enumeration complete; (d) is every negation claim's exhaustiveness verified by its evidence. The plan stage's criteria source's own Feasibility class and negative-space family are the instances that carry questions (a) and (d); no second Feasibility or negative-space entry is added there. *(derives from the observed drift; the relocation target is the stage that binds criteria to instruments.)*
- **R-4:** The Fabricated-claims family SHALL condition on the absence of a cited source rather than on verification against the implementation tree. *(derives from the observed reviewer behavior of running `git show` and `git log -S` to adjudicate a spec.)*
- **R-5:** The spec card's rule-7 pre-dispatch pass SHALL apply the spec-stage criteria subset and SHALL NOT apply the full standards page. *(derives from the observed writer-side drift: the writer runs the same codebase-inspecting families the reviewer then runs.)*
- **R-6:** The spec card's rule-7 dispatch paragraph SHALL carry a reviewer charter: the reviewer reads the artifact and the files the artifact names, and executes no check that runs the deliverable under specification; the reviewer SHALL NOT read an implementation branch, run history archaeology, or sweep the repository; a codebase question the reviewer cannot answer from the artifact's own citations SHALL be reported as a finding against the artifact's sourcing. *(derives from the developer's "over-loading the sub-agent with excessive context and not providing correctly narrowly scoped instructions".)*
- **R-7:** The spec card SHALL state the validation dispatch's bounded prompt: the artifact path, the in-scope criteria, and the provenance field; the prompt SHALL NOT carry the whole standards page, store contents, or repository material. *(same derivation as R-6.)*
- **R-8:** The spec stage's criteria source SHALL NOT contain a clause that lets a validation cycle exit, or reconcile the owning ticket, on the basis of executed evidence showing that the owning issue's deliverables are already delivered. *(derives from the observed drift: implementation-completion evidence is executed inside a spec review.)*
- **R-9:** A fact the writing session needs and does not hold, and that the requirements do not name a source for, SHALL be obtained by dispatching one bounded question to a scoped sub-agent whose scope names that question, and the session SHALL NOT widen its own search to find it. *(derives from the developer's "always dispatch sub-agents with a narrow scope so that unbounded work does not happen"; the counterpart of R-1's name-the-source disposition.)*
- **R-10:** The spec card SHALL state the spec stage's prohibitions as a named list: the spec stage SHALL NOT execute a verification instrument, compare against an implementation branch, run history archaeology, or perform a repository-wide sweep. *(the prohibition form of R-1, stated in the deck's negation vocabulary; derives from the same developer statements.)*
- **R-11 (behavior preservation):** The change MUST NOT alter the existence, header, or column set of the success-criteria table's Instrument column; the change MUST NOT alter the spec card's rule-1 scope-creep guard, the spec card's rule-4 subject-matter discipline and its byte-exactness rules, the spec card's single-repo scope rule, the spec card's search-before-filing mandate, or any section of the spec structure standard other than its §4; the changed file set SHALL be exactly `skills/spec/SKILL.md`, `skills/spec/references/validation-standards.md`, `skills/spec/references/spec-structure-standards.md`, and `skills/plan/references/plan-validation-standards.md`. *(preservation criterion: the spec card's existing disciplines survive the narrowing.)*
- **R-12:** Every cross-reference into the spec stage's criteria source SHALL resolve at the changed tip, and its resolution SHALL lie inside the four-file set R-11 enumerates: the `plan` card, the `verify` card, and the `issues` card each name the shared page by its function, and the shared page keeps every provision they are cited for — the `verify` card and the plan stage's criteria source cite its §Loop recovery rule, and §Loop keeps that rule; the plan stage's criteria source's citation to the spec-side analysis families names the plan stage's own statements of the four questions, and its citations to the spec-side omission question and to §Loop resolve to provisions the shared page retains. No citing page outside the four-file set is edited. *(derives from the shared-source blast radius: the criteria source is consumed by four other pages.)*
- **R-13:** The amended content SHALL be confined to the sections this spec names: `skills/spec/SKILL.md` — rule 4's instrument-requirement sentence, rule 7 (which carries the reviewer charter), and the new research-cap clause, prohibition clause, and dispatch-prompt clause; `skills/spec/references/validation-standards.md` — the analysis-families list, the Fabricated-claims family, the Negative-space check section, and the reconciliation clause within the Loop section; `skills/spec/references/spec-structure-standards.md` — §4 only; `skills/plan/references/plan-validation-standards.md` — the Feasibility defect class, the analysis-families section, and the citation to the spec-side analysis families. *(fixes the comparison set the confinement criterion is decided against.)*

## Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | The spec card states a research cap whose in-scope set is the files, symbols, and documents the requirements name, and states that a codebase question not answerable from a named source is answered by naming the source. | structural | read `skills/spec/SKILL.md` at the changed tip; confirm a cap clause states the named-source set and the name-the-source disposition |
| SC-2 | The spec card states the spec stage's prohibition list — no instrument execution, no implementation-branch comparison, no history archaeology, no repository-wide sweep. | structural | read `skills/spec/SKILL.md` at the changed tip; confirm a prohibition clause names all four |
| SC-3 | The spec card's rule-7 dispatch paragraph states the reviewer charter's prohibited actions — executing a check that runs the deliverable, reading an implementation branch, running history archaeology, sweeping the repository — and the sourcing-not-research disposition. | structural | read `skills/spec/SKILL.md` rule 7 at the changed tip against R-6's prohibited actions and its disposition |
| SC-4 | The dispatch-prompt clause states the prompt's field list — the artifact path, the in-scope criteria, the provenance field — and its exclusions — the whole standards page, store contents, repository material. | structural | read the dispatch-prompt clause at the changed tip against R-7 |
| SC-5 | The spec card's rule-7 pass names the spec-stage criteria subset. | structural | read `skills/spec/SKILL.md` rule 7 at the changed tip; confirm it names a subset rather than the whole page |
| SC-6 | No instruction to apply the whole standards page survives in the spec card's rule-7 pass. | structural | read `skills/spec/SKILL.md` rule 7 at the changed tip and confirm no such instruction remains |
| SC-7 | The spec stage's analysis-families list states no Feasibility family. | structural | read the analysis-families list in `skills/spec/references/validation-standards.md` at the changed tip; confirm no Feasibility entry is stated there |
| SC-8 | The spec stage's analysis-families list states no Research adequacy family. | structural | read the analysis-families list at the changed tip; confirm no Research adequacy entry is stated there |
| SC-9 | The spec stage's analysis-families list states no Blast radius family. | structural | read the analysis-families list at the changed tip; confirm no Blast radius entry is stated there |
| SC-10 | The Negative-space check section states no negation-claim exhaustiveness prong. | structural | read the Negative-space check section at the changed tip and confirm the prong is absent |
| SC-11 | The Fabricated-claims family conditions on the absence of a cited source and no longer conditions on verification against the implementation tree. | structural | read the Fabricated-claims family at the changed tip |
| SC-12 | No clause in the spec stage's criteria source lets a validation cycle exit, or reconcile the owning ticket, on executed evidence that the owning issue's deliverables are already delivered. | structural | read the Loop section at the changed tip end to end and confirm the reconciliation exit is absent; corroborate with a grep for "already delivered" and "delivered on trunk" over the same file, both zero matches |
| SC-13 | The spec structure standard's §4 requires each instrument to name the check's shape and the subject it observes, and neither requires nor permits an instrument that executes the deliverable under specification or prices such execution. | structural | read `skills/spec/references/spec-structure-standards.md` §4 at the changed tip against R-2's requirement |
| SC-14 | The spec structure standard's §4 retains its "never prose recall" prohibition unchanged. | structural | read §4 at the changed tip and confirm the phrase is present and unaltered |
| SC-15 | The plan stage's criteria source states each of R-3's four questions. | structural | read `skills/plan/references/plan-validation-standards.md` at the changed tip and confirm each of the four questions is stated there — (a) references to surfaces that do not exist, (b) alternatives ruled out and current-state claims verified, (c) impact enumeration complete, (d) negation-claim exhaustiveness verified by its evidence |
| SC-16 | The plan stage's criteria source states exactly one Feasibility entry and exactly one negative-space entry. | structural | read the plan stage's criteria source at the changed tip and count the Feasibility entries and the negative-space entries; each count is one |
| SC-17 | Each of the four citing pages' citation into the spec stage's criteria source names a provision the shared page still states at the changed tip. | structural | for each of the four citing pages R-12 names, read its citation and read the provision it names at the changed tip; confirm the provision is stated there |
| SC-18 | The changed file set is exactly the four files R-11 enumerates. | structural | the pull request's changed-file list names exactly those four paths |
| SC-19 | Every amended hunk falls in a section R-13 enumerates. | structural | the pull request's diff read against R-13's enumerated sections; confirm every hunk falls in one of them |
| SC-20 | The provisions R-11 enumerates as preserved carry no hunk. | structural | the pull request's diff read against R-11's preserved list; confirm none of those provisions appears in a hunk |
| SC-21 | The spec card's cap clause and its dispatch clause agree that a needed fact the session does not hold is obtained by a dispatch naming one bounded question. | structural | read the cap clause and the dispatch clause together at the changed tip |

## Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| `skills/spec/SKILL.md` (rule 4's instrument-requirement sentence, rule 7 and its dispatch paragraph; new research-cap clause, prohibition clause, dispatch-prompt clause) | Edit target of R-1, R-2, R-5, R-6, R-7, R-10 | satisfied (at-tip checkout) |
| `skills/spec/references/validation-standards.md` (analysis-families list, Fabricated claims, Negative-space check, reconciliation clause) | Edit target of R-3, R-4, R-8 | satisfied (at-tip checkout) |
| `skills/plan/references/plan-validation-standards.md` (Feasibility defect class, analysis-families section, citation to the spec-side analysis families) | Edit target of R-3 (relocation destination), R-12 | satisfied (at-tip checkout) |
| `skills/spec/references/spec-structure-standards.md` (§4) | Edit target of R-2 | satisfied (at-tip checkout) |
| `skills/plan/SKILL.md`, `skills/verify/SKILL.md`, `skills/issues/SKILL.md` | Citing pages whose cross-references R-12 governs; none is edited | satisfied (at-tip checkout) |
| `skills/skill-creator/SKILL.md` (admission gate, retirement gate, cross-reference form) | Governs the deck edit's admission | satisfied |
| `skills/git-workflow-pr/SKILL.md` (review boundary; human merge) | Governs the change's landing path | satisfied |

## Traceability

| Requirement | SCs |
|-------------|-----|
| R-1 | SC-1, SC-21 |
| R-2 | SC-13, SC-14 |
| R-3 | SC-7, SC-8, SC-9, SC-10, SC-15, SC-16 |
| R-4 | SC-11 |
| R-5 | SC-5, SC-6 |
| R-6 | SC-3 |
| R-7 | SC-4 |
| R-8 | SC-12 |
| R-9 | SC-21 |
| R-10 | SC-2 |
| R-11 | SC-18, SC-20 |
| R-12 | SC-17 |
| R-13 | SC-19 |

## Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| `skills/spec/SKILL.md` | deck card | rules 3–7, lines 35–191 | read, dated 2026-12-17 |
| `skills/spec/references/validation-standards.md` | deck reference | analysis families lines 140–225; proactive checks lines 227–297; loop lines 298–340 | read, dated 2026-12-17 |
| `skills/spec/references/spec-structure-standards.md` | deck reference | §3 requirements, §4 success criteria, §11 adoption posture | read, dated 2026-12-17 |
| `skills/work/SKILL.md` | deck card | rule 1 path selection and its assessment duties | read, dated 2026-12-17 |
| `skills/plan/references/plan-validation-standards.md` | deck reference | Feasibility defect class 9, lines 47–49; plan-side negative-space analysis family, lines 90–114; cross-references into the spec stage's criteria source — the analysis-families citation at line 94, the omission-question citation at line 109, the §Loop citation at line 184, the §Loop recovery-rule citation at line 199 | read, dated 2026-12-17 — each of the four cites the shared page for a provision the shared page retains after the relocation |
| `skills/plan/SKILL.md`, `skills/verify/SKILL.md`, `skills/issues/SKILL.md` | deck cards | the citations each page carries of the spec stage's criteria source | read, dated 2026-12-17 — each names the shared page by its function, and the `verify` card and the plan stage's criteria source cite its §Loop recovery rule |
| `.issues/2848/spec.md` and `.issues/2848/audit/validation.yaml` | store artifact | success-criteria table; validation rounds | read, dated 2026-12-17 — the spec's Cost Frame prices harness runs; four FAIL rounds, a duplicated cycle key, and a tip-wide grep corroboration in the reviewer's report |
| `.issues/2845/spec.md` and `.issues/2845/audit/validation.yaml` | store artifact | validation record's `executed_instruments` | read, dated 2026-12-17 — the reviewer ran `git show` and `git diff --name-only` against the implementation branch to adjudicate the spec |
| `.issues/2843/spec.md` and `.issues/2843/audit/validation.yaml` | store artifact | validation record's adjudication block | read, dated 2026-12-17 — the reviewer ran `git log -S` history archaeology during spec validation |
| Search-before-filing sweep | local store + tracker | `local-issues search` over the deck store; `gh issue list --search` on the deck tracker | executed 2026-12-17 — nearest match `.opencode#2713` governs SC subject-matter (a different behavior class); no record covers a spec-stage work boundary or a reviewer charter |

## Cost Frame

Per-SC verification economics — acting on the verification costs a section read (seconds); skipping it costs a deck card that names no cap, a reviewer charter that bounds nothing, or a criteria source whose families stay where they were. Each is far-greater than its cost, and none is a reduction target.

| SC | Acting on the verification costs | Skipping it costs |
|----|-------------------------------|--------------------|
| SC-1 | one section read | a spec card that states no research cap, leaving the drift unbounded |
| SC-2 | one section read | the spec stage's prohibitions stay unstated, so the cap has no negative form |
| SC-3 | one section read | the reviewer keeps researching instead of reporting, unbounded by any charter |
| SC-4 | one clause read | the dispatch prompt keeps carrying the whole page, the store, and the repository |
| SC-5 | one section read | the writer's pre-dispatch pass keeps naming the whole page, so the writer does the displaced work |
| SC-6 | one section read | a whole-page-application instruction survives beside the subset instruction and the two conflict |
| SC-7 | one section read | the Feasibility family stays a spec-stage duty, so the drift survives the change |
| SC-8 | one section read | the Research adequacy family stays a spec-stage duty |
| SC-9 | one section read | the Blast radius family stays a spec-stage duty |
| SC-10 | one section read | the exhaustiveness prong keeps sending reviewers to repository-wide searches |
| SC-11 | one family read | the Fabricated-claims family keeps sending reviewers into the implementation tree |
| SC-12 | one section read plus two greps | the spec loop keeps executing implementation-completion evidence inside a spec review |
| SC-13 | one section read | the instrument requirement keeps licensing instruments that execute the deliverable |
| SC-14 | one section read | the retained prohibition is dropped in the rewrite |
| SC-15 | one file read | the four questions are lost in transit, and the plan stage inherits none of them |
| SC-16 | one file read | the plan side grows a duplicate entry for a family it already states |
| SC-17 | four citation reads and four provision reads | a citing page is left pointing at a provision that moved or disappeared |
| SC-18 | the pull request's changed-file list | the change's file set is unbounded, and the deck's other cards drift under a spec-stage edit |
| SC-19 | the pull request's diff | amended content lands outside the enumerated sections, where no requirement covers it |
| SC-20 | the pull request's diff | preserved disciplines erode silently under a narrowing edit |
| SC-21 | one read of two clauses | the cap and the dispatch clause can disagree, licensing an unbounded sweep |

The plan stage's added cost: four analysis families' worth of review load per plan — work the plan stage already performed informally and now performs explicitly.

## Edge Cases

- **Condition:** a requirement names a surface that turns out not to exist. **Expected behavior:** the spec names the expected surface, records the expectation, and does not widen its search to discover the absence or its location. **Resolution:** the plan stage's relocated Feasibility question resolves the expectation against the code at plan time.
- **Condition:** a requirement's grounding needs a whole-directory or repository-wide question. **Expected behavior:** the requirement is split into per-symbol requirements, each naming its own source, or the repository-wide part is deferred to the plan stage's impact enumeration. **Resolution:** the split is the spec author's call under the cap; the relocation covers the residual.
- **Condition:** the reviewer cannot verify a claim from the artifact's cited sources. **Expected behavior:** the reviewer reports a finding against the artifact's sourcing and does not go research the claim. **Resolution:** the writer remediates by citing the source in the artifact.
- **Condition:** the writing session needs a fact the requirements do not name, and no source for it exists yet. **Expected behavior:** the session dispatches one bounded question naming that fact, and does not widen its own search. **Resolution:** R-9's dispatch route; the returned fact names its own source, which R-1's cap then governs.
- **Condition:** a relocated family depends on content unique to the spec stage. **Expected behavior:** the plan stage's statement of the question names the plan-stage input it operates on. **Resolution:** SC-15's question check.
- **Condition:** a citing page names the shared criteria source by a function the change empties. **Expected behavior:** the shared page keeps the provision the citation names, and the citing page is left unedited. **Resolution:** R-12's within-set resolution and SC-17.

## Completion Gate

Every SC passes before the deliverable is complete — partial implementation is not permitted. If any SC fails, the whole change is incomplete and the deliverable does not proceed to the PR boundary.

🤖 OpenCode (minimax-m3.1-flash) ✏️ draft
