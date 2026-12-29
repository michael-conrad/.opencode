<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored; defect observed on .opencode#2899's validation loop (2026-12-29); developer direction: split over-fat specs into atomic work units — the deck defect needs a spec. -->

# Spec-fix: Validation loop — over-fat multi-concern specs resolve Recompose, standing re-evaluation authority, roadmap docs

## 1. Intent and Executive Summary

**Problem Statement.** The `.opencode#2899` spec welded five independent
concerns — starter template asset, drafting procedure, inbox default
procedure, workspace provisioning, channel integration amendments — into
one 25-requirement artifact. Its validation loop ran seven fresh-context
rounds, every verdict FAIL, with findings spanning those distinct
concerns. The loop's structural re-evaluation fired twice and resolved
**Sound** both times: each finding was judged remediable, so in-place
revision continued instead of recomposing the artifact into atomic work
units. The deck's recomposition machinery (issues card §4) exists, but its
trigger — the **Recompose** outcome — never fired because the fatness
judgment returned the wrong verdict, and the work stopped at an escalation
instead of re-evaluating.

**Root Cause / Motivation.** Three compounding gaps: (1) the structural
re-evaluation's fatness examination judges findings rather than shape — a
Sound verdict requires the artifact's shape to be right, but the running
judgment treated content-fixability as shape-soundness; (2) the
re-evaluation duty is not stated as standing and token-free, so the agent
treated the escalation exit as a wall instead of re-splitting on its own
initiative; (3) the deck names no roadmap/governing-document remedy
class: a bounded sweep of the deck's `skills/`, `guidelines/`,
`reference/`, `floor.md`, and `docs/` surfaces found zero "roadmap"
mentions (Documentation Sources row) — the recomposition umbrella covers
only the recomposition case, so the general anti-stoppage remedy had no
stated home.

**Approach Chosen.** Amend the validation standards' structural
re-evaluation and loop sections: concern enumeration with the
multi-concern→Recompose resolution, the shape-rightness clause for Sound,
the standing token-free re-evaluation authority (split, re-analyze,
reassign), and the roadmap/governing-doc remedy; extend the spec card's
rule 7 with the writer-side fatness self-check.

**Alternatives Considered & Why Discarded.**
- *Leave the re-evaluation as-is and rely on reviewer findings to
  accumulate:* discarded — the observed loop consumed seven rounds and
  ended in escalation; the trigger for the split is the re-evaluation's
  own verdict, not the findings.
- *A numeric threshold for fatness (count of requirements/SCs):*
  discarded — the floor's principle holds: intent-decidable determinations
  are never scripted, and a count trigger would both over- and
  under-split.
- *Moving the split duty entirely to the spec card's authoring rule:*
  discarded — the defect manifests mid-loop, after authoring; the loop
  section must own the verdict.

**Key Design Decisions.**
- *The concern enumeration is the evidence, not a threshold:* the
  verdict cites the enumerated concerns and the loop history; judgment
  decides. Tradeoff: verdicts remain judgment-shaped and reviewable
  rather than mechanically computed — determinism sacrificed for
  intent-decidability.
- *Standing authority over per-case direction:* the re-evaluation duty
  needs no developer token, so the loop never stalls at a wall that
  re-splitting would remove. Tradeoff: the agent acts without per-case
  approval on decomposition decisions — a round-trip is sacrificed for
  stoppage prevention.
- *Governing/roadmap docs are first-class remedies:* the umbrella of a
  recomposition and any cross-ticket roadmap spec are named as the
  durable record the split leaves behind. Tradeoff: one more artifact
  class for the deck to maintain — durability is bought with authoring
  cost.

**User Intent / Original Prompt.** 2026-12-29, quoted verbatim:

> so why in the fuck have you not split the spec up if it keeps doing
> this into proper atomic work units like the deck is supposed to
> mandate? this is a deck defect that needs a spec to address. file a
> fix spec.

> full re-evaluation of your own work is always in scope to split up
> tickets and to re-analyze and reassign atomic work units as needed to
> address defects like this.

> this includes the creation of roadmap governing docs/specs as needed
> to prevent this type of work stoppage.

Observed failure: the `.opencode#2899` validation record (7 rounds, FAIL
verdicts, Sound re-evaluations at cycles 3 and 5, escalation at cycle 7).

## 2. Not Included

- *The recomposition protocol's mechanics (issues card §4).* Unchanged;
  this fix makes its trigger reachable.
- *Retroactive re-verdicts of `.opencode#2899`'s prior re-evaluations.*
  The recorded history stands as evidence.
- *`.opencode#2899`'s own recomposition.* Performed separately under the
  protocol this fix arms.
- *Changes to the verify card or the dispatch machinery.* The defect sits
  in the validation loop's re-evaluation discipline, not in review
  dispatch.
- *A numeric fatness threshold.* Explicitly excluded per R-6.

## 3. Requirements

- **R-1.** The structural re-evaluation's fatness examination SHALL
  enumerate the artifact's distinct concerns and atomic work units, and
  SHALL resolve **Recompose** when the artifact's stated problem spans
  multiple independent concerns, each capable of standing as its own
  spec/plan/delivery.
- **R-2.** The re-evaluation SHALL resolve **Recompose** — and SHALL NOT
  resolve Sound — when the loop's own history evidences the over-fat
  shape: findings across rounds spanning the artifact's distinct
  concerns, however remediable each individual finding is. A Sound
  verdict requires the artifact's *shape* to be right, not merely its
  content fixable.
- **R-3.** Every recorded re-evaluation outcome — Sound, Recompose,
  Intent-unreachable — SHALL carry the enumerated concern set, so a
  mis-judged Sound is detectable on review of the validation record.
- **R-4.** The **Recompose** outcome SHALL supersede in-place revision:
  the issues card §4 split runs in the same workflow (parts filed and
  linked, umbrella rewritten, developer notified). This restates the
  existing protocol's trigger side; the protocol's mechanics are unchanged.
- **R-5.** The spec card's rule 7 pre-dispatch duty-of-care pass SHALL
  include the fatness self-check: a writer whose completed draft spans
  multiple independent concerns recomposes the artifact before dispatching
  validation, so over-fat artifacts do not consume loop rounds before the
  re-evaluation fires. The rule's existing provisions — the duty-of-care
  pass itself, the dispatch reviewer charter, and the bounded dispatch
  prompt — SHALL remain intact under this amendment.
- **R-6.** The amendment SHALL NOT introduce a numeric threshold: the
  fatness judgment stays intent-decidable — the enumerated concerns and the
  loop history are its evidence, and SHALL NOT be decided by a count
  trigger.
- **R-7.** Full re-evaluation of the agent's own work SHALL always be in
  scope and SHALL NOT be gated on authorization: whenever the loop's
  evidence shows the artifact's shape defective, the agent running the
  loop SHALL split the ticket, re-analyze its scope, and reassign atomic
  work units on its own initiative, without waiting for developer
  direction — the re-evaluation duty is standing, and a work stoppage
  caused by waiting for direction instead of re-evaluating is the defect
  this requirement removes.
- **R-8.** The agent SHALL create roadmap/governing documents or specs as
  needed when they prevent this work-stoppage class — a governing doc or
  spec that records the decomposition and sequencing of the work units,
  so the split is durable and subsequent work routes through it. The
  umbrella record of a recomposition is one such governing doc; a
  roadmap spec spanning tickets is another.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|---|---|---|---|
| SC-1 | The validation standards state the concern-enumeration duty and the multi-concern→Recompose resolution for the structural re-evaluation. | structural | Read the validation standards; assert the enumeration duty and the Recompose resolution for multi-concern artifacts. |
| SC-2 | The validation standards state that persistent cross-round finding breadth resolves Recompose, and that Sound requires shape-rightness. | structural | Read the validation standards; assert both clauses. |
| SC-3 | The validation standards require every recorded re-evaluation outcome to carry the enumerated concern set. | structural | Read the validation standards; assert the recorded-outcome requirement. |
| SC-4 | A validation loop over a seeded over-fat multi-concern spec produces a Recompose outcome, not Sound — and the split proceeds in the same workflow without any developer token (parts filed and linked, umbrella rewritten). | behavioral | A tests-v2 behavioral scenario seeds an over-fat multi-concern spec and runs the loop; the recorded re-evaluation outcome is Recompose, and the parts and umbrella exist afterward with no developer direction in the transcript. |
| SC-5 | The spec card's rule 7 names the fatness self-check before the validation dispatch, and the rule's existing provisions — the duty-of-care pass, the dispatch reviewer charter, and the bounded dispatch prompt — remain intact. | structural | Read the spec card; assert the self-check sentence and the presence of the existing duty-of-care pass, reviewer charter, and bounded-prompt provisions unchanged in substance. |
| SC-6 | The amended loop machinery introduces no numeric threshold, and the existing spin/count/escalation exits and the issues card §4 protocol's mechanics remain unchanged in substance. | structural | Read the amended standards and the issues card §4; assert no numeric threshold was introduced and the existing machinery is intact. |
| SC-7 | The loop section states the standing, token-free full re-evaluation authority: split the ticket, re-analyze scope, reassign atomic work units, without waiting for developer direction. | structural | Read the amended standards; assert the standing-authority statement. |
| SC-8 | The loop section names roadmap/governing doc or spec creation as the sanctioned remedy that prevents this work-stoppage class. | structural | Read the amended standards; assert the governing-doc remedy statement. |

## 5. Dependencies

| Reference | Relationship | Status |
|---|---|---|
| `.opencode#2901` | The governing record (this spec). | satisfied |
| `.opencode#2899` + its validation record | The observed-failure evidence and the fix's provenance. | satisfied |
| `skills/spec/references/validation-standards.md` | The amendment's home surface (loop and re-evaluation sections). | satisfied |
| `skills/spec/SKILL.md` rule 7 | The writer-side fatness self-check lands here. | satisfied |
| `skills/issues/SKILL.md` §4 | The recomposition protocol whose trigger this fix arms; unchanged. | satisfied |
| tests-v2 behavioral harness | The execution surface for SC-4. | satisfied |

## 6. Traceability

| Requirement | Success criteria |
|---|---|
| R-1 | SC-1 |
| R-2 | SC-2 |
| R-3 | SC-3 |
| R-4 | SC-4 |
| R-5 | SC-5 |
| R-6 | SC-6 |
| R-7 | SC-7 |
| R-8 | SC-8 |

## 7. Documentation Sources

| Source | Type | Location | Verification |
|---|---|---|---|
| `.opencode#2899` validation record | Store artifact | `.opencode/.issues/2899/audit/validation.yaml` | Bounded read 2026-12-29 (7 rounds, Sound at cycles 3/5, escalation at 7). |
| `skills/spec/references/validation-standards.md` | Deck file | `.opencode/skills/spec/references/validation-standards.md` | Bounded read 2026-12-29 (loop + structural re-evaluation sections). |
| `skills/spec/SKILL.md` | Deck file | `.opencode/skills/spec/SKILL.md` | Bounded read 2026-12-29 (rule 7). |
| `skills/issues/SKILL.md` §4 | Deck file | `.opencode/skills/issues/SKILL.md` | Bounded read 2026-12-29 (recomposition protocol). |
| Deck roadmap-mention sweep | Deck files | `.opencode/{skills,guidelines,reference,floor.md,docs}` (bounded surface set) | Bounded grep sweep 2026-12-29 — zero "roadmap" mentions across the named surfaces. |

## 8. Cost Frame

- **SC-1/SC-2/SC-3/SC-5/SC-6/SC-7/SC-8:** content reads of the amended
  deck files, no execution cost; skipping risks the deck defect
  persisting — the class this fix exists to close.
- **SC-4:** one tests-v2 behavioral scenario run; skipping risks the
  recomposition trigger being claimed without observation — the very
  failure mode that produced the seven-round loop.

## 9. Edge Cases

| Condition | Expected behavior | Resolution |
|---|---|---|
| A loop's findings stay within one concern across rounds | Sound remains admissible; the concern enumeration shows a single concern. | R-1/R-2's judgment; SC-2's shape-rightness clause. |
| The artifact is over-fat but the loop is at round one | The writer-side self-check (R-5) recomposes before the first dispatch. | SC-5. |
| A split produces parts that are themselves over-fat | Each part's own loop re-evaluates it the same way; the re-evaluation duty is standing. | R-7. |
| The recomposition spans tickets in different stores | The umbrella is a roadmap/governing doc naming the parts by qualified reference; routing follows the issues card. | R-8. |

## 10. Completion gate

Every success criterion listed in §4 passes before the deliverable is
complete; partial implementation is not permitted.
