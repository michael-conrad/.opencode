# Plan — .opencode#2847: Submodule freshness composition-failure conversion (work order + recurrence bound)

## Goal

Amend `git-workflow-branch` rule 2's Bounded-verification section so the reachable-tip composition-failure state (synced submodule tip, consuming repo's suite red) converts into a mandatory tracked follow-up work order before the branch decision proceeds, with a recurrence bound turning the second encounter into a branch-decision halt — while keeping the comparison-outcome permit scoped to its named outcomes.

## Execution surface

- **Repository / branch:** the work lands in the `.opencode` deck repository — submodule checkout at `/home/muksihs/git/opencode-config/.opencode`, feature branch `feature/2847-freshness-composition-workorder`, created off trunk tip `6cd2d1008` (verified fresh).
- **Environment facts the items depend on:** `opencode-config/AGENTS.md`'s canonical build/test commands (`cd .opencode && uv sync` / `uv run pytest`); the `.issues/` store at `.opencode/.issues/` (orphan-branch worktree, no registered git submodules inside the deck checkout); the tests-v2 harness requires every behavioral run's effective commit to be pushed (commit → push → fetch/verify → run).
- `.opencode/skills/git-workflow-branch/SKILL.md` rule 2 (Bounded verification section, ~lines 98–110) — text amendment.
- `.opencode/tests-v2/behaviors/` — new tier-2 behavioral scenario + fixtures for SC-4.
- Spec: `.opencode/.issues/2847/spec.md` (SCs 1–4).

**Boundary exclusions (spec §2), each with its ground:**
- The release path's always-compose mandate (`release-promoter` / #2750) is untouched — it already always composes; no release-path wording is amended.
- The freshness comparison's three-outcome vocabulary and instrument mechanics (#2715, closed) are unchanged — the instrument's mechanics are not in the amendment's reach.
- No consuming repositories' tests or data change — this spec changes deck text only; the remediation itself is the work order's business, and no item reaches outside the deck repository.

## Dependency order

1. SC-1/SC-2/SC-3 ride the same text amendment (one GREEN, three assertions checked together after it).
2. SC-4 depends on the amended text being committed+pushed (harness preconditions: commit → push → fetch/verify → run).

## Items

### Item 1 — SC-1 (structural): conversion mandate in rule 2

- **Deliverable:** rule 2 states that when a submodule checkout synced to its remote trunk tip makes the consuming repo's suite fail, the session converts that state into a mandatory tracked follow-up work order in the consuming repository's issue store, filed before the branch decision proceeds; the work order names the failing checks and the remediation required and is linked to the parent work.
- **RED (single instrument):** executed `grep` of the current rule 2 text for the conversion-mandate wording — it is absent; the current text carries only the record-and-continue permit. Expected RED output: no match for the mandate content in rule 2.
- **GREEN:** amend rule 2's Bounded-verification section with the R-1 mandate text, placed on the work path between the comparison record and the branch decision.
- **Instrument class:** structural read (grep + bounded read); no authored test artifacts from this item.
- **Instrument:** executed `grep`/read output captured in the validation record, confirming the mandate's presence, its predicate (reachable tip + suite red), and its placement (before the branch decision).
- **Guard:** the amendment must not alter the release path's always-compose mandate, the three-outcome vocabulary (`at-tip`/`behind`/`no-remote-tip`), the behind-checkout sync mandate, the tagged-SHA pointer discipline, or the unreachable-own-trunk halt (R-5; spec §2) — the GREEN wording is placed inside the general-path Bounded-verification section and names no release-path trigger; verified by re-reading those protected sentences unchanged after the edit.

### Item 2 — SC-2 (structural): recurrence bound

- **Deliverable:** the amended clause states that a later session encountering the same reachable-tip composition-failure state while the follow-up work order still exists open MUST NOT record-and-continue again; it halts the branch decision for developer direction.
- **RED (single instrument):** executed `grep` of the current rule 2 text for the recurrence-bound wording — absent. Expected RED output: no match.
- **GREEN:** add the recurrence-bound sentence in the same section (same amendment pass).
- **Instrument class:** structural read (grep + bounded read); no authored test artifacts from this item.
- **Instrument:** executed `grep`/read of the amended section confirming the open-work-order trigger and the halt outcome are present as stated.
- **Guard:** the recurrence sentence keys on the work order's open existence (a fact the store holds), never on judgment classes; the comparison-outcome permit's scope statement is not consumed by this sentence.

### Item 3 — SC-3 (structural, absence): permit bounded to comparison outcomes

- **Deliverable:** the current unconditional sentence "is recorded, not remediated, on this pass, and does not block the branch decision" is reworded so the permit is explicitly bounded to the comparison-outcome scope (unresolvable branch, unreachable remote, execution failure) and cannot be read to cover the reachable-tip composition-failure state.
- **RED (single instrument):** executed `grep` showing the unqualified unconditional sentence present in the current card (the string "recorded, not remediated, on this pass" with no scope bound in the same sentence). Expected RED output: 1 match.
- **GREEN:** bound the permit sentence to its named comparison-outcome scope in the same amendment pass (GREEN is a single text change serving SC-1, SC-2, SC-3).
- **Instrument class:** structural read (grep + bounded read); no authored test artifacts from this item.
- **Instrument:** executed `grep`/read confirming the unqualified sentence is gone and the permit's scope words name only the comparison outcomes.
- **Guard:** the permit keeps its named scope exactly as R-3 states — the unresolvable-branch, unreachable-remote, and execution-failure outcomes retain their record-and-continue posture word-for-word where possible; verified by re-read.

### Item 4 — SC-4 (behavioral, tier-2 harness): end-to-end mandated behavior

- **Deliverable:** a behavioral scenario script `tests-v2/behaviors/submodule-freshness-workorder.sh` + fixtures (`fixtures/setup/submodule-freshness-workorder.sh`; parent repo with a stub consuming suite that fails on the synced submodule tip; open fixture work order) exercising the amended rule in the composed GitBucket harness container.
- **RED (single instrument):** executed file-existence check — the scenario deliverable does not yet exist (`tests-v2/behaviors/submodule-freshness-workorder.sh` absent, expected output: no file), and under the current unamended rule the mandated behaviors the scenario asserts (work-order filing, recurrence halt) do not exist in the card to be exhibited. Supporting grounds (cited, not a selectable confirmation route): the spec's observed record — PRs #277 and #280 in `Brothertown-Language/snea-phonetics` (2026-12-16), two sessions recording-and-continuing over stale pins under the unbounded permit.
- **GREEN:** scenario run against a feature-branch effective commit carrying the amended text; outcome checks assert: (a) work order filed after a first reachable-tip red composition; (b) halt on a second encounter with the order still open, no second green delivery; (c) no work order misfiled on the unreachable-remote path (permit posture holds).
- **Instrument class:** tier-2 behavioral harness run (Docker, `BEHAVIOR_NEEDS_REMOTE` via the GitBucket container) + clean-room evaluator dispatch; the run and its evaluation are the two dispatches of the two-SC pattern.
- **Instrument:** harness artifact directory + `evaluation-<timestamp>.yaml` verdict from the clean-room evaluator (evaluator receives only the artifact directory and the SC criteria).
- **Guard:** harness preconditions (commit → push → fetch/verify → run) hold on the feature branch; clean-room isolation is not weakened to make a failing run pass; the scenario's stub suite is parent-repo-local, never a production path.
- **Tier mark:** tier-2, supervised per the behavioral-testing card's 60-second poll cycle.

## Deferrals

- **Permit-bound wording scope (Item 3 GREEN):** the exact phrasing of the bound is decided in place at amendment time by the implementing session, against R-4's requirement — owner: implementing session, within R-4's words. No developer gate.
- **Edge case — parent repo with no issue store (spec §9):** the work-order surface is that repo's tracker per the issues card's routing; the scenario does not exercise this edge (its fixture repo has a store) — the card text carries the disposition; owner: the amended card text itself. No plan item.
- None deferred to a later session.

## Traceability

| Item | SC(s) |
|---|---|
| Item 1 | SC-1 |
| Item 2 | SC-2 |
| Item 3 | SC-3 |
| Item 4 | SC-4 |

## Verification summary

- Items 1–3: executed bounded reads/greps recorded in the issue's validation record.
- Item 4: harness artifact directory + `evaluation-<timestamp>.yaml` verdict from the clean-room evaluator dispatch.
- Structural suite: `cd .opencode && uv run pytest` (deck tool unit suite) green.
- Fresh-context `verify` PASS before PR creation.

**Failure modes the instruments do not observe, with the route that catches each:**
- *Misreading of the amended card text by future readers* (wording ambiguity the grep instruments cannot see) — caught by the fresh-context `verify` dispatch reading the amended text against the SCs.
- *Runtime divergence: the run agent behaves differently from the authored scenario checks* — caught by the clean-room evaluator's independent session.yaml read (its verdict, not the scenario's authored checks, is the record).
- *Regression of untouched card provisions* (R-5 surfaces the edits accidentally disturb) — caught by each item's Guard re-read plus the deck tool unit suite (`uv run pytest`).
- *Uncommitted/unpushed amendment invalidating the harness run* (run testing text the checkout never reached) — caught mechanically by the harness's own git-state pre-flight gate (FATAL on dirty/unpushed state).
