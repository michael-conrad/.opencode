# Plan — .opencode#2852: spec card research cap, prohibitions, bounded validation dispatch

## 1. Goal

Implements spec `.issues/2852/spec.md`: `skills/spec/SKILL.md` gains a research cap on the spec-writing session, a named prohibition list with two carve-outs, and a rule-7 validation dispatch carrying a reviewer charter and a three-field bounded prompt — while rule-1, rule-4's two paragraphs, the single-repo rule, and the search-before-filing mandate stay byte-identical. All SCs are structural and verify by reading the changed file at the branch tip and by a preservation diff.

## 2. Execution surface

- Repository: this checkout of the deck repository (`.opencode/`, upstream `michael-conrad/.opencode`).
- Branch: `feature/2852-spec-card-research-cap` off `origin/main` (trunk `main`).
- Deliverable files modified: `skills/spec/SKILL.md` (the card edit, Items 1–5) and `.issues/2852/audit/validation.yaml` (the issue's validation record, Item 6 — process history, not implementation content). The spec's Dependencies table and R-4 name no other deliverable file; the audit-observation YAMLs under `.issues/{2843,2845,2848}/audit/` are already-recorded evidence, read-only.
- Boundary exclusions: `references/validation-standards.md` (its content is Parts 2/4 scope), `references/spec-structure-standards.md` (Part 4), `skills/dispatch-allocation/SKILL.md` (read only, doctrine cited not edited), `floor.md` and all other deck cards (single-card affected set beyond the validation record), and the card's preserved provisions (R-4: no line of them changes). The issue store's other records are read-only.

## 3. Items

### Item 1 — Research cap (SC-1, R-1)

- **Deliverable:** In `skills/spec/SKILL.md`, a research-cap clause added to the writing-session rules (placed beside rule 5's authoring flow, as its own stated rule or rule-5 sub-clause): the session reads only (a) the files, symbols, and documents the requirements themselves name, (b) the stage's governing documents — the spec card, the spec structure standard, the validation standards (the stage's criteria source) — and (c) the files the spec's own Dependencies section names. States the name-the-source disposition (a codebase question is answered by naming a source, never by widening search), the bounded-dispatch route (where the source is absent or does not answer, one bounded question to a scoped sub-agent whose scope names that question; the fact's returned source then joins the in-scope set), and the deck-subject clause (the cap binds a spec whose subject is the deck's own content like any other).
- **RED:** Reading the card at the current tip, no clause caps the writing session's reads — a session reading only rule 5 has no stated boundary and no name-the-source or bounded-dispatch disposition; the assertion "the card states the reading cap" fails.
- **GREEN:** The clause above, added once, stated in the card's operative voice.
- **Tier marks:** no authored test; instrument class is a structural fact check at the changed tip.
- **Instrument:** read the changed tip of the rule-5 region and confirm the clause states the closed three-member in-scope set, the name-the-source disposition, the bounded-dispatch route with the returned source joining the set, and the deck-subject bind.
- **Guard:** R-4's preserved provisions sit nearby; the guard is Item 5's diff check — this item edits only new, additive text and touches none of the four preserved passages.

### Item 2 — Prohibition list with carve-outs (SC-2 + SC-3, R-2)

- **Deliverable:** A prohibition clause in the same region as Item 1's cap, stating the writing session SHALL NOT (1) execute a verification instrument, (2) compare against an implementation branch, (3) run history archaeology, or (4) sweep the codebase for code and files — with both qualifications: the prohibition does not reach the card's search-before-filing mandate, and a scoped sub-agent dispatched under the cap is bound by the same list for its one named question except it may read the files that question names.
- **RED:** The card at the tip carries no prohibition list; the assertion "the card names all four prohibitions and both carve-outs" fails.
- **GREEN:** The clause above, in the same card region as the cap, stated as its own list.
- **Tier marks:** no authored test; structural fact check at the changed tip.
- **Instrument:** read the prohibition clause at the changed tip; confirm all four named prohibitions present, plus the search-before-filing carve-out and the sub-agent qualification.
- **Guard:** Item 5's diff check — additive text only, no preserved passage touched.

### Item 3 — Reviewer charter (SC-4, R-3)

- **Deliverable:** In rule 7's dispatch paragraph, a reviewer-character clause: the dispatch's subject is the artifact under review; the reviewer reads that artifact and the files it names; the reviewer executes no check that runs the deliverable under specification; and the reviewer SHALL NOT read a branch carrying an implementation, run history archaeology, or sweep the repository (four charter prohibitions: running the deliverable, implementation-branch reading, history archaeology, repository sweep); a codebase question the reviewer cannot answer from the artifact's own citations is reported as a finding against the artifact's sourcing (sourcing-not-research).
- **RED:** Rule 7 at the tip dispatches a reviewer whose charter names no prohibition; the assertion "rule 7 states the charter's four prohibitions and the sourcing-not-research disposition" fails.
- **GREEN:** The charter clause added to rule 7's dispatch paragraph; existing loop mechanics in the paragraph stay as they are.
- **Tier marks:** no authored test; structural fact check at the changed tip.
- **Instrument:** read rule 7 at the changed tip; confirm the charter clause names the subject, the four prohibited actions (deliverable execution, implementation-branch reading, history archaeology, repository sweep), and the find-against-sourcing disposition.
- **Guard:** Item 5's diff check — the edit lands inside rule 7, which is not among R-4's preserved provisions; the preserved provisions remain untouched.

### Item 4 — Bounded dispatch prompt (SC-5, R-3)

- **Deliverable:** In the same rule-7 paragraph, the validation dispatch's bounded prompt stated exactly: three fields only — (1) the artifact path, (2) the in-scope criteria (the criteria from the criteria source that the dispatch applies to the artifact under review, named by class or section), (3) the provenance field — and three exclusions: none of the whole standards page, none of the store contents, none of the repository material.
- **RED:** The tip's rule-7 paragraph states no prompt contract; the assertion "rule 7 states the three fields and three exclusions" fails.
- **GREEN:** The prompt contract clause added beside Item 3's charter clause in the same paragraph.
- **Tier marks:** no authored test; structural fact check at the changed tip.
- **Instrument:** read rule 7 at the changed tip; confirm six elements present (three fields, three exclusions).
- **Guard:** Item 5's diff check, as in Items 1–3.

### Item 5 — Preservation diff (SC-6, R-4)

- **Deliverable:** Executed diff-verification that the branch's cumulated change leaves rule 1 (scope-creep guard), rule 4's subject-matter and byte-exactness paragraphs, rule 2's single-repo scope rule, and rule 5's search-before-filing mandate line-identical to the base commit's statements.
- **RED:** Cannot run as a failing assertion in itself — its subject is the unchanged content of Items 1–4; the assertion "the four preserved provisions show no diff hunks on the branch" demonstrably fails if any prior item's edit strays into them.
- **GREEN:** No further content change; the item records the diff result.
- **Tier marks:** no authored test; structural fact check via git diff.
- **Instrument:** `git diff <base-sha>..HEAD -- skills/spec/SKILL.md` at the branch tip, read in full against the four named provisions in the base file; confirm zero hunks intersect them.
- **Guard:** This item is the guard for Items 1–4's changes — it observes absence (the forbidden diff hunks' non-existence), so the instrument is absence-observing by construction (a hunk intersecting a preserved provision is itself the failure).

### Item 6 — Preservation verdict recorded and validation record updated

- **Deliverable:** The issue's validation record `.issues/2852/audit/validation.yaml` gains one entry per completed cycle carrying the plan-review and verify verdicts and, from Item 5, the preservation-diff result; on PASS, no further content change.
- **RED:** At tip, `.issues/2852/audit/validation.yaml` carries no verdict from this implementation cycle; the assertion "the cycle's verdict is recorded" fails.
- **GREEN:** One entry appended per the validation standards' record rule; no operative amendment text enters the record.
- **Tier marks:** no authored test; structural fact check (record entry exists with the executed instruments and verdict fields populated).
- **Instrument:** read the appended entry; confirm it names this cycle's executed instruments, their outcomes, and the verdicts actually produced by Items 1–5's checks and the verification dispatches.
- **Guard:** The record carries process history only — operative truth stays in the spec artifact and the card; the guard is reading the appended entry to confirm no operative text rides in it.

## 4. Dependency order

Items 1 → 2 → 3 → 4 → 5 → 6. Items 1–4 are additive edits to the same file in reading order (cap, prohibitions beside it, then rule 7's charter and prompt), each building on the prior tip; their instrument reads only pass against the changed tip they produce, so each item commits before the next begins. Item 5 verifies the cumulated diff, so it must run after all content edits exist. Item 6 records the cycle's verdicts, including Item 5's preservation result, so it runs last. No cycles. Commit shape: one commit per item (SC-mapped), squashed to a single per-issue commit at PR creation.

## 5. Deferrals

No deferred decisions. Placement inside the card (new rule vs sub-clause of rule 5) is an authoring judgment the implementing session makes; R-4's fixed provisions and the clause placements the SCs name are fixed by the spec. The two follow-on parts (Parts 2 and 4) and Part 3 are out of this spec's Not-Included boundary and owned by their own parts of umbrella #2851.

## 6. Traceability

| Item | SC(s) |
|------|-------|
| 1 | SC-1 |
| 2 | SC-2, SC-3 |
| 3 | SC-4 |
| 4 | SC-5 |
| 5 | SC-6 |
| 6 | SC-1…SC-6 (verdict recording, instrument evidence) |

Every SC (1–6) is covered; every item traces to at least one SC.

## 7. Verification summary

- All six SCs are structural; no authored test exists anywhere in this plan, so no tier applies.
- Verification classes: Items 1–4 — fact check (read at changed tip); Item 5 — executed git-diff fact check (absence-observing); Item 6 — fact check on the record entry.
- Cycle time: the per-item instrument runs immediately after each item's change; a fresh-context verify dispatch runs on the completed deliverable against the spec's SCs before the PR boundary; the plan-validation dispatch runs before implement.
- Unobserved failure modes closed by routes: (a) a subtle wording change inside a preserved provision that the diff check's hunk-level reading could miss — mitigated by Item 5's prose-level diff verification against the four provisions at the base; (b) drift between spec wording and card wording that a fact check's presence assertion misses — routed to the fresh-context verify dispatch's judgment over the SC instruments; (c) an operative-truth contradiction between the new clauses and the card's untouched rules — routed to the verify dispatch and the deck-wide review at PR.
