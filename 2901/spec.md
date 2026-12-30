<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored; defect observed on .opencode#2899's validation loop (2026-12-29); developer direction: split over-fat specs into atomic work units — the deck defect needs a spec. 2026-12-30 revision: R-9 gains the work-amount-warranted trigger with the context-economy rationale, per the developer's triage direction on .opencode#2911. -->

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
instead of re-evaluating. The deeper defect is authoring-side: neither
the spec writer nor the plan writer carries a duty to decompose a
multi-concern requirement into atomic work units *before* drafting, so
fat specs are authored, churned through validation, and only then
recomposed.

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
stated home. A fourth gap sits upstream of the loop entirely: the authoring
cards carry no preemptive decomposition duty, so the churn-and-recompose
sequence is the deck's own default path rather than an accident.

**Approach Chosen.** Amend the validation standards' structural
re-evaluation and loop sections: concern enumeration with the
multi-concern→Recompose resolution, the shape-rightness clause for Sound,
the standing token-free re-evaluation authority (split, re-analyze,
reassign), and the roadmap/governing-doc remedy — including the tracked
roadmap file form with collision-safe naming. Upstream of the loop, give
the authoring cards the preemptive half: the spec card's rule 1
(extraction) gains the decomposition duty (one spec per atomic work
unit, umbrella or roadmap record naming the decomposition), the spec
card's rule 7 keeps the writer-side fatness self-check, and the plan
card gains the one-plan-per-spec duty with the no-planning-over-a-fat-spec
routing — with the recomposition mechanics named for the non-loop
trigger points (R-12).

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
  discarded as the sole mechanism — preemptive authoring cannot catch a
  requirement that proves fat mid-loop; the fix carries both halves, the
  authoring-side preemptive split and the loop-side verdict.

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
- *Preemptive split first, Recompose as backstop:* the authoring cards
  decompose before drafting; the loop verdict catches what slips
  through. Tradeoff: authoring gains an up-front decomposition step —
  writing speed is sacrificed for never churning a fat spec through
  validation.
- *Governing/roadmap docs are first-class remedies:* the umbrella of a
  recomposition, any cross-ticket roadmap spec, and the tracked roadmap
  file (collision-safe naming, committed through normal repo commits)
  are named as the durable records the split leaves behind. Tradeoff:
  one more artifact class for the deck to maintain — durability is
  bought with authoring cost.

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

> do we need to make preemptive adjustments to spec writer and plan
> writer to assist with preventing fat specs that need to be recomposed
> into multiple specs? it would be better to preemptively create
> multiple specs representing the needed atomic work units instead of
> churning and then deciding to block or recompose.

> using a tracked roadmap file is in scope for this as a possible
> help-fix.

> make sure that any such roadmap files are not named in such a fashion
> as to conflict with other roadmaps needed for other work.

> 2026-12-30, quoted verbatim from the developer's triage of `.opencode#2911`:

> > triage .opencode#2911; it should be in scope for create more than 1
> > spec in scenarios where the amount of work warrants it to prevent
> > agent overload, context loss, loss of focus, excessive mega-tests,
> > etc. this includes using a roadmap tracking doc if it helps

Observed failure: the `.opencode#2899` validation record (7 rounds, FAIL
verdicts, Sound re-evaluations at cycles 3 and 5, escalation at cycle 7).

## 2. Not Included

- *The recomposition protocol's mechanics (issues card §4).* Unchanged;
  this fix makes its trigger reachable and extends the mechanics'
  application to the non-loop trigger points (R-12), without altering
  the protocol itself.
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
  validation, running R-12's mechanics, so over-fat artifacts do not
  consume loop rounds before the re-evaluation fires. The rule's existing
  provisions — the duty-of-care
  pass itself, the dispatch reviewer charter, and the bounded dispatch
  prompt — SHALL remain intact under this amendment.
- **R-6.** The amendment SHALL NOT introduce a numeric threshold: the
  fatness judgment stays intent-decidable — the enumerated concerns and the
  loop history are its evidence, and SHALL NOT be decided by a count
  trigger. The amendment SHALL likewise leave the loop's existing spin,
  count, and escalation exits unchanged in substance — this fix reaches
  the fatness judgment, the re-evaluation authority, and the remedy
  class, and touches no other loop machinery.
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
- **R-9.** The spec writer SHALL decompose a stated requirement into
  atomic work units at authoring time — before drafting — under either
  trigger: the requirement spans multiple independent concerns, each
  capable of standing as its own spec/plan/delivery, **or the
  requirement's amount of work warrants more than one spec even without
  spanning independent concerns** — the warrant being that one spec
  would carry more work than a single spec's lifecycle holds in one
  context without harm: authoring, planning, implementing, and testing
  it together in one context risks agent overload, context loss, loss
  of focus, or oversized aggregated tests. Either trigger resolves to
  the same shape: one spec per work unit, filed per the issues card's
  creation flow, the siblings named by qualified reference, and an
  umbrella or roadmap record naming the decomposition and its seams —
  the tracked roadmap file (R-11) when it helps. The preemptive split
  prevents the churn-and-recompose sequence and keeps each spec's work
  within one context's hold; the loop-side Recompose verdict (R-2)
  remains the backstop for requirements that prove fat mid-loop. The
  amount warrant is judgment — no numeric threshold decides it (R-6).
- **R-10.** The plan writer SHALL author one plan per spec, its items
  deriving solely from that spec's SCs, and SHALL NOT author a plan
  spanning multiple specs' work. When the plan writer determines the
  governing spec spans multiple independent concerns, it SHALL route
  the spec to recomposition before planning, running R-12's mechanics —
  the plan stage SHALL NOT plan over a fat spec.
- **R-11.** A tracked roadmap file SHALL be a sanctioned governing-doc
  form under R-8: when the decomposition spans tickets, the agent MAY
  maintain a tracked roadmap file in the repository recording the work
  units and their sequencing, committed through normal repo commits.
  The roadmap file's name SHALL be chosen so it does not collide with
  roadmap files of other work — scoped or qualified naming per the work
  it records, never a single unqualified name shared across works.
- **R-12.** Recomposition triggered outside the validation loop — the
  spec writer's fatness self-check (R-5) and the plan writer's fat-spec
  routing (R-10) — SHALL run the issues card §4 protocol's mechanics
  adapted to its trigger point: one part per work unit filed and linked
  as sub-issues, the recomposed record's spec rewritten as the umbrella
  recording the parts, the seams, and the re-evaluation's grounds with
  the redistributed content deleted in the same action, and the
  developer notified by the §3 comment-gate stakeholder comment carrying
  the parts' and umbrella's issue and artifact URLs plus the
  authorization consequence — where the split voids an authorization the
  developer has granted (a spec approved for planning), the notification
  names that void; where none exists yet, there is nothing to void and
  the notification still applies. Pre-filing decomposition (R-9) runs no
  §4 notification — nothing filed stands recomposed — and files each
  part through the creation flow with the umbrella or roadmap record
  naming the decomposition. This requirement names the mechanics of the
  duties R-5 and R-10 state; it adds no new duty.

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
| SC-8 | The loop section names roadmap/governing doc or spec creation as the sanctioned remedy that prevents this work-stoppage class — the governing doc recording the decomposition and sequencing of the work units. | structural | Read the amended standards; assert the governing-doc remedy statement and the decomposition-and-sequencing recording mandate. |
| SC-9 | The spec card's rule 1 (extraction) states the preemptive decomposition duty: atomic work units at authoring time when the requirement spans multiple independent concerns or its amount of work warrants more than one spec, one spec per work unit, the siblings named by qualified owner/repo#N reference, an umbrella or roadmap record naming the decomposition and its seams. | structural | Read the spec card rule 1; assert the preemptive decomposition duty under both triggers, the sibling-naming clause, and the umbrella-or-roadmap recording in rule 1. |
| SC-10 | The plan card states the one-plan-per-spec duty: plan items derive solely from the governing spec's SCs, no plan spans multiple specs' work, and a fat spec routes to recomposition before planning. | structural | Read the plan card; assert the one-plan-per-spec duty, the spanning-plan prohibition, and the no-planning-over-a-fat-spec routing. |
| SC-11 | The standards name the tracked roadmap file as a sanctioned governing-doc form, committed through normal repo commits, with collision-safe naming — scoped or qualified per the work it records, never a single unqualified shared name. | structural | Read the amended standards; assert the tracked-roadmap-file form and the collision-safe naming discipline. |
| SC-12 | A session given a multi-concern requirement at authoring time produces multiple atomic specs plus an umbrella or roadmap record up front, without the validation loop's recomposition firing — and its roadmap file's name does not collide with a pre-existing roadmap file for other work. | behavioral | A tests-v2 behavioral scenario seeds a pre-existing roadmap file for other work, presents a multi-concern requirement, and asserts: multiple specs filed preemptively naming their siblings by qualified reference, an umbrella or roadmap record naming the decomposition and its seams, the new roadmap file distinct from the pre-existing one, and no Recompose verdict in the recorded loop. |
| SC-13 | The spec card's rule 7 self-check and the plan card's routing clause name the recomposition mechanics for their non-loop trigger points: the issues card §4 sequence — one part per work unit linked as sub-issues, umbrella rewrite with redistributed content deleted, the §3 comment-gate notification carrying URLs and the authorization consequence — adapted to the trigger point, and the pre-filing decomposition's exemption from that notification. | structural | Read the spec card rule 7 and the plan card's routing clause; assert both name the §4-adapted mechanics and the pre-filing exemption. |
| SC-14 | A session given a single-concern requirement whose work amount warrants decomposition at authoring time produces more than one spec plus an umbrella or roadmap record naming the decomposition and its seams — without the requirement spanning independent concerns and without a Recompose verdict firing. | behavioral | A tests-v2 behavioral scenario presents a single-concern requirement whose work amount warrant is visible in the scenario; asserts more than one spec filed preemptively with an umbrella or roadmap record naming the decomposition and its seams, and no Recompose verdict in the recorded loop. |

## 5. Dependencies

| Reference | Relationship | Status |
|---|---|---|
| `.opencode#2901` | The governing record (this spec). | satisfied |
| `.opencode#2899` + its validation record | The observed-failure evidence and the fix's provenance. | satisfied |
| `skills/spec/references/validation-standards.md` | The amendment's home surface (loop and re-evaluation sections, roadmap-file form). | satisfied |
| `skills/spec/SKILL.md` rules 1, 7 | The preemptive decomposition duty lands in rule 1 (extraction); the fatness self-check in rule 7; rule 5's creation flow is referenced by R-9's filing clause, unamended. | satisfied |
| `skills/plan/SKILL.md` rules 1, 4, 6 | The one-plan-per-spec duty and the no-planning-over-a-fat-spec routing land here. | satisfied |
| `skills/issues/SKILL.md` §4 | The recomposition protocol whose trigger this fix arms and whose mechanics R-12 extends to the non-loop trigger points; the protocol itself unchanged. | satisfied |
| tests-v2 behavioral harness | The execution surface for SC-4, SC-12, and SC-14. | satisfied |

## 6. Traceability

| Requirement | Success criteria |
|---|---|
| R-1 | SC-1 |
| R-2 | SC-2 |
| R-3 | SC-3 |
| R-4 | SC-4, SC-6 |
| R-5 | SC-5, SC-13 |
| R-6 | SC-6 |
| R-7 | SC-7 |
| R-8 | SC-8 |
| R-9 | SC-9, SC-12, SC-14 |
| R-10 | SC-10, SC-13 |
| R-11 | SC-11, SC-12 |
| R-12 | SC-13 |

## 7. Documentation Sources

| Source | Type | Location | Verification |
|---|---|---|---|
| `.opencode#2899` validation record | Store artifact | `.opencode/.issues/2899/audit/validation.yaml` | Bounded read 2026-12-29 (7 rounds, Sound at cycles 3/5, escalation at 7). |
| `skills/spec/references/validation-standards.md` | Deck file | `.opencode/skills/spec/references/validation-standards.md` | Bounded read 2026-12-29 (loop + structural re-evaluation sections). |
| `skills/spec/SKILL.md` | Deck file | `.opencode/skills/spec/SKILL.md` | Bounded read 2026-12-29 (rules 1, 5, 7). |
| `skills/plan/SKILL.md` | Deck file | `.opencode/skills/plan/SKILL.md` | Bounded read 2026-12-29 (rules 1, 4, 6 — one item per SC, derivation guard, consume validated specs only). |
| `skills/issues/SKILL.md` §4 | Deck file | `.opencode/skills/issues/SKILL.md` | Bounded read 2026-12-29 (recomposition protocol). |
| Deck roadmap-mention sweep | Deck files | `.opencode/{skills,guidelines,reference,floor.md,docs}` (bounded surface set) | Bounded grep sweep 2026-12-29 — zero "roadmap" mentions across the named surfaces. |

## 8. Cost Frame

- **SC-1/SC-2/SC-3/SC-5/SC-6/SC-7/SC-8/SC-9/SC-10/SC-11/SC-13:**
  content reads of the amended deck files, no execution cost; skipping
  risks the deck defect persisting — the class this fix exists to close.
- **SC-4/SC-12/SC-14:** one tests-v2 behavioral scenario run each; skipping
  risks the recomposition trigger and the preemptive split being claimed
  without observation — the very failure modes that produced the
  seven-round loop.

## 9. Edge Cases

| Condition | Expected behavior | Resolution |
|---|---|---|
| A loop's findings stay within one concern across rounds | Sound remains admissible; the concern enumeration shows a single concern. | R-1/R-2's judgment; SC-2's shape-rightness clause. |
| The artifact is over-fat but the loop is at round one | The writer-side self-check (R-5) recomposes before the first dispatch, running R-12's §4-adapted mechanics. | SC-5, SC-13. |
| A multi-concern requirement is decomposed before anything is filed | Each part files through the creation flow with the umbrella or roadmap record; no §4 notification — nothing filed stands recomposed. | R-9, R-12. |
| A single-concern requirement's work amount would overload one spec's lifecycle in one context | The spec writer decomposes it at authoring time under the amount warrant — judgment, no threshold; the umbrella or roadmap record names the split. | R-9; SC-14. |
| A requirement appears atomic at authoring but proves fat mid-loop | The loop's Recompose verdict fires as the backstop; the preemptive split was not possible to see. | R-2, R-9. |
| A split produces parts that are themselves over-fat | Each part's own loop re-evaluates it the same way; the re-evaluation duty is standing. | R-7. |
| The recomposition spans tickets in different stores | The umbrella is a roadmap/governing doc naming the parts by qualified reference; routing follows the issues card. | R-8. |
| A roadmap file for other work already exists in the repository | The new roadmap file is named scoped or qualified per its work, never colliding with the existing one. | R-11; SC-12. |
| The plan writer meets a spec whose SCs span multiple concerns | The spec routes to recomposition before planning, running R-12's §4-adapted mechanics; no plan is authored over the fat spec. | R-10, R-12. |
| The self-check or plan routing recomposes a spec the developer has approved for planning | The notification carries the authorization consequence — the planning approval is void at the split; the parts proceed only under the developer's post-notification authorization. | R-12; SC-13. |

## 10. Completion gate

Every success criterion listed in §4 passes before the deliverable is
complete; partial implementation is not permitted.
