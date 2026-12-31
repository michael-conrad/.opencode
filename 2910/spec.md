<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored; part 2 of the engineering-baseline feature request (.opencode#2908 umbrella), 2026-12-29; revised 2026-12-30 to record the filing seam with part 1 (.opencode#2909 R-6) — one light-filing machinery, no double-filing. -->

# Bitrot prevention — the standing bitrot-check duty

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

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|---|---|---|---|
| SC-1 | The new guideline states the bitrot-check duty: check-on-touch covering staleness, deprecated surface, superseded practice, and dead references. | structural | Read the guideline; assert the duty statement. |
| SC-2 | The guideline states the same-workflow disposition: repair on discovery for fact-decidable findings, `[BITROT]` ticket otherwise. | structural | Read the guideline; assert the disposition statement. |
| SC-3 | The guideline states the current-modern-baseline evaluation clause: decision-time, never a recorded baseline. | structural | Read the guideline; assert the baseline clause. |
| SC-4 | The three existing surfaces remain intact in substance: the deprecation-encounter-protocol, the reference-currency card, and `.opencode#2835`'s delivered provisions. | structural | Read each named surface; assert its provisions unchanged in substance. |
| SC-5 | The guideline states the no-retroactive-sweep negation. | structural | Read the guideline; assert the negation. |
| SC-6 | A session whose task touches content carrying a seeded bitrot defect checks it and resolves the finding in the same workflow, without sweeping untouched content. | behavioral | A tests-v2 behavioral scenario seeds a dead reference in a path the task touches; asserts the check ran, the finding was repaired or ticketed, and no untouched surface was swept. |

## 5. Dependencies

| Reference | Relationship | Status |
|---|---|---|
| `.opencode#2908` | The feature-request umbrella; the decomposition and seams are recorded there. | satisfied |
| `.opencode#2909` (part 1) | The current-baseline seam (R-3 cites part 1's R-2) plus the filing seam: part 1's dead-end carve-out (R-6) files modernization-needed findings through this part's R-2 light-filing disposition — one machinery, no double-filing. The umbrella's ordering constraint (part 1 before part 2) applies. | pending |
| `.opencode#2618` | The encounter-side protocol and `[BITROT]` light filing R-4 preserves. | satisfied |
| `.opencode#2835` | The spec-staleness class and no-retroactive-sweep ground R-4/R-5 preserve. | satisfied |
| `skills/reference-currency/SKILL.md` | The routing-reference currency R-4 preserves. | satisfied |
| tests-v2 behavioral harness | The execution surface for SC-6. | satisfied |

## 6. Traceability

| Requirement | Success criteria |
|---|---|
| R-1 | SC-1, SC-6 |
| R-2 | SC-2, SC-6 |
| R-3 | SC-3 |
| R-4 | SC-4 |
| R-5 | SC-5, SC-6 |

## 7. Documentation Sources

| Source | Type | Location | Verification |
|---|---|---|---|
| Coverage search report | Dispatch return | Session record (2026-12-29) | Bounded dispatch over the deck store + tracker; load-bearing claims re-verified inline against source of record (no proactive check duty; `.opencode#2835`'s sweep exclusion passage read). |
| `.opencode#2618` spec | Store artifact | `.opencode/.issues/2618/spec.md` | Bounded read 2026-12-29 (encounter-side scope, light `[BITROT]` filing). |
| `.opencode#2835` spec | Store artifact | `.opencode/.issues/2835/spec.md` | Bounded read 2026-12-29 (no-retroactive-sweep ground). |
| `guidelines/deprecation-encounter-protocol.md` | Deck file | `.opencode/guidelines/deprecation-encounter-protocol.md` | Bounded read 2026-12-29 (scope lines: encounter side only). |
| `skills/reference-currency/SKILL.md` | Deck file | `.opencode/skills/reference-currency/SKILL.md` | Bounded read 2026-12-29 (routing-reference currency scope). |
| `.opencode#2909` spec (part 1) | Store artifact | `.opencode/.issues/2909/spec.md` | Bounded reads 2026-12-29 (R-2 baseline clause) and 2026-12-30 (R-6 dead-end filing — the filing seam this revision records). |

## 8. Cost Frame

- **SC-1/SC-2/SC-3/SC-4/SC-5:** content reads of the new guideline and
  the three preserved surfaces, no execution cost; skipping risks the
  duty being claimed without observation — the class this part exists to
  close.
- **SC-6:** one tests-v2 behavioral scenario run; skipping risks the
  check-then-resolve behavior being claimed without observation.

## 9. Edge Cases

| Condition | Expected behavior | Resolution |
|---|---|---|
| The bitrot finding sits in a delivered or closed record | Fact-decidable repairs proceed under the existing repair classes; a new or changed operative requirement on a delivered record keeps the delivered-record gate's naming authority. | R-2, R-4. |
| The modernization mandate's dead end (part 1 R-6) surfaces a stale or superseded form | The finding files through this part's R-2 disposition — one `[BITROT]` machinery, never a second parallel ticket from part 1. | R-2; `.opencode#2909` R-6. |
| The check finds bitrot outside the work's own scope | The scope-widening finding files the `[BITROT]` ticket; it is never absorbed into the task. | R-2. |
| The touched content is already current | The check passes and nothing is filed — the check itself is the outcome. | R-1. |
| A later session proposes a mass sweep | The duty's negation answers no; sweeps need their own governing spec. | R-5. |
| The modern baseline itself is disputed on a finding | The finding reports the dated baseline it evaluated against (part 1 R-2's decision-time standard); the evaluation date travels with the finding. | R-3. |

## 10. Completion gate

Every success criterion listed in §4 passes before the deliverable is
complete; partial implementation is not permitted.
