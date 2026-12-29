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
rewrite sweep.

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

## 8. Cost Frame

- **SC-1/SC-2/SC-3/SC-4:** content reads of the amended card, no
  execution cost; skipping risks the mandate being claimed without
  observation — the class this part exists to close.
- **SC-5:** one tests-v2 behavioral scenario run; skipping risks the
  mandate's runtime effect — modern-at-decision-time with no unrelated
  rewrite — being claimed without observation.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|---|---|---|---|
| SC-1 | The programming-principles card states the modernization mandate: modern, current-industry-standard forms are the default, modernization is mandatory, cargo-cult adoption is prohibited. | structural | Read the card; assert the mandate statement. |
| SC-2 | The card states the mandate's currency clause: "modern" resolves at decision time against current industry standards, never a recorded baseline. | structural | Read the card; assert the decision-time currency clause. |
| SC-3 | The card's minimal-change principle (principle 1) remains intact in substance, and the mandate names no sweeping authority — it binds the work in hand. | structural | Read the card; assert principle 1 unchanged and the work-in-hand scope. |
| SC-4 | The card's fit test (principle 2) remains intact in substance — the fitting-fact requirement and the deference default. | structural | Read the card; assert principle 2's fit test unchanged in substance. |
| SC-5 | A session resolving a modernization decision on a seeded task adopts the modern standard at decision time and performs no unrelated modernization rewrite outside the task's touch. | behavioral | A tests-v2 behavioral scenario seeds a task touching legacy-copied patterns; asserts the delivered form follows the modern standard and no untouched surface was rewritten. |

> Full spec and plan artifacts: https://github.com/michael-conrad/.opencode/tree/issues-data/2909/
> Artifacts pointer (AI-facing, branch-relative): `2909/` on the `issues-data` branch.
