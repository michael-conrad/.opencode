<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored; the feature-request decomposition umbrella for the engineering-baseline mandates (2026-12-29); preemptive decomposition per the developer's standing direction, codified as .opencode#2901 R-9 (pending approval). -->

# Feature request: engineering baseline mandates — decomposition record

## The decomposition

The developer's feature request (2026-12-29) stated six baseline
requirements for the deck. The six clauses decompose into three atomic
work units plus one routing disposition; the decomposition was applied at
authoring time — preemptive, before any spec was drafted — per the
discipline the developer directed this session ("preemptively create
multiple specs representing the needed atomic work units") and which
`.opencode#2901` R-9 codifies (pending approval). This record is the
feature request's umbrella: it carries the baseline clauses verbatim, the
parts, the seams, and the routing grounds. The requirement and
success-criterion content lives in the parts, never here.

Baseline requirements (developer, 2026-12-29, quoted verbatim):

1. "no cargo culting."
2. "always modern or modernization is mandatory."
3. "always check for bitrot to prevent bitrot."
4. "follow *modern* industry standards."
5. "always break things down into discrete work units."
6. "leverage sub-agents to prevent task focus loss."

## Clause routing

| Clauses | Routing | Ground |
|---|---|---|
| 1, 2, 4 — modernization | Part 1 — a new spec | Zero tracker matches for a standing modernization mandate; "modern best practices" appears in the store only in `.opencode#2836`'s user-intent quote and discarded curated-list alternative, never as a mandate (coverage search, 2026-12-29); the delivered anti-cargo-cult work fixed adoption mechanics, never stated the mandate. |
| 3 — bitrot prevention | Part 2 — a new spec | No proactive check duty exists; `.opencode#2835` explicitly excluded retroactive sweeps; the deprecation-encounter-protocol covers the encounter side only. |
| 5 — discrete work units | Part 3 — a new spec | The `work` and `implement` cards carry zero decomposition wording; the spec/plan side (`.opencode#2901`, pending) and the dispatch side (`.opencode#2832`/`.opencode#2848`, delivered) are covered — the implementation side is the gap. |
| 6 — sub-agent leverage | No part | `.opencode#2832` (CLOSED, delivered) carried this exact developer statement in its user intent (2026-12-13, verbatim) and delivered the mandate — the dispatch-allocation card's allocation default and the floor's posture sentences. A part restating delivered content would be a trivially-true restatement; no extension is stated. If the developer names an extension, it files then. |

## Parts

| Part | Qualified ref | Scope |
|---|---|---|
| 1 — modernization mandate | `.opencode#2909` | `skills/programming-principles/SKILL.md` gains the modernization mandate: modern current-industry-standard forms are the default, modernization mandatory, cargo-cult adoption prohibited; decision-time currency; work-in-hand scope; fit test preserved. |
| 2 — bitrot prevention | `.opencode#2910` | A new bitrot-prevention guideline: the standing bitrot-check duty (check-on-touch, same-workflow disposition, current-baseline evaluation, existing machinery preserved, no retroactive sweeps). |
| 3 — discrete work units | `.opencode#2911` | The `work` card's scope statement and the `implement` card's per-item discipline gain the implementation-side decomposition mandate; no relocation of existing duties; no numeric thresholds. |

## Seams — the shared conventions, interfaces, and ordering

- **Shared unit definition.** A discrete work unit is one whose completion
  check the agent can run and whose material one context holds. Each
  owning surface keeps its own sizing discipline: spec/plan units
  (`.opencode#2901` R-9/R-10, pending), dispatch units (`.opencode#2832`/
  `.opencode#2848`, delivered), implementation units (part 3).
- **Modern-baseline seam.** Part 2's bitrot check evaluates against part
  1's decision-time standard (part 1 R-2). Ordering constraint: part 1
  lands before part 2's R-3 citation resolves.
- **Preservation seams.** Each part preserves its cited delivered duties
  in its own requirements: part 1 preserves the fit test and
  `.opencode#2836`'s derivation/currency duties; part 2 preserves the
  deprecation-encounter-protocol, the reference-currency card, and
  `.opencode#2835`'s spec-staleness class; part 3 preserves the
  `implement` card's per-item provisions and the existing decomposition
  duties.
- **No numeric thresholds.** All three parts keep the floor's judgment
  discipline; no part introduces a count or size trigger.

## Routing grounds — the coverage evidence

A bounded coverage search ran 2026-12-29 (store + remote tracker, one
scoped dispatch; its load-bearing claims re-verified inline against the
source of record before this record consumed them):

- Class modernization: zero tracker matches for a standing
  modernization mandate; the phrase "modern best practices" appears in
  the store only in `.opencode#2836`'s user-intent quote and its
  discarded curated-list alternative — never as a mandate;
  `.opencode#2836` CLOSED (fit test live in programming-principles
  principle 2); related closed records
  `.opencode#1794`, `.opencode#2744`, `.opencode#2563`, `.opencode#2670`,
  `.opencode#2895` cover their own slices only.
- Class bitrot: distributed and reactive — `.opencode#2618`
  (encounter-side protocol, light `[BITROT]` filing), `.opencode#2835`
  (on-discovery spec-staleness, retroactive sweeps explicitly discarded),
  `.opencode#2764`, `.opencode#2679`, `.opencode#2847`; no proactive
  check duty.
- Class work units: `.opencode#2901` R-9/R-10 (spec/plan side, OPEN,
  pending), `.opencode#2832` R-1(d) and `.opencode#2848` (dispatch side,
  delivered); the `work` and `implement` cards carry zero
  atomic/discrete/decompose wording.
- Class sub-agents: `.opencode#2832` CLOSED, its user intent quoting the
  exact developer statement verbatim (2026-12-13).

## Authorization consequence

No implementation or PR authorization existed for any pre-split scope —
nothing is voided. The parts' implementation and PR work proceeds only
under the authorization the developer states; each part closes by its own
delivered work or triage verdict, and this umbrella closes only after
every part has closed, as a verdict-backed closure whose record states
the decomposition.

## Documentation Sources

| Source | Type | Location | Verification |
|---|---|---|---|
| Coverage search report | Dispatch return | Session record (2026-12-29) | Bounded dispatch over the deck store + `michael-conrad/.opencode` tracker + seven named surfaces; load-bearing claims re-verified inline against source of record (tracker searches, `gh issue view 2832`, card greps) before consumption. |
| `.opencode#2836` spec | Store artifact | `.opencode/.issues/2836/spec.md` | Bounded read 2026-12-29 (fit test, derivation/currency duties, Alternative 6). |
| `.opencode#2832` spec | Store artifact | `.opencode/.issues/2832/spec.md` | Bounded read 2026-12-29 (user-intent quote, delivered mandate). |
| `.opencode#2618`, `.opencode#2835` specs | Store artifacts | `.opencode/.issues/2618/spec.md`, `.opencode/.issues/2835/spec.md` | Bounded reads 2026-12-29 (encounter-side scope, no-retroactive-sweep ground). |
| `skills/programming-principles/SKILL.md` | Deck file | `.opencode/skills/programming-principles/SKILL.md` | Bounded read 2026-12-29 (principles 1, 2). |
| `skills/work/SKILL.md`, `skills/implement/SKILL.md` | Deck files | `.opencode/skills/work/SKILL.md`, `.opencode/skills/implement/SKILL.md` | Bounded reads 2026-12-29 (zero decomposition wording). |

> Full spec and plan artifacts: https://github.com/michael-conrad/.opencode/tree/issues-data/2908/
> Artifacts pointer (AI-facing, branch-relative): `2908/` on the `issues-data` branch.
