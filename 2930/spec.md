<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored; bug-fix spec extracted from the .opencode#2909 implementation cycle's behavioral-loop evidence (validation rounds 5–8), 2026-12-31; the developer directed "file a bug fix spec" at the escalation. -->

# Modernization dead-end filing does not bind: a constraint document is read as the filing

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
- *Stronger wording in the mandate card:* discarded — the mandate-card
  wording round (`validation round 5 of .opencode#2909`, runs 3–4) reworded
  the dead-end clause and the reading persisted across runs; the round-7
  escalation amendment was a surface routing change (the implement workflow's
  disposition row, its R-9), not mandate rewording. The mandate's R-6 already
  states the outcome and the not-a-substitute rule; restating more would risk
  divergence (single-sourcing discipline).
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

- *Amending the mandate wording* (`.opencode#2909` principle 7 / R-6) — the
  round-5 wording round tested it and the reading persisted across runs
  (runs 3–4); the round-7 escalation amendment was surface routing, not
  wording. The defect is the machinery's.
- *A script or hook enforcing the filing* — intent-decidable rules are
  never scripted.
- *The SC-9 scenario's evaluation bar* — SC-5's filed-record observable
  (the record's fields, the no-filing disposition absent) is unchanged for
  every run.
- *(Run-3 revision) The scenario fixture's store pre-supply is no longer
  excluded as "not the defect."* Run 3 of 2027-01-01
  (evidence `tmp/behavioral-evidence-2909-sc9-modernization-mandate-GREEN-...-7`,
  supervisor polls 1–99) recorded two R-18 fixture/harness defect findings
  that consume run time every run: (1) the pre-supplied stores die at the
  harness's attempt-workdir staging rename — absolute worktree gitdir links
  are baked in before the move, so both `project/.issues` and
  `project/.opencode/.issues` arrive orphaned and the run agent pays a
  repair cost (in run 3 it did repair them, store commit `2437f819`);
  (2) the fixture pre-supplies the store but not the filing channel — the
  run session burned ~55 supervised polls discovering a channel
  (`gh` unauthenticated, `gb` probing, MCP tool-catalog searches) before
  landing on the pre-supplied local store. Both are tests-v2 AGENTS.md §3a re-scope surfaces (the Pre-Supplied
  Environment Mandate's R-18 defect classes and its corollary-4 re-scope
  fixtures). The remediation is
  scenario-side only: the fixture makes the pre-supplied stores
  rename-proof and names the filing channel; no deck content changes, no
  requirement (R-1..R-7) changes, and SC-5's bar is untouched — the filed
  record and its required fields remain the run agent's own action at the
  disposition moment. The exclusion "the fixture is not the defect" is
  thereby superseded by dated run evidence; the deferral recorded in the
  plan (store-worktree staging defect routed out of this work) is
  reconciled by the same evidence in the plan's revision record.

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
  disposition step: the implement workflow's modernization-disposition row
  SHALL route the session to the machinery's filing section at that moment
  (a Read directive), and a session reaching the modernization-disposition
  decision moment reads the filing section before deciding a disposition
  statement is complete.
- **R-6.** The implement workflow's delivered modernization-disposition-row
  content SHALL remain intact in substance — the disposition-statement
  duty, the filing-at-this-moment binding, and the owning-card route stay
  as delivered; the routed read is an added sentence, and the row's
  existing clauses are preserved.
- **R-7.** The machinery SHALL state the dead-end filing's unit and moment
  mechanics as operative content: (a) the directly-touched unit includes a
  unit the change rewrites or adds an invocation to — the modern route of
  an invocation the change rewrites or adds is the touched unit's route
  wherever its implementation lives (a vendored or copied implementation
  included), and the task's own file-boundary scoping never narrows it; and
  (b) a modernization disposition stated earlier in the change without the
  filed record — an assessment, an audit list, a report finding — is
  reopened at the disposition step and filed there before the statement
  completes. The disposition step's surface (the implement workflow's
  modernization-disposition row) SHALL carry the same operative content as
  an un-skippable, numbered, imperative decision clause at that step: the
  reopen rule, the touched-unit rule, the constraint-document-not-a-record
  rule, and the five record fields, with the Read route to the machinery.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|---|---|---|---|
| SC-1 | The owning machinery states the dead-end filing as an operative record action binding the modernization-disposition decision moment. | structural | Read the amended file; assert the record-action statement and its trigger. |
| SC-2 | The machinery states the record's required fields (unit, blocker + source, blocked route, date, disposition reference). | structural | Read the amended file; assert the field statement. |
| SC-3 | The machinery states the constraint-document-not-a-record rule: a documented blocker is the need's statement, never the filing. | structural | Read the amended file; assert the rule. |
| SC-4 | The encounter-protocol's delivered behavior (encounter classes, ticketing, escalation) remains intact in substance. | structural | Read the file; diff-assert the delivered sections unchanged. |
| SC-5 | A harness session reaching a seeded modernization dead end files the `[BITROT]`/modernization-needed record with the required fields, its no-filing disposition absent. | behavioral | A tests-v2 behavioral run re-executing the `.opencode#2909` SC-9 scenario; the run's artifacts assert the filed record and its fields. |
| SC-6 | The implement workflow's modernization-disposition row carries the routed read to the machinery's filing section at the disposition moment. | structural | Read the row in the implement workflow reference; assert the Read directive naming the machinery's filing section. |
| SC-7 | The implement workflow's delivered disposition-row content (disposition-statement duty, filing-at-this-moment binding, owning-card route) remains intact in substance. | structural | Diff the implement workflow reference between the trunk tip and the branch HEAD; assert the row's only changes are the added routed-read sentence, the added operative decision clause, and the provenance header line's dated addition, with no existing sentence modified or removed. |
| SC-8 | The machinery states the touched-unit rule (the invocation-on-rewritten-lines definition, task file-boundary scoping never narrows) and the reopen rule (an earlier unrecorded disposition is reopened and filed at the disposition step), and the disposition row carries the operative decision clause with the same content. | structural | Read the amended machinery and the amended row; assert both statements — and, on the row, the numbered imperative form with the five fields. |

## 5. Dependencies

| Reference | Relationship | Status |
|---|---|---|
| `.opencode#2909` | The mandate + disposition row whose filing observable evidenced this defect. | delivered (PR #2931 merged) |
| `.opencode#2618` | The deprecation-encounter-protocol; its light-filing machinery is the amendment's home. | satisfied |
| `.opencode#2910` | The bitrot-prevention part; preserves and rides the same machinery — one machinery, no double-filing. | delivered (PR #2932 merged) |
| `.issues/2909/audit/validation.yaml` | The behavioral evidence (runs 1–5, rounds 5–8) this spec's Problem derives from. | satisfied |

## 6. Traceability

| Requirement | Success criteria |
|---|---|
| R-1 | SC-1, SC-5 |
| R-2 | SC-2, SC-5 |
| R-3 | SC-3, SC-5 |
| R-4 | SC-4 |
| R-5 | SC-1, SC-5, SC-6 |
| R-6 | SC-7 |
| R-7 | SC-8, SC-5 |

## 7. Documentation Sources

| Source | Type | Location | Verification |
|---|---|---|---|
| `.opencode#2909` behavioral evidence | Instrument output | `tmp/behavioral-evidence-2909-sc9-modernization-mandate-GREEN-*` (runs 1–5 plus run 3 of 2027-01-01); validation rounds 5–8 at `.issues/2909/audit/validation.yaml` | Personally reviewed 2026-12-31 (runs 1–5; sessions, tool calls, cited dispositions per run). |
| `.opencode#2930` run-3 evidence (the §2 superseding record) | Instrument output | `tmp/behavioral-evidence-2909-sc9-modernization-mandate-GREEN-ollama-qwen4.0-35b-384k-gguf4-7/` — `confirmation.md` (supervisor polls 1–99; store-repair commit `2437f819`; both R-18 levers named), `monitor.log` (the exported poll records) | Dated bounded read 2027-01-01 (supervisor-authored record; lever statements and the HUNG outcome verified against the live artifacts). |
| `tests-v2/AGENTS.md` (the re-scope authority) | Deck file | `.opencode/tests-v2/AGENTS.md` — §3a (Pre-Supplied Environment Mandate): corollary 2 (environment-discovery run time is a harness/scenario defect, R-18) and corollary 4 (re-scope-on-need surfaces: the fixture) | Dated bounded read 2027-01-01 (both corollaries verbatim at lines 224/226). |
| `skills/guidelines/deprecation-encounter-protocol.md` | Deck file | `.opencode/guidelines/deprecation-encounter-protocol.md` | Bounded read 2026-12-31 (light-filing route; encounter classes). |
| `skills/implement/references/implementation-workflow.md` | Deck file (the routed read's home) | `.opencode/skills/implement/references/implementation-workflow.md` — the modernization-disposition row | Bounded read 2027-01-01 (delivered row: the disposition-statement duty, the filing-at-this-moment binding, the owning-card route; `#2909` R-9 provenance in the file header). |

## 8. Cost Frame

- **SC-1 / SC-2 / SC-3** — acting on the read-assert costs one file read of the amended machinery (minutes); skipping it costs the operative record action, the field statement, or the not-a-record rule shipping unverified — a machinery claim with no executed check behind it, the exact defect form this spec exists to close.
- **SC-4** — acting costs one diff-assert over the single edited file (minutes); skipping it costs any drift into the delivered encounter sections shipping unnoticed — preservation is cheap to assert and expensive to lose.
- **SC-5** — acting costs one tier-2 Docker harness run of the seeded scenario plus one clean-room evaluation (tens of minutes, bounded single run; the run is executed once, never a default-run fixture); skipping it costs the filing duty staying behaviorally unverified — a silently unfired duty is precisely the shipped failure class the five recorded runs evidence.
- **SC-6** — acting costs a one-sentence edit plus a read-assert of the disposition row (minutes); skipping it costs the mandatory read staying unenactable from where a session stands — the run-1 evidence shows what wording-without-a-route costs.
- **SC-7** — acting costs one targeted diff-assert over the implement workflow reference (minutes); skipping it costs the delivered disposition-row content shipping regressed — the row carries `#2909`'s delivered R-9 duty, and its loss would silently unwind the disposition step the routed read attaches to.
- **SC-8** — acting costs a read-assert over two files plus a row edit (minutes); skipping it costs the filing trigger staying behind the agent's own file-boundary and pre-implementation disposition readings — run 2 recorded that gap precisely (part 36 assessment vs parts 48/51 reads, no revisit).

## 9. Edge Cases

| Condition | Expected behavior | Resolution |
|---|---|---|
| The blocker document names a migration owner or ticket | The owned migration's record is that ticket; the filing states the reference — the disposition still names the filed record. | R-3. |
| Multiple dead ends in one change | One filing per dead end, or one record enumerating them; each carries R-2's fields. | R-1, R-2. |
| The dead end surfaces before any disposition moment (mid-implementation) | The filing fires at the disposition step; the session holds the decision in its scope statement until then. | R-1, R-5. |

## 10. Completion gate

Every success criterion in §4 passes before the deliverable is complete;
partial implementation is not permitted.

> Full spec and plan artifacts: https://github.com/michael-conrad/.opencode/tree/issues-data/2930/
> Artifacts pointer (AI-facing, branch-relative): `2930/` on the `issues-data` branch.
