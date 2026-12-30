# Plan — Run-Lifecycle Verification Rules (.opencode#2913)

## Goal

Implement the validated spec `.opencode/.issues/2913/spec.md` (round-4 PASS): add a
run-lifecycle verification block to the `behavioral-testing` card (the five duties
R-1–R-5 as checkable rules), mirror the block in `tests-v2/AGENTS.md` (the two-home
form precedent), and qualify in place §10.1's standing directive
"Always clean stale locks before re-running" with the absence-check precondition.
Artifact surfaces touched: `skills/behavioral-testing/SKILL.md` (one additive block)
and `tests-v2/AGENTS.md` (mirror section + one reworded sentence).

## Execution surface

- Repo: the deck checkout at `{project_root}/.opencode` (upstream
  `michael-conrad/.opencode`, SSH origin — deck development is performed in this
  checkout; PR filed against the deck repo, never the consuming repo).
- Branch: `feature/2913-run-lifecycle-rules`, cut from `main` at its remote-trunk tip
  (`c91179b8`, freshness-verified this session via fetch).
- Environment facts the checks depend on: none — all instruments are file reads and
  `git diff` over the branch; no build or scenario run is required (structural
  criteria only). The deck's `uv run pytest` suite runs green at the suite-green
  gate (PR boundary requirement; the change is documentation-only, but the parent
  repo's declared test command is the sanctioned suite).

Exclusions:
- No scripted/mechanical enforcement of the duties — spec Not Included; every
  instrument here asserts file content, never runtime enforcement.
- No §10.1 content change beyond its standing directive sentence (line 726) —
  preservation clause; symptom/root cause/remediation/prevention untouched.
- No change to the card's existing run-kill PID rule, abort-completeness rule,
  `.opencode#2678` cadence mandate, or any other card/tests-v2 rule — the new
  block composes by reference (spec Rules and Standards; SC-7's diff pass
  asserts the non-additive hunk count).

## Items — one item per success criterion

**Item 1 — R-1 on the card (SC-1).**
- **Deliverable:** inside the card's supervise-every-run item (rule 9, its
  supervisor-mandate blocks), a new bold run-lifecycle block whose first clause
  names OS-level termination evidence: a harness run is treated as terminated
  only on a `pgrep`/`ps` check against the run's process pattern showing no live
  processes; the shell tool's completion output, absence of a completion
  notification, and the session's own reporting are named as non-evidence. Composed
  by reference to the existing run-kill rule ("re-verify gone by PID"; proxies
  INADMISSIBLE) — referenced and extended in scope, never restated.
- **RED:** run the criterion instrument against the card; the termination-evidence
  statement and the non-evidence naming are absent (check output shows no match).
- **GREEN:** add the block with exactly that clause.
- **Tier marks:** no authored tests — instrument class: fact check (file read).
- **Instrument:** read the run-lifecycle section of
  `skills/behavioral-testing/SKILL.md`; assert termination-evidence statement and
  shell-completion-output-as-non-evidence present (criterion text as written).
- **Guard:** the card's existing run-kill and abort-completeness rules — guarded by
  SC-7's diff pass (item 7) and by the block composing by reference; RED here
  re-reads the neighboring rules pre-edit to record their current form.

**Item 2 — R-2 on the card (SC-2).**
- **Deliverable:** a second clause of the same block: lock contention is a
  live-run signal first; a stale-lock clear follows the R-1 absence check and
  never precedes it.
- **RED:** same instrument; the live-run-signal reading and the absence-check
  precondition are absent.
- **GREEN:** add that clause.
- **Tier marks:** no authored tests — instrument class: fact check.
- **Instrument:** read the run-lifecycle section; assert both statements present.
- **Guard:** §10.1's other content (symptom, root cause, `rm -f` command,
  prevention note) — the card-side edit does not touch tests-v2 at all; the file
  edit lands in item 6 with its own guard.

**Item 3 — R-3 on the card (SC-3).**
- **Deliverable:** third clause: at most one harness-run process tree is live at
  any time; launching while a live run exists on the run's pattern is prohibited.
- **RED:** instrument run; slot-exclusivity statement and launch prohibition
  absent.
- **GREEN:** add the clause.
- **Tier marks:** no authored tests — fact check.
- **Instrument:** read the run-lifecycle section; assert both statements.
- **Guard:** no existing rule states launch exclusivity (spec Documentation
  Sources row, bounded read 2026-12-29) — the clause is additive; SC-7 guards
  against collateral edits.

**Item 4 — R-4 on the card (SC-4).**
- **Deliverable:** fourth clause: cancellation cleanup verifies and terminates the
  run's remaining child processes — survivor enumeration composing with the
  abort-completeness rule's strength (recorded-PID descendants AND test-home
  environment, unchanged), zero survivors verified after capture of the run's
  process tree at the cancellation moment — and a termination command whose
  pattern can match the issuing command's own command line (the
  `pkill -f <pattern>` self-match form) is prohibited.
- **RED:** instrument run; the cancel-path capture/zero-survivor statement and
  the self-match prohibition are absent (the abort-completeness rule's
  enumeration covers only the abort path, never this statement).
- **GREEN:** add the clause, deferring by reference to the abort-completeness
  rule's enumeration (never restating its full strength differently).
- **Tier marks:** no authored tests — fact check.
- **Instrument:** read the run-lifecycle section; assert both statements.
- **Guard:** the abort-completeness rule itself — unchanged, composed by
  reference; SC-7 guard.

**Item 5 — R-5 on the card (SC-5).**
- **Deliverable:** fifth clause: after a cancel-and-retry instruction
  ("try again", "re-dispatch and continue"), the agent executes cleanup,
  re-verifies with the R-1 check, and relaunches the run; a report-and-wait
  without the relaunch is named as the defect.
- **RED:** instrument run; the relaunch duty and the defect naming are absent.
- **GREEN:** add the clause.
- **Tier marks:** no authored tests — fact check.
- **Instrument:** read the run-lifecycle section; assert the relaunch duty and
  the defect naming.
- **Guard:** R-2/R-3 composition — the clause names cleanup-first-then-relaunch
  so a retry while a run is live never double-launches; SC-7 guard.

**Item 6 — mirror + §10.1 qualification (SC-6, and R-2's in-place qualification).**
- **Deliverable:** in `tests-v2/AGENTS.md`: a mirror subsection under §14's
  Agent-Supervisor Mandate area (following the established mirror form — the
  owning surface is the card; the section states so) carrying the same five
  statements as the card block; and the single reworded line in §10.1: the
  sentence "Always clean stale locks before re-running" (line 726) becomes the
  qualified form — a stale-lock clear follows the R-1 absence check
  (live-process check against the run's pattern), never precedes it.
- **RED:** read the mirror location and §10.1; the five statements are absent
  from tests-v2/AGENTS.md and line 726 carries the unqualified directive.
- **GREEN:** add the mirror subsection re-stating the five rules (with the
  same references to §14's existing rules and to the card) and rewrite the one
  sentence in place.
- **Tier marks:** no authored tests — fact check.
- **Instrument:** read the mirror section and assert each of the five statements;
  `git diff` at commit time shows exactly the one §10.1 sentence as the only
  non-additive hunk in the file.
- **Guard:** the other four §10.1 paragraphs and §14's mandate table — the diff
  instrument's single-hunk assertion is the guard execution for this item; the
  blanket diff pass (item 7) re-verifies against the full branch diff.

**Item 7 — preservation pass (SC-7).**
- **Deliverable:** a diff-pass verification record: every line of both files
  outside the run-lifecycle block additions and the single §10.1 sentence
  confirmed unchanged in operative content.
- **RED:** run the diff instrument before any change is undone — after items
  1–6 the branch diff over the two files contains block additions plus exactly
  one reworded sentence; any further operative-content difference is the
  failing observation.
- **GREEN:** no change expected; if the RED reveals a stray edit, the minimal
  change is reverting that stray edit and re-running the instrument.
- **Tier marks:** no authored tests — instrument class: git diff fact check
  (ephemeral scratch observation; no test file).
- **Instrument:** `git diff <trunk-base>..HEAD -- skills/behavioral-testing/SKILL.md
  tests-v2/AGENTS.md`; enumerate hunks; assert the only non-additive hunk is the
  §10.1 directive sentence.
- **Guard:** this item IS the preservation guard for items 1–6 (each item's
  guard defers here for its blanket assertion).

## Dependency order

1 → 2 → 3 → 4 → 5 → 6 → 7. Rationale: the card block is the owning surface — its
five clauses are authored in R-1..R-5 order so each RED runs against the block as
left by the previous item's commit (daisy-chain: item N's commit is item N+1's RED
precondition); the mirror (item 6) mirrors the completed block, so editing it
before the block's clauses exist would mirror a moving target (an ordering cycle
if reversed); the preservation pass (item 7) runs last because its assertion is
about the whole branch diff. No item's RED or GREEN depends on a later item.

## Deferrals

No deferred decisions: the block's placement (beside the supervisor-mandate
blocks in the card; the mirror under §14's supervisor-mandate area) is stated by
the spec's Approach and its validation-round remediation ("re-anchored beside its
supervisor-mandate rules"); the one §10.1 qualification sentence is specified in
R-2; no design decision is left open.

## Traceability

| Item | SC(s) |
|------|-------|
| 1 | SC-1 |
| 2 | SC-2 |
| 3 | SC-3 |
| 4 | SC-4 |
| 5 | SC-5 |
| 6 | SC-6 |
| 7 | SC-7 |

Every SC covered once; no orphan item.

## Verification summary

All seven SCs verify through fact checks at cycle time (file reads per items
1–6; git diff per item 7) — the spec classifies every criterion structural, so
no behavioral harness run, no authored tests, and no PR-check-time runs exist
for this work; the pr-validation tier is empty. The suite-green gate at the PR
boundary runs the deck's sanctioned suite (`uv run pytest` — smoke/regression
tiers unaffected by a documentation change; a green run satisfies the gate).
Closed over unobserved failure modes: (a) collateral operative-content edits —
observed by item 7's diff enumeration; (b) statements weakened during mirroring —
observed by item 6's per-statement assertion; (c) the duties being un-enforced at
runtime — out of scope by the spec's Not Included (the rules are the agent's
behavior, intent-decidable; no instrument observes enforcement, and none is
required by the spec's criteria set). Failure mode (c)'s residual risk is
accounted to reviewer judgment at the verify pass and future supervision
sessions, per the spec's approach (additive checkable rules for supervision
duty).

## Status boundary

No STATUS fields or progress markers in this plan body; implementation state
lives in the pipeline, and measured validation-loop history lives in the issue's
`audit/validation.yaml` record.
