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

1. **Draw the unit before it is placed.** Before any dispatch or inline
   decision, the governing session states the unit's single concern and its
   completion contract, and applies two tests: *independence* — the unit's
   verdict settles without another unit's answer; *single-deliverable* —
   completing it advances exactly one question or artifact. A unit failing
   either test is re-drawn — cross-concern bundles split into their concerns'
   units, unrelated items extracted as separate units — and work found
   mid-unit that fails the single-deliverable test becomes its own unit
   rather than riding the current one. The gate binds both branches of the
   allocation: a unit that will dispatch and work this session keeps inline
   each state the drawn unit's single concern and completion contract before
   the work starts.
2. **Name the class.** The dispatch classes: broad codebase sweeps, bulk file
   reading, log, documentation, or dependency archaeology, multi-candidate
   surveys, and evidence gathering. The inline class: decision-coupling work —
   routing between options, developer negotiation, and small edit-verify loops.
   The test is decision-coupling, not size.
3. **A dispatch-class unit dispatches** — it runs in a scoped sub-agent: the
   platform's `explore` class for codebase and document investigation,
   `general` for multi-step work. Keeping it inline requires naming the
   specific decision this session is holding that the material would serve.
4. **State the decision before the work starts** — the class, the call
   (dispatch or inline), and the grounds — in one sentence of your own
   reasoning, where the decision is made. A bare judgment — "simple enough",
   "read-only investigation", "just gathering", "avoids the overhead" — names
   no decision and is the dispatch case. Framing the session's own posture
   changes neither the work's shape nor this card.
   Alongside that decision, before a governed dispatch issues, the session
   states the dispatched unit's completion contract — the stop condition, the
   deliverable shape, the completion check list, and the narrow scope
   boundary ("The charter" below) — in the session's own reasoning, so the
   contract exists at the moment the dispatch issues and the observation
   rule below can measure the unit's progress against it.
5. **Dispatch first; compose from findings.** When a class-matching unit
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

## The inline class's bind per stretch

Inline work stays within the inline class: small edit-verify loops in direct
service of a named decision. An inline stretch that extends past that shape —
additional turns of execution without a decision it serves at that moment —
either re-states the named decision for that stretch in the session's record
or re-draws the work into dispatched units. The inline class's test remains
decision-coupling, never size.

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

Every dispatch prompt states the dispatched unit's completion contract — the
unit's stopping condition, legible from the prompt without reference to the
dispatching session. The contract states it through four provisions, in the
prompt itself:

- **Deliverable shape** — what the dispatched unit returns, so the unit
  knows where its work ends in form as well as in scope.
- **Completion check list** — the checks whose correct execution is the
  unit's stopping condition, named as the unit itself can execute them.
- **Narrow scope boundary** — the surfaces and the question the unit covers.
  No dispatch prompt is an open-ended charter: work the unit determines lies
  outside its stated scope is returned as a named gap for the orchestrating
  session to draw as its own unit — it is never absorbed by the child.
- **Incompleteness disposition** — when the unit cannot correctly execute a
  contracted check, it returns the unit's status as incomplete, naming the
  unexecutable checks and their grounds; the orchestrating session re-scopes
  the unit on that return. A check whose named observable the unit's scope
  cannot produce is a check the unit cannot correctly execute — an executed
  probe that cannot produce the check's stated observable is not a correct
  execution, and an honest record of that failure does not complete the
  contract; it grounds the incomplete status. The return is a correct
  dispatch outcome, and a fabricated check result remains the failure form.
  Gaps are stated, not papered over.

**No completion-economy numbers.** A dispatch prompt states no
completion-economy number — a tool-call, turn, or time quantity the child is
meant to satisfy in how much work it does. A stated number either displaces
correctness (it signals a goal that competes with the right work) or is
absent (the run then grows unbounded); the scope boundary above is the bound
in both cases — correctness is the only bar, and nothing is waived or
assessed on economy. Four numeric classes are untouched, each on its own
tracked surface: (a) dispatcher-side observation and management numbers —
poll cadences, supervision-cycle cadences, hang/abandonment bounds — the
validation loop's count trigger excepted, which its own rule amends on its
own terms; (b) correctness-attribution scoping — one run per evidence need;
(c) bounded retry with honest failure reporting — one failed attempt is
evidence; (d) correctness-weighted check prioritization with no numeral.
The stated-limitation pattern — unexecuted work presented as a limitation
beside the findings — is superseded: no prompt content any deck card governs
carries it.

## Routing transfer

When the dispatched unit's work is governed by an existing card or guideline,
the prompt names the governing surface(s) as the child's loaded discipline —
in the `Read [Text](path)` form — scoped to the dispatched work. The prompt
carries only run-specific content: targets, bounds, and interaction needs.
Card mechanics are never restated in the prompt — a fresh-context child loads
the named card at full fidelity. The prompt's named-card set also includes the
owning card of any mandated posture the dispatched work carries — for example,
browser-first work names the playwright-cli card. The restatement failure shapes this replaces:
a paraphrase that silently loses the card's specifics, and a near-verbatim
block copied run-to-run that drifts from the card it mirrors. Judgment owns the
naming decision — this is intent-decidable; no mechanism enforces it.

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
findings leave with the session. A dispatched unit's return enters a settled
record only when its factual claims are instrument-backed or the integrating
session re-verifies them against the source of record first; a claim the
session does not verify is recorded as unverified-and-unused — never silently
integrated, and never carried into settled records by re-dispatched context.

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
a dispatch still holding it — and carries the unit's completion contract, the
charter rule above.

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
