# Spec-stage revision proportionality — revision scoping analysis with verifier-checked targeted deltas

<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->

## 1. Intent and Executive Summary

**Problem Statement.** The deck's spec-stage revision path has no weight class between "new spec" and "whole-artifact conversion". The `spec` card's revision discipline is already targeted ("findings from review produce targeted revisions"), but two downstream rules unconditionally convert any targeted intent into whole-artifact work: `spec-structure-standards.md` §11's whole-artifact-on-touch ("a substantive write converts the entire artifact's layout, not just the touched passage") and the validation rule's full-artifact fresh-context dispatch. Observed 2026-12-01 (NewsRx/hermes-ingest-pubmed): a developer-approved rename of one contracted output filename (`pubmed.jsonl` → `pubmed-{YYYY-MM-DD}.jsonl`, directory structure unchanged) — an actual change of one path-construction line plus test path assertions plus docstrings — forced an in-place whole-artifact revision of the owning spec (`.issues/17/spec.md`, 65KB → 73KB) with SC-table column conversion and gate-section restructure (~20 anchor-verified edits), a cross-repo sibling spec, and the full validation chain before the approval gate. The developer: "the spec review should not take this much effort for a simple string template change"; "this appears to be general problem with spec review". The rules give the agent no framework for deciding when a substantive write is actually proportionate to the change, so in practice every touch resolves to full conversion.

**Root Cause / Motivation.** Two causes, both verified 2026-12-01 against current state:

1. §11's whole-artifact-on-touch hinge is a judgment word — "substantive write" — with no analysis duty attached to it. The rule names no procedure the agent performs to decide the question, and no recorded verdict a reviewer can later check; the implicit default is full layout conversion on every touched spec, regardless of how small the change's blast radius inside the artifact is.
2. The validation rule (spec card rule 7) validates any revised spec as a completed spec against the full standards with no distinction between a revision that restructured the whole artifact and a revision that restated a handful of literals in place. Nothing in the validation criteria catches the failure mode a targeted delta introduces (a stale reference to a superseded literal left stranded in an untouched passage) — the one risk the targeted form carries is simply not covered, so the current design cannot safely admit it and conservatively forbids it by conversion instead.

**Approach Chosen.** Deck-only correction across four surfaces, per the developer's 2026-12-01 direction: a recorded **revision scoping analysis** at spec-revision entry, made by the spec card's revision discipline. Before any revision work begins, the agent analyzes the change's blast radius inside the owning artifact — it enumerates every passage consuming the touched content (SCs, traceability rows, edge-case entries, gate sections citing the changed literal or section) — and records a verdict in the issue's validation record: **whole-artifact** or **targeted-delta**. The §11 whole-artifact-on-touch conversion applies when the verdict is whole-artifact; a targeted-delta verdict keeps the revision to the touched passages plus their enumerated consumers, each conforming to the standard in its own right, with the artifact's remaining layout preserved as-is. The fresh-context validation dispatch is **not** delta-scoped — the countermeasure adopted in the 2026-12-01 discussion: the dispatch stays a full-artifact read, and when the record carries a targeted-delta verdict its charter gains the scoping-verdict verification, so the one existing reviewer — not a second dispatch — checks that the delta enumeration was complete; a mis-scoped verdict is a finding under a new defect class in the validation standards. The scoping verdict itself is an agent judgment, not a script: the card words it as an analysis duty with a recorded outcome, with no checklist, keyword table, or numeric threshold deciding it.

**Alternatives Considered & Why Discarded.**

- A fixed weight class for template/renaming-type contract changes (the original #2796 filing's "targeted delta revision" class) — discarded per the developer's triage verdict (2026-12-01): a category-based rule hard-codes "renames are light", which invites misclassification (a rename inside a gate-critical SC is not light) and does nothing for every other small-change class; a per-change recorded verdict is the generalized form the developer's triage asked for.
- Reworking §11's whole-artifact-on-touch rule itself (removing layout conversion for all revisions) — discarded: it throws away the rule's real protection (an artifact never exists half-in-old-layout across many revisions) and re-introduces exactly the patchwork-layout drift the rule prevents; the scoping verdict keeps whole-artifact conversion as the default escape for changes whose consumer enumeration fails.
- Delta-scoping the fresh-context validation dispatch (shrinking the reviewer's read window to the changed passages) — discarded in the 2026-12-01 discussion: the validation analysis families (traceability in both directions, problem fit, gap analysis) are whole-artifact judgments by nature, a mis-scoped reviewer read converts a wrong delta enumeration into a missed finding, and the dispatch's overhead is largely fixed; the adopted countermeasure instead re-aims the existing full-artifact dispatch at verifying the scoping verdict, retaining one dispatch and no second loop.
- Fixing only the validation-scope asymmetry and leaving §11 intact — discarded: the observed cost concentrates in the writer-side whole-artifact layout conversion (~20 anchor-verified edits); without the §11 verdict condition the scoping analysis changes a validation read while the dominant cost stays forced.

**Key Design Decisions.**

- The scoping verdict is recorded in the issue's validation record (`.issues/{N}/audit/validation.yaml`) rather than in the spec body: the body footer allowlist bars process and tracking content from spec content, and the validation record already owns the revision's loop history — single-sourcing keeps one home for revision state.
- Targeted-delta is admissible only on a completed enumeration: the verdict carries the enumerated within-artifact consumer set, and an enumeration the agent cannot complete forces the whole-artifact verdict — the analysis errs toward conversion when uncertain, so the amendment never licenses skipping conversion by default.
- The dispatch scope is unchanged in size and changed in charter: the reviewer reads the full artifact either way; a targeted-delta record adds the scoping-verdict verification to what the reviewer checks.
- The scoping analysis is a judgment duty, deliberately unscripted per the floor's fact-decidable/intent-decidable split — the card states what the analysis must enumerate and record, never a mechanical predicate that would decide verdicts.
- The whole-artifact-on-touch adoption posture for **new** authoring is untouched: the verdict class exists only on the revision path; every new spec binds the standard fully.

**User Intent / Original Prompt.**

- Developer, 2026-12-01 (triage directive): "triage .opencode#2796 - note the spec is too specific about its target and approach. this is a generalized issue and I am not sure this suggested approach is even remotely correct. the spec revision process seemed excessive."
- Developer, 2026-12-01 (discussion, stating the approach): "should not the agent be better served by doing an initial analysis to determine if a whole spec revision is needed or whether it should be targeted SC focused?"
- Developer, 2026-12-01 (approach direction): "discuss this suggested approach" — the discussion adopted the full-artifact dispatch with the scoping-verdict charter instead of delta-scoping the reviewer.
- Developer, 2026-12-01 (conversion directive): "triage and convert to proper spec per your recommendation for this approach including your countermeasure for the post edit reviewer'"
- Work session observed-failure record, 2026-12-01 (filed as .opencode#2796): "the spec review should not take this much effort for a simple string template change"; "this appears to be general problem with spec review"; cost evidence as stated in Problem Statement.

## 2. Not Included

- Delta-scoping the fresh-context validation dispatch — deliberately rejected (see Alternatives); R-3 preserves the full-artifact read and adds a charter check instead.
- A fixed weight class or category table for change types (renames, templates, etc.) — superseded by the per-change recorded verdict; the record is judgment-grounded, never a category lookup.
- Changes to the whole-artifact-on-touch rule for **new** spec authoring — new specs bind §11 fully; the scoping verdict exists only on the revision path.
- Cross-repo sibling-spec filing mechanics (e.g. the NewsRx/hermes#495 consumer-spec filing from the observed session) — outside this repository's scope per the spec card's single-repo scope rule; this spec changes only `.opencode` deck files.
- Changes to pipeline stages, the approval gate, or the number of validation dispatches — stages stay present and human-gated; the floor's "scaling changes a stage's form, never its presence" governs; the countermeasure specifically adds no second dispatch.
- The `.issues/17` NewsRx store or the hermes repository itself — the observed session's artifacts are evidence only; no requirement touches them.

## 3. Requirements

- **R-1:** The `spec` card's revision discipline (rule 6) SHALL require, before any revision work begins on an existing spec, a recorded **revision scoping analysis**: the agent enumerates every passage of the owning artifact that consumes the touched content, records a verdict — `whole-artifact` or `targeted-delta` — in the issue's validation record, and carries the enumerated consumer set with the verdict. A `targeted-delta` verdict SHALL be admissible only when the enumeration is complete and its restatement requires no layout restructuring beyond the touched passages and their enumerated consumers; an enumeration that cannot be completed forces the `whole-artifact` verdict. The analysis SHALL be stated as a judgment duty — no checklist, keyword table, or numeric threshold decides the verdict.
- **R-2:** `spec-structure-standards.md` §11 (Adoption posture) SHALL scope whole-artifact-on-touch to the verdict: a revision whose recorded scoping verdict is `whole-artifact` converts the entire artifact's layout as today; a revision whose recorded verdict is `targeted-delta` converts the touched passages and their enumerated consumers to the standard and preserves the remainder of the artifact's existing layout as-is. §11's "this standard adds layout, never exceptions" sentence SHALL be reconciled so the verdict condition is named without contradicting it, and the standard's binding of **new** authoring SHALL remain whole-artifact and unchanged.
- **R-3:** The `spec` card's validation rule (rule 7) SHALL keep the fresh-context validation dispatch for a revised spec as a **full-artifact** read — never delta-scoped — and SHALL add, when the issue's validation record carries a `targeted-delta` scoping verdict, a scoping-verdict verification to the reviewer's charter: reading enough of the artifact to confirm the delta enumeration was complete, with the failure shapes named — a stale reference to a superseded literal in a passage outside the delta, a within-artifact consumer of the touched content missing from the enumerated consumer set, or a touched passage left non-conforming to the standard. A mis-scoped verdict SHALL be a finding.
- **R-4:** `validation-standards.md` SHALL carry the mis-scoped-revision defect class — judged when the issue's validation record carries a `targeted-delta` scoping verdict and the artifact's own content contradicts it under the failure shapes R-3 names — and SHALL reconcile the adoption-posture sentence of its layout non-conformance class (class 9) to reference the §11 verdict condition instead of stating the unconditional whole-artifact conversion, so the reviewer's criteria source and the structure standard state one rule.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | The `spec` card's revision discipline states the revision-entry scoping analysis duty with its four content elements: it runs before any revision work, the agent enumerates every within-artifact passage consuming the touched content, the verdict (`whole-artifact` / `targeted-delta`) is recorded in the issue's validation record with the enumerated consumer set, and `targeted-delta` is admissible only on a completed enumeration that forces `whole-artifact` otherwise | structural | read `.opencode/skills/spec/SKILL.md`, locate rule 6's amended text, and binary-check the four content elements in one pass |
| SC-2 | §11 scopes whole-artifact-on-touch to the recorded scoping verdict: `whole-artifact` verdicts convert the entire artifact's layout, `targeted-delta` verdicts convert only the touched passages and their enumerated consumers with the remainder preserved as-is, the "never exceptions" sentence is reconciled without contradiction, and the standard's binding of new authoring is unchanged | structural | read `.opencode/skills/spec/references/spec-structure-standards.md` §11 and binary-check the four content elements plus the unchanged new-authoring sentence |
| SC-3 | The `spec` card's validation rule keeps the revised-spec dispatch a full-artifact read, and states that a `targeted-delta` record in the validation record adds the scoping-verdict verification to the reviewer's charter, naming the three failure shapes (stale superseded-literal reference outside the delta, a within-artifact consumer missing from the enumeration, a non-conforming touched passage) and that a mis-scoped verdict is a finding | structural | read `.opencode/skills/spec/SKILL.md`, locate rule 7's amended text, and binary-check the content elements |
| SC-4 | `validation-standards.md` carries the mis-scoped-revision defect class judged from the recorded `targeted-delta` verdict against the artifact's own content, and the layout non-conformance class's adoption-posture sentence references the §11 verdict condition consistently with §11 | structural | read `.opencode/skills/spec/references/validation-standards.md`, locate the new class and the reconciled class-9 sentence, and binary-check both; cross-read §11 for consistency of the verdict condition |
| SC-5 | A session revising a spec under a recorded `targeted-delta` scoping verdict, where the revision left a stale reference to a superseded literal in a passage outside the delta, receives a fresh-context validation dispatch whose reviewer reports the mis-scope as a finding (FAIL) — the countermeasure catches the mis-scope in the loop | behavioral | tests-v2 behavioral scenario seeding the harness's local issue store with a spec revision carrying a `targeted-delta` verdict and a planted stale-literal reference, running the validation dispatch, and asserting the reviewer's verdict is FAIL with the mis-scope finding; harness default local provisioning (no remote API needed) |
| SC-6 | The unchanged deck statements survive the edit byte-for-byte: rule 6's existing targeted-revision and self-containment sentences outside the amended passage, rule 7's approval-gate and duty-of-care sentences outside the amended passage, §11's first sentence outside the reconciled clause, and every validation-standards defect class outside the touched passages | structural | `git diff` of each edited file scoped to the enumerated preserved passages — byte-exact, same-file section guards over passages the change edits around (identity/preservation, never a reduction target) |

## 5. Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| `.opencode/skills/spec/SKILL.md` (rules 6, 7) | the edit target; the revised-spec validation branch of rule 7 and rule 6's revision discipline are R-1/R-3's anchor text | satisfied — present, read 2026-12-01 |
| `.opencode/skills/spec/references/spec-structure-standards.md` §11 | R-2's edit target; carries the adoption posture and the "never exceptions" sentence | satisfied — present, read 2026-12-01 |
| `.opencode/skills/spec/references/validation-standards.md` (class 9, defect-class inventory) | R-4's edit target; its class-9 adoption sentence restates the unconditional conversion | satisfied — present, read 2026-12-01 |
| `.issues/{N}/audit/validation.yaml` record mechanics | the scoping verdict's recording home; the record schema is the reviewer's read surface for the verification | satisfied — record schema read 2026-12-01 (e.g. .opencode/.issues/2654/audit/validation.yaml) |
| tests-v2 behavioral harness | SC-5's execution surface — local-store seeding and a real validation dispatch | satisfied — harness present in deck; scenario needs no remote API (harness default local provisioning) |
| Deck governance path (skill-creator card, human-merged PR) | the changeset routes through the deck repository's governance card and PR process when the developer authorizes implementation | available — governance card present in deck |

## 6. Traceability

| Requirement | Success criteria |
|-------------|------------------|
| R-1 | SC-1 |
| R-2 | SC-2 |
| R-3 | SC-3, SC-5 — SC-3 verifies the rule states the charter; SC-5 exercises it as runtime behavior |
| R-4 | SC-4 |

Root-cause coverage: cause 1 (no analysis duty or recorded verdict at §11's "substantive write" hinge) → R-1/SC-1 and R-2/SC-2; cause 2 (no criteria catching the targeted delta's failure mode, so the targeting is conservatively forbidden) → R-3/SC-3, SC-5 and R-4/SC-4. The observed failure (a one-literal rename forced whole-artifact conversion and full review) is the failure SC-1/SC-2 exercise by design and SC-5 exercises at runtime. The change's blast radius on existing card content is guarded by R-2's new-authoring-unchanged clause and SC-6; no stated root cause is uncovered.

## 7. Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| Observed revision-cost event, NewsRx/hermes-ingest-pubmed session 2026-12-01 (`.issues/17/spec.md` 65KB → 73KB whole-artifact conversion; ~20 anchor-verified edits; cross-repo sibling spec NewsRx/hermes#495; full validation chain) | observed failure | filed as .opencode#2796 (remote body, filed 2026-12-01) | read, 2026-12-01; dated quotes from the session's developer record |
| `spec` card, rule 6 (revision discipline) and rule 7 (validate before approval) | code state | `.opencode/skills/spec/SKILL.md` lines 98–132 | read, 2026-12-01, against the post-sync trunk tip (origin/main 7b00d9d2) |
| §11 whole-artifact-on-touch adoption posture | code state | `.opencode/skills/spec/references/spec-structure-standards.md` lines 108–115 | read, 2026-12-01 (post-sync trunk tip) |
| Class 9 (layout non-conformance) adoption sentence | code state | `.opencode/skills/spec/references/validation-standards.md` lines 116–125 | read, 2026-12-01 (post-sync trunk tip) |
| Validation record schema (rounds, verdicts, findings, remediation) | record format | `.opencode/.issues/2654/audit/validation.yaml` | read, 2026-12-01 |
| Developer direction statements (triage, approach, discussion, conversion) | intent | 2026-12-01 session, quoted verbatim in §1 | direct developer statements, this session |

## 8. Cost Frame

Per-SC statement of the verification economics: acting on the verification costs what, skipping it costs what.

- **SC-1, SC-2, SC-3, SC-4 (structural reads):** acting costs the reading pass over four deck documents (~10 minutes of instrument time); skipping costs shipping rules whose wording contradicts — for SC-2/SC-4 specifically, the structure standard and the validation criteria stating two different adoption postures would send every future spec-validation dispatch into an undecidable criteria conflict.
- **SC-5 (behavioral dispatch):** acting costs one real validation-dispatch run in the harness (a seeded store, one reviewer session — the deck's single most expensive instrument); skipping costs the central countermeasure shipping unverified: a scoping-verdict charter that sounds right in prose but misses planted mis-scopes would give targeted deltas no safety net — the exact silent-regression shape the gap-analysis family names. The failure mode is only observable at dispatch time, so no lighter instrument observes it.
- **SC-6 (preservation guards):** acting costs scoped `git diff` reads per file; skipping costs the unobserved corruption of rule text the change edits around — an accidental rewording of, e.g., the approval-gate sentences would silently alter a human gate's wording.

## 9. Edge Cases

| Condition | Expected behavior | Resolution |
|-----------|-------------------|------------|
| The touched content's within-artifact consumers cannot be enumerated (e.g. the changed literal appears across many sections with no tractable consumer list) | the analysis cannot complete → the verdict is `whole-artifact` and the existing conversion applies; the targeted path is never entered on an incomplete enumeration | expressed by the R-1 "completed enumeration forces `whole-artifact`" clause; SC-1 checks the clause is stated |
| A developer asks for a specific revision whose analysis yields `whole-artifact` (the change is lighter than the artifact's blast radius warrants) | the recorded verdict governs the revision's form; the whole-artifact conversion runs as today — the verdict records why the cost was incurred, making the disproportion visible and auditable rather than silent | R-1's recording duty; no developer gate is added or removed |
| A revision is entered with no scoping verdict recorded in the validation record | the revision is not a targeted delta: §11's unconditional posture governs (whole-artifact conversion as today) — absence of a verdict is not an escape hatch | covered by R-2's verdict-condition scoping; SC-2 checks the condition names the recorded verdict as the trigger |
| New spec authoring (no owning artifact exists yet) | no scoping analysis exists and none is required — §11's new-authoring binding is whole and unchanged | R-2's unchanged-binding clause; SC-2 checks it |
| A `targeted-delta` revision whose delta enumeration was complete but whose consumers' restatements are themselves non-conforming to the standard | the touched-and-consumer passages conform individually (R-2), so a non-conforming consumer passage is itself a finding the full-artifact dispatch reports | the layout non-conformance class (existing) covers it; the new mis-scope class covers enumeration gaps — the two classes compose, neither replaces the other |

## 10. Completion gate

The deliverable is complete only when every success criterion above passes: SC-1 through SC-4 and SC-6 by their stated instruments, SC-5 by its behavioral scenario's executed output. Partial implementation is not permitted — the scoping analysis without the §11 verdict condition, or the verdict condition without the reviewer charter, ships a rule change that either leaves the dominant cost forced or admits targeted deltas without the safety net that justifies them.

<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->

🤖 Co-authored with AI: OpenCode (huggingface/zai-org/GLM-5.3-Flash)
