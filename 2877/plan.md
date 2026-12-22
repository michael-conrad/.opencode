# Plan — .opencode#2877 emitted-YAML integrity gate

## 1. Goal

This plan implements the #2877 spec's write-path YAML integrity gate: the
`local-issues` mutation flow and the `sync`/`sync-file` sync flow refuse to
auto-commit a staged store diff containing an unparseable YAML artifact
(safe-load semantics, including the scanner's embedded-`key:`-pattern plain
scalars), reporting the failing file and scanner error and leaving the
artifact in the working tree, while parse-bearing mutations and non-YAML diffs
proceed exactly as before. Surfaces touched: `.opencode/tools/local-issues`
(the three commit steps), `tests-v2/behaviors/` and `tests-v2/fixtures/` (the
spec's tier-2 instruments), and the issue store record `.issues/2877/` (audit
evidence only). The emission-side prose guidance and the `validate-yaml`
command are untouched boundaries (spec §2, SC-4).

## 2. Execution surface

- Repository: the `.opencode` deck submodule checkout of
  `michael-conrad/.opencode`; work lands on a feature branch created from the
  trunk tip (`main`), PR opened against `michael-conrad/.opencode`.
- Build/test framework: `cd .opencode && uv run pytest` — the deck's own
  composed-layout suite (the parent's canonical test command); it runs as the
  regression gate for the tool change.
- Instruments live in `tests-v2/` per [the harness specification](../tests-v2/AGENTS.md);
  scenario files under `tests-v2/behaviors/` copy `template.sh` and run through
  `behavior_run` only; fixture setup under `tests-v2/fixtures/setup/`
  (SCENARIO_NAME-matched).
- RED evidence for the tier-2 scenarios pins the deck state with
  `BEHAVIOR_PHASE=RED BEHAVIOR_SUBMODULE_COMMIT=<pre-trigger SHA>` against the
  trunk tip at plan time; GREEN runs unpinned from the branch tip.
- Boundary exclusions (each with its ground):
  - `cmd_validate_yaml` and the SC-05 scan taxonomy are not modified — SC-4
    pins them content-unchanged.
  - `skills/spec/references/validation-standards.md` is not modified — the
    prose emission guidance stays the first line of defense (spec §2).
  - No new schema enforcement beyond safe-load parsability — the validator's
    established scope is unchanged (spec §2).
  - No lock acquisition or write-coordination around concurrent sessions —
    the spec's edge-case table fixes refusal as the safe outcome.
  - The parent repository gets no direct edit beyond the submodule pointer
    the delivered deck branch eventually carries — pointer discipline is the
    parent PR's mechanics, not this plan's items.

## 3. Items

### Item 1 — Mutation-flow gate (SC-1, R-1, R-3)

- **Deliverable** — in `tools/local-issues`, a shared staged-diff YAML
  parse gate (safe-load; `.yaml`/`.yml` staged paths only; deletions outside
  the gate; all scanner failures collected before refusing, per spec §9) wired
  into the mutation auto-commit path (`_commit_issues_changes`'s caller
  `_auto_commit`, after `_stage_issues_changes`) so a failing gate skips the
  commit and the push, reports each failing file with its scanner error to
  stderr, and leaves the artifact in the working tree uncommitted.
- **RED** — executed against the pre-trigger trunk tip: a mutation
  (`comment update` class) whose record contains an embedded-`key:`-pattern
  plain scalar (e.g. a verdict line of the form `word: <value> ` inside a
  plain scalar field) commits — `git -C <store>` history carries the new
  commit containing the unparseable artifact, and the command prints no gate
  refusal.
- **GREEN** — the gate refuses: the command reports the offending file and
  the scanner error; `git -C <store>` history carries no new commit (branch
  tip byte-identical across the refused mutation); the artifact stays in the
  working tree.
- **Tier marks** — authors `tests-v2/behaviors/2877-sc1-mutation-gate-refused.sh`
  (Tier 2 — heavy, harness run at cycle time per spec instrument; never a
  default-suite run). No pytest additions: the existing tool suite stays the
  regression gate.
- **Instrument** — the tier-2 scenario run (RED pinned / GREEN at branch tip),
  then the clean-room evaluator dispatch reads `session.yaml` against SC-1
  (refused commit; file+error reported; clean history).
- **Guard** — R-3's must-not and R-4's unchanged behavior: the gate is silent
  on parseable diffs, markdown-only diffs commit as before, deletions of YAML
  records commit as before. Guard instruments: Item 3's positive-control
  scenario and the existing `uv run pytest` tool suite (mutation flows, commit
  helpers).

### Item 2 — Sync-flow gate (SC-2, R-2)

- **Deliverable** — the same gate wired into both sync commit surfaces:
  the bare `sync` step (`_fetch_issues_branch`, whose add+commit lands pending
  worktree changes) and the `sync-file` step (`_sync_file_in_worktree`).
  The gate is collected in the sync result as a distinct failure status (a
  new `SYNC_FAILURE_STATUSES` member, e.g. `yaml_gate_refused`) so
  `_exit_on_sync_failures` exits non-zero and the synced report names the
  failing files; nothing is committed and nothing is pushed on refusal.
- **RED** — executed against the state Item 1's commit carries (pre-gate sync
  surfaces): a worktree whose pending diff contains an unparseable YAML
  artifact and `sync`/`sync-file` invoked — the commit lands (branch tip
  advances), the report carries no gate failure.
- **GREEN** — `sync`/`sync-file` commit nothing (branch tip byte-identical
  before and after), report `yaml_gate_refused` with the failing file and
  scanner error lines in the command's YAML/sync report, and exit non-zero.
- **Tier marks** — authors `tests-v2/behaviors/2877-sc2-sync-gate-refused.sh`
  (Tier 2 — harness run at cycle time; never a default-suite run).
- **Instrument** — the tier-2 scenario run, then the clean-room evaluator
  dispatch reads `session.yaml` against SC-2 (branch-tip hash comparison
  across the refused run; gate failure reported).
- **Guard** — the sync flows' existing steady states (clean worktree, no-remote,
  pull-only, rebase-in-progress) are untouched: the gate adds one collected
  status, no new lock, no changed rebase/push mechanics. Guard instruments:
  the existing `uv run pytest` sync-suite coverage and SC-3's unchanged
  behavior boundary.

### Item 3 — Unchanged-path positive control (SC-3, R-4)

- **Deliverable** — nothing new in the tool: this item authors the
  well-formed-record scenario that proves the gate adds no friction — a
  mutation committing a parseable YAML artifact lands exactly as before the
  change, with a clean `git -C <store>` history entry and no gate output
  beyond silent pass.
- **RED** — not a RED/GREEN cycle in the code: RED is the Item-1-GREEN
  precondition itself (the gate in place); this item's assertion is that the
  well-formed mutation passes GREEN both before and after the gate — run on
  the branch tip only.
- **GREEN** — the scenario's commit lands; history carries the artifact;
  no refusal report appears.
- **Tier marks** — authors `tests-v2/behaviors/2877-sc3-parseable-commits.sh`
  (Tier 2 — harness run at cycle time; never a default-suite run).
- **Instrument** — the tier-2 scenario run on the branch tip, then the
  clean-room evaluator dispatch reads `session.yaml` against SC-3 (commit
  succeeds, history carries the record).
- **Guard** — the well-formed path IS the guarded behavior; the item's
  failing state would be any added prompt, step, or output on the parseable
  path. Guard instrument: the scenario itself plus the existing
  `uv run pytest` mutation suite.

### Item 4 — Unchanged-surface diff check (SC-4)

- **Deliverable** — none (check-only item): the shipped branch's diff is read
  against SC-4's boundary.
- **RED** — n/a (structural check; runs once the implementation diff is
  complete).
- **GREEN** — the diff check shows no hunk touching `cmd_validate_yaml` or
  the `validation-standards.md` emission passage (spec-anchored locations
  L395-405).
- **Tier marks** — no authored test (fact check / diff check class).
- **Instrument** — diff read of the feature branch's full change set against
  the recorded pre-trigger trunk tip, recorded in the issue's audit area.
- **Guard** — SC-4's own content; a violation blocks the verify dispatch
  rather than being dispositioned.

## 4. Dependency order

Item 1 → Item 2 → Item 3 → Item 4. Item 1 introduces the shared gate helper
both sync surfaces (Item 2) consume; Item 2's RED precondition rides Item 1's
commit. Item 3 proves the gate's absence-of-friction on the branch tip and
runs after the gate exists (Items 1–2 committed) so its result is the
post-change behavior SC-3 names. Item 4 reads the complete diff and runs
last, before the verify dispatch.

## 5. Deferrals

- Scenario-to-fixture content decisions (the exact seeded verdict phrasing,
  issue numbers in the fixture store) are execution details inside each
  item's scenario authoring, governed by the harness specification — no
  separate route owns them.
- No other deferred decisions; the spec's §9 edge-case table and §2 boundary
  exclusions settle behavior, and this plan adds none.

## 6. Traceability

| Item | SC(s) | Requirement(s) |
|------|-------|----------------|
| Item 1 | SC-1 | R-1, R-3 |
| Item 2 | SC-2 | R-2, R-3 |
| Item 3 | SC-3 | R-4 |
| Item 4 | SC-4 | R-4 (unchanged surfaces) |

Every SC (SC-1–SC-4) is covered; no orphan items.

## 7. Verification summary

- Authored tests: three tier-2 behavioral scenarios (`2877-sc1-…`,
  `2877-sc2-…`, `2877-sc3-…`) — heavy tier, run at cycle time as the spec's
  named instruments, never in the default suite; each followed by its own
  clean-room evaluator dispatch (artifact generation and evaluation are
  separate dispatches).
- Fact checks: Item 4's diff check (structural, once).
- Default-suite run: `cd .opencode && uv run pytest` stays green at each
  item's commit (the tool suite is the regression/smoke gate; no new pytest
  files are authored).
- Evidence flow: RED pinned runs for Items 1–2, GREEN runs for Items 1–3,
  evaluator verdicts recorded into the issue's audit area
  (`.issues/2877/audit/`), SC-4 diff record alongside.
- Failure modes NOT observed by the above instruments and their routes:
  - Prose-drift in the emission guidance — SC-4's diff check plus the fresh
    verify dispatch against the spec.
  - Gate misbehaving on concurrent multi-repo stores (child-host stores) —
    outside the seeded fixture surface; caught by the existing unit suite's
    multi-repo coverage and reviewer judgment at the verify dispatch.
  - Scanner-error message fidelity (what the refusal text names) — the
    tier-2 evaluator's criteria judgment session-by-session; residual risk
    carried by reviewer judgment, not a script.
