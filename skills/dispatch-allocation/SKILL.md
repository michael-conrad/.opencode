---
name: dispatch-allocation
description: "Load before bulk work of any kind — before reading or sweeping many files, listing what a directory's cards or rules govern, gathering evidence across sources, or starting a multi-part task — and at every decision about whether a unit of work runs inline or dispatches to a scoped sub-agent. Bulk, disposable, self-contained work dispatches; the session states the allocation decision (work class, call, grounds) in its own reasoning before the work starts; multi-part work chains one part per dispatch with serial integration; a dispatch's return carries findings, not the material."
license: MIT
provenance: AI-authored, .opencode#2490; dispatch-allocation card (principles moved from guidelines/context-economy.md), .opencode#2832
---

<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, .opencode#2490; dispatch-allocation card (principles moved from guidelines/context-economy.md), .opencode#2832 -->

# dispatch-allocation — deciding how a unit of work runs

Load this card at the allocation decision: before a bulk read, sweep, survey,
inventory, or evidence gathering, and before starting a multi-part task.

The orchestrating session's context is reserved for decisions, task state,
developer interaction, and integration; allocation assigns each unit of work to
the side it serves.

## The decision, in order

1. **Name the class.** The dispatch classes: broad codebase sweeps, bulk file
   reading, log, documentation, or dependency archaeology, multi-candidate
   surveys, and evidence gathering. The inline class: decision-coupling work —
   routing between options, developer negotiation, and small edit-verify loops.
   The test is decision-coupling, not size.
2. **A dispatch-class unit dispatches** — it runs in a scoped sub-agent: the
   platform's `explore` class for codebase and document investigation,
   `general` for multi-step work. Keeping it inline requires naming the
   specific decision this session is holding that the material would serve.
3. **State the decision before the work starts** — the class, the call
   (dispatch or inline), and the grounds — in one sentence of your own
   reasoning, where the decision is made. A bare judgment — "simple enough",
   "read-only investigation", "just gathering", "avoids the overhead" — names
   no decision and is the dispatch case. Framing the session's own posture
   changes neither the work's shape nor this card.
   Alongside that decision, before a governed dispatch issues, the session
   states the dispatched unit's bound — the stop condition, the deliverable
   shape, the completion check list, and the budget ("The charter" below) —
   in the session's own reasoning, so the bound exists at the moment the
   dispatch issues and the observation rule below can measure the unit
   against it.
4. **Dispatch first; compose from findings.** When a class-matching unit
   dispatches, the dispatch is its first action. A preparation step done
   inline — a quick check, a scoping grep, a heading lookup — does not convert
   the unit into inline work: the gathering still dispatches, and the
   preparation either rides in the dispatched unit or stands as its own
   decision-coupled unit.
   The dispatch's return carries findings, not the material: the composing
   session's view of the gathered material is the return, and a return that
   reproduces the source material is a mis-scoped unit. A deliverable composed
   from a sweep the session performed itself is an inline dump, not a
   deliverable — the class-matching gathering dispatches, and a task naming a
   single deliverable does not exempt its gathering from the class.

## Unit sizing

Each dispatch is scoped to an atomic work unit — one bounded question or one
bounded artifact, sized so the sub-agent holds its task focus across the whole
unit; a sub-agent that must reconstruct why it is working midway is carrying
an oversized unit.

The unit's scope is also bounded by what one context holds: the dispatched
unit's own reading must fit in the model's context, because the unit's
findings are produced by a session that holds that material at once. A sweep
needing more than one context's worth of reading is several units, not one
big one.

## The charter

Every dispatch prompt states the dispatched unit's stop condition — its own
completion condition, legible from the prompt without reference to the
dispatching session. The charter states it through four provisions, in the
prompt itself:

- **Deliverable shape** — what the dispatched unit returns, so the unit
  knows where its work ends in form as well as in scope.
- **Completion check list** — the checks whose completion is the unit's
  stopping condition, named as the unit itself can execute them.
- **Budget** — the session's per-unit bound for this dispatch, stated as
  this unit's bound rather than a universal figure: no single number fits
  every work class the allocation rule above names, so the session that
  knows the unit states the bound the unit works within.
- **A check the unit cannot complete inside that budget** — the unit
  reports it as a stated limitation beside the findings it returns, never
  silently substitutes a weaker check for the named one, and never
  continues past the budget to complete it. Gaps are stated, not papered
  over.

## Chains

Multi-part work — phases, stages, per-part requirements — takes one part per
dispatch, integrated serially between hops: the session consumes each returned
result before dispatching the next hop. A dispatch that spans parts — in its
prompt, in the work it performs, or in the findings it returns — carries both
parts' work; no named-decision ground licenses it, and each part takes its own
dispatch. One inline execution of the parts is that same fusion: it carries
both parts' work, and the named decision that keeps class-matching work inline
does not license fusing parts — the parts take their own dispatches, their
returns integrated serially between the hops.

## While a dispatch is in flight

The dispatching session proceeds with non-overlapping work while a dispatch is
in flight; it does not idle-wait on the dispatched unit. Overlapping means
work that touches no same file and shares no decision with the in-flight unit.

When the deliverable depends on a dispatched unit's findings, the session's
turn does not end until that return has arrived and been integrated: the
integration is the session's own work, not a later turn's. A session that ends
its turn with a required return outstanding ends the work with it — the unit's
findings leave with the session.

## Aborting a dispatch that passed its bound

The session observes an in-flight dispatch against the bound it stated before
the dispatch issued. The observation is the session's own reading of the
dispatched unit's progress against that bound: a foreground dispatch is
observed in the session's own turn as the unit works, and a background
dispatch is observed by reading that unit's own session record in the
transcript store — the session state the platform already keeps, read as
data, not a new instrument.

When the unit has passed its bound without delivering, the session
abandons the dispatch as hung — the floor's slot-lifetime rule's own
termination mode for a dispatch that stops delivering, which is what frees
the slot — stopping the session's awaiting rather than letting the unit run
to its natural end. The session records the outcome: the bound stated, what
the unit had returned, and that no deliverable came back. The recovery
re-dispatch runs in the freed slot — the re-dispatch is never issued against
a dispatch still holding it — and carries a bounded charter, the charter
rule above.

Inside a deck-owned loop, the abort-and-recover is the session's own
judgment and needs no developer token; recovery outside a deck-owned loop
follows the authorization vocabulary's `re-dispatch and continue` token,
exactly as the floor's recovery bullet provides. When the bounded re-dispatch
also passes its bound without delivering, the session escalates to the
developer with the recorded outcomes rather than re-dispatching again — the
bound does not license an unbounded recovery loop, and the second abort is
the escalation's evidence.

## Bounds this card does not set

- **No monolithic-dispatch license.** Nothing here licenses handing one
  sub-agent several loosely-related work units; multi-part work chains across
  sequential dispatches, it does not merge.
- **No numeric thresholds.** Allocation is judgment over the named classes; no
  file-count, token, or minute thresholds decide it.
- **No concurrency rules.** Read [Dispatched sub-agent scope](../../floor.md) —
  the bounds govern every dispatch this card allocates; this card adds no bound
  of its own.

Read [Context economy — the principle behind the allocation](references/principle.md)
— the resource principle the classes serve, and the reasoning behind the
sizing rule.
