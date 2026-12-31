# [SPEC] Deferral integrity — a spec's deferrals name matching implementers (validation defect class)

## 1. Intent and Executive Summary

**Problem Statement.** The deck's validation standards carry no check for a
dangling deferral: a spec (or the spec set it belongs to) marks work as
deferred — "follow-up", "later spec", `[BITROT]`, or equivalent — without
naming a matching implementer, and the deferred item can then never be
completed to anything: it is not implemented, and it is not excluded either,
so it is silently lost. §2's explicit-exclusion rule covers out-of-scope
exclusions; a deferral is a different animal — a claim of eventual
in-scope-elsewhere — and the gap between the two is the uncovered hole.
Observed instance 2026-12-30: during the `.opencode#2909` / `.opencode#2910`
revision work, the authoring session flagged a same-session defect (the
`.opencode#2908` umbrella's false factual claim) "for later" with no
matching filing — the developer classified the pattern as a defect in the
spec set and directed a standing fix so deferrals cannot recur going
forwards.

**Root Cause / Motivation.** The validation standards check a spec's own
content — scope claims, traceability, instrument capability — but never the
completeness of its pointer-out commitments: work the spec schedules
elsewhere. A deferral to nowhere is invisible to every existing class; it is
not an invented requirement, an untestable criterion, or scope creep inside
the spec — it is an incomplete pointer in the spec set, and no class asks
the pointer to resolve. The fix must stand in the criteria source so every
future spec review applies it — a per-fix repair changes nothing going
forward.

**Approach Chosen.** The validation standards' defect-class enumeration gains
one standing defect class — the dangling deferral — phrased as reviewer
judgment like its siblings (no keyword tables): at every spec validation the
reviewer enumerates the artifact's deferral markers, and each must resolve to
one of three closed routes. The class re-applies at every review of the
record, so an implementer that closed or emptied between reviews is caught
at that review.

**Alternatives Considered & Why Discarded.**
- *A retroactive SC on the pending specs (`.opencode#2909` /
  `.opencode#2910`):* discarded — a success criterion is spec-local and
  would bind only those two specs, buying no going-forward protection; a
  spec-set authoring discipline is not a property of those deliverables
  (scope creep inside the mandate/bitrot requirements); and their deferrals
  are already reconciled in this session's record, so the standing class
  covers them at their next pipeline review anyway.
- *Restating `.opencode#2845`'s delivered equivalence in the `spec` card:* 
  discarded — that record (delivered, closed 2026-12-17) states the
  deferred-≡-discarded equivalence at the decision surface — the
  `implement`/`plan` cards — and its authoring record explicitly excluded
  the spec-card surface. Restating the equivalence here would duplicate
  delivered content; what is missing and what the developer's direction
  demands is the review-time check on the spec set, which no delivered card
  sentence carries.
- *A mandatory `§Deferrals` section in the spec structure standard:*
  discarded — a new mandatory section is a heavier structural change (every
  future spec gains a section to maintain) for a check one defect class
  delivers; the check is reviewer-side enumeration over the artifact as
  written, so a zero-deferral spec needs no new authoring artifact.
- *A deck guideline (prose discipline):* discarded — prose guidance is
  advisory; the defect classes are the enforced check every fresh-context
  reviewer reads as the criteria source.
- *Adding to `floor.md`:* discarded — the always-injected surface rule;
  validation checks live in the criteria source (skill-creator admission
  gate 8).

**Key Design Decisions.**
- *Stated in the criteria source, never a per-dispatch prompt edit:* the
  criteria-invariance clause reserves criteria-set changes to deck
  governance; this spec is the governance vehicle, and the class lands in
  the reference file the deck's reviewers already read.
- *Intent-decidable, judgment-phrased:* what counts as a deferral marker and
  a matching implementer is reviewer judgment — no keyword list, no
  trigger-word table (the standards' own framing discipline, and the deck's
  standing ruling against scripted intent checks).
- *Three resolution routes, closed set:* named implementer / explicit §2
  exclusion / in current scope — the routes key on artifacts the spec
  structure standard already owns (store references, §2, §3 scope), so the
  check needs no new authoring machinery to satisfy.
- *Re-applies at every review:* the implementer's then-current existence is
  verified at review time — a record that closed or emptied without
  delivering the deferred item is no implementer at that review.

**User Intent / Original Prompt.** 2026-12-30, quoted verbatim from the
developer's statements in the review discussion:
> "the agent seems to be deferring things causing specs that can't be
> implemented to completion: things marked as deferred without a matching
> spec to implement are defects in the spec set"
> "this deferral principle problem needs an SC added to include the fix to
> prevent deferrals going forwards also. discuss."
> "I hae no idea. Per your recommendation."
> "the deck being fixed is the goal"

The final two statements accepted the standing-check recommendation — the
validation-standards defect class delivered as its own spec — over the
spec-local alternatives, and keyed the fix to the deck's criteria bar.

## 2. Not Included

- The `implement`/`plan` card deferral sentences (`.opencode#2845`,
  delivered): the decision-side equivalence is delivered content; untouched.
- The plan-side deferral enumeration (`.opencode#2829`, delivered —
  plan-structure-standards carries the deferral enumeration, each item with
  its owning route): the plan side is covered; this spec covers the spec
  side.
- The `spec` card prose and the spec structure standards: no new mandatory
  section and no card-sentence change — the check lives in the validation
  standards the reviewer already loads.
- Retroactive SC additions to the pending specs (`.opencode#2909`,
  `.opencode#2910`): a spec-authoring discipline is not a property of their
  deliverables (scope creep inside the mandate/bitrot requirements); their
  deferrals are reconciled in this session's record and the class covers
  them at their next pipeline review.
- Mechanical enforcement (keyword lists, trigger tables, scripted
  detection): intent-decidable; the standards' framing discipline applies.
- `floor.md`: never — the always-injected surface rule (skill-creator
  admission gate 8).
- The encounter-side disposition machinery itself: a dangling deferral
  discovered during work is repaired or ticketed under the existing
  disposition classes (`.opencode#2910` pending; the store-record repair
  authority meanwhile) — this change adds only the review-time check.

## 3. Requirements

- **R-1.** `skills/spec/references/validation-standards.md` SHALL carry a
  standing defect class covering the dangling deferral. The class states the
  defect as reviewer judgment: a spec — or the spec set it belongs to —
  carries a deferral marker (work named as deferred, scheduled outside the
  current spec's own scope) that resolves to none of the three routes:
  (a) a named implementer, being an existing store/tracker record in any
  pipeline state (including pending), named by qualified
  `{owner}/{repo}#N`-form reference and carrying the deferred item at the
  review's time; (b) the item explicitly excluded under the spec structure
  standard's §2 Not Included; or (c) the item inside the current spec's own
  scope. A deferral resolving to none is a finding under the class. The
  class MUST NOT be phrased as a keyword or trigger-word scan — marker
  recognition and route resolution are reviewer judgment, like every sibling
  class.
- **R-2.** The class SHALL sit inside the page's defect-class enumeration,
  so the verdict contract's finding bar governs it and every validation
  dispatch applying the criteria source applies it with no activation step
  or dispatch-time prompt edit.
- **R-3 (preservation + negation).** The change SHALL be additive only: the
  enumerated defect classes keep their numbers and wording; the analysis
  families, the negative-space check, the extraction-completeness walk, the
  repo-boundary containment section, the loop section, and the
  criteria-invariance section SHALL read unchanged after the change. The
  criteria-set change MUST NOT route through a dispatch-time prompt edit —
  it lands in the criteria source through the deck's governance path (this
  spec and its delivery PR).

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|---|---|---|---|
| SC-1 | `validation-standards.md` carries the dangling-deferral defect class: the text states the defect (a deferral marker resolving to no matching implementer), enumerates the three resolution routes (named implementer record / explicit §2 exclusion / in current scope), and states that a non-resolving deferral is a finding — phrased as reviewer judgment, not a keyword scan. | structural | Content read of the delivered reference: the class text is present, carries all three routes and the finding consequence, and contains no keyword/trigger-word machinery. |
| SC-2 | The class lives inside the "Defect classes" enumeration — not as a detached note elsewhere on the page — so the verdict contract's finding bar governs it and every dispatch applying the criteria source applies it with no activation text. | structural | Content read of the delivered page placement: the class is an enumerated member; the page carries no separate activation mechanism for it. |
| SC-3 | The pre-existing criteria set holds unchanged: defect classes 1–11 keep their numbers and wording, and the analysis families, negative-space check, extraction-completeness walk, repo-boundary containment, loop, and criteria-invariance sections read as before the change. | structural (absence/preservation) | Content read of the delivered page against the pre-change state (the delivery PR's branch diff): additions only in the class's insertion points; zero renumbering or rewording elsewhere. |

## 5. Dependencies

| Reference | Relationship | Status |
|---|---|---|
| `skills/spec/references/validation-standards.md` | Edit target of R-1/R-2 (the criteria source gaining the class) | satisfied (whole read 2026-12-30: eleven defect classes, no deferral coverage) |
| `skills/verify/SKILL.md` | The applying reviewer's charter; the validation dispatch reads this criteria source — no verify-card edit is required for R-2 | satisfied |
| `skills/skill-creator/SKILL.md` | Governs the deck edit's admission at implementation time (deck content under `skills/`) | satisfied |
| `.opencode#2910` | The encounter-side half of the family: a dangling deferral discovered during work is repaired or ticketed under its disposition (pending, not delivered) — one family with this review-time class, no double-filing | pending |
| `.opencode#2835` | Neighbor class: spec-staleness covers an artifact's operative provision diverging from the known operative truth; this class covers an implementer-less deferral pointer — distinct defects, no overlap | satisfied |

## 6. Traceability

| Requirement | SCs |
|---|---|
| R-1 | SC-1 |
| R-2 | SC-2 |
| R-3 | SC-3 |

## 7. Documentation Sources

| Source | Type | Location | Verification |
|---|---|---|---|
| `skills/spec/references/validation-standards.md` | Deck reference (edit target) | `.opencode/skills/spec/references/validation-standards.md` | Bounded whole read 2026-12-30 (the eleven defect classes, the analysis families, the loop section — no deferral coverage anywhere; the gap this class fills). |
| `skills/spec/references/spec-structure-standards.md` | Deck reference | §2 Not Included; §3 | Bounded read 2026-12-30 (the explicit-exclusion shape route (b) keys on; the behavior-space negation/preservation enumeration this spec's §3 composes with). |
| `skills/verify/SKILL.md` | Deck card | reviewer charter | Bounded read 2026-12-30 (the validation dispatch applies the criteria source as-is — confirms no verify-card edit is needed for R-2). |
| `.opencode#2845` spec and issue record | Store record | `.opencode/.issues/2845/` | Bounded reads 2026-12-30 (search-before-filing match analysis: a delivered, closed record; its decision-side equivalence lives on the `implement`/`plan` cards; its authoring record explicitly excluded the spec-card surface; the delivered-target naming gate defaults the requirement to the creation flow because the developer's statements never named that record). |
| `.opencode#2910` spec | Store record | `.opencode/.issues/2910/spec.md` | Bounded read 2026-12-30 (the encounter-side disposition this family rides; pending state). |
| `.opencode#2835` spec | Store record | `.opencode/.issues/2835/spec.md` | Bounded read 2026-12-30 (the spec-staleness class — an operative-provision divergence, adjacent but not covering an implementer-less deferral pointer). |
| Search-before-filing sweep | Store + tracker | `.opencode/.issues/*/spec.md` sweep; tracker searches for "dangling deferral" and "deferred without a implementer" | Executed 2026-12-30: zero tracker matches; store sweep's nearest records are `.opencode#2845` (decision-side equivalence, delivered) and `.opencode#2829` (plan-side deferral enumeration, delivered) — neither covers a spec-validation deferral-integrity check; no covering spec exists on either leg. |
| Session record | Developer statements | Review discussion, 2026-12-30 | Quoted verbatim in §1's User Intent field. |

## 8. Cost Frame

- SC-1 / SC-2: acting — one whole-page read of the delivered reference, verifying the class text and its placement. Skipping — an unenforced class text; the review bar silently misses it and dangling deferrals recur undetected.
- SC-3: acting — one branch diff read on the delivery PR. Skipping — an uncontrolled criteria-source change; every downstream review's bar silently altered without evidence of stability.

## 9. Edge Cases

| Condition | Expected behavior | Resolution |
|---|---|---|
| A deferral marker names an implementer record in pending or draft state | Resolves — the route requires a named existing record carrying the deferred item, not a delivered one | R-1 route (a) |
| The named implementer record closed or was emptied between reviews | Caught — the class re-applies at every review of the record and verifies the implementer's then-current existence; a record that no longer carries the item is no implementer at that review | R-1's re-application clause |
| A spec carries zero deferral markers | The check is vacuously satisfied; no new authoring artifact exists — the class is reviewer-side enumeration over the artifact as written, never a mandatory section or declaration | R-1, §2 |
| The implementer record lives in another repository | A qualified `{owner}/{repo}#N` reference is a valid implementer name | R-1 route (a) |
| A dangling deferral is discovered during an implementation or work session, not a validation dispatch | The disposition rides the encounter-side machinery — repaired in place or ticketed under `.opencode#2910`'s shape once delivered (the store-record repair authority governs meanwhile); the review-time class is not the family's only surface | §5 seam; §2 |

## 10. Completion gate

All success criteria pass before the deliverable is complete; partial
implementation is not permitted. A failed criterion runs the loop — FAIL →
in-place remediation → re-validate — until a zero-finding verdict; no
criterion is removed, weakened, or waived to reach it.
