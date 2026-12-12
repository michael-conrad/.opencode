<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, .opencode#2744; adapted from the pre-rip reference/plan-structure-standards.md (tag pre-rip) under the #2744 reconciliation register; rewritten to current-generation doctrine; negative-space coverage — boundary exclusions, item Guard field, deferrals enumeration, verification closure over unobserved failure modes, .opencode#2829 -->

# Plan Structure Standards

Canonical reference defining the mandatory structure of a local `plan.md`
artifact. Both producers (the plan card's authoring flow) and validators (the
plan card's fresh-context validation dispatch) read this document via
`Read [Text](path)` directives: the writer produces this structure; the
reviewer reads it when verifying conformance — no element list is ever
hard-coded into the checker.

This standard owns structure only. Content prohibitions (scope enlargement,
status tracking, unreal instruments) are the plan card's and the plan
validation standards' property, and are not restated here.

## 1. Goal

One paragraph stating what the plan delivers: the change it implements, the
issue it answers, and the artifact surfaces it touches. A reviewer reading
only this section knows the plan's boundary.

## 2. Execution surface

The working context the items act in, stated once: the repository the work
lands in, the branch, and any environment fact the items' RED or GREEN
depends on (a clean clone, a fixture, a tool home). Named surfaces are
root-agnostic where the deck serves multiple roots — per-root facts arrive
via session-init, never hardcoded paths to a specific developer workspace.

The surface also states the plan's boundary exclusions: what the plan does
not touch, stated as exclusions, each with a one-line ground. A boundary is
never stated only positively — the exclusions are where undeclared non-goals
surface, and they reconcile against the items' actual reach at validation
(the plan validation standards' analysis families).

## 3. Items — one item per success criterion

Each item carries exactly these fields, labeled in bold:

- **Deliverable** — the artifact or change this item produces.
- **RED** — the failing assertion, written against current behavior. RED
  states what fails; it never states line numbers or exact code.
- **GREEN** — the change that turns it green; the minimal change, no
  speculative additions.
- **Tier marks** — any tests the item authors state their tier(s) at
  creation per the test-discipline card's mark-on-creation vocabulary; an
  item that authors no test states the instrument class it relies on instead
  (fact check, recorded dispatch). Scratch observation stays out of test
  files.
- **Instrument** — the check the agent runs to verify; never prose recall.
- **Guard** — the unchanged behavior the item's change puts at risk and the
  guard preserving it (an assertion, an instrument, or an explicitly
  recorded preservation exclusion); where the item puts no existing
  behavior at risk, the guard states that as its own content — the field is
  never omitted.

Items are daisy-chained: item N's commit is item N+1's RED precondition.
Each item is atomic — one concern, independently verifiable, committable,
and revertable.

## 4. Dependency order

The items' execution order, stated explicitly with the reason each item
precedes its dependents. No cycles: an item's RED or GREEN never depends on
a later item.

## 5. Deferrals

The enumeration of decisions this plan does not make, each with the route
that owns it (the spec's design decisions, a later plan item, developer
direction, a validation dispatch). A decision the implementation needs is
either made here or enumerated here with its owner — a deferral to no
stated route is the incomplete-derivation defect the plan validation
standards class 6 names. The enumeration is present even when empty — an
empty enumeration states "No deferred decisions" and is never omitted.

## 6. Traceability

A table mapping each item to the SC(s) it implements. Every SC is covered by
at least one item; every item traces to at least one SC — an orphan in
either direction is a finding.

## 7. Verification summary

The tiers the plan relies on, stated once: which items verify through fact
checks, which through recorded dispatch evidence, which authored tests (with
tiers) exist, and which runs happen at cycle time versus PR-check time. No
authored test exists outside this summary's account. The summary closes over
the set of failure modes its instruments do not observe — the closed-set
pattern the test accounting follows: each unobserved failure mode is stated
with the route that catches it — reviewer judgment at a dispatch, an audit,
or a recorded preservation exclusion — so no failure mode the change risks
is left unaccounted merely because no instrument observes it.

## 8. Status boundary

The plan body carries no STATUS fields, completion markers, or progress
indicators — the plan card owns that rule; implementation state lives in the
pipeline, and the issue's validation record owns measured loop history.

## 9. Adoption posture

The standard binds new authoring and binds any revision that substantively
touches a plan (whole-artifact-on-touch). Existing store artifacts are not
retroactively converted. Retired machinery — the orchestrator step-indicator
system (the retired `(direct)`/`(task-card)` step annotations), phase tables,
per-phase files, Z3 contracts — is never reintroduced into plan structure;
the current generation sequences through per-item cycles and dispatches
through the platform's sub-agent surface.

<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->

