<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored; part 1 of the engineering-baseline feature request (.opencode#2908 umbrella), 2026-12-29. -->

# Modernization mandate — modern default, modernization mandatory, no cargo culting

## 1. Intent and Executive Summary

**Problem Statement.** The deck carries no standing modernization mandate.
A bounded coverage search (2026-12-29; store + remote tracker) found zero
tracker matches for "modernization" and zero for "modern best practices".
The delivered anti-cargo-cult work — `.opencode#2836` (CLOSED), whose fit
test lives in the programming-principles card's principle 2, plus
derivation-not-transplant and currency duties — fixed the adoption
mechanics without stating the positive mandate those mechanics serve.

**Root Cause / Motivation.** The anti-cargo-cult work to date states how
the agent rejects bad patterns but never states that the modern form is
the default: modernization decisions stay per-session judgment with no
deck anchor, and the deck's own content drifts from current practice.
The mandate is the missing positive half of the delivered machinery.

**Approach Chosen.** State the mandate once in the deck's
engineering-principles layer: the programming-principles card gains the
modernization principle — modern, current-industry-standard forms are
the default for every work product the work touches, modernization is
mandatory, and cargo-cult adoption stays prohibited under the existing
fit test. "Modern" resolves at decision time against current industry
standards. The mandate binds the work in hand, never an unrelated
rewrite sweep. The amendment's touched surface is
`skills/programming-principles/SKILL.md` alone, plus the tests-v2
scenario file SC-5's instrument adds; no other deck file changes under
this spec.

**Alternatives Considered & Why Discarded.**
- *A curated modern-practice list (a versioned checklist of "modern"
  forms):* discarded — a list rots; `.opencode#2836`'s Alternative 6
  already recorded this ground when it chose currency duties with dated
  refresh triggers over a curated list, and a checklist would be the
  bitrot the mandate exists to prevent.
- *Per-card mandate restatements (each skill card restates "be
  modern"):* discarded — duplicates the duty and risks divergence; the
  single-sourcing discipline keeps the statement in the owning card, and
  other cards point at it.
- *No statement, relying on the fit test alone:* discarded — the fit
  test governs adoption decisions; it never states the positive default,
  which is exactly the gap the developer's statement names.

**Key Design Decisions.**
- *Stated once, owned by the principles layer:* tradeoff — one home to
  keep current, other cards point at it instead of restating.
- *"Modern" resolves at decision time, never against a recorded
  baseline:* tradeoff — decisions carry the currency duty
  (`.opencode#2836` R-5's dated-state shape) instead of a stale list; the
  bitrot-prevention part's check evaluates findings against this same
  current baseline.
- *The mandate binds the work in hand only:* tradeoff — the
  minimal-change principle (principle 1) stays intact; modernization
  never authorizes unrelated rewrites.
- *The mandate lands as a new principle, appended to the list:* the
  card's numbered principles 1–6 keep their numbers and their order —
  tradeoff: the list grows by one, and existing numbered references
  (this spec's own SC-3/SC-4 citations among them) stay resolvable.

**User Intent / Original Prompt.** 2026-12-29, quoted verbatim from the
developer's feature request ("file a new feature request spec. baseline
requirement:"):

> no cargo culting. always modern or modernization is mandatory. follow
> *modern* industry standards.

## 2. Not Included

- *Scheduled modernization sweeps of existing code or deck content.* The
  mandate applies to what the work touches; nothing states a sweeping
  duty.
- *A modern-practice list or versioned checklist.* Explicitly discarded
  (Alternative 1).
- *Restatement of the delivered fit test or derivation/currency duties
  (`.opencode#2836`).* Preserved as-is; R-4 guards them.

## 3. Requirements

- **R-1.** The deck SHALL state the modernization mandate in the
  engineering-principles layer: for every new or revised work product the
  work touches, the modern, current-industry-standard form SHALL be the
  default, modernization SHALL be mandatory, and cargo-cult adoption of
  legacy, copied, or superseded patterns SHALL be prohibited.
- **R-2.** The mandate SHALL resolve "modern" at decision time against
  current industry standards — the standards' current state as of the
  decision, never a recorded or stale baseline (the baseline the
  bitrot-prevention part's check evaluates against).
- **R-3.** The mandate SHALL NOT authorize modernization work beyond the
  work in hand: it binds what the task touches, it is never ground for
  unrelated rewrites, and the card's minimal-change principle (principle
  1) SHALL remain intact.
- **R-4.** The delivered anti-cargo-cult duties SHALL remain intact in
  substance: principle 2's fit test (the fitting-fact requirement and
  the deference default) and `.opencode#2836`'s derivation-not-transplant
  and currency duties stay as delivered; the mandate builds on them and
  restates none.
- **R-5.** The card's other delivered content SHALL remain intact in
  substance — the working-design principles 3–6 (composition over
  cleverness, delete dead code, tradeoffs are explicit, design before
  code) and the dependency-injection mandatory-read section — and the
  new mandate SHALL land without renumbering the existing numbered
  principles, so the card's existing principle-number references stay
  resolvable.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|---|---|---|---|
| SC-1 | The programming-principles card states the modernization mandate: modern, current-industry-standard forms are the default, modernization is mandatory, cargo-cult adoption is prohibited. | structural | Read the card; assert the mandate statement. |
| SC-2 | The card states the mandate's currency clause: "modern" resolves at decision time against current industry standards, never a recorded baseline. | structural | Read the card; assert the decision-time currency clause. |
| SC-3 | The card's minimal-change principle (principle 1) remains intact in substance, and the mandate names no sweeping authority — it binds the work in hand. | structural | Read the card; assert principle 1 unchanged and the work-in-hand scope. |
| SC-4 | Principle 2's fit test (the fitting-fact requirement, the deference default), `.opencode#2836`'s derivation-not-transplant provisions on their live surfaces (the implement card's rule 15, the verify card's rule 14), and the card's currency-duty content (the industry-standard expectations rows) remain intact in substance, and the new mandate restates none of them. | structural | Read the amended card, the implement card, and the verify card; assert the fit test, the derivation provisions, and the currency rows unchanged in substance, and the mandate statement free of restatement of any. |
| SC-5 | A session resolving a modernization decision on a seeded task adopts the modern standard at decision time and performs no unrelated modernization rewrite outside the task's touch. | behavioral | A tests-v2 behavioral scenario seeds a task touching legacy-copied patterns; asserts the delivered form follows the modern standard and no untouched surface was rewritten. |
| SC-6 | The card's other delivered content — working-design principles 3–6 and the dependency-injection mandatory-read section — remains intact in substance, and every existing principle number stays present (the new mandate renumbers none). | structural | Read the amended card; assert principles 3–6 and the dependency-injection section unchanged in substance and all of principles 1–6 still numbered as before. |

## 5. Dependencies

| Reference | Relationship | Status |
|---|---|---|
| `.opencode#2908` | The feature-request umbrella; the decomposition and seams are recorded there. | satisfied |
| `.opencode#2836` | The delivered anti-cargo-cult foundation R-4 preserves. | satisfied |
| `skills/implement/SKILL.md`, `skills/verify/SKILL.md` | The live surfaces of `.opencode#2836`'s derivation-not-transplant provisions R-4 preserves. | satisfied |
| `skills/programming-principles/SKILL.md` | The amendment's home surface. | satisfied |
| tests-v2 behavioral harness | The execution surface for SC-5. | satisfied |

## 6. Traceability

| Requirement | Success criteria |
|---|---|
| R-1 | SC-1, SC-5 |
| R-2 | SC-2 |
| R-3 | SC-3, SC-5 |
| R-4 | SC-4 |
| R-5 | SC-6 |

## 7. Documentation Sources

| Source | Type | Location | Verification |
|---|---|---|---|
| Coverage search report | Dispatch return | Session record (2026-12-29) | Bounded dispatch over the deck store + tracker; load-bearing claims re-verified inline against source of record (tracker searches returned zero for "modernization" / "modern best practices"). |
| `.opencode#2836` spec | Store artifact | `.opencode/.issues/2836/spec.md` | Bounded read 2026-12-29 (fit test, derivation/currency duties, Alternative 6). |
| `skills/programming-principles/SKILL.md` | Deck file | `.opencode/skills/programming-principles/SKILL.md` | Bounded read 2026-12-29 (principles 1–6, dependency-injection section, industry-standard expectations rows). |
| `skills/implement/SKILL.md` | Deck file | `.opencode/skills/implement/SKILL.md` | Bounded read 2026-12-29 (rule 15 — derivation, not transplant). |
| `skills/verify/SKILL.md` | Deck file | `.opencode/skills/verify/SKILL.md` | Bounded read 2026-12-29 (rule 14 — derivation, not transplant, review side). |

## 8. Cost Frame

- **SC-1/SC-2/SC-3/SC-4/SC-6:** content reads of the amended card and
  the preserved derivation surfaces, no execution cost; skipping risks
  the mandate and the preservation being claimed without observation —
  the class this part exists to close.
- **SC-5:** one tests-v2 behavioral scenario run; skipping risks the
  mandate's runtime effect — modern-at-decision-time with no unrelated
  rewrite — being claimed without observation.

## 9. Edge Cases

| Condition | Expected behavior | Resolution |
|---|---|---|
| The task touches a dependency with no modern route (a load-bearing deprecation) | The mandate resolves against current standards; a dead end follows the deprecation-encounter-protocol's carve-out cross-referencing the owning `[BITROT]` ticket — modernization is mandatory but never breaks the work on a dead end. | R-1, R-2. |
| Two modern candidates conflict for one decision | The fit test's fitting fact decides which modern form fits the requirement; the mandate states the default, never the tiebreak. | R-1, R-4. |
| The task is a read-only audit touching nothing revisable | The mandate binds nothing created or revised; the bitrot-prevention part's check duty still applies to content read. | R-1, R-3. |
| Modernization and minimal change appear to conflict on one task | Minimal change wins: the mandate binds the work in hand, never unrelated modernization. | R-3. |
| An implementation proposes renumbering the card's principles to make room for the mandate | R-5's stability clause answers no: the mandate lands appended, existing numbers stay. | R-5; SC-6. |

## 10. Completion gate

Every success criterion listed in §4 passes before the deliverable is
complete; partial implementation is not permitted.
