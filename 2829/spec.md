number: 2829
title: "[SPEC] Negative-space question coverage in spec/plan authoring and auditing"
state: OPEN
labels: [spec, needs-approval]
---

# [SPEC] Negative-space question coverage in spec/plan authoring and auditing

## 1. Intent and Executive Summary

| # | Field | Description |
|---|-------|-------------|
| 1 | **Problem Statement** | The deck's spec/plan authoring and auditing standards never mandate asking the negative-space questions as their own separate checks. Negative requirements — what a deliverable must not do, what must stay unchanged — and artifact omissions — what a spec/plan fails to include that it should — surface only incidentally, through reviewer-side judgment fragments, never as commanded authoring enumerations or own-question audit checks. Developer-directed analysis 2026-12-12 identified three question classes: N-1 *exclusion* (what the artifact deliberately excludes — partially covered: spec structure §2 "Not Included" is mandatory but scope-space only, and plans carry no equivalent), N-2 *negation* (what the deliverable must not do and what must stay unchanged — the developer's example: "What is this code not doing" has to be asked as its own separate question; zero authoring coverage, audit-side fragment only, named nowhere on the plan side), and N-3 *omission* (what the artifact fails to include that it should — the developer's second statement; reactive fragments only, never an asked question). |
| 2 | **Root Cause / Motivation** | The audit-side negative material lives as sub-clauses inside analysis families — the gap-analysis family's absence clause ("prohibitions the stated problem implies but no criterion states… unchanged behavior the change puts at risk but no criterion preserves") and the fabricated-claims family's negation-claim clause ("nothing does X" whose exhaustiveness was never verified), both in `spec/references/validation-standards.md` — which fire only when a fresh-context reviewer happens to notice. No rule commands them; no authoring-side duty produces the material they check for. The authoring standards command no negative question at all: spec structure §2 is scope-space-only; §3 names only SHALL/SHOULD/MAY (the RFC 2119 negation forms appear nowhere in either spec reference); §4 never admits absence criteria; the plan structure standard carries no exclusions element, no per-item regression-guard naming, and no unobserved-failure-mode closure; the plan validation standards have no analysis-families section at all (a structural asymmetry with the spec side). Traceability is a closure check over what reached the paper — it cannot catch what never did — and "extract, don't invent" bounds addition while imposing no completeness duty. The deck already owns the fix pattern: repo-boundary containment (`.opencode#2712`) made a reactive check proactive precisely because reactive catches depend on the reviewer happening to notice. The ancestor spec `.opencode#2601` delivered exactly the reviewer-side fragments (its SC-14(d) delivered the absence and preservation clauses; SC-15 the plan-side classes) and its Not Included declines none of the present requirements — verified against the spec record and the closed remote tracker 2026-12-12. |
| 3 | **Approach Chosen** | Amend the producing cards' content surfaces — zero floor growth, no new dispatch machinery, no retroactive conversion: (1) `spec/references/spec-structure-standards.md` gains the behavior-space negation enumeration (N-2) as a mandated authoring duty owned separately from §2, names the RFC 2119 negation forms, admits absence criteria in §4, and extends §9's categories; (2) `spec/references/validation-standards.md` promotes the negative-space questions to an own enumerated dispatch check in the proactive per-dispatch pattern (the `repo-boundary containment` precedent), with the existing family sub-clauses single-sourced to it, and carries the N-3 omission check with its invented-requirement bound; (3) `spec/references/validation-standards.md` additionally carries the extraction-completeness walk, stated beside the omission check and positioned for application at the spec card's existing pre-dispatch duty-of-care pass — the card's rule 7 text applies the reference unchanged, so no card edit is required; (4) `plan/references/plan-structure-standards.md` gains boundary exclusions, per-item unchanged-behavior/regression-guard naming, verification-summary closure over unobserved failure modes, and deferral enumeration; (5) `plan/references/plan-validation-standards.md` gains the missing analysis-families section carrying the plan-side negative-space family; (6) `skills/verify/SKILL.md` restates the diff-examination negative questions as own checks and the absence-instrument shape as a rule 11 instance; (7) `spec/references/remote-body-format.md` keeps its sectional lists consistent. All checks stay judgment-phrased: no keyword lists, no trigger-word tables, no scripts. |
| 4 | **Alternatives Considered & Why Discarded** | (a) Restating every negative question in every consuming card — discarded: single-sourcing violation; each operative fact is stated once in its owning reference, and duplicated statements drift (the `.opencode#2660` single-sourcing discipline, which also carries the validation record's same-label-every-round rule). (b) Scripted or keyword-based absence checks — discarded: banned class; a lexical check is gamed by rephrasing, and intent-decidable rules are never scripted (deck founding defect class). (c) Folding N-3 into the existing gap-analysis family without promotion — discarded: the developer's directive is that these fire as own separate questions, not incidentally-reviewed fragments; the `.opencode#2712` precedent favors proactive enumeration over noticing-dependent reaction. (d) Extending `.opencode#2601` in place — discarded: the record is closed with delivered work and no developer statement names it as the revision target (the delivered-target naming gate); the present requirements are a new behavior class the delivered scope never carried. (e) A new dedicated audit card — discarded: audits route through the verify card; a second surface re-creates the routing ambiguity the #2490 re-rip resolved (#2601's own Alternative (e) ground). (f) A fixed mandatory analytical-artifact set for the N-3 walk — discarded: the explore card produces analytical artifacts when the change touches those surfaces; a fixed set is ceremony the deck retired; the walk's inventory classes are stated, its per-class depth follows the change's nature. (g) Covering the `work` card's short-path scope statement in the same change — discarded: its "out of scope" content was noted in the analysis as existing coverage, not as a ratified recommendation; a separate requirement would be scope creep. |
| 5 | **Key Design Decisions** | (1) Zero floor growth — changes live in the four references, the verify card, and the remote-body format; `floor.md` untouched. (2) Judgment-phrased checks only — the negative questions are stated as questions a producer asks and a reviewer judges; no lexical machinery. (3) The N-3 completeness walk stays bounded by the invented-requirement class — completeness over the stated problem's implications (anything the developer asked for, any stated root cause, any consumer the impact enumeration surfaces), never invention; the scope-creep guard is not weakened. (4) The negative-space check joins the proactive per-dispatch set beside repo-boundary containment — the class of check that runs at every dispatch rather than only on surfaced defects — and the family-level defect shapes stay in the families list, owned separately, each pointing at the other without restatement. The extraction-completeness walk's home is the validation standards (the same reference the spec card's rule 7 duty-of-care pass applies); its position is that existing pass — the writer's duty, the reference's text, the card consumed unchanged. (5) All SCs are content criteria — the deliverables are amended standards documents; no behavioral SCs are created, because the deck's future application of the new checks is intent-decidable judgment exercised through validation machinery that already governs it, not a runtime this change owns (subject-matter discipline, spec card rule 4). (6) Adoption posture: the references bind new authoring wholly and bind revisions through their own whole-artifact-on-touch clauses; existing store artifacts are never retro-converted. (7) The remote body is a structured summary; the sectional lists track the structure changes without carrying second copies of the requirements (R-7). |
| 6 | **User Intent / Original Prompt** | 2026-12-12, verbatim and dated: "analyze the dec for spec and plan writing and auditing. I think we are missing 'negative' questions that need to be checked during spec creation/auditing and likewise for plans. Example: 'What is this code not doing' has to be asked as its own separate question." → per-stage analysis delivered (N-1/N-2 taxonomy, per-surface coverage matrix, candidate question set Q1–Q12). → Developer, same day: "there is also the check needed as a negative question to determine what is the spec/plan not including that should be included" → addendum delivered (N-3 as the third class; structural hole named: traceability cannot catch what never reached the paper). → Developer, same day: "file a spec to cover all these points per your recommendation; then re-analyze for missing negative checks or queries." → This spec; the re-analysis follows filing. |

## 2. Not Included

- **`floor.md`** — no change of any kind; zero floor growth (the deck's
  standing design constraint, restated as scope).
- **The `work` card's scope statement** — retains its existing "out of
  scope" content; the analysis noted it as existing coverage, and no
  separate recommendation was ratified for it.
- **The behavioral-testing harness (`tests-v2`)** — no behavioral SCs are
  created by this change; the classification statement in Design Decision
  (5) is the rationale.
- **Existing store artifacts** — never retro-converted; each amended
  reference's own adoption posture governs.
- **Any other card's semantics** — the change is bounded to the six
  enumerated files' own content; re-wording outside them is out of scope.
  Cards the requirements name (the spec card's rule 7) are read as
  consumers, never edited.
- **A dedicated audit card** — routing stays single through the verify
  card (Alternative (e)).
- **Scripted checks, keyword tables, numeric thresholds** — banned
  classes; none is introduced by any requirement.
- **The plan card's short-path behavior** — no plan and no dispatch exists
  on the short path; the negative-space duties land in the full-path
  authoring and validation surfaces, unchanged elsewhere.

## 3. Requirements

- **R-1** — The spec structure standard SHALL mandate, at authoring time:
  (a) the behavior-space negation enumeration — what the deliverable must
  not do, and which existing behaviors must remain unchanged — stated and
  owned separately from §2's scope-space Not Included; (b) the RFC 2119
  negation forms (SHALL NOT / MUST NOT) named in the §3 requirements
  vocabulary; (c) absence criteria admitted as first-class success
  criteria whose instruments observe absence; and (d) prohibited states
  and transitions among §9's exemplary edge-case categories.
- **R-2** — The spec validation standards SHALL carry the negative-space
  questions as an own enumerated dispatch check, promoted to the proactive
  per-dispatch pattern (running at every dispatch, not only when a defect
  surfaces), asking: does every must-not-happen the stated problem implies
  appear as a criterion; does every unchanged behavior the change puts at
  risk carry a preservation criterion; is every negation claim's
  exhaustiveness verified. The gap-analysis family's absence clause and
  the fabricated-claims family's negation clause SHALL single-source to
  this check — each operative fact owned once, no duplicate statements.
- **R-3** — The spec validation standards SHALL additionally carry the
  extraction-completeness walk beside the omission check: per inventory
  class — requirements implied by each developer statement, root causes,
  affected consumers, edge categories, prohibitions, dependencies,
  verification instruments — the writer enumerates what the artifact
  should contain and checks each class for unlanded material, applied to
  the completed draft at the spec card's existing pre-dispatch duty-of-care
  pass (the card's rule 7 text already applies this reference; no card
  change is required), and the audit-side omission question ("what is this
  spec not including that should be included") SHALL be an enumerated
  check stated in the same reference. The pair remains bounded by the
  invented-requirement class: completeness over the stated problem's
  implications, never invention.
- **R-4** — The plan structure standard SHALL carry: plan-boundary
  exclusions content (what the plan does not touch, stated as
  exclusions); per-item unchanged-behavior/regression-guard naming beside
  the item field set; verification-summary closure extended to failure
  modes no instrument observes (the closed-set pattern its test
  accounting already states); and an enumeration for decisions the plan
  does not make and the route that owns each.
- **R-5** — The plan validation standards SHALL gain an analysis-families
  section carrying the plan-side negative-space family: the spec's and
  plan's exclusions reconciled against the items' actual reach; absence
  criteria receiving instruments that can observe absence; the omission
  question mirrored from R-3.
- **R-6** — The verify card SHALL restate the diff-examination negative
  questions as own checks — the criteria-required change the diff leaves
  missing, and the diff change no criterion accounts for — and SHALL
  carry the absence-instrument shape (existence cannot verify absence;
  the instrument must observe the forbidden state) as a rule 11 instance,
  judged in context.
- **R-7** — The remote-body format SHALL keep its sectional lists
  consistent with the spec/plan structure changes, stating each operative
  fact once in the section that owns it.
- **R-8** — The implementation's diff SHALL remain confined to the six
  enumerated files (the four references, the verify card, the remote-body
  format); every other tracked file — `floor.md` included — SHALL remain
  byte-identical. This is the spec's own preservation criterion: the
  Not Included boundary above is protected by this criterion, not by
  prose alone.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | spec-structure-standards.md mandates the behavior-space negation enumeration (must-not-do items + unchanged-behavior preservation) as an authoring duty, stated and owned separately from §2's Not Included | structural | Fact check: read the amended standard; locate the mandated enumeration and confirm it carries both questions and its separation clause from §2 — a section-heading grep alone does not observe this |
| SC-2 | spec-structure-standards.md §3 names the RFC 2119 negation forms (SHALL NOT / MUST NOT) alongside SHALL/SHOULD/MAY | structural | Fact check: read §3; confirm the negation forms are named in the requirements vocabulary |
| SC-3 | spec-structure-standards.md §4 admits absence criteria as first-class success criteria whose instruments observe absence | structural | Fact check: read §4; confirm the admission and the absence-observing-instrument condition |
| SC-4 | spec-structure-standards.md §9's exemplary category set includes prohibited states and transitions | structural | Fact check: read §9; confirm the categories are listed |
| SC-5 | validation-standards.md carries the negative-space dispatch check as a proactive per-dispatch check stating the three enumerated questions (implied must-not-happens → criteria; at-risk unchanged behaviors → preservation criteria; negation claims → exhaustiveness verified) | structural | Fact check: read the amended reference; confirm the check sits in the dispatch's proactive set and each of the three questions appears |
| SC-6 | The absence and negation material is owned once: the gap-analysis absence clause and the fabricated-claims negation clause point at the promoted check's enumerated questions instead of restating them | structural | Fact check: read both families; confirm the single-ownership pointers and the absence of duplicate statements |
| SC-7 | validation-standards.md carries the extraction-completeness walk with its enumerated inventory classes, stated beside the omission check and positioned for application at the spec card's existing pre-dispatch duty-of-care pass — the card's rule 7 text applies the reference unchanged | structural | Fact check: read the amended validation standards and confirm the walk, its class enumeration, and the writer-application framing; read the spec card's rule 7 and confirm it applies this reference with no card change |
| SC-8 | The spec audit criteria carry the omission question as an enumerated check bounded by the invented-requirement class | structural | Fact check: read the amended validation standards; confirm the check's own-question wording and the bound |
| SC-9 | plan-structure-standards.md carries plan-boundary exclusions content | structural | Fact check: read the amended standard; confirm the exclusions content |
| SC-10 | Each plan item's field set names unchanged behavior / regression guards | structural | Fact check: read the item field inventory in the amended standard |
| SC-11 | The plan verification summary closes over failure modes no instrument observes | structural | Fact check: read §6 Verification summary; confirm the closure statement |
| SC-12 | plan-structure-standards.md carries the deferral enumeration (decisions the plan does not make, each with its owning route) | structural | Fact check: read the amended standard |
| SC-13 | plan-validation-standards.md carries an analysis-families section whose plan-side negative-space family names exclusions-vs-reach reconciliation, absence-SC instruments, and the mirrored omission question | structural | Fact check: read the amended reference; confirm the section and the three family members |
| SC-14 | verify/SKILL.md carries the restated own-question diff-examination checks and the absence-instrument shape as a rule 11 instance | structural | Fact check: read the amended card |
| SC-15 | remote-body-format.md's sectional lists are consistent with the amended structures; each operative fact stated once | structural | Fact check: read the amended format reference; cross-check its section inventories against both amended structure standards |
| SC-16 | The implementation diff contains only the six enumerated paths; every other tracked file — floor.md included — is byte-identical | structural | Fact check: read the implementation diff at completion; verify the path set is exactly the six enumerated files and that floor.md shows no diff — a file-existence check alone does not observe the byte-identity half |

Every SC is structural: the deliverables are the amended standards
artifacts, each SC asserts what an artifact states or contains, and each
is decided by a fact-decidable check. Instruments are fact checks that
observe the stated content — never existence-only greps; byte-exact
checks appear only where identity or preservation is the stated
requirement (SC-16's byte-identity boundary is such a criterion), never
as a substitute for a behavioral or content check. No behavioral
SCs — the deck's future application of the new checks is intent-decidable
judgment exercised through the validation machinery that already governs
it, not a runtime this change owns.

## 5. Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| `.opencode#2601` (ancestor spec, closed 2026-10-14 per the remote record; delivered SC-14(d)/SC-15; verified 2026-12-12) | Delivered the reviewer-side negative-space fragments this spec promotes to own checks and extends; its Not Included declines none of the present requirements — the prior-art boundary this spec builds past | Satisfied |
| Deck governance (skill-creator admission gate) | The implementation edits tracked deck content; the governance card's gates (admission, predicate classification, vendor boundary) bind the implementation | Satisfied (the governance machinery exists and binds at implementation) |
| `local-issues` + `gh` tooling | The filing flow (remote-first reservation, local registration, pointer write) runs through them | Satisfied |
| The six target files exist on trunk | The amendments edit them | Satisfied (read 2026-12-12, Documentation Sources) |
| Spec card rule 7 (the pre-dispatch duty-of-care pass) | Consumed unchanged as the application position for the extraction-completeness walk (R-3's writer-side half); read, never edited | Satisfied (read 2026-12-12) |

## 6. Traceability

| Requirement | Success criteria |
|-------------|------------------|
| R-1 | SC-1, SC-2, SC-3, SC-4 |
| R-2 | SC-5, SC-6 |
| R-3 | SC-7, SC-8 |
| R-4 | SC-9, SC-10, SC-11, SC-12 |
| R-5 | SC-13 |
| R-6 | SC-14 |
| R-7 | SC-15 |
| R-8 | SC-16 |

Every requirement traces to at least one SC; every SC traces to exactly
one requirement — no orphan rows in either direction.

## 7. Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| Spec structure standard | Deck reference | `skills/spec/references/spec-structure-standards.md` | Read 2026-12-12 — §2 scope-space-only exclusions; §3 SHALL/SHOULD/MAY vocabulary only; §4 column inventory; §9 categories |
| Spec validation standards | Deck reference | `skills/spec/references/validation-standards.md` | Read 2026-12-12 — gap-analysis absence clause; fabricated-claims negation clause; repo-boundary containment proactive-check precedent; §Loop record rule |
| Plan structure standard | Deck reference | `skills/plan/references/plan-structure-standards.md` | Read 2026-12-12 — full section inventory: no exclusions element; item fields Deliverable/RED/GREEN/Tier/Instrument; §6 test-accounting closure |
| Plan validation standards | Deck reference | `skills/plan/references/plan-validation-standards.md` | Read 2026-12-12 — 16 defect classes; no analysis-families section; verdict contract and loop inherited from the spec side |
| Verify card | Deck skill | `skills/verify/SKILL.md` | Read 2026-12-12 — churn rule; rule 11 instrument capability; rule 13 diff examination |
| Remote-body format | Deck reference | `skills/spec/references/remote-body-format.md` | Read 2026-12-12 — sizing doctrine; spec-filing extension sectional list |
| Ancestor spec `.opencode#2601` | Issue-store record | `.opencode/.issues/2601/spec.md` | Read 2026-12-12 — SC-14(d) and SC-15 delivered the audited fragments; Not Included declines none of the present requirements |
| Search-before-filing sweep | Store + tracker | `local-issues search` + remote open-issue survey | Executed 2026-12-12 — queries "negative question", "absence criteria", "preserved behavior", "gap analysis"; 3 open remote issues surveyed; no spec covers the negative-space requirement or behavior class |
| This session's analysis | Developer statements (chat, dated) | Session record 2026-12-12 | Quoted verbatim and dated in §1 field 6 |

## 8. Cost Frame

| SC | Acting on the verification costs | Skipping it costs |
|----|----------------------------------|-------------------|
| SC-1 | A bounded edit to one reference plus a read-back — minutes | Prohibitions and preservation criteria never exist at authoring; the audit-side absence check becomes the only net, reactive and noticing-dependent |
| SC-2 | One vocabulary sentence in §3 | Prohibition requirements lack a named form; writers phrase absence imprecisely or omit it |
| SC-3 | One admission clause in §4 | Pure-negation deliverables carry no verifiable criteria |
| SC-4 | One category entry in §9 | Prohibited-state transitions go unexercised by the criteria |
| SC-5 | Promotion edit within `validation-standards.md` | Negative-space review stays noticing-dependent; silent gaps pass dispatches the check would name |
| SC-6 | Single-sourcing pointers, one ownership | Duplicate statements drift between the check and the families |
| SC-7 | The walk's mandate in the validation standards, applied at the existing duty-of-care position | Omissions surface only in fresh-context dispatch rounds — the exact loop work `#2601`'s history shows producer-side duties reduce |
| SC-8 | One enumerated check in the audit criteria | The omission question is never asked even at audit; incomplete artifacts PASS on well-formedness alone |
| SC-9 | One exclusions element in the plan standard | Plan boundaries are stated only positively; undeclared non-goals stay unasked |
| SC-10 | One field in the item inventory | Unchanged behavior GREEN risks stay unguarded per item |
| SC-11 | One closure line in §6 Verification summary | Failure modes no instrument observes go unaccounted |
| SC-12 | One enumeration element | Deferred decisions route nowhere; class 6 audits leftovers of an enumeration that was never made |
| SC-13 | The families section in the plan reference | The plan side keeps no negative-space audit at all — the structural asymmetry persists |
| SC-14 | Card edits in the verify card | Absence criteria checked by existence-only instruments; diff examination never asks its own negative questions |
| SC-15 | Sectional-list edits plus cross-check reads | Remote summaries drift from the amended structures |
| SC-16 | A diff-scope read at completion | Boundary edits ride along silently — unrelated cards and the floor change inside a change that claims only six files |

The common currency: the deck's own gap-analysis family states the cost of
absence defects — a fix ships with a silent regression. The verification
economics are all read-class; no harness, no build run.

## 9. Edge Cases

| Condition | Expected behavior |
|-----------|-------------------|
| The N-3 walk encounters material beyond the developer's statements | The walk's bound (R-3) resolves it: completeness covers the stated problem's implications — the invented-requirement class governs; anything without a developer statement or observed failure behind it is not the walk's material |
| A change whose deliverable is a pure negation (a removal or a prohibition) | R-1(c) resolves it: absence criteria are first-class; the instrument observes absence (the forbidden state's persistence or the surface's removal), never mere existence elsewhere |
| A revision to an already-delivered store artifact | The references' adoption postures resolve it: whole-artifact-on-touch conversion for the deck's tracked content; no retro-conversion of store artifacts; the spec card's revision scoping analysis governs |
| A short-path change (no plan, no dispatch) | R-4/R-5 govern full-path authoring and validation surfaces only; the short path runs under the work card unchanged — noted in Not Included |
| Concurrent deck edits by other work | The single-sourcing rule (R-2, R-7) keeps ownership unambiguous: one check owns the questions, families point at it; a conflicting restatement is a finding under the amended set itself |
| A plan item whose GREEN risks an unchanged behavior no criterion names | After this change: the plan-structure exclusion/regression-guard naming exposes it at authoring; the plan-side family catches residual cases at validation; the verify-side own-question diff check catches it at code audit |

## 10. Completion gate

Every success criterion in §4 passes before the deliverable is complete;
partial implementation is not permitted. The all-or-nothing statement is
spec content; the issue's validation record (`.issues/{N}/audit/validation.yaml`)
owns the loop history, and this document carries no implementation state.
