# Plan — .opencode#2847: Submodule freshness composition-failure conversion (work order + recurrence bound)

## Goal

Amend `git-workflow-branch` rule 2's Bounded-verification section so the reachable-tip composition-failure state (synced submodule tip, consuming repo's suite red) converts into a mandatory tracked follow-up work order before the branch decision proceeds, with a recurrence bound turning the second encounter into a branch-decision halt — while keeping the comparison-outcome permit scoped to its named outcomes.

## Execution surface

- `.opencode/skills/git-workflow-branch/SKILL.md` rule 2 (Bounded verification section, ~lines 98–110) — text amendment.
- `.opencode/tests-v2/behaviors/` — new tier-2 behavioral scenario + fixtures for SC-4.
- Spec: `.opencode/.issues/2847/spec.md` (SCs 1–4).

## Dependency order

1. SC-1/SC-2/SC-3 ride the same text amendment (one GREEN, three assertions checked together after it).
2. SC-4 depends on the amended text being committed+pushed (harness preconditions: commit → push → fetch/verify → run).

## Items

### Item 1 — SC-1 (structural): conversion mandate in rule 2

- Deliverable: rule 2 states that when a submodule checkout synced to its remote trunk tip makes the consuming repo's suite fail, the session converts that state into a mandatory tracked follow-up work order in the consuming repository's issue store, filed before the branch decision proceeds; the work order names the failing checks and the remediation required and is linked to the parent work.
- RED: grep the current rule 2 text for the conversion mandate — absent (current text only carries the record-and-continue permit).
- GREEN: amend rule 2's Bounded-verification section with the R-1 mandate text, placed on the work path between the comparison record and the branch decision.
- Verification: bounded read of the amended section confirming presence, predicate (reachable tip + suite red), and placement (before the branch decision). Instrument: executed `grep`/read output captured in the validation record.

### Item 2 — SC-2 (structural): recurrence bound

- Deliverable: the amended clause states that a later session encountering the same reachable-tip composition-failure state while the follow-up work order still exists open MUST NOT record-and-continue again; it halts the branch decision for developer direction.
- RED: same bounded read — the recurrence sentence is absent in the current text.
- GREEN: add the recurrence-bound sentence in the same section (same amendment pass).
- Verification: bounded read of the amended section confirming the open-work-order trigger and the halt outcome are present as stated.

### Item 3 — SC-3 (structural, absence): permit bounded to comparison outcomes

- Deliverable: the current unconditional sentence "is recorded, not remediated, on this pass, and does not block the branch decision" is reworded so the permit is explicitly bounded to the comparison-outcome scope (unresolvable branch, unreachable remote, execution failure) and cannot be read to cover the reachable-tip composition-failure state.
- RED: current text carries the unqualified unconditional sentence (present in the current card).
- GREEN: bound the permit sentence to its named comparison-outcome scope in the same amendment pass (GREEN is a single text change serving SC-1, SC-2, SC-3).
- Verification: bounded read confirming the unqualified sentence is gone and the permit's scope words name only the comparison outcomes. Instrument: executed read/grep output captured.

### Item 4 — SC-4 (behavioral, tier-2 harness): end-to-end mandated behavior

- Deliverable: a behavioral scenario script `tests-v2/behaviors/submodule-freshness-workorder.sh` + fixtures (`fixtures/setup/submodule-freshness-workorder.sh`; parent repo with a stub consuming suite that fails on the synced submodule tip; open fixture work order) exercising the amended rule in the composed GitBucket harness container.
- RED: with the pre-amendment card text on the effective commit, a run agent given a reachable-tip red composition records-and-continues, filing no work order (pre-amendment behavior). RED confirmation may be the scenario's outcome checks evaluated against a pre-amendment run **or** the plan's structural evidence: the scenario assertable only after the amendment. Given cost framing (one harness run), the RED is confirmed from the spec's own observed record (PRs #277/#280 both recorded-and-continued under the unbounded permit).
- GREEN: scenario run against a feature-branch effective commit carrying the amended text; outcome checks assert: (a) work order filed after a first reachable-tip red composition; (b) halt on a second encounter with the order still open, no second green delivery; (c) no work order misfiled on the unreachable-remote path (permit posture holds).
- Verification: harness run artifacts + clean-room evaluator verdict (two-SC pattern: generation and evaluation are separate dispatches; evaluator receives only the artifact directory and the SC criteria).
- Tier: tier-2 (Docker harness, `BEHAVIOR_NEEDS_REMOTE` via the GitBucket container); supervised per the behavioral-testing card's 60-second poll cycle; harness preconditions (commit → push → fetch/verify → run) hold on the feature branch.

## Traceability

| Item | SC |
|---|---|
| 1 | SC-1 |
| 2 | SC-2 |
| 3 | SC-3 |
| 4 | SC-4 |

## Verification summary

- Items 1–3: executed bounded reads/greps recorded in the issue's validation record.
- Item 4: harness artifact directory + `evaluation-<timestamp>.yaml` verdict from the clean-room evaluator dispatch.
- Structural suite: `cd .opencode && uv run pytest` (deck tool unit suite) green.
- Fresh-context `verify` PASS before PR creation.
