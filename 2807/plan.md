<!-- SPDX-FileCopyrightText: 2026 michael-conrad -->
<!-- SPDX-License-Identifier: MIT -->

# Plan — local-issues needs-approval lifecycle (.opencode#2807)

## Goal

Make the `local-issues` tool's `needs-approval` write model match issues card §5:
apply the label at create only when no approval-state label was passed, remove it
at close regardless of close reason. Deliverable: two changed code paths in
`.opencode/tools/local-issues` plus a new behavioral test module
`tests/test_local_issues/test_needs_approval_lifecycle.py`.

## Execution surface

- Branch: new feature branch off submodule trunk (484aa55) in `.opencode`.
- Code: `.opencode/tools/local-issues` — `_ensure_needs_approval()` +
  `_create_issue_files()` (create path), `cmd_close()` (close path).
- Tests: `cd .opencode && uv sync && uv run pytest
  tests/test_local_issues/test_needs_approval_lifecycle.py` (sandbox-store
  subprocess pattern per `test_update_reopen_clears_closed_state.py`).
- Spec: `.opencode/.issues/2807/spec.md` (SC-1 → SC-5).

## Items (one per SC; per-item RED → GREEN → verify → commit)

### Item 1 — Spec-2: scoped create application (SC-2 → SC-1, E-1–E-3)

- **Deliverable:** scoped create helper + its behavioral tests.
- **RED (SC-1):** create passing `approved-for-spec`, `fix` → labels exactly
  `[approved-for-spec, fix]` — no `needs-approval`, order preserved
  (**fails today** — the helper force-injects first). The SC-2 no-label case
  (create with no labels → first label `needs-approval`) is authored in the
  same RED pass and passes both before and after — it is a regression
  assertion, not a discriminator.
- **GREEN:** replace `_ensure_needs_approval()` with a scoped helper
  `_apply_needs_approval(labels)` returning [`needs-approval`] + labels when no
  approval-state label (`needs-approval` itself or any `approved-for-*`
  label) is present, and `labels` verbatim otherwise; keep the single call
  site in `_create_issue_files()`.
- **Instrument:** `uv run pytest tests/test_local_issues/test_needs_approval_lifecycle.py`
  green; existing `test_create_labels_help_text.py`,
  `test_create_malformed_label_rejection.py`, `test_normalize_labels.py` still
  green.
- Tier: smoke/regression behavioral unit test (authored).

### Item 2 — Spec R-1: close-time removal (SC-3 → SC-4, E-4–E-6)

- **Deliverable:** close-time label removal + its behavioral tests.
- **RED (SC-3):** parametrized over close reasons `completed`,
  `not_planned`, `duplicate` — create with `needs-approval, fix` then
  `close` → labels exactly `[fix]`, order preserved (**fails today** —
  close leaves labels untouched).
- **Green-side regression assertion (SC-4):** create with `approved-for-spec`
  → close → exit 0, labels exactly `[approved-for-spec]`. Under the plan's
  dependency order (after Item 1's GREEN) this case already passes before
  Item 2's change — it is a same-module regression assertion verified at
  GREEN, not a RED discriminator.
- **GREEN:** in `cmd_close()`, before the `write_file`/`_auto_commit`, remove
  `needs-approval` from `issue["labels"]` when present.
- **Instrument:** same module run green; `test_update_reopen_clears_closed_state.py`
  still green.
- Tier: smoke/regression behavioral unit test (authored).

### Item 3 — SC-5: structural write-site census

- **Deliverable:** hit classification of the final code's `needs-approval`
  write sites.
- **No RED** — structural criterion; observation instrument.
- **GREEN:** no additional change — SC-5 is satisfied by the combined GREEN
  state of Items 1–2, verified by the classification at the item-2 commit.
- **Instrument:** `grep -n 'needs-approval' tools/local-issues` at the item-2
  commit; classify every hit — expected: the scoped helper's approval-state
  token and first-position write (create application), plus the close
  removal.
- **No test authored:** grep output is the evidence; scratch observation,
  kept out of test files.

## Verification summary

- Authored test tiers: Items 1–2 author behavioral unit tests, tier
  smoke/regression, in `tests/test_local_issues/test_needs_approval_lifecycle.py`
  (default-run suite, runs at cycle time per item).
- Structural check: Item 3 verifies by fact check (grep + classification) at
  cycle time; no authored test.
- PR-check-time: pr-validation tier not used (no ticket-validation tests
  authored); suite green run plus the `uv run pytest` default run covers
  SC-1–SC-4; SC-5 is commit-time grep evidence.

## Dependency order

Item 1 → Item 2 → Item 3. Item 2's close test reuses Item 1's module and
helper expectations; Item 3 audits the final combined state.

## Traceability

| Item | SCs | R |
|---|---|---|
| 1 | SC-1, SC-2 | R-2 |
| 2 | SC-3, SC-4 | R-1 |
| 3 | SC-5 | R-3 |

Unchanged-behavior guards E-7 (`update --labels` literal) and E-8
(`renumber`/`link`/`comment` untouched) are covered by the existing suites at
the full-suite/verification run, not by new tests — no behavior touched.
