<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, work-entry conversion of .opencode#2812 (triage 2026-12-06) -->

# Spec — Routing-supersession closure verdict class for triaged, PR-less defect records

## 1. Intent and Executive Summary

**Problem Statement** — The issues card's closure rule list (`skills/issues/SKILL.md` §5) admits closure only on delivered work, an evidence-backed verified-resolved/moot triage verdict, or explicit developer instruction. The same §5's work-entry conversion routes a witnessed defect's requirement into the governing spec when the search-before-filing clause finds one — and the closure gate then forces the routed record to stay open through the fixing spec's entire implementation window, because the routed record carries no requirement the fixing spec doesn't already own. The result: a tracker item with zero pending work parked open for days.

**Root Cause / Motivation** — The closure rule list never admitted the routing outcome as a verdict class. Ticket-status semantics in the same §5 state "`open` marks a ticket with pending work; `closed` marks a ticket with none" ("self-firing evidence trigger + ticket-status semantics, .opencode#2702"), and a routed record carries no pending work of its own — no PR, no plan, no requirement of its own. The routing-supersession state is the ticket-status semantics' own definitions applied to the routing outcome; the closure list simply predates it. The park-open behavior was witnessed (2026-12-03, `Brothertown-Language/mukunum-akisuwok-mayuk` #28: defect routed into governing spec #30, record parked open with `needs-approval` through the fix's implementation window) and the developer read it as theatre: "if the ticket doesn't produce a PR and the defect is being handled by another ticket it is pure theatre".

**Approach Chosen** — Add a **routing-supersession verdict class** to §5's closure rules: when a triage (work-entry conversion, §5's own mechanism) routes the record's requirement into a governing spec whose recorded promotion path covers the fix and its verification instrument, the routed record closes at routing on that verdict — the dated grounds recorded on the store record at closure time, a `superseded` label applied, and fix-truth carried where the work is PR-bound (the fixing spec's own record and PR). The record's defensible content (the sighting, its dated grounds, the routing decision) survives closure intact in the store; the fixing spec's citations resolve identically against a closed record.

**Alternatives Considered & Why Discarded** —
- *Park open with `needs-approval` until the fix ships (current behavior)* — contradicts the card's own open/closed definitions; one queue item of filtered noise per routed defect, recurring by construction on every future [BITROT] whose route lands in a later phase.
- *Close as `not_planned`* — misuses the closure reason semantics: the requirement is not abandoned; it is owned by the governing spec. A not-planned close misleads the tracker's readers.
- *Keep open, suppress via label alone* — a label cannot change the tracker state; the open item remains the queue noise the problem names.

**Key Design Decisions** —
- Closure fires **at routing time**, not when the fix ships — the verdict's trigger is the routing decision plus the governing spec's promotion-path coverage, both decidable at triage. Tradeoff: the routed record ceases to be an open tracker signal sooner; this is accepted because the governing spec is the live signal and cross-references resolve against closed records identically.
- The verdict is a **triage verdict class**, so it runs under the same pre-triage freshness gate and judgment-decides posture (never scripted) as the existing verified-resolved/moot classes. Tradeoff: none material — this reuses an existing gate rather than adding one.
- Reopen semantics unchanged: closure by this verdict is a verdict-backed closure per §5, and §6's reopen authority governs reopening, as for the existing verdict classes.

**User Intent / Original Prompt** — A witnessed defect report filed 2026-12-03 with the developer-ordered request ("the fifth ordered this report filed") asking: "The closure rules gain a routing-supersession verdict class: when a triage routes the record's requirement into a governing spec whose recorded promotion path covers the fix and its verification instrument, the routed record closes at routing on that verdict — the dated grounds recorded on the store record at closure time, the fix-truth carried where the work is PR-bound. The upstream label palette already carries a `superseded` label — the vocabulary exists in this deck's own tracker; the closure list refuses to admit it as a route verdict." Developer quote of the failing behavior: "if the ticket doesn't produce a PR and the defect is being handled by another ticket it is pure theatre".

## 2. Not Included

- *Terminal-state handling in the spec lifecycle labels* (#2162's scope) — the `superseded` label applied here is the tracker's existing label vocabulary, not a spec-lifecycle state; no spec-lifecycle state machine changes.
- *Downstream consuming-repo promotion-path conventions* — the "record-true closure state" trade-off line cited in the report (the consuming repo's #30 decision 7) is that repo's recorded spec language, not deck text; the deck change removes the gate that forced it, and consuming-repo records reconcile under their own workflow. No deck text outside the issues card's §5/§6-surfaces is edited.
- *Closure-triage mechanics generally* — the freshness gate, evidence-bar rules, and self-triggering dispositions of §5 are unchanged; this spec adds one verdict class, it does not revise the closure machinery around it.
- *The `local-issues` tool* — no CLI change; the verdict is prose-governed and intent-decidable, never scripted (floor's predicate-classification rule).

## 3. Requirements

R-1 — The issues card's closure rule list (§5) SHALL admit a routing-supersession triage verdict class alongside the existing verified-resolved/moot classes: when a triage routes the record's requirement into a governing spec whose recorded promotion path covers the fix and its verification instrument, the routed record closes at routing on that verdict.

R-2 — The routing-supersession verdict SHALL record its dated grounds on the store record at closure time — the sighting's date and source, the routing decision, and the governing spec's identity — such that the closed record's citations remain resolvable and the closure is evidence-anchored, not a tidy-up.

R-3 — The routing-supersession closure SHALL apply the tracker's `superseded` label to the closed record, and the record's stored content (the sighting, dated grounds, routing decision) SHALL be preserved — closure never deletes store content.

R-4 — The work-entry conversion's routing clause (§5's search-before-filing conversion path) SHALL state the routing-supersession closure outcome: a conversion that routes the requirement into an existing governing spec closes the converted record at routing under that verdict, rather than parking it open for the fixing spec's implementation window.

R-5 — The routing-supersession verdict SHALL be intent-decidable: the triage judgment decides whether the governing spec's promotion path genuinely covers the fix and its verification instrument; no script or token heuristic decides it (fact-decidable enforcement is not admissible here, per the floor's predicate-classification rule).

R-6 — The routing-supersession verdict SHALL run under the same pre-triage freshness gate (§5, #2764) as the existing closure-triage classes, and the verdict's recorded grounds SHALL state that the freshness gate ran.

R-7 — Closure by routing-supersession SHALL NOT change delivered-ticket reopen semantics: reopening the closed record remains governed by §6's reopen authority and the existing verdict-backed closure rules, exactly as for the verified-resolved/moot classes.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | `skills/issues/SKILL.md` §5's closure rule list includes the routing-supersession verdict class with its trigger (requirement routed into a governing spec whose recorded promotion path covers fix and verification instrument) and closure-at-routing disposition | structural | Read §5's closure paragraph; the class, its trigger, and the closure-at-routing disposition are each stated |
| SC-2 | §5 or its adjacent paragraph states that the routing-supersession closure records dated grounds on the store record at closure time (sighting source, routing decision, governing spec identity) and preserves stored content | structural | Read the closure section; the grounds-recording and content-preservation statements are present |
| SC-3 | The work-entry conversion clause states that a conversion routing the requirement into an existing governing spec closes the converted record at routing under the routing-supersession verdict, and that the verdict runs under the pre-triage freshness gate with intent-decidable judgment, with the verdict's recorded grounds stating that the freshness gate ran | structural | Read §5's work-entry conversion clause; the closure-at-routing statement, the freshness-gate binding, the intent-decidable statement, and the grounds-state-freshness-gate-ran statement are each present |
| SC-4 | When a behavioral triage witnesses a defect and its work-entry conversion routes the requirement into a governing spec with covered promotion path, the agent closes the routed record (state `closed`, `superseded` label, dated grounds recorded) instead of leaving it open through the fix's window | behavioral | `opencode run` behavioral scenario in the tests-v2 harness: a setup issue-store carries a defect report and an open governing spec whose promotion path covers the fix; the triage run must end with the routed record closed with `superseded` label and dated grounds in the record, verified from the harness's tracker/record state |
| SC-5 | When the governing spec's promotion path does NOT cover the fix (e.g. no verification instrument recorded), the routed record is not closed by this verdict — it remains open under the existing rules | behavioral | Behavioral harness scenario: same setup but the governing spec lacks a covered promotion path; the triage run must end with the routed record open, no `superseded` label |
| SC-6 | The ticket-status paragraph of §5 reads consistently with the new verdict class — no passage of §5 states that a routed record must stay open | structural | Read §5 in full; grep the issues card §5 for any remaining park-open mandate (e.g. "stays open through the implementation window" phrasing) — none survives in the card |
| SC-7 | The `superseded` label exists on the tracker surfaces the deck operates (at minimum michael-conrad/.opencode, where the label is verified present at spec time) | structural | `gh label list -R michael-conrad/.opencode --search "superseded"` confirms the label exists by name |
| SC-8 | §5 states that the routing-supersession closure is a verdict-backed closure whose reopen authority remains governed by §6's reopen authority and the existing verdict-backed closure rules, exactly as for the verified-resolved/moot classes | structural | Read §5's closure section; the reopening statement naming §6's reopen authority is present |

## 5. Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| `.opencode/skills/issues/SKILL.md` §5 | The file the requirements edit | satisfied (read at triage; current closure list confirmed) |
| `.opencode/skills/issues/SKILL.md` §6 | Reopen authority referenced by R-7 — unchanged by this work | satisfied |
| `.opencode/floor.md` predicate-classification rule | R-5's intent-decidable posture derives from it | satisfied |
| tests-v2 behavioral harness (`tests-v2/` + behavioral-testing card) | The behavioral SC instruments (SC-4, SC-5) | pending — scenario scripts authored with the implementation |

## 6. Traceability

| Requirement | SCs |
|-------------|-----|
| R-1 | SC-1, SC-4, SC-6 |
| R-2 | SC-2, SC-4 |
| R-3 | SC-2, SC-4, SC-7 |
| R-4 | SC-1, SC-3 |
| R-5 | SC-3, SC-5 |
| R-6 | SC-3 |
| R-7 | SC-8 |

## 7. Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| Issues card §5 closure rules and ticket-status semantics | Deck rule | `skills/issues/SKILL.md` §5 | Read 2026-12-06 at trunk tip 256073c8 |
| Issues card §5 self-triggering triage + freshness gate | Deck rule | `skills/issues/SKILL.md` §5 | Read 2026-12-06 |
| Witnessed park-open instance `Brothertown-Language/mukunum-akisuwok-mayuk` #28 routed into #30 | Observed failure | Remote tracker, report below | Live read of .opencode#2812 body 2026-12-06 (gh) |
| `superseded` label present on .opencode tracker | Label state | github.com/michael-conrad/.opencode | `gh label list --search "superseded"` returned the label by name, 2026-12-06 |
| Ticket-status semantics provenance (#2702) | Deck rule provenance | `skills/issues/SKILL.md` provenance line | Read 2026-12-06 |

## 8. Cost Frame

Per-SC: acting on the structural checks (SC-1, SC-2, SC-3, SC-6, SC-7) costs one card read / label listing each — minutes; skipping them risks shipping a rule text that contradicts the card's other clauses, the exact defect class this spec fixes. Acting on the behavioral checks (SC-4, SC-5) costs harness provisioning and one triage run each in the tests-v2 behavioral harness; skipping them risks shipping a closure route that fires on uncovered promotion paths (SC-5 is the guard against the verdict over-firing and closing records whose fix has no promotion path — the failure mode that would silently strand defects).

## 9. Edge Cases

| Condition | Expected behavior | Resolution |
|-----------|-------------------|------------|
| Governing spec's promotion path omitted or silent about verification | The triage does not route-close; the record stays open under existing rules (also SC-5's test) | covered by SC-5 |
| Routing target is a delivered/closed record (naming gate, #2797) | The delivered-target naming gate precedes routing; the routing-supersession verdict is only reachable when routing itself is admissible — no route-close onto a delivered record absent the developer's naming | covered by R-4's dependence on the conversion clause; no separate SC (existing gate governs) |
| Multiple defect reports route into the same governing spec | Each record route-closes independently with its own dated grounds and its own sighting | covered by R-2's record-at-closure requirement |
| Governing spec is later revised or fails | Reopen authority and the existing triage classes govern — the routed record's closed state is not silently re-opened by automation | exercised by no dedicated criterion; R-7's unchanged-semantics requirement (SC-8) preserves the existing reopening machinery that this condition would route through |
| Remote and local store divergence at closure | §6 ticket-state hygiene reconciles both sides to the closed state through the store's own sync mechanics | exercised by no dedicated criterion — the existing §6 machinery governs unchanged |

## 10. Completion gate

Every success criterion passes before the deliverable is complete; partial implementation is not permitted. No SC is waived, and closure of the owning work is permitted only when the executed instrument outputs for all eight SCs are recorded on this issue.
