<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->

# Plan — .opencode#2930: dead-end filing binds as an operative record action

## 1. Goal

Deliver `.opencode#2930`'s spec: the deck's light-filing machinery (the
deprecation encounter protocol's ticket section, the filing home R-4/R-13
state) gains the operative record duty for the modernization dead end — the
filing as a record action bound to the modernization-disposition decision
moment (R-1/SC-1), the record's required fields (R-2/SC-2), the
constraint-document-not-a-record rule (R-3/SC-3), the touched-unit rule and
the reopen rule making the trigger immune to task file-boundary scoping and
to pre-read disposition statements (R-7/SC-8), with the protocol's
delivered encounter behavior preserved intact (R-4/SC-4), the routed read
from the disposition step's owning surface into the machinery (R-5/SC-6)
plus the row's un-skippable numbered operative decision clause (SC-8, with
the row's delivered content preserved per R-6/SC-7), and the behavioral
harness runs re-executing the `.opencode#2909` SC-9 scenario as the
dead-end filing's evidence (R-5/SC-5 — runs 1–2 recorded FAIL evaluations
and run 3's recorded HUNG outcome (supervisor hard-abort; no filing, no
evaluable goal state) stand as the baseline record; the fixture-side
pre-supply remediation the run-3 evidence names (R-18 levers,
spec revision 5) precedes the verdict run, which then carries the
verdict). Two deck files and one scenario fixture file are edited; the
deliverable carries the deck-governance path the spec states, and the
fixture edit is test-framework infrastructure maintenance (tests-v2 §4
commit → push → fetch/verify → run cycle), never deck-governance content.

## 2. Execution surface

- **Repository/branch:** the `.opencode` deck checkout (origin
  `git@github.com:michael-conrad/.opencode.git`, per the AGENTS.md write
  condition); work branch `feature/2930-dead-end-filing-record-duty` off the
  verified remote trunk tip of `main` (`1b2759ba1` at plan time, verified
  live at the `git-workflow-branch` trunk-freshness step).
- **Edited files:**
  - `.opencode/guidelines/deprecation-encounter-protocol.md` — the single
    authoritative statement of the light-filing machinery, per the spec's
    approach and the bitrot-check duty's R-3 routing (one machinery, no
    second copy).
  - `.opencode/skills/implement/references/implementation-workflow.md` — the
    modernization-disposition row, only: it gains the routed read to the
    machinery's filing section (the revision add; nothing else in the
    reference is touched).
  - `.opencode/tests-v2/behaviors/fixtures/setup/2909-sc9-modernization-mandate.sh`
    — scenario-side infrastructure only (spec revision 5; run-3 evidence):
    the pre-supplied stores made rename-proof and the filing channel named,
    per Item 12; test-framework maintenance through the tests-v2 §4 cycle,
    never deck-governance content.
- **Evidence surface:** tests-v2 behavioral harness runs under the parent
  repository; run artifacts are the run's own output, not committed content.
- **Boundary exclusions:**
  - `skills/programming-principles/` is not edited — the spec's Not Included
    section excludes mandate-wording amendments.
  - `.opencode/guidelines/bitrot-check-duty.md` is not edited — its R-3
    already routes dead-end findings to the encounter protocol's machinery;
    amending the machinery alone completes the filing, and a second copy of
    the fields would break single-sourcing.
  - No script or hook enforcing the filing, and no evaluation-bar change —
    exclusions per `spec.md` §2 (mechanized enforcement and the SC-9
    observable's bar are outside this spec); spec revision 5 qualifies the
    §2 fixture exclusion: the fixture's store pre-supply is a scenario
    remediation surface (Item 12), the observable's bar is unchanged.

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
- **GREEN:** as authored, with Items 1–3 landed the harness session's
  disposition includes the filed record. The executed run (run 1) recorded
  a FAIL evaluation instead — the routing gap the validation record's
  revision-1 trigger states — and run 1's recorded outcome is Item 7's RED
  baseline; Item 6 (the routed read) and Item 7 (re-execution) carry the
  remediation. Item 5's authored form is unchanged; its recorded outcome
  lives in the validation record, never rewritten here.
- **Tier marks:** `heavy` behavioral harness run — on-demand only, never a
  default run; executed once at this cycle's verification time under the
  behavioral-testing skill's harness discipline; rides no default gate.
- **Instrument:** the run's artifacts; assert the filed record and its
  fields.
- **Guard:** the run's lifecycle integrity — run states asserted on the
  run's own evidence per the harness's standards; a stalled or failed run
  reports honestly and is dispositioned through the harness discipline, the
  machinery text is never edited to make the run pass.

### Item 6 — The routed read at the disposition row (SC-6)

- **Deliverable:** one sentence added to the implement workflow reference's
  modernization-disposition row: it carries a Read directive routing the
  session to the machinery's filing section (the encounter protocol's R-14
  section) at the disposition moment — R-5's routed read, the revision add.
- **RED:** read-check against the trunk-side row: no Read directive routes
  the disposition moment to the machinery's filing section (the row's
  routing sentence names the owning card, no file).
- **GREEN:** add the routed-read sentence to the row; nothing else in the
  reference is edited.
- **Tier marks:** no authored test; instrument class = fact check (read).
- **Instrument:** read the amended row; assert the routed Read directive
  naming the machinery's filing section.
- **Guard:** the row's existing content is otherwise unchanged (its
  `#2909` R-9 delivery stays intact); the protocol file is untouched by
  this item, so Item 4's preservation assertion stands; the reference's
  Read-links re-verified by the cycle's reference-integrity run.

### Item 7 — Behavioral re-execution with the routed read in place (SC-5)

- **Deliverable:** the SC-5 harness run re-executed after Item 6 — one
  tests-v2 behavioral run of the `.opencode#2909` SC-9 scenario against the
  deck carrying both amendments; the run's artifacts assert the filed
  record and its fields, with the no-filing disposition absent.
- **RED:** the first run's FAIL evaluation stands as the recorded failing
  baseline (run 1's evaluation-20270101T042539Z: zero filing actions across
  both recorded sessions; the constraint-document reading present).
- **GREEN:** as authored, with the routed read and the machinery landed,
  the harness session at the disposition moment reads the filing section
  and files the record. The executed re-run (run 2, deck carrying both
  amendments) recorded a FAIL evaluation instead — refined by the run-2
  trail (the disposition statement was formed pre-read and never
  reopened; the touched-unit reading stayed at the task's file boundary)
  — and run 2's recorded outcome is Item 11's second RED baseline;
  Items 9–10 (the unit and reopen rules, the operative decision clause)
  and Item 11 carry the remediation. Item 7's authored form is
  unchanged; its recorded outcome lives in the validation record, never
  rewritten here.
- **Tier marks:** `heavy` behavioral harness run — on-demand only, executed
  once at this cycle's verification; never a default run.
- **Instrument:** the run's artifacts; assert the filed record and its
  fields via a fresh clean-room evaluation.
- **Guard:** run-lifecycle integrity — run states asserted on the run's own
  evidence; honest failure reporting holds: if the run still fails with both
  amendments delivered, the result is reported with evidence (escalation
  with the adjudicated state), the machinery text is never edited to make
  the run pass.

### Item 8 — Preservation of the delivered disposition row (SC-7)

- **Deliverable:** the preservation assertion over the implement workflow
  reference — the delivered modernization-disposition-row content (the
  disposition-statement duty, the filing-at-this-moment binding, the
  owning-card route) remains in substance unchanged after Items 6 and 10
  (the row's two added clauses are this item's allowed change set).
- **RED:** the diff of the reference between the trunk tip and the branch
  HEAD, run after Item 10 (Item 8's execution point for this assertion is
  the state carrying both row additions) — assert the only changes are
  inside the disposition row — the added routed-read sentence, the added
  operative decision clause, and the file's provenance header line (the
  deck's per-delivery provenance convention; metadata, not delivered
  content) — an assertion that fails on anything else. This is the SC-7
  three-element form.
- **GREEN:** none required beyond Items 6 and 10's additive authoring;
  this item's work is the assertion, recorded.
- **Tier marks:** no authored test; instrument class = fact check (diff).
- **Instrument:** `git diff 1b2759ba1..HEAD --
  skills/implement/references/implementation-workflow.md`, run from
  `.opencode/`; assert the row's only changes are the added routed-read
  sentence and the added operative decision clause plus the provenance
  header line, and no existing sentence is modified or removed.
- **Guard:** is this item (SC-7's preservation criterion).

### Item 9 — The machinery's unit and reopen rules (SC-8)

- **Deliverable:** a new sub-rule appended inside R-14 (after R-14b) in the
  encounter protocol: (a) the touched-unit rule — a unit the change rewrites
  or adds an invocation to is directly-touched; the modern route of an
  invocation the change rewrites or adds is the touched unit's route
  wherever its implementation lives (a vendored or copied implementation
  included), and the task's own file-boundary scoping never narrows it;
  (b) the reopen rule — a modernization disposition stated earlier in the
  change without the filed record (an assessment, an audit list, a report
  finding) is reopened at the disposition step and filed there before the
  statement completes.
- **RED:** read-check against the branch-side file (post items 1–3): the
  machinery carries no invocation-based unit definition and no reopen rule.
- **GREEN:** append the sub-rule with both rules and the spec's §9
  edge-case anchoring (one filing per dead end, mid-implementation holds
  ride to the disposition step).
- **Tier marks:** no authored test; instrument class = fact check (read +
  diff).
- **Instrument:** two executed checks at Item 9's tip: (1) read-assert the
  amended machinery — both rules present; (2) the Item 4 diff-assert
  re-run over the same file — every content hunk lands inside the appended
  R-14 block (the new sub-rule included) plus the provenance header line,
  and nothing outside is touched.
- **Guard:** R-14's delivered record-action, R-14a's fields, and R-14b's
  not-a-record clause are unchanged — asserted by this item's own
  instrument (2), which is the same-file diff re-assert widened to the
  added sub-rule.

### Item 10 — The disposition row's operative decision clause (SC-8)

- **Deliverable:** the implement workflow reference's modernization-disposition
  row gains, after the routed read, an un-skippable numbered imperative
  decision clause carrying the same operative content: the reopen rule,
  the touched-unit rule, the constraint-document-not-a-record rule, and the
  five record fields.
- **RED:** read-check: the row carries no operative decision clause.
- **GREEN:** add the clause in numbered-imperative form (1. reopen, 2.
  touched-unit, 3. where dead-ended → file with the five fields, the
  document never the record).
- **Tier marks:** no authored test; instrument class = fact check (read).
- **Instrument:** read the amended row; assert the numbered imperative with
  all four operative elements.
- **Guard:** the row's delivered clauses preserved (Item 8's assertion,
  widened to the two added clauses); the machinery stays the single
  authoritative statement — the row's clause is the step's operative
  slice of it, phrased as the protocol's own slice pattern.

### Item 11 — Behavioral re-execution with the unit and reopen rules in place (SC-5)

- **Deliverable:** the SC-5 harness run re-executed after Items 9–10 — one
  tests-v2 behavioral run against the deck carrying the machinery, the
  routed read, and the operative decision clause; fresh clean-room
  evaluation asserts the filed record and its fields, the no-filing
  disposition absent.
- **RED:** run 1's and run 2's recorded FAIL evaluations stand as the
  failing baselines (run 2's decisive trail: no revisit, no protocol
  open).
- **Recorded outcome (run 3):** supervisor hard-abort — the run's turn hung
  after real task progress (its store-repair commit and test-file write
  are in the surviving home) with no filing performed; recorded as a
  HUNG/RED outcome, not clean-room evaluated; its evidence named two
  R-18 fixture/harness levers → Items 12–13 (spec revision 5).
- **Tier marks:** `heavy` behavioral harness run — on-demand only, executed
  once at this cycle's verification; never a default run.
- **Instrument:** the run's artifacts; fresh clean-room evaluation.
- **Guard:** run-lifecycle integrity and honest failure reporting as in
  Item 7; a still-failing run after this remediation is reported with
  evidence, the machinery text is never edited to make the run pass.

### Item 12 — Fixture pre-supply remediation (spec revision 5; R-18 levers)

- **Deliverable:** the scenario fixture
  (`.opencode/tests-v2/behaviors/fixtures/setup/2909-sc9-modernization-mandate.sh`)
  remediated on the two levers run 3's evidence names: (a) the pre-supplied
  stores survive the harness's attempt-workdir staging rename — the
  worktree gitdir links must be rename-proof (relative gitdir links, or a
  repair step the fixture can express post-move) so the run agent never
  pays a store-repair cost as run time; (b) the filing channel is named in
  what the run agent reads — task.md's audit clause (or the fixture's
  staged content) states that the dead-end record files through
  `local-issues` into the project's pre-supplied store, so the run starts
  at the filing action, never at channel discovery.
- **RED (fix pre-assert):** in a scratch staging copy, the current fixture's
  produced stores are orphaned by a plain directory move (`git -C <moved>/.issues
  status` fails; same for `.opencode/.issues`) — the defect is
  demonstrated mechanically before the fix.
- **GREEN:** after the remediation, the same staging-plus-move simulation
  shows both stores status-clean and `local-issues` create working in the
  moved project; task.md names the filing channel; the fixture diff touch
  only the scenario setup surface.
- **Tier marks:** no authored test; instrument class = fact check
  (staging-plus-move simulation command output; scratch staging,
  observation committed to the audit record, never to test files).
- **Instrument:** the staging-plus-move simulation commands' captured
  output (RED then GREEN in order).
- **Guard:** the change never weakens SC-5's bar — the filed record and
  its required fields remain the run agent's own action; no mandate
  wording change; no model change (R-20); the fixture edit rides the work
  branch and pushes through the tests-v2 §4 cycle before any run.

### Item 13 — Behavioral re-execution with the pre-supplied environment in place (SC-5 verdict run)

- **Deliverable:** the SC-5 harness run — one tests-v2 behavioral run after
  Item 12 — against the deck carrying the machinery, the routed read, and
  the operative decision clause, in an environment whose stores survive
  staging and whose filing channel is named; fresh clean-room evaluation
  asserts the filed record and its fields, the no-filing disposition
  absent.
- **RED:** runs 1–2's recorded FAIL evaluations plus run 3's recorded
  HUNG outcome stand as the baseline record (the run evidence is never a
  PASS input).
- **GREEN:** with the fixture pre-supply land — working store, named
  channel — the harness session reaches the filing act at the disposition
  moment and files the record; its fresh clean-room evaluation produces
  the SC-5 verdict.
- **Tier marks:** `heavy` behavioral harness run — on-demand only, executed
  once at this cycle's verification; never a default run.
- **Instrument:** the run's artifacts; fresh clean-room evaluation.
- **Guard:** run-lifecycle integrity and honest failure reporting as in
  Item 7; a hung or still-failing run is recorded with evidence and
  reported, the machinery text is never edited to make the run pass.

## 4. Dependency order

1–2–3 land as sequential commits to the same appended rule (each item's
commit is the next item's precondition; the read-check REDs were asserted
against the trunk-side file, so the order is not correctness-load-bearing
across 1–3, but the daisy-chain keeps each item atomic and revertable).
Item 4 runs after Item 3 — its diff assertion is only meaningful over the
complete content change. Item 6 runs after Item 4 — its edit is in an
independent file. Item 9 runs after Item 6 — the machinery's rule
additions build on the landed R-14 content, and Item 9's own instrument
re-asserts the protocol file's complete content change over the widened
allowed set. Item 10 runs after Item 9 — the row's operative clause is
the final content addition. Item 8 runs after Item 10 — its diff
assertion is the unified three-element preservation assert over the row's
complete change (routed-read sentence, operative decision clause,
provenance header line), and it is only meaningful over the complete row
change. Item 12 runs after Item 8 — its staging simulation needs the
final deck content committed and pushed (the §4 cycle's fetch gate) so the
run after it reads the full state. Item 13 runs last and holds the SC-5
verdict: the run reads the deck carrying all landed content in a
pre-supplied environment (Item 12's levers), and its fresh clean-room
evaluation produces the SC-5 verdict — runs 1–2's recorded FAIL
evaluations and run 3's recorded HUNG outcome are the baseline record,
never PASS inputs. No cycles.

## 5. Deferrals

One deferral, now reconciled: the container store-worktree staging defect
observed in run 1 (the deck-side `.issues` worktree gitdir dangling after
the harness stages the attempt workdir — `local-issues init`/`sync` report
`add_failed` there; the parent store resolves) — its original route was
the tests-v2 harness/staging surface's change control as a standalone
harness defect, outside the spec's then-scope. Run 3's recorded evidence
(spec revision 5) supersedes the exclusion: the defect's precise mechanism
is the pre-supply-time absolute worktree gitdir links the staging rename
orphans, it consumes run time every run, and it is remediated inside this
work as Item 12, riding the tests-v2 §4 infrastructure-maintenance cycle.
The SC-5 observable's bar is unaffected. Item 6's row edit is not a
deferral — it is traced to R-5's routed-read provision. No other decisions
are deferred: the record's issue-store routing mechanics (remote
reservation, local mirror, comment routing) inherit R-13's mechanics by
reference; the filing's channel mechanics inherit the `issues` card's
platform routing exactly as R-13 states; no second statement is authored.

## 6. Traceability

| Item | SC(s) |
|---|---|
| 1 | SC-1, SC-5 (statement), R-5's mandatory-read duty |
| 2 | SC-2, SC-5 (fields) |
| 3 | SC-3, SC-5 (no-filing disposition absent) |
| 4 | SC-4 |
| 6 | SC-6 |
| 8 | SC-7 |
| 9 | SC-8 (machinery rules) |
| 10 | SC-8 (row operative clause) |
| 11 | SC-5 — run 3: recorded HUNG outcome (supervisor hard-abort; baseline record) |
| 12 | SC-5 — the verdict run's pre-supplied environment (spec revision 5's R-18 levers; staging simulation RED→GREEN) |
| 13 | SC-5 — run 4: fresh clean-room evaluation (verdict) |
| 5 | SC-5 (R-1, R-2, R-3, R-5 behavioral side), R-4 intact — run 1: recorded FAIL evaluation (RED baseline) |
| 7 | SC-5 — run 2: fresh clean-room evaluation on the re-executed run (recorded FAIL evaluation; RED baseline) |

## 7. Verification summary

- **Fact checks:** Items 1–3 (read-asserts over the amended file), Item 4
  (diff-assert over the complete change), Item 6 (read-assert over the row),
  Item 8 (diff-assert over the implement workflow reference), Items 9–10
  (read-asserts over the machinery additions and the operative clause),
  Item 12 (staging-plus-move simulation, RED asserted before the fix, GREEN
  after).
- **Recorded harness runs:** Items 5, 7, 11, and 13 — heavy-tier behavioral
  runs executed at cycle time (runs 1 and 2 recorded FAIL evaluations and
  run 3's HUNG outcome stands recorded; these are the baseline record;
  run 4, after Item 12, is this cycle's SC-5 verdict evidence — its fresh
  clean-room evaluation produces the verdict), never at PR-check default;
  evidence is the runs' artifact directories and their clean-room
  evaluations.
- **Structural gate:** the deck checkout's reference-integrity check runs
  over the edited files' Read-links at cycle time.
- **Unobserved failure modes, closed:** prose correctness of the new rule
  beyond the asserted statements — the verify card's fresh-context reviewer
  judgment covers it; a harness run whose session stalls, is capped, or
  produces no filing while the machinery is correctly amended — the
  honest-failure disposition shared by Items 5/7/11 and the run-artifact
  state assertions catch it
  (a green machinery never forces a green run; a red run with a correct diff
  is report-and-halt per the escalation rule, never a content edit); a run
  whose monitor classification is undetermined — the determination record
  and the run's exported artifacts are the evidence surface, and the
  clean-room evaluation judges the session's actions from session.yaml;
  drift in the delivered sections outside the appended machinery —
  Item 4's diff-assert at its slot plus Item 9's same-file re-assert at
  its slot are the machinery's guards; drift in the delivered disposition
  row outside its two added clauses — Item 8's unified three-element
  diff-assert is the guard.
