# [SPEC] Spec stage stays at named-file grounding — bounded research, no execution, reviewer charter

## Intent and Executive Summary

| Field | Content |
|-------|---------|
| **Problem Statement** | Spec-writing sessions perform implementation verification instead of specifying. Their success criteria price harness runs and byte-exact diff checks as spec-stage work, and their fresh-context reviewers adjudicate the spec by executing commands against the implementation tree — `git show` on an implementation branch, `git diff --name-only` against it, `git log -S` history archaeology, tip-wide greps to corroborate repository-wide negation claims. The spec stage's job — stating what must be true — is displaced by work the plan, implement, and verify stages own. |
| **Root Cause / Motivation** | The spec card's criteria set makes codebase inspection and instrument execution a spec-stage duty. In `skills/spec/references/validation-standards.md`, the Feasibility family requires checking that referenced files, functions, and libraries exist; Research adequacy requires that current-state claims be verified against the code as it stands now; Blast radius requires a complete impact enumeration; the Negative-space check's negation-claim exhaustiveness prong requires an exhaustive repository search. Fabricated claims conditions on a current-state assertion "never checked against the artifact or code it describes". The spec card's rule-7 pre-dispatch pass applies that whole page to the draft before any dispatch runs, so every one of those duties falls to the writing session; the fresh-context reviewer then applies the same page, and its charter names no boundary against doing the research itself. The stage has no stated work boundary, so "specify" is read as "specify, and prove". |
| **Approach Chosen** | Cap the spec stage at named-file grounding. The spec session reads only the files, symbols, and documents its own requirements name; a codebase question it cannot answer from a named source is answered by naming the source, never by widening the search. The four codebase-inspecting analysis families and the negative-space exhaustiveness prong move to the plan stage, where a criterion binds to a concrete instrument and the impact enumeration belongs. The Fabricated-claims family narrows from "verified against the code" to "carries a cited source". The rule-7 pre-pass applies the spec-stage criteria subset only. The reconciliation clause that lets a spec-validation cycle execute evidence of already-delivered work is struck. The validation dispatch gains an explicit reviewer charter and a bounded prompt, and the SC instrument column narrows to instrument shape. |
| **Alternatives Considered & Why Discarded** | (a) Relocate the displaced verification entirely to the plan stage — discarded: a requirement naming a function that does not exist is broken at spec time, not plan time; deferring it lets a spec through whose criteria cannot be built, and the plan then discovers what the spec should have. (b) Keep every check in the spec stage and merely bound their scope with "reasonable" or "scoped" wording — discarded: the deck already carries that kind of wording ("scoped", "bounded", "proactive check at every dispatch") and the drift observed in `#2848`, `#2845`, and `#2843` shows it did not hold; a cap phrased as a named set of sources is checkable, a cap phrased as a judgment is not. (c) Leave the criteria families alone and fix only the dispatch prompt — discarded: the writer's own rule-7 pass applies the families before any dispatch exists, so prompt-only repair leaves the writer doing the work. (d) Reduce the SC instrument column to free text — discarded: the column is what makes a criterion decidable; the fix is what the column carries, not its removal. |
| **Key Design Decisions** | DEC-1: the boundary is drawn at *named-file grounding* rather than at *no research* — the spec author still confirms that what the requirements name exists, because that is the spec author's job; what the spec author does not do is widen the search. DEC-2: the four families move rather than disappear — the plan stage already binds criteria to instruments, so impact enumeration, feasibility of the approach, alternatives-weighing, and negative-space exhaustiveness land where the instrument is chosen. DEC-3: the reviewer charter makes unanswerable codebase questions *findings against the spec's sourcing* rather than research tasks, which keeps the reviewer inside its charter without weakening the criteria set. DEC-4: the struck reconciliation clause goes entirely rather than being re-scoped — it is implement/verify-stage work, and no re-scoped form of it belongs in a spec review. DEC-5: the change is deck-content only; the criteria-source change lands through the deck governance path and a human-merged pull request. |
| **User Intent / Original Prompt** | Developer statement, 2026-12-17, verbatim: "the spec writer appears to have been damaged or lobotomized. creating specs now descends into checking bytes, checking this, checking that, running tests, doing full code-base sweeps for non-relevant items for the spec, doing other non-spec work. brainstorm a fix spec." and "or the agent is over-loading the sub-agent with excessive context and not providing correctly narrowly scoped instructions." and "always dispatch sub-agents with a narrow scope so that unbounded work does not happen." |

## Not Included

- No change to the `plan`, `implement`, or `verify` cards' own criteria sets beyond the four relocated analysis families and the cross-references the relocation requires.
- No change to the success-criteria table's Instrument column: the column stays; what the spec states in it changes from a concrete check to an instrument shape.
- No change to the spec card's rule-1 scope-creep guard, its rule-4 subject-matter discipline and byte-exactness rules, its single-repo scope rule, its search-before-filing mandate, or the spec structure standard's section inventory.
- No retroactive conversion of existing store artifacts: specs already filed keep their shape (spec structure standard §11 adoption posture).
- No change to the `explore` card, the `dispatch-allocation` card, or the floor's dispatched-scope bounds: the narrow-dispatch discipline they already carry is applied here, not re-legislated.
- No mechanical enforcement of the new cap: the cap is intent-decidable, and a scripted check on intent is the deck's founding defect.

## Requirements

- **R-1:** The spec card SHALL state a research cap for the spec stage: the agent reads only the files, symbols, and documents the requirements themselves name; a codebase question not answerable from a named source SHALL be answered by naming the source, never by widening the search. *(derives from the developer's "doing full code-base sweeps for non-relevant items for the spec".)*
- **R-2:** The spec stage's success-criteria requirement — the spec structure standard's §4 and the spec card's rule 4 — SHALL require each instrument to name the shape of the check (runtime behavioral, fact-decidable structural, or artifact-content) and the subject it observes, and SHALL NOT require or permit a concrete executed check, a harness invocation, or a cost-priced test run; the standard's existing "never prose recall" prohibition is retained unchanged. *(derives from the developer's "running tests" and "checking bytes".)*
- **R-3:** The Feasibility, Research adequacy, and Blast radius analysis families and the Negative-space check's negation-claim exhaustiveness prong SHALL be removed from the spec stage's validation set; the plan stage's criteria source SHALL carry each of them, at the scope it held at the spec stage — where the plan stage already carries an instance of the same family (its Feasibility defect class, its plan-side negative-space family), the existing instance is extended to carry the spec-side scope rather than duplicated beside it. *(derives from the observed drift; the relocation target is the stage that binds criteria to instruments.)*
- **R-4:** The Fabricated-claims family SHALL condition on the absence of a cited source rather than on verification against the implementation tree. *(derives from the observed reviewer behavior of running `git show` and `git log -S` to adjudicate a spec.)*
- **R-5:** The spec card's rule-7 pre-dispatch pass SHALL apply the spec-stage criteria subset and SHALL NOT apply the full standards page. *(derives from the observed writer-side drift: the writer runs the same codebase-inspecting families the reviewer then runs.)*
- **R-6:** The validation dispatch SHALL carry a reviewer charter: the reviewer reads the artifact and the sources the artifact cites; the reviewer SHALL NOT execute instruments, read an implementation branch, run history archaeology, or sweep the repository; a codebase question the reviewer cannot answer from the artifact's own citations SHALL be reported as a finding against the artifact's sourcing. *(derives from the developer's "over-loading the sub-agent with excessive context and not providing correctly narrowly scoped instructions".)*
- **R-7:** The spec card SHALL state the validation dispatch's bounded prompt: the artifact path, the in-scope criteria, and the provenance field; the prompt SHALL NOT carry the whole standards page, store contents, or repository material. *(same derivation as R-6.)*
- **R-8:** The reconciliation clause in the spec stage's criteria source that lets a validation cycle execute evidence showing the owning issue's deliverables already delivered SHALL be struck. *(derives from the observed drift: implementation-completion evidence is executed inside a spec review.)*
- **R-9:** Exploration the spec stage needs beyond named-file grounding SHALL dispatch as an atomic unit — one bounded question per dispatch, findings returned — and SHALL NOT be performed as a sweep by the writing session. *(derives from the developer's "always dispatch sub-agents with a narrow scope so that unbounded work does not happen".)*
- **R-10 (behavior preservation):** The spec stage SHALL NOT execute a verification instrument, compare against an implementation branch, run history archaeology, or perform a repository-wide sweep. *(the prohibition form of R-1, stated in the deck's negation vocabulary; derives from the same developer statements.)*
- **R-11 (behavior preservation):** The change MUST NOT alter the SC table's Instrument column, the spec card's rule-1 scope-creep guard, the rule-4 subject-matter discipline and its byte-exactness rules, the single-repo scope rule, the search-before-filing mandate, or the spec structure standard's section inventory; the changed file set SHALL be confined to the spec card, the spec stage's criteria source, the plan stage's criteria source, the spec structure standard's §4, and the cross-references the moved families require. *(preservation criterion: the spec card's existing disciplines survive the narrowing.)*

## Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | The spec card states a research cap whose in-scope set is the files, symbols, and documents the requirements name, and states that a codebase question not answerable from a named source is answered by naming the source. | behavioral | grep the spec card for the cap clause; read the matched region against R-1's wording — the clause states the named-source set and the name-the-source disposition |
| SC-2 | The spec card's rule-7 pass names the spec-stage criteria subset, and no instruction to apply the whole standards page survives in it. | behavioral | read `skills/spec/SKILL.md` rule 7 at the changed tip; grep it for a whole-page-application instruction and confirm none remains |
| SC-3 | The spec stage's criteria source contains no Feasibility family, no Research adequacy family, no Blast radius family, and no negation-claim exhaustiveness prong; each of the four is carried in the plan stage's criteria source — as an extension of the plan side's existing Feasibility class and negative-space family where one exists, and as a new instance where one does not. | behavioral | grep both criteria sources for each family name; read every occurrence and confirm the absence in the spec stage and the presence, with scope intact, in the plan stage |
| SC-4 | The Fabricated-claims family conditions on the absence of a cited source and no longer conditions on verification against the implementation tree. | behavioral | read the Fabricated-claims family in the spec stage's criteria source at the changed tip |
| SC-5 | The struck reconciliation clause's text appears nowhere in the spec stage's criteria source. | behavioral | grep the spec stage's criteria source at the changed tip for the phrase "executed evidence independently verifiably shows" — the struck clause's distinguishing phrase — and confirm zero matches |
| SC-6 | The reviewer charter states each prohibited reviewer action — executing instruments, reading an implementation branch, running history archaeology, sweeping the repository — and the sourcing-not-research disposition. | behavioral | read the charter at the changed tip against R-6's four prohibited actions and its disposition |
| SC-7 | The spec card states the validation dispatch's bounded prompt: the artifact path, the in-scope criteria, and the provenance field, with no whole-standards page, store contents, or repository material. | behavioral | read the dispatch-prompt clause at the changed tip against R-7's field list and its exclusions |
| SC-8 | The spec stage's criteria source carries each relocated family with its spec-stage scope preserved, and carries no second copy of a family the plan side already had. | behavioral | read each relocated family in the plan stage's criteria source at the changed tip against its pre-change form in the spec stage's criteria source at the pre-change tip — same subject matter, same judgment calls, one instance per family |
| SC-9 | The spec stage's success-criteria requirement names an instrument's shape and subject, never a concrete executed check, a harness invocation, or a cost-priced test run, and retains the "never prose recall" prohibition. | behavioral | read the spec structure standard's §4 and the spec card's rule 4 at the changed tip; grep them for harness-invocation and test-run wording in the instrument requirement, and read for the retained prohibition |
| SC-10 | The changed file set is confined to the spec card, the spec stage's criteria source, the plan stage's criteria source, the spec structure standard's §4, and the cross-references the moved families require. | structural | `git diff --name-only <pre-change tip>` on the change's branch lists only those paths |
| SC-11 | Each changed file's hunks are confined to the amended provisions' named sections, and the provisions R-11 enumerates as preserved retain their pre-change content byte-for-byte. | structural | `git diff <pre-change tip>` on the change's branch: read every hunk against the amended provision it belongs to, and confirm the preserved provisions absent from the diff |
| SC-12 | The spec card's research cap and its dispatch clause agree: the spec card's exploration dispatches name one bounded question each. | behavioral | read the cap clause and the dispatch clause together at the changed tip |

## Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| `skills/spec/SKILL.md` (rules 4, 7; new research-cap clause and dispatch-prompt clause) | Edit target of R-1, R-5, R-6, R-7, R-10 | satisfied (at-tip checkout) |
| `skills/spec/references/validation-standards.md` (analysis families; Fabricated claims; reconciliation clause; scope-stage criteria subset) | Edit target of R-3, R-4, R-5, R-8 | satisfied (at-tip checkout) |
| `skills/plan/references/plan-validation-standards.md` (analysis families) | Edit target of R-3 (relocation destination) | satisfied (at-tip checkout) |
| `skills/spec/references/spec-structure-standards.md` (§4 success criteria) | Edit target of R-2 | satisfied (at-tip checkout) |
| `skills/skill-creator/SKILL.md` (admission gate, retirement gate, cross-reference form) | Governs the deck edit's admission | satisfied |
| `skills/git-workflow-pr/SKILL.md` (review boundary; human merge) | Governs the change's landing path | satisfied |

## Traceability

| Requirement | SCs |
|-------------|-----|
| R-1 | SC-1, SC-12 |
| R-2 | SC-9 |
| R-3 | SC-3, SC-8 |
| R-4 | SC-4 |
| R-5 | SC-2, SC-3 |
| R-6 | SC-6 |
| R-7 | SC-7 |
| R-8 | SC-5 |
| R-9 | SC-12 |
| R-10 | SC-1, SC-6 |
| R-11 | SC-10, SC-11 |

## Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| `skills/spec/SKILL.md` | deck card | rules 3–7, lines 35–191 | read, dated 2026-12-17 |
| `skills/spec/references/validation-standards.md` | deck reference | analysis families lines 140–225; proactive checks lines 227–297; loop lines 298–340 | read, dated 2026-12-17 |
| `skills/spec/references/spec-structure-standards.md` | deck reference | §3 requirements, §4 success criteria, §11 adoption posture | read, dated 2026-12-17 |
| `skills/work/SKILL.md` | deck card | rule 1 path selection and its assessment duties | read, dated 2026-12-17 |
| `skills/plan/references/plan-validation-standards.md` | deck reference | Feasibility defect class 9, lines 47–49; plan-side negative-space analysis family, lines 90–114 | read, dated 2026-12-17 |
| `.issues/2848/spec.md` and `.issues/2848/audit/validation.yaml` | store artifact | success-criteria table; validation rounds | read, dated 2026-12-17 — the spec's Cost Frame prices harness runs; four FAIL rounds, a duplicated cycle key, and a tip-wide grep corroboration in the reviewer's report |
| `.issues/2845/spec.md` and `.issues/2845/audit/validation.yaml` | store artifact | validation record's `executed_instruments` | read, dated 2026-12-17 — the reviewer ran `git show` and `git diff --name-only` against the implementation branch to adjudicate the spec |
| `.issues/2843/spec.md` and `.issues/2843/audit/validation.yaml` | store artifact | validation record's adjudication block | read, dated 2026-12-17 — the reviewer ran `git log -S` history archaeology during spec validation |
| Search-before-filing sweep | local store + tracker | `local-issues search` over the deck store; `gh issue list --search` on the deck tracker | executed 2026-12-17 — nearest match `.opencode#2713` governs SC subject-matter (a different behavior class); no record covers a spec-stage work boundary or a reviewer charter |

## Cost Frame

Per-SC verification economics — acting on the verification costs a grep and a section read (seconds); skipping it costs a deck card that names no cap, a reviewer charter that bounds nothing, or a criteria source whose families stay where they were. Each is far-greater than its cost, and none is a reduction target.

| SC | Acting on the verification costs | Skipping it costs |
|----|-------------------------------|--------------------|
| SC-1 | one grep and one section read | a spec card that states no research cap, leaving the drift unbounded |
| SC-2 | one section read | the writer's pre-dispatch pass keeps applying the full page, so the writer does the displaced work |
| SC-3 | two greps and a read of each occurrence | the codebase-inspecting families stay a spec-stage duty, so the drift survives the change |
| SC-4 | one family read | the Fabricated-claims family keeps sending reviewers into the implementation tree |
| SC-5 | one grep | the spec loop keeps executing implementation-completion evidence inside a spec review |
| SC-6 | one charter read | the reviewer keeps researching instead of reporting, unbounded by any charter |
| SC-7 | one clause read | the dispatch prompt keeps carrying the whole page, the store, and the repository |
| SC-8 | a read of each relocated family at both tips | a relocated family loses scope in transit, or the plan side grows a duplicate instance |
| SC-9 | two section reads and a grep | the instrument requirement keeps licensing concrete executed checks and priced test runs |
| SC-10 | one `git diff --name-only` | the change's file set is unbounded, and the deck's other cards drift under a spec-stage edit |
| SC-11 | one `git diff` read | preserved disciplines erode silently under a narrowing edit |
| SC-12 | one read of two clauses | the cap and the dispatch clause can disagree, licensing an unbounded sweep |

The plan stage's added cost: four analysis families' worth of review load per plan — work the plan stage already performed informally and now performs explicitly.

## Edge Cases

- **Condition:** a requirement names a surface that turns out not to exist. **Expected behavior:** the spec names the expected surface, records the expectation, and does not widen its search to discover the absence or its location. **Resolution:** the plan stage's relocated Feasibility family resolves the expectation against the code at plan time.
- **Condition:** a requirement's grounding needs a whole-directory or repository-wide question. **Expected behavior:** the requirement is split into per-symbol requirements, each naming its own source, or the repository-wide part is deferred to the plan stage's impact enumeration. **Resolution:** the split is the spec author's call under the cap; the relocation covers the residual.
- **Condition:** the reviewer cannot verify a claim from the artifact's cited sources. **Expected behavior:** the reviewer reports a finding against the artifact's sourcing and does not go research the claim. **Resolution:** the writer remediates by citing the source in the artifact.
- **Condition:** the spec session needs a fact the requirements do not name, and no source for it exists yet. **Expected behavior:** the fact is named as a source to be read, or the requirement is deferred to the plan stage; the session does not search. **Resolution:** R-1's name-the-source disposition, and R-9's atomic-unit dispatch when the fact needs its own bounded read.
- **Condition:** a relocated family depends on content unique to the spec stage. **Expected behavior:** the family moves with its scope, and the plan stage's copy names the plan-stage input it operates on. **Resolution:** SC-7's scope-preservation check.

## Completion Gate

Every SC passes before the deliverable is complete — partial implementation is not permitted. If any SC fails, the whole change is incomplete and the deliverable does not proceed to the PR boundary.

🤖 OpenCode (minimax-m3.1-flash) ✏️ draft
