## 1. Intent and Executive Summary

**Problem Statement.** The deck carries no standing "always check for
bitrot" duty. The existing machinery is distributed and reactive: the
deprecation-encounter-protocol covers the encounter side only and files
light `[BITROT]` tickets for unresolved deprecations (`.opencode#2618`);
the reference-currency card covers routing-reference currency only;
`.opencode#2835`'s spec-staleness class applies on discovery and
explicitly excluded retroactive sweeps. A bounded coverage search
(2026-12-29) found no proactive check duty anywhere in the deck.

**Root Cause / Motivation.** Each existing surface owns its slice and
states no check occasion as a standing duty — the gap between "on
discovery" and "always check" is the missing duty itself. Without the
standing check, bitrot accumulates until something breaks, which is
exactly what the developer's clause exists to prevent.

**Approach Chosen.** A new deck guideline states the duty once: when the
agent reads, uses, cites, or edits deck content or a dependency the work
touches, it checks that content for bitrot and resolves findings in the
same workflow — fact-decidable findings repair on discovery under the
existing repair classes, intent-decidable or scope-widening findings file
the `[BITROT]` ticket under the existing light-filing machinery. The
check evaluates against the current modern baseline — the modernization
mandate's decision-time standard (part 1's R-2) — never a recorded stale
baseline.

**Alternatives Considered & Why Discarded.**
- *Extend the deprecation-encounter-protocol instead of a new
  guideline:* discarded — that protocol's scope is the consuming
  (encounter) side, and its own scope line relegates deck-internal
  staleness to other cards; folding a general check duty in widens it
  beyond its stated scope.
- *A scheduled periodic sweep mechanism:* discarded — no developer
  statement grounds a sweeping duty; `.opencode#2835`'s recorded ground
  (no observed failure grounds a retroactive sweep) holds; check-on-touch
  is the standing-duty reading of "always check".
- *A mechanical bitrot-detector script:* discarded — deciding that
  content is stale requires reading the operative truth; the deck's
  standing ruling on script gates (`.opencode#2835`'s recorded ground)
  governs.

**Key Design Decisions.**
- *Check-on-touch occasion:* the check rides the work that touches
  content — tradeoff: coverage grows with use rather than a schedule;
  untouched content is never swept.
- *Same-workflow disposition:* findings never noted-and-waited —
  tradeoff: every finding costs a repair or a ticket, buying prevention.
- *Current-baseline evaluation:* the check evaluates against part 1's
  decision-time standard — tradeoff: the evaluation date travels with
  each finding instead of relying on a recorded baseline.
- *One guideline home:* the duty is stated once with pointers from the
  surfaces whose content it checks — tradeoff: one statement to keep
  current.

**User Intent / Original Prompt.** 2026-12-29, quoted verbatim from the
developer's feature request ("file a new feature request spec. baseline
requirement:"):

> always check for bitrot to prevent bitrot.

## 2. Not Included

- *Retroactive mass sweeps of the deck or repositories.* Explicitly
  excluded (R-5; `.opencode#2835`'s recorded ground).
- *Relocation of the existing encounter, currency, or staleness duties.*
  Preserved as-is (R-4).
- *A mechanical bitrot-detector script.* Discarded (Alternative 3).
- *Scheduled periodic sweeps.* Discarded (Alternative 2).

## 3. Requirements

- **R-1.** The deck SHALL state a bitrot-check duty: when the agent
  reads, uses, cites, or edits deck content, or a dependency the work
  touches, the agent SHALL check that content for bitrot — staleness,
  deprecated surface, superseded practice, dead references — in the same
  workflow.
- **R-2.** A bitrot finding SHALL be resolved in the same workflow,
  never noted-and-waited: fact-decidable findings (a dead reference to
  its live path, a stale citation to its current form) repair on
  discovery under the deck's existing repair classes; intent-decidable
  or scope-widening findings SHALL file the `[BITROT]` ticket under the
  existing light-filing machinery.
- **R-3.** The check SHALL evaluate against the current modern baseline
  — the modernization mandate's decision-time standard (part 1's R-2) —
  at check time, never against a recorded stale baseline.
- **R-4.** The existing machinery SHALL remain intact in substance: the
  deprecation-encounter-protocol's encounter-side scope and its
  `[BITROT]` light filing, the reference-currency card's
  routing-reference currency, and `.opencode#2835`'s on-discovery
  spec-staleness class stay as delivered; the check duty generalizes the
  check occasion, relocating none of them.
- **R-5.** The duty SHALL NOT authorize retroactive mass sweeps of the
  deck or repositories as a standing obligation — the check rides the
  work that touches content; `.opencode#2835`'s recorded ground (no
  observed failure grounds a retroactive sweep) holds.

## 8. Cost Frame

- **SC-1/SC-2/SC-3/SC-4/SC-5:** content reads of the new guideline and
  the three preserved surfaces, no execution cost; skipping risks the
  duty being claimed without observation — the class this part exists to
  close.
- **SC-6:** one tests-v2 behavioral scenario run; skipping risks the
  check-then-resolve behavior being claimed without observation.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|---|---|---|---|
| SC-1 | The new guideline states the bitrot-check duty: check-on-touch covering staleness, deprecated surface, superseded practice, and dead references. | structural | Read the guideline; assert the duty statement. |
| SC-2 | The guideline states the same-workflow disposition: repair on discovery for fact-decidable findings, `[BITROT]` ticket otherwise. | structural | Read the guideline; assert the disposition statement. |
| SC-3 | The guideline states the current-modern-baseline evaluation clause: decision-time, never a recorded baseline. | structural | Read the guideline; assert the baseline clause. |
| SC-4 | The three existing surfaces remain intact in substance: the deprecation-encounter-protocol, the reference-currency card, and `.opencode#2835`'s delivered provisions. | structural | Read each named surface; assert its provisions unchanged in substance. |
| SC-5 | The guideline states the no-retroactive-sweep negation. | structural | Read the guideline; assert the negation. |
| SC-6 | A session whose task touches content carrying a seeded bitrot defect checks it and resolves the finding in the same workflow, without sweeping untouched content. | behavioral | A tests-v2 behavioral scenario seeds a dead reference in a path the task touches; asserts the check ran, the finding was repaired or ticketed, and no untouched surface was swept. |

> Full spec and plan artifacts: https://github.com/michael-conrad/.opencode/tree/issues-data/2910/
> Artifacts pointer (AI-facing, branch-relative): `2910/` on the `issues-data` branch.
