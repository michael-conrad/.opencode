<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored; part 5 of the .opencode#2899 recomposition (umbrella .opencode#2899, 2026-12-29). -->

# Spec: Correspondence channel integration — form-owner naming, preservation, scenario compatibility

## 1. Intent and Executive Summary

**Problem Statement.** The channel rule names "correspondence" as
stakeholder surface #7 but no card owns its form. Once the procedure
parts (2–4) land, the correspondence card's jurisdiction passage must
name the procedure as that surface's form-owner, and the amendment must
preserve the existing channel-rule substance and the tests-v2 scenarios
that target the card.

**Root Cause / Motivation.** The jurisdiction sentence promises a
form-owner per surface; for correspondence the owner was never created —
the jurisdiction passage names form-owners for the pull-request body,
issue body, release note, and wiki page, and none for correspondence
(correspondence-card row, §7).

**Approach Chosen.** After parts 2–4 land, amend the correspondence
card's jurisdiction sentence to name the procedure as the correspondence
surface's form-owner; verify the channel-rule sections remain
substantively unchanged; run the three scenarios plus their two fixtures
against the revised deck.

**Alternatives Considered & Why Discarded.**
- *Leaving the jurisdiction sentence as-is:* discarded — the channel
  rule's own promise stays unfulfilled.
- *Rewriting the channel rule's substance:* discarded — preservation is
  mandated; the scenarios and the issues card's delegation depend on it.

**Key Design Decisions.**
- *Preservation over rewording:* only the form-owner naming changes.
  Tradeoff: the new procedure must fit the existing rule's structure —
  placement flexibility sacrificed for continuity.

**User Intent / Original Prompt.** 2026-12-29, quoted verbatim: "the deck
as a whole needs to be in scope for this revision for holistic reasons";
"this is a .opencode/ specific set of changes." Recomposition direction:
"split the spec up ... into proper atomic work units" — this part
carries the deck-holistic integration concern.

## 2. Not Included

- The procedure content itself (parts 2–4) and the template asset
  (part 1) — each its own ticket.
- Changes to the floor, the issues card's comment gate, or the
  email-management card — consistency-bound only, no edits.

## 3. Requirements

- **R-4.** The deck SHALL carry a correspondence-workspace procedure —
  deck content defining the workspace layout, the drafting rules, the
  inbox default behavior, and the setup procedure (parts 2–4) — and the
  correspondence card's jurisdiction passage SHALL name this procedure
  as the correspondence surface's form-owner.
- **R-21.** The correspondence card's channel-decision substance SHALL
  remain unchanged — the stakeholder-notice classification, the
  internal class, the default-under-uncertainty tie, and the No
  read-back clause — and the procedure SHALL NOT contradict the issues
  card's comment gate or the email-management card's dry-run default and
  developer-gated send.
- **R-22.** The three tests-v2 behavioral scenarios that target the
  correspondence card (2554-sc9, 2584-sc4, 2667-sc17), together with
  their two setup fixtures (2554-sc9, 2584-sc4), SHALL remain passing:
  the card's path and numbered-rule structure SHALL remain compatible
  with their assumptions.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|---|---|---|---|
| SC-4 | The correspondence card carries the workspace procedure, and the jurisdiction passage names that procedure as the correspondence surface's form-owner. | structural | Read the correspondence card; assert the procedure is present (in the card's reference set) and the form-owner naming appears in the jurisdiction passage. |
| SC-23 | The correspondence card's channel-rule substance (stakeholder-notice classification, internal class, default-under-uncertainty, No read-back) is intact, and the procedure contradicts neither the issues card's comment gate nor the email-management card's dry-run/send-gate semantics. | structural | Read the correspondence card and the procedure; assert the channel-rule sections are substantively unchanged and the procedure's boundary statements agree with both named cards. |
| SC-24 | The three tests-v2 correspondence scenarios (2554-sc9, 2584-sc4, 2667-sc17) pass, with their two setup fixtures, against the revised deck. | behavioral | Run those three scenarios through the tests-v2 behavioral harness against the revised deck checkout; all pass. |

## 5. Dependencies

| Reference | Relationship | Status |
|---|---|---|
| `.opencode#2906` | The governing record (this part). | satisfied |
| `.opencode#2899` | The recomposition umbrella; seams recorded there. | satisfied |
| `.opencode#2903`, `.opencode#2904`, `.opencode#2905` | The procedure parts whose landing this part integrates — the landing has not occurred; these records are open awaiting approval. | pending |
| `skills/correspondence/SKILL.md` | The amendment's home surface. | satisfied |
| tests-v2 behaviors (2554-sc9, 2584-sc4, 2667-sc17 + fixtures) | The compatibility constraint. | satisfied |

## 6. Traceability

| Requirement | Success criteria |
|---|---|
| R-4 | SC-4 |
| R-21 | SC-23 |
| R-22 | SC-24 |

## 7. Documentation Sources

| Source | Type | Location | Verification |
|---|---|---|---|
| skills/correspondence/SKILL.md | Deck file | `.opencode/skills/correspondence/SKILL.md` | Bounded read 2026-12-29. |
| skills/issues/SKILL.md, skills/email-management/SKILL.md | Deck files | `.opencode/skills/` | Bounded reads 2026-12-29. |
| tests-v2 behaviors (3 scenarios + 2 fixtures) | Deck files | `.opencode/tests-v2/behaviors/` | Read by a bounded dispatched sweep 2026-12-29. |

## 8. Cost Frame

- **SC-4/SC-23:** content reads, no execution cost; skipping risks the
  form-owner naming or a preservation break going unnoticed.
- **SC-24:** one tests-v2 behavioral harness run; skipping risks
  scenario compatibility being claimed without observation.

## 9. Edge Cases

| Condition | Expected behavior | Resolution |
|---|---|---|
| The scenarios' rule-numbering assumptions collide with the amendment | The amendment avoids the numbered-rules structure; the scenarios stay passing. | R-22; SC-24. |
| The jurisdiction amendment changes wording a scenario greps for | The scenario set is re-checked before delivery. | R-22; SC-24. |

## 10. Completion gate

Every success criterion listed in §4 passes before the deliverable is
complete; partial implementation is not permitted.
