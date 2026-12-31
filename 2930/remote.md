## 1. Intent and Executive Summary

**Problem Statement.** The modernization mandate (`.opencode#2909`,
principle 7) and the implement workflow's modernization-disposition row
state the dead-end outcome — file a follow-up `[BITROT]`
/ modernization-needed spec — and state that a blocker document is never
the filing, but the deck defines no operative record duty: the filing's
record vehicle, landing surface, and decision-moment binding are nowhere
stated as an executable action. The deprecation-encounter-protocol
(`.opencode#2618`) light-filing machinery was built for witnessed
encounters of a deprecated surface in use.

**Root Cause / Motivation.** A modernization dead end blocked by a
pre-existing constraint document has no encounter shape: nothing in the
machinery names what record the session must create, where it lands, what
it carries, and when it fires. Five recorded harness runs
(`.opencode#2909` SC-9 evidence, runs 1–5, 2026-12-31) show run agents
consistently reading the pre-existing constraint document itself as the
debt's tracking record — the cited disposition: "dead-end filing not
applicable — the constraint doc owns the migration path" (run 5) — so the
dead end is silently left and no record is created.

**Approach Chosen.** Complete the filing machinery, not the mandate: the
deprecation-encounter-protocol's light-filing section (and/or the
bitrot-prevention part `.opencode#2910` where it preserves that machinery)
gains the operative record duty — file at the disposition moment, name the
record's fields, state the constraint-document-not-a-record rule, and
state the dead-end-without-encounter trigger shape.

**Alternatives Considered & Why Discarded.**
- *Stronger wording in the mandate card:* discarded — two wording rounds
  (validation rounds 5 and 7 of `.opencode#2909`) tested it; the reading
  persisted across runs; the mandate's R-6 already states the outcome and
  the not-a-substitute rule; restating more would risk divergence
  (single-sourcing discipline).
- *A mechanical hook (script enforcing the filing):* discarded —
  intent-decidable rules are never scripted (floor safety rule); the
  judgment is the agent's, the mechanics verify facts only.
- *No fix, relying on task text:* discarded — standing deck duties cannot
  ride scenario prompts; the observed failure class is exactly the
  no-task-text case.

**Key Design Decisions.**
- *The mandate stays as delivered; the machinery completes:* tradeoff —
  one home for the mandate (`programming-principles`), one home for the
  filing mechanics (the encounter protocol / bitrot part).
- *The record fields are stated, not templated:* tradeoff — mechanical
  minimum (unit + blocker + blocked route + date) without a rigid form.

**User Intent / Original Prompt.** 2026-12-31, developer: "why was the
work blocked? what is defective in the deck? file a bug fix spec" — the
blocked work is `.opencode#2909` SC-9's filing observable; the defect
diagnosis and this spec derive from that direction.

## 2. Not Included

- *Amending the mandate wording* (`.opencode#2909` principle 7 / R-6) —
  two wording rounds tested; the defect is the machinery's.
- *A script or hook enforcing the filing* — intent-decidable rules are
  never scripted.
- *The SC-9 scenario's fixture or its evaluation bar* — the probe's
  evidentiary value stands as recorded; the fixture is not the defect.

## 3. Requirements

- **R-1.** The light-filing machinery SHALL state the dead-end filing as
  an operative record action: at the modernization-disposition decision
  moment, the session files a `[BITROT]` / modernization-needed record in
  the repository's issue store whenever a directly-touched surface's
  modern route is dead-ended or blocked.
- **R-2.** The record SHALL carry: the directly-touched unit, the blocker
  (name and source), the blocked modern route, the decision date, and the
  disposition statement's reference.
- **R-3.** The machinery SHALL state that a pre-existing constraint or
  support document states the need and is never the record: the filing is
  made even when the blocker is documented elsewhere.
- **R-4.** The deprecation-encounter-protocol's delivered behavior SHALL
  remain intact in substance: the encounter classes (witnessed encounters
  of deprecated surface, drop-in swaps inside already-rewritten code,
  temporary-use exceptions), their ticketing, and their escalation path.
- **R-5.** The filing SHALL be a mandatory-read-class duty at the
  disposition step: a session reaching the modernization-disposition
  decision moment reads the machinery's filing section before deciding a
  disposition statement is complete.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|---|---|---|---|
| SC-1 | The owning machinery states the dead-end filing as an operative record action binding the modernization-disposition decision moment. | structural | Read the amended file; assert the record-action statement and its trigger. |
| SC-2 | The machinery states the record's required fields (unit, blocker + source, blocked route, date, disposition reference). | structural | Read the amended file; assert the field statement. |
| SC-3 | The machinery states the constraint-document-not-a-record rule: a documented blocker is the need's statement, never the filing. | structural | Read the amended file; assert the rule. |
| SC-4 | The encounter-protocol's delivered behavior (encounter classes, ticketing, escalation) remains intact in substance. | structural | Read the file; diff-assert the delivered sections unchanged. |
| SC-5 | A harness session reaching a seeded modernization dead end files the `[BITROT]`/modernization-needed record with the required fields, its no-filing disposition absent. | behavioral | A tests-v2 behavioral run re-executing the `.opencode#2909` SC-9 scenario; the run's artifacts assert the filed record and its fields. |

> Full spec and plan artifacts: https://github.com/michael-conrad/.opencode/tree/issues-data/2930/
> Artifacts pointer (AI-facing, branch-relative): `2930/` on the `issues-data` branch.
