# Plan — local-issues update: loud `--body-file` handling and honest `updated` report

Spec: `.issues/2828/spec.md` (`.opencode#2828`).

## 1. Goal

Deliver the `cmd_update` changes in `.opencode/tools/local-issues` that make `update --body-file` always-loud: an existing zero-byte body file applies as an empty body with `updated: true` (SC-1), a missing body-file path exits non-zero naming the path with the record untouched (SC-2), a well-formed no-op reports `updated: false` and exits 0 (SC-3), the pre-fix mutating behaviors and auto-commit are preserved (SC-4), and no accepted argument value combination both declines to act and reports success (SC-5) — with the empty body readable through `local-issues read` (SC-6).

## 2. Execution surface

Repository: the `.opencode` submodule repository (the deck repo). Branch: `2828-body-file-loudness`, created from the submodule's trunk tip after the trunk-freshness check. Deliverable file: `.opencode/tools/local-issues` (`cmd_update` and its `--body-file` handling; error reporting reuses the script's existing stderr + `sys.exit` convention). Tests: new pytest module under `.opencode/tests/test_local_issues/`, following the existing sandbox pattern (`test_update_reopen_clears_closed_state.py` — an isolated sandbox issues worktree built through the tool's own `create`/`close`/`update` flows, driven via `uv run --script`). Tests run through the deck's sanctioned build framework: `cd .opencode && uv run pytest`.

Boundary exclusions:
- `create` subcommand flag handling — covered by the delivered `.opencode#1574` fix (different command; spec §2).
- `read_file`'s generic helper semantics — the requirement targets `cmd_update` only (spec §2).
- The `comment` subcommand — not implicated (spec §2).

## 3. Items

**Item 1 — empty body file applies (SC-1, R-1).**
- **Deliverable:** `cmd_update` applies a passed `--body-file` value to the record's `body` field even when the file exists but is empty (zero-byte), setting `changed` and advancing `updated_at`.
- **RED:** new test (tier `regression`): create a sandbox record, run `update --body-file <existing-zero-byte-file>`, assert the record's `body` equals `''` (with `updated_at` advanced). Currently fails — the `if body:` guard skips the assignment for empty content while the command still reports success.
- **GREEN:** change the body-file branch to test flag presence, not content — read the file's content and apply it unconditionally to `issue["body"]` (an empty string is a valid apply), setting `changed`.
- **Tier marks:** the RED test is authored `regression` (changed area: `cmd_update`).
- **Instrument:** the authored pytest run; recorded captured output in the cycle evidence.
- **Guard:** non-empty body-file application must keep working byte-identically — guard is Item 4's preservation test plus SC-6's read assertion (`local-issues read` shows the empty body).

**Item 2 — missing body-file path fails loudly (SC-2, R-2).**
- **Deliverable:** `cmd_update` exits non-zero with an error naming the missing path when `--body-file` names a nonexistent path, and does not modify the record.
- **RED:** new test (tier `regression`): run `update --body-file /nonexistent/path` against a sandbox record; assert non-zero exit, the path present in stderr, and the record's `body` unchanged (byte-identical pre/post capture). Currently fails — the read helper swallows `FileNotFoundError` into `""`, the guard skips, and the command exits 0.
- **GREEN:** check the path's existence before trusting content: absent path → print a stderr error naming the path and `sys.exit(1)` before any mutation (the script's existing error convention).
- **Tier marks:** authored `regression`.
- **Instrument:** the authored pytest run with exit code, stderr content, and record-identity assertions.
- **Guard:** the existence check must never reject an existing (empty or non-empty) file — Item 1's and Item 4's tests hold that boundary.

**Item 3 — honest `updated` report with no-op detection (SC-3, SC-5, R-3, R-5).**
- **Deliverable:** `update` prints the honest YAML boolean `updated: true` only when the invocation actually mutated the record; a well-formed no-op prints `updated: false` and exits 0 with no auto-commit content and no `updated_at` churn. Mutation detection becomes value-aware: a flag application records `changed` only when the passed value differs from the record's current value — flag fields (`title`, `status`, `phase`, `labels` as normalized, `github`→`github_url`, `remote_url`) apply only on difference, and the body-file apply records `changed` only when the file's content differs from the record's current `body` (so re-applying the current body — empty included — is a no-op, while an empty file over a non-empty body is SC-1's mutation). The completion print emits the boolean `changed` value (`updated: false` / `updated: true`), never a truthy string.
- **RED:** new tests (tier `regression`): (a) run `update` with a well-formed no-op argument set (re-setting the current title); assert output contains `updated: false`, exit 0, and `issue.yaml` unchanged (byte-identical comparison against the pre-run capture). Currently fails two ways — the field loop sets `changed` whenever a flag value is present with no difference comparison, and the completion print is unconditional `updated: True`. (b) a sweep test iterating each accepted `update` flag (`--title`, `--status`, `--phase`, `--labels`, `--github`, `--remote-url`, `--body-file` absent / re-applying the current body / applying a changed body) asserting no argument-value combination both declines to mutate and yields `updated: true`. (c) the `updated` output parses as a YAML boolean, not a truthy string (a scripted caller truthiness check distinguishes applied from no-op).
- **GREEN:** add the value-difference comparison to the flag loop and the body-file apply, and make the completion print emit `changed` as a YAML boolean. Pass only if no case in the sweep both declines and claims mutation. (`_auto_commit` already silently skips when the worktree has no changes — the no-auto-commit part of the edge case is its existing behavior, verified by the RED test's pre/post capture.)
- **Tier marks:** authored `regression` (the sweep is a scripted direct-execution sweep, seconds-scale).
- **Instrument:** the authored pytest runs; recorded captured output.
- **Guard:** a mutating `update` must continue to print `updated: true` and auto-commit — Item 4's preservation test is the guard.

**Item 4 — preserving mutating behavior and auto-commit (SC-4, R-4, SC-1 companion).**
- **Deliverable:** a preservation test (tier `regression`) asserting the pre-fix behavior holds end-to-end: `--body-file` with non-empty content applies the content and prints `updated: true`; a mixed invocation (empty body file plus a title change) applies both in one invocation with a single auto-commit on the store's `issues-data` branch; `local-issues read` shows the empty body after SC-1's run (SC-6).
- **RED:** authored alongside Item 1's cycle against the pre-fix tool where observable — the empty-body-plus-title mixed case fails pre-fix (body silently dropped), which is the failing state; the pure non-empty case passes pre-fix and stays passing (its RED role is the daisy-chain precondition assertion, not an expected failure). SC-6's read assertion fails pre-fix (body cannot be emptied).
- **GREEN:** no further code change expected beyond Items 1–3; this item verifies composition — if it fails on its own, it names the defect in the earlier item's GREEN, not a new change.
- **Tier marks:** authored `regression`.
- **Instrument:** the authored pytest run, including a git-log assertion on the sandbox issues worktree carrying the auto-commit.
- **Guard:** this item is itself the guard for R-4; the existing `test_update_reopen_clears_closed_state.py` and `test_wellformed_preservation_matrix.py` suites guard the surrounding `update` semantics (run as the changed-area regression suite).

## 4. Dependency order

Item 1 precedes Item 2: Item 2's GREEN (existence check before content trust) overlays Item 1's new apply path, and Item 1's tests are the boundary guard Item 2's check must not break. Item 2 precedes Item 3: the honest-report print is the completion surface all earlier paths feed, and Item 3's sweep includes the `--body-file` states Items 1–2 settled. Item 4 runs last: it composes Items 1–3's delivered state. Each item commits before the next's RED.

## 5. Deferrals

No deferred decisions — the spec §1 Key Design Decisions fixes the design (empty-content apply chosen over hard-fail; existence check before content trust; `updated` honest boolean).

## 6. Traceability

| Item | SC(s) |
|---|---|
| 1 | SC-1, (SC-6 read path) |
| 2 | SC-2 |
| 3 | SC-3, SC-5 |
| 4 | SC-4, SC-6 |

All of SC-1..SC-6 covered; no orphan items.

## 7. Verification summary

Authored tests: one new pytest module (Items 1–4 tests), tier `regression` throughout; they run at cycle time within the changed-area regression scope (`uv run pytest tests/test_local_issues/ tests/test_deck_rule_delivery_gates.py` plus the full `uv run pytest` suite at the PR gate). Smoke tier is covered by the suite's existing fast run. Instruments are recorded direct executions of the deliverable against sandbox stores registered through the tool's own flows — the spec §4 declared instrument class. Unobserved failure modes and their routes: malformed YAML bodies (unobserved by these tests) — covered by existing `test_yaml_load_warn_and_skip.py`, rerun in the suite; pull-only/non-store-host refusal ordering (existing guards, unobserved here) — covered by `test_pull_only.py` and `test_child_store_host_gate.py` in the full suite; store-host platform differences in auto-commit push behavior — sandbox tests fake the worktree gitlink and observe local commits only; remote push behavior stays covered by recorded preservation exclusion (no platform assertion added, per boundary exclusion).

## 8. Status boundary

Implementation state lives in the pipeline record and the issue's validation record, not here.
