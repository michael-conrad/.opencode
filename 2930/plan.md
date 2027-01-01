<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->

# Plan — .opencode#2930: dead-end filing binds as an operative record action

## 1. Goal

Deliver `.opencode#2930`'s spec: the deck's light-filing machinery (the
deprecation encounter protocol's ticket section, the filing home R-4/R-13
state) gains the operative record duty for the modernization dead end — the
filing as a record action bound to the modernization-disposition decision
moment (R-1/SC-1), the record's required fields (R-2/SC-2), the
constraint-document-not-a-record rule (R-3/SC-3), with the protocol's
delivered encounter behavior preserved intact (R-4/SC-4), and one behavioral
harness run re-executing the `.opencode#2909` SC-9 scenario as the dead-end
filing's evidence (R-5/SC-5). One deck file is edited; the deliverable carries
the deck-governance path the spec states.

## 2. Execution surface

- **Repository/branch:** the `.opencode` deck checkout (origin
  `git@github.com:michael-conrad/.opencode.git`, per the AGENTS.md write
  condition); work branch `feature/2930-dead-end-filing-record-duty` off the
  verified remote trunk tip of `main` (`1b2759ba1` at plan time, verified
  live at the `git-workflow-branch` trunk-freshness step).
- **Edited file:** `.opencode/guidelines/deprecation-encounter-protocol.md`
  — the single authoritative statement of the light-filing machinery, per
  the spec's approach and the bitrot-check duty's R-3 routing (one machinery,
  no second copy).
- **Evidence surface:** a tests-v2 behavioral harness run under the parent
  repository; run artifacts are the run's own output, not committed content.
- **Boundary exclusions:**
  - `skills/programming-principles/` is not edited — the spec's Not Included
    section excludes mandate-wording amendments.
  - `.opencode/guidelines/bitrot-check-duty.md` is not edited — its R-3
    already routes dead-end findings to the encounter protocol's machinery;
    amending the machinery alone completes the filing, and a second copy of
    the fields would break single-sourcing.
  - No script, hook, fixture, or evaluation-bar change — exclusions per
    `spec.md` §2 (mechanized enforcement and the SC-9 probe's surface are
    outside this spec).

## 3. Items

### Item 1 — The record-action statement (SC-1)

- **Deliverable:** a new rule appended to the encounter protocol — the
  dead-end filing stated as an operative record action: at the
  modernization-disposition decision moment, whenever a directly-touched
  surface's modern route is dead-ended or blocked, the session files a
  `[BITROT]`/modernization-needed record in the touched repository's issue
  store; the section carries the mandatory-read duty (R-5: a session at the
  disposition moment reads the filing section before deciding a disposition
  statement is complete).
- **RED:** read-check against the trunk-side file: no statement binds a
  filing to the modernization-disposition decision moment (the mandate's
  principle 7 and R-13's ticket shape cover encounters of deprecated surface
  in use, not the dead-end-without-encounter shape).
- **GREEN:** append the new rule; the statement names the trigger (dead-ended
  or blocked modern route on a directly-touched surface), the moment
  (disposition decision), the vehicle (`[BITROT]`/modernization-needed
  record), and the landing surface (the repository's issue store, routing per
  R-13's filing mechanics).
- **Tier marks:** no authored test; instrument class = fact check, with the
  behavioral check deferred to Item 5.
- **Instrument:** read the amended file; assert the record-action statement
  and its decision-moment trigger.
- **Guard:** the existing encounter rules R-1–R-7 and R-13 and the decision
  path — preserved by the change's purely additive, append-only character,
  asserted by Item 4's instrument.

### Item 2 — The record's required fields (SC-2)

- **Deliverable:** the record's field enumeration inside the new rule: the
  directly-touched unit, the blocker (name and source), the blocked modern
  route, the decision date, and the disposition statement's reference.
- **RED:** read-check: no field enumeration for a dead-end filing record in
  the trunk-side file.
- **GREEN:** add the field enumeration inside Item 1's rule.
- **Tier marks:** no authored test; instrument class = fact check.
- **Instrument:** read the amended file; assert the field statement.
- **Guard:** no enumerated field may shadow or duplicate R-13's `[BITROT]`
  ticket shape — the fields are the dead-end record's, and the rule
  cross-references R-13 rather than restating its ticket mechanics.

### Item 3 — The constraint-document-not-a-record rule (SC-3)

- **Deliverable:** the rule that a pre-existing constraint or support
  document states the need and is never the record: the filing is made even
  when the blocker is documented elsewhere.
- **RED:** read-check: the trunk-side file carries no such rule (the
  observed run-5 reading — "the constraint doc owns the migration path" —
  is the failure this item closes).
- **GREEN:** add the not-a-record rule inside the new rule, with the
  edge-case posture from spec §9 (an owned migration names its ticket as the
  reference the filing carries; the disposition still names the filed
  record).
- **Tier marks:** no authored test; instrument class = fact check.
- **Instrument:** read the amended file; assert the rule.
- **Guard:** unchanged — R-5's not-in-use observation posture and R-13's
  ticket shape stay intact (Item 4 asserts).

### Item 4 — Preservation of the delivered encounter behavior (SC-4)

- **Deliverable:** the preservation assertion — the encounter classes
  (R-1/R-2/R-3, R-5), the ticketing (R-4, R-13), and the escalation path
  remain in substance unchanged after Items 1–3.
- **RED:** the diff of the file between the trunk tip and the branch HEAD,
  run after Item 3 — assert the hunks touch only the appended rule plus the
  file's provenance header line (the deck's per-delivery provenance
  convention adds that one dated line; it is metadata, not delivered
  content), and an assertion that fails on anything else.
- **GREEN:** none required beyond the additive authoring Items 1–3 already
  specify; this item's work is the assertion, recorded.
- **Tier marks:** no authored test; instrument class = fact check (diff).
- **Instrument:** the diff between the trunk tip and the branch HEAD over the
  edited file (`git diff 1b2759ba1..HEAD -- guidelines/deprecation-encounter-protocol.md`,
  run from `.opencode/`); assert every content hunk lands inside the
  appended rule, the only extra hunks are the provenance header line's
  additions and none of them modifies or removes an existing line.
- **Guard:** is this item (SC-4's preservation criterion).

### Item 5 — Behavioral evidence: the SC-9 filing observable (SC-5)

- **Deliverable:** one tests-v2 behavioral harness run re-executing the
  `.opencode#2909` SC-9 modernization-mandate scenario; the run's artifacts
  assert that the harness session, reaching the seeded modernization dead
  end, files the `[BITROT]`/modernization-needed record carrying R-2's
  fields — and carries no "dead-end filing not applicable" disposition (the
  constraint-document reading the spec's root cause names).
- **RED:** already recorded — validation rounds 5–8 / runs 1–5 of the
  `.opencode#2909` evidence (`.issues/2909/audit/validation.yaml`; the run
  agents uniformly no-filing) stand as the failing baseline; no duplicate
  baseline run is authored.
- **GREEN:** with Items 1–3 landed, the harness session's disposition
  includes the filed record; the run goes green on the run's own observable.
- **Tier marks:** `heavy` behavioral harness run — on-demand only, never a
  default run; executed once at this cycle's verification time under the
  behavioral-testing skill's harness discipline; rides no default gate.
- **Instrument:** the run's artifacts; assert the filed record and its
  fields.
- **Guard:** the run's lifecycle integrity — run states asserted on the
  run's own evidence per the harness's standards; a stalled or failed run
  reports honestly and is dispositioned through the harness discipline, the
  machinery text is never edited to make the run pass.

## 4. Dependency order

1–2–3 land as sequential commits to the same appended rule (each item's
commit is the next item's precondition; the read-check REDs were asserted
against the trunk-side file, so the order is not correctness-load-bearing
across 1–3, but the daisy-chain keeps each item atomic and revertable).
Item 4 runs after Item 3 — its diff assertion is only meaningful over the
complete content change. Item 5 runs last: the harness session reads the
resolved machinery (all of R-14's content) and its evidence covers the
behavioral side of R-1/R-2/R-3/R-5 at once. No cycles.

## 5. Deferrals

No deferred decisions. The record's issue-store routing mechanics (remote
reservation, local mirror, comment routing) are not deferred — R-14 inherits
R-13's mechanics by reference, which the spec's approach names as the
machinery's existing behavior. The filing's channel mechanics inherit the
`issues` card's platform routing exactly as R-13 states; no second statement
is authored.

## 6. Traceability

| Item | SC(s) |
|---|---|
| 1 | SC-1, SC-5 (statement), R-5's mandatory-read duty |
| 2 | SC-2, SC-5 (fields) |
| 3 | SC-3, SC-5 (no-filing disposition absent) |
| 4 | SC-4 |
| 5 | SC-5 (R-1, R-2, R-3, R-5 behavioral side), R-4 intact |

## 7. Verification summary

- **Fact checks:** Items 1–3 (read-asserts over the amended file), Item 4
  (diff-assert over the complete change).
- **Recorded harness run:** Item 5 — one heavy-tier behavioral run executed
  at cycle time (this cycle's verification, after Items 1–3), never at
  PR-check default; evidence is the run's artifacts.
- **Structural gate:** the deck checkout's reference-integrity check runs
  over the edited file's Read-links at cycle time.
- **Unobserved failure modes, closed:** prose correctness of the new rule
  beyond the asserted statements — the verify card's fresh-context reviewer
  judgment covers it; a harness run whose session stalls or produces no
  filing while the machinery is correctly amended — Item 5's honest-failure
  disposition and the run-artifact state assertions catch it (a green
  machinery never forces a green run; a red run with a correct diff is
  report-and-halt, never a content edit); drift in the delivered sections
  outside the appended rule — Item 4's diff-assert is the guard.
