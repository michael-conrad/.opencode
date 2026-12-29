## 1. Intent and Executive Summary

**Problem Statement.** The deck's decomposition coverage stops at the
authoring and dispatch sides: `.opencode#2901` R-9/R-10 (pending) cover
spec/plan authoring; `.opencode#2832`/`.opencode#2848` (delivered) cover
dispatch units. A bounded coverage search (2026-12-29) verified the
`work` and `implement` cards carry zero atomic/discrete/decompose
wording — the implementation side has no decomposition mandate.

**Root Cause / Motivation.** Decomposition coverage grew
surface-by-surface — authoring first, dispatch next — and the
implementation side was never given its duty. The `work` card's scope
statement names the order of work but never mandates discrete units; the
`implement` card's per-item discipline is cycle discipline, not unit
decomposition. Without the mandate, multi-part implementation work is
organized ad hoc and its units are not independently verifiable.

**Approach Chosen.** The mandate lands where implementation work is
organized: the `work` card's scope statement names the discrete units
and their order, and the `implement` card's per-item cycle discipline
runs per discrete unit. The shared definition — a discrete work unit is
one whose completion check the agent can run and whose material one
context holds — is recorded on the umbrella's seams; each owning surface
keeps its own sizing discipline. No numeric thresholds.

**Alternatives Considered & Why Discarded.**
- *Fold into `.opencode#2901` (amend the fix spec in place):* discarded
  — `.opencode#2901`'s scope is the validation loop and the spec/plan
  authoring cards; widening it to implementation-side work fattens the
  fix spec beyond its stated subject — the defect class that fix exists
  to close. The implementation-side mandate files separately and cites
  `.opencode#2901` as sibling.
- *A single new decomposition card:* discarded — the duty lands where
  the work is already organized (`work` and `implement` cards); a new
  card duplicates duties those surfaces already carry.
- *Numeric unit-count or unit-size thresholds:* discarded — the deck's
  floor principle holds: intent-decidable determinations are never
  scripted.

**Key Design Decisions.**
- *Two-card landing:* the scope statement owns the units and order; the
  per-item discipline owns the per-unit cycle — tradeoff: two amendments
  instead of one, each owned by the surface that already organizes that
  layer.
- *Shared definition on the umbrella:* each owning surface (spec/plan,
  dispatch, implementation) keeps its own sizing discipline — tradeoff:
  one definition to cite, three disciplines to keep coherent.
- *No relocation:* existing decomposition duties stay where they live —
  tradeoff: the mandate covers only the verified gap, never restating
  delivered or pending content.

**User Intent / Original Prompt.** 2026-12-29, quoted verbatim from the
developer's feature request ("file a new feature request spec. baseline
requirement:"):

> always break things down into discrete work units.

## 2. Not Included

- *The spec/plan-side decomposition duties (`.opencode#2901` R-9/R-10).*
  Pending sibling, not relocated (R-3).
- *The dispatch-side unit sizing (`.opencode#2832`/`.opencode#2848`).*
  Delivered, not relocated (R-3).
- *Numeric unit thresholds.* Explicitly excluded (R-4).

## 3. Requirements

- **R-1.** The deck SHALL state the implementation-side decomposition
  mandate: work is organized as discrete work units — each unit
  independently completable and verifiable, its completion check decided
  at unit definition, sized so one context holds its material — and
  multi-unit work is decomposed before implementation begins; the
  `work` card's scope statement names the units and their order.
- **R-2.** The `implement` card's per-item cycle discipline SHALL run per
  discrete unit, and its existing per-item provisions — each RED
  confirmed failing before its GREEN, never batch RED then batch GREEN —
  SHALL remain intact in substance.
- **R-3.** The mandate SHALL NOT relocate existing decomposition duties:
  the spec/plan-side duties (`.opencode#2901` R-9/R-10, pending) and the
  dispatch-side unit sizing (`.opencode#2832`/`.opencode#2848`,
  delivered) stay where they live; this mandate covers the
  implementation-side gap only.
- **R-4.** The mandate SHALL state no numeric threshold: unit count and
  unit size are judgment — the deck's floor principle holds,
  intent-decidable determinations are never scripted.
- **R-5.** The `work` card's scope statement's other elements — the
  path taken, the selection criteria that chose it, what changes, what
  "done" is checked against, what is out of scope, and any reason a card
  requires stated for a departure from a default — SHALL remain intact
  in substance under the amendment.

## 8. Cost Frame

- **SC-1/SC-2/SC-3/SC-4/SC-6:** content reads of the two amended cards
  and the preserved duties, no execution cost; skipping risks the
  mandate being claimed without observation — the class this part exists
  to close.
- **SC-5:** one tests-v2 behavioral scenario run; skipping risks the
  unit-decomposition behavior being claimed without observation.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|---|---|---|---|
| SC-1 | The `work` card's scope statement names the decomposition mandate: discrete units, each with its own completion check, and their order. | structural | Read the `work` card; assert the mandate in the scope statement. |
| SC-2 | The `implement` card runs its per-item cycle discipline per discrete unit, and its existing per-item provisions (RED-before-GREEN, never batched) remain intact in substance. | structural | Read the `implement` card; assert the per-unit discipline and the intact per-item provisions. |
| SC-3 | The spec/plan-side and dispatch-side decomposition duties remain unchanged in substance — this mandate relocates none. | structural | Read `.opencode#2901`'s R-9/R-10 and the dispatch-allocation card's unit-construction gate (rule 1), unit-sizing section, and completion-contract charter; assert all unchanged in substance. |
| SC-4 | Neither amended card states a numeric threshold for unit count or size. | structural | Read both amended cards; assert the absence of any count or size threshold. |
| SC-5 | A session given a multi-part implementation request organizes it as discrete work units — the scope statement names the units and their order, each unit carrying its own completion check — before implementation begins. | behavioral | A tests-v2 behavioral scenario presents a multi-part implementation request; asserts the scope statement names the discrete units, their order, and each unit's completion check. |
| SC-6 | The `work` card's scope statement's non-amended elements — the path taken, the selection criteria, what changes, what "done" is checked against, what is out of scope, and any reason a card requires stated for a departure from a default — remain intact in substance. | structural | Read the amended `work` card; assert the scope statement's other elements unchanged in substance beside the added unit-and-order naming, including the departure-reason element. |

> Full spec and plan artifacts: https://github.com/michael-conrad/.opencode/tree/issues-data/2911/
> Artifacts pointer (AI-facing, branch-relative): `2911/` on the `issues-data` branch.
