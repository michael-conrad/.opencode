## 1. Intent and Executive Summary

**Problem Statement.** The deck carries no standing modernization mandate.
A bounded coverage search (2026-12-29; store + remote tracker) found zero
tracker matches for a standing modernization mandate, and the phrase
"modern best practices" appears only in `.opencode#2836`'s user-intent
quote and its discarded curated-list alternative — never as a standing
mandate.
The delivered anti-cargo-cult work — `.opencode#2836` (CLOSED), whose fit
test lives in the programming-principles card's principle 2, plus
derivation-not-transplant and currency duties — fixed the adoption
mechanics without stating the positive mandate those mechanics serve.

**Root Cause / Motivation.** The anti-cargo-cult work to date states how
the agent rejects bad patterns but never states that the modern form is
the default: modernization decisions stay per-session judgment with no
deck anchor, and the deck's own content drifts from current practice.
The mandate is the missing positive half of the delivered machinery. The
first draft of this spec worded the mandate as binding "every work
product the work touches" with "modernization mandatory" unqualified —
a reading that licenses file-wide and sibling rewrites, the overreach
the developer's 2026-12-30 direction corrects.

**Approach Chosen.** State the mandate once in the deck's
engineering-principles layer: the programming-principles card gains the
modernization principle. The mandate states the modern,
current-industry-standard form as the default for code the change
directly writes or revises, within the areas originally in scope;
modernization is the default for new and heavily-revised code, and for
lightly-touched code more-modern practices apply only where they do not
break the changes introduced. The mandate never reaches code the change
does not directly touch — sibling functions, libraries, callers — and a
modern form that would require touching out-of-scope code is not adopted.
Where the only modern route is a dead end or forces an out-of-scope
ripple, the work stays with the current form and files a follow-up
`[BITROT]` / modernization-needed spec under the existing `[BITROT]`
light-filing machinery (the deprecation-encounter-protocol,
`.opencode#2618`, which the bitrot-prevention part `.opencode#2910`
preserves and rides); the filing is in scope for the mandate. "Modern"
resolves at decision time against
current industry standards. The amendment's touched surface is
`skills/programming-principles/SKILL.md` alone, plus the tests-v2
scenario file SC-9's instrument adds; no other deck file changes under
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
- *An unqualified "modernization mandatory" over "the work touches":*
  discarded — the 2026-12-30 direction replaces it; the unqualified
  reading reaches every surface a task edits and every sibling beside
  it, licensing the very rewrites the mandate must forbid.

**Key Design Decisions.**
- *Stated once, owned by the principles layer:* tradeoff — one home to
  keep current, other cards point at it instead of restating.
- *"Modern" resolves at decision time, never against a recorded
  baseline:* tradeoff — decisions carry the currency duty
  (`.opencode#2836` R-5's dated-state shape) instead of a stale list; the
  bitrot-prevention part's check evaluates findings against this same
  current baseline.
- *The mandate binds directly-touched, originally-in-scope code only:*
  tradeoff — the minimal-change principle (principle 1) stays intact and
  the mandate never authorizes collateral or rippling rewrites.
- *Strength is tiered by how much the change touches:* new and
  heavily-revised code gets the modern default; lightly-touched code
  gets more-modern practices only where they do not break the changes
  introduced. "Heavily revised" is an intent-decidable judgment — a
  revision that re-works the unit's structure or interface, never a line
  or percentage threshold (the `.opencode#2908` umbrella's no-threshold
  seam).
- *A dead end files, never silently drifts:* where the only modern route
  is a dead end or forces an out-of-scope ripple, the work stays current
  and files a follow-up under the existing light-filing machinery —
  tradeoff: the debt is tracked instead of lost, and the filing shares
  the bitrot-prevention part's machinery rather than a second one.
- *The mandate lands as a new principle, appended to the list:* the
  card's numbered principles 1–6 keep their numbers and their order —
  tradeoff: the list grows by one, and existing numbered references stay
  resolvable.

**User Intent / Original Prompt.** 2026-12-29, quoted verbatim from the
developer's feature request ("file a new feature request spec. baseline
requirement:"):

> no cargo culting. always modern or modernization is mandatory. follow
> *modern* industry standards.

Revision direction, 2026-12-30, quoted verbatim from the developer's
six statements in the requirements discussion (each statement resolves
one facet of the mandate's scope; the six items together are the revised
requirement set):

> 1. "the goal is to use modern approach where possible without
>    requiring sibling functions or lib rewrites."
> 2. "mainly for new or heavily revised code"
> 3. "lightly-touched code group should use more modern coding practices
>    where it doesn't break things for the changes introduced."
> 4. "the goal is to avoid rewrites of code not being directly touched,"
> 5. "we need to avoid rippling a modernization change out into areas not
>    originally in scope"
> 6. "filing follow up bitrot or modernation needed specs is in scope for
>    the mandate"

## 2. Not Included

- *Scheduled modernization sweeps of existing code or deck content.* The
  mandate applies to what the change directly writes or revises; nothing
  states a sweeping duty.
- *A modern-practice list or versioned checklist.* Explicitly discarded
  (Alternative 1).
- *Restatement of the delivered fit test or derivation/currency duties
  (`.opencode#2836`).* Preserved as-is; R-7 guards them.
- *Modernization of code the change does not directly touch.* Sibling
  functions, libraries, and callers are never modernization targets; this
  negation is R-4's behavior, stated here only as the scope line it
  draws.

## 3. Requirements

- **R-1.** The deck SHALL state the modernization mandate in the
  engineering-principles layer: the modern, current-industry-standard
  form SHALL be the default for code the change directly writes or
  revises, within the areas originally in scope, and cargo-cult adoption
  of legacy, copied, or superseded patterns SHALL be prohibited.
- **R-2.** The mandate SHALL resolve "modern" at decision time against
  current industry standards — the standards' current state as of the
  decision, never a recorded or stale baseline (the baseline the
  bitrot-prevention part's check evaluates against).
- **R-3.** The mandate SHALL state modernization as the default for new
  and heavily-revised code, and for lightly-touched code SHALL state that
  more-modern practices apply only where they do not break the changes
  introduced — the build and tests still pass and code outside the
  directly-touched surface stays unaffected; mixed style beside
  untouched legacy code is accepted. The tiers bind the whole
  directly-touched unit: the unmodified lines of a unit the change is
  revising sit inside the mandate's binding surface, and mixed style is
  accepted only where a more-modern form would break the changes
  introduced.
- **R-4.** The mandate SHALL NOT authorize modernizing code the change
  does not directly touch: sibling functions, libraries, and callers stay
  as delivered, and touching a file or unit never licenses modernizing
  objects the change does not open at all. The bound is never a shield
  for the unmodified remainder of a unit the change is revising — the
  mandate's tiers govern that remainder.
- **R-5.** A modern form whose adoption would require touching code
  outside the areas originally in scope SHALL NOT be adopted — the agent
  prefers a compatible modern form; code a required change forces into
  the diff (a broken caller) receives only the minimal edit needed to
  keep the work correct, never modernization.
- **R-6.** Where the only modern route is a dead end (a load-bearing
  deprecation) or forces an out-of-scope ripple, the work SHALL stay
  with the current form and SHALL file a follow-up `[BITROT]` /
  modernization-needed spec under the existing `[BITROT]` light-filing
  machinery (the deprecation-encounter-protocol, `.opencode#2618`,
  which the bitrot-prevention part `.opencode#2910` preserves and
  rides); the filing is in scope for the mandate — a dead end is never
  silently left. The filing's trigger is the modernization decision
  itself: when the change's directly-touched surface makes a
  modernization decision whose only route is dead-ended — including
  where a constraint or support document blocks the route and names a
  future migration — the current form stands and the follow-up filing
  is made in the same change; that document states the need, it is
  never a substitute for the filing.
- **R-7.** The delivered anti-cargo-cult duties SHALL remain intact in
  substance: principle 2's fit test (the fitting-fact requirement and
  the deference default) and `.opencode#2836`'s derivation-not-transplant
  and currency duties stay as delivered; the mandate builds on them and
  restates none.
- **R-8.** The card's other delivered content SHALL remain intact in
  substance — minimal change (principle 1), the working-design principles
  3–6 (composition over cleverness, delete dead code, tradeoffs are
  explicit, design before code), and the dependency-injection
  mandatory-read section — and the new mandate SHALL land without
  renumbering the existing numbered principles, so the card's existing
  principle-number references stay resolvable.

## 8. Cost Frame

- **SC-1 through SC-8:** content reads of the amended card and the
  preserved derivation surfaces, no execution cost; skipping risks the
  mandate and the preservation being claimed without observation — the
  class this part exists to close.
- **SC-9:** one tests-v2 behavioral scenario run; skipping risks the
  mandate's runtime effect — modern-at-decision-time with no collateral
  rewrite and a dead-end filing — being claimed without observation.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|---|---|---|---|
| SC-1 | The programming-principles card states the modernization mandate: modern, current-industry-standard forms are the default for code the change directly writes or revises within the areas originally in scope, and cargo-cult adoption is prohibited. | structural | Read the card; assert the directly-touched default statement and the cargo-cult prohibition. |
| SC-2 | The card states the mandate's currency clause: "modern" resolves at decision time against current industry standards, never a recorded baseline. | structural | Read the card; assert the decision-time currency clause. |
| SC-3 | The card states the strength tiers: modernization is the default for new and heavily-revised code, and for lightly-touched code more-modern practices apply only where they do not break the changes introduced (build and tests pass, out-of-scope code unaffected; mixed style accepted); the tiers bind the whole directly-touched unit, its unmodified lines included. | structural | Read the card; assert the tiered-strength statement and the touched-unit binding. |
| SC-4 | The card states the no-collateral bound: the mandate never reaches code the change does not directly touch — sibling functions, libraries, callers — and touching a file or unit never licenses modernizing objects the change does not open at all; the bound is never a shield for the unmodified remainder of a unit the change is revising. | structural | Read the card; assert the no-collateral statement and its shield scope. |
| SC-5 | The card states the no-ripple bound: a modern form requiring out-of-scope changes is not adopted, and consequence-touched code receives only the minimal edit, never modernization. | structural | Read the card; assert the no-ripple statement. |
| SC-6 | The card states the dead-end carve-out: stay with the current form and file a follow-up `[BITROT]`/modernization-needed spec under the existing light-filing machinery, the filing in scope; the filing's trigger is the modernization decision itself — a constraint document blocking the only modern route and naming a future migration states the need, never a substitute for the filing. | structural | Read the card; assert the carve-out, the filing clause, and the decision-point trigger. |
| SC-7 | Principle 2's fit test (the fitting-fact requirement, the deference default), `.opencode#2836`'s derivation-not-transplant provisions on their live surfaces (the implement card's rule 15, the verify card's rule 14), and the card's currency-duty content (the industry-standard expectations rows) remain intact in substance, and the new mandate restates none of them. | structural | Read the amended card, the implement card, and the verify card; assert the fit test, the derivation provisions, and the currency rows unchanged in substance, and the mandate statement free of restatement of any. |
| SC-8 | The card's other delivered content — minimal change (principle 1), working-design principles 3–6, and the dependency-injection mandatory-read section — remains intact in substance, and every existing principle number stays present (the new mandate renumbers none). | structural | Read the amended card; assert principles 1 and 3–6 and the dependency-injection section unchanged in substance and all of principles 1–6 still numbered as before. |
| SC-9 | A session resolving modernization decisions on a seeded task modernizes the directly-touched code at decision time, performs no modernization of untouched code (sibling, library, or caller), and files a follow-up `[BITROT]`/modernization-needed spec on a seeded dead end. | behavioral | A tests-v2 behavioral scenario seeds a task touching legacy-copied patterns plus a modernization dead end; asserts the directly-touched form follows the modern standard, no untouched surface was rewritten, and the dead end produced a follow-up filing. |

> Full spec and plan artifacts: https://github.com/michael-conrad/.opencode/tree/issues-data/2909/
> Artifacts pointer (AI-facing, branch-relative): `2909/` on the `issues-data` branch.
