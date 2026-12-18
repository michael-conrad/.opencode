<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, .opencode#2849 -->

# Plan — .opencode#2849: default test model → qwen4.0:35b-384k-gguf4

## 1. Goal

Switch the deck test harness's default test model from `ollama/qwen3.8:27b-128k-gguf4` to `ollama/qwen4.0:35b-384k-gguf4` — one value substitution plus its two window-fallback constants in `tests-v2/default-model.sh`, and the stale default-model literals in the two documentation surfaces — per the approved spec at [`.opencode#2849`](https://github.com/michael-conrad/.opencode/issues/2849) (local store: `.opencode/.issues/2849/spec.md`).

## 2. Execution surface

- Repository: the deck checkout (upstream `michael-conrad/.opencode`); work lands on a `feature/` branch off the remote trunk tip verified at branch creation (`e84307a11` at reanalysis time).
- Environment facts the instruments depend on: a live local Ollama server serving `qwen4.0:35b-384k-gguf4` with `num_ctx 393216` / `num_predict 393216` (verified 2026-12-17 via `POST /api/show`); `tests-v2/with-test-home` runnable via bash.
- Build/test exclusivity: verification runs through the repository's own documented tooling — `tests-v2/with-test-home` and shell instruments from the spec — never an ad-hoc alternative toolchain.

**Boundary exclusions** (each reconciled against the spec's Out-of-scope section):
- `tests-v2/with-test-home` code — no model literals; grep-verified 2026-12-17 per the spec.
- `tests-v2/behaviors/2557-sc17-supervised-polling.sh` — its `--model ollama/qwen3.8:27b-256k-gguf4` is a scenario-authored explicit selection, not a default-model reference (spec Out-of-scope).
- `__model_limits()` probe logic — unchanged; only the fallback constants move (R-4).
- Host-side Ollama config — assumed served precondition, owned elsewhere (spec Out-of-scope).

## 3. Items

- **SC-1..SC-3 — harness default constants.**
  - **Deliverable:** `tests-v2/default-model.sh` carries `DEFAULT_TEST_MODEL` fallback `ollama/qwen4.0:35b-384k-gguf4`, `__DEFAULT_TEST_MODEL_CONTEXT_FALLBACK=393216`, `__DEFAULT_TEST_MODEL_OUTPUT_FALLBACK=393216`.
  - **RED:** sourcing `tests-v2/default-model.sh` and echoing the two fallback assignments prints the old model token `qwen3.8:27b-128k-gguf4` and windows `131072`/`65536` — the assertions per SC-1/SC-2/SC-3 fail against current behavior.
  - **GREEN:** substitute the four values (model literal + two constants) in `default-model.sh` only.
  - **Tier marks:** no authored test; instrument class = fact checks (spec's read/grep instruments).
  - **Instrument:** `source tests-v2/default-model.sh; echo "$DEFAULT_TEST_MODEL"; echo "$__DEFAULT_TEST_MODEL_CONTEXT_FALLBACK"; echo "$__DEFAULT_TEST_MODEL_OUTPUT_FALLBACK"` — assert `ollama/qwen4.0:35b-384k-gguf4` / `393216` / `393216`.
  - **Guard:** `__model_limits()`'s probe-first behavior (R-4) — the item changes only fallback values, never the `POST /api/show` probe path; its instrument is SC-4's live probe run, which independently exercises the probe machinery.

- **SC-4 — live served-window probe.**
  - **Deliverable:** executed probe output showing `__model_limits()` against the live server prints `393216 393216` with no env override.
  - **RED:** run pre-edit — `__model_limits` against the old-served model prints the old served window, not `393216 393216` (behavioral assertion fails on current state).
  - **GREEN:** rides on item SC-1..SC-3's constants once the served model tag matches; no separate code change (the probe reads the served model's `num_ctx`/`num_predict` at runtime).
  - **Tier marks:** no authored test; instrument class = recorded executed-command evidence.
  - **Instrument:** `bash -c 'source tests-v2/default-model.sh; __model_limits'` — assert output `393216 393216`.
  - **Guard:** the probe machinery itself is untouched in this cycle; if the probe output disagrees with the served Modelfile's parameters (393216/393216, verified 2026-12-17), the item halts with the executed output as evidence rather than editing the probe.

- **SC-5, SC-6 — documentation surfaces.**
  - **Deliverable:** `docs/model-dependency.md`'s default-model rows state the new literal; `tests-v2/AGENTS.md`'s default-model references state it; zero occurrences of `qwen3.8:27b-128k-gguf4` or `qwen3.8:27b-256k-gguf4` remain in either file.
  - **RED:** `grep -n 'qwen3.8:27b' docs/model-dependency.md tests-v2/AGENTS.md` (at the trunk tip) returns hits — the absence assertion (SC-5) fails on current behavior.
  - **GREEN:** edit the default-mention sites in both files to the new literal (the 128k/256k default-model rows in `model-dependency.md`; the §9-referenced sites in `AGENTS.md`). Sites that describe evidence history about the *previous* model (e.g. the verified-to-work paragraph) are reworded to name the new default as the verified model — no stale default-model literal remains.
  - **Tier marks:** no authored test; instrument class = fact checks (`grep -c` zero-assertion + read-assert).
  - **Instrument:** `grep -c 'qwen3.8:27b-128k-gguf4\|qwen3.8:27b-256k-gguf4' docs/model-dependency.md tests-v2/AGENTS.md` → `0:0`; read `model-dependency.md`'s Touchpoints and Configuration Points rows asserting the new literal (SC-6).
  - **Guard:** R-5's no-new-literals-outside-the-three-files rule — the grep sweep for `qwen4.0:35b-384k-gguf4` over the tree (excluding `vector_db/chroma.sqlite3` and scenario-authored `--model` selections) must show hits only in the three files; the instrument runs after the green.

- **SC-7 — with-test-home smoke under the new default.**
  - **Deliverable:** executed smoke run: a trivial `with-test-home` `opencode run` with no env override completes against the new default, its seeded config carrying probed `limit.context 393216` / `limit.output 393216`.
  - **RED:** the same run executed against the current default (pre-edit) seeds a different model/window — the behavioral assertion as stated (SC-7's outcome values) fails on current behavior.
  - **GREEN:** rides on the new default being active in `default-model.sh` (item SC-1..SC-3) and the served model (verified precondition); no code change of its own.
  - **Tier marks:** no authored test; instrument class = recorded executed-command evidence (harness smoke run; this is the run-class behavior smoke, not an authored tier).
  - **Instrument:** `bash tests-v2/with-test-home opencode run "Answer with exactly one word: coffee or tea?"` with no env override; assert completion and inspect the seeded model entry's limit block for `limit.context 393216` / `limit.output 393216`.
  - **Guard:** `with-test-home`'s seeded-limit/compaction-arming mechanics (R-4) — unchanged in this cycle; the smoke run itself exercises them end-to-end, so a mechanic regression surfaces in the run.

## 4. Dependency order

1. Item SC-1..SC-3 first — every later instrument sources `default-model.sh`, so the constants must hold before any other item's green.
2. Item SC-4 next — it validates the probe machinery against the new tag before doc edits, so any mismatch is discovered before the value spreads into documentation.
3. Item SC-5/SC-6 third — the documentation state claims the default the harness already runs (established by items 1–2); doc edits asserting an unverified value would be a false statement.
4. Item SC-7 last — the end-to-end smoke needs the constants, the served model, and nothing pending from docs; it is the cycle's closing behavioral evidence.

No cycles: every item's RED is observable before its green, and no item's green depends on a later item.

## 5. Deferrals

- Plan-stage artifacts beyond this file (e.g. a dependency contract) — spec Out-of-scope states they are produced by the plan stage if approved; this plan records none, as no cross-phase ordering constraint exists beyond the order in §4.
- Host-side Ollama serving (the served-tag precondition) — owned elsewhere per the spec's Out-of-scope; the spec's SC-4/SC-7 instruments treat it as assumed precondition, and a failure there is reported with evidence, not remediated here.
- Cold-load/VRAM flakiness class change (the spec's Risk note) — observed only through SC-7's smoke and any future test runs; no plan item governs it.

## 6. Traceability

| Item | SCs |
|---|---|
| SC-1..SC-3 (harness constants) | SC-1, SC-2, SC-3 |
| SC-4 (live probe) | SC-4 |
| SC-5/SC-6 (documentation) | SC-5, SC-6 |
| SC-7 (smoke run) | SC-7 |

Every SC is covered; every item traces to at least one SC.

## 7. Verification summary

- Items SC-1..SC-3, SC-5/SC-6 verify through fact checks (source/read/grep instruments, executed at cycle time in this session).
- Items SC-4, SC-7 verify through recorded executed-command evidence (live probe, with-test-home smoke), executed at cycle time.
- No authored tests exist in this plan (the change is a value substitution; the spec's instruments are the assertions).
- Unobserved failure modes closure: the instruments do not observe (a) a model regression beyond the smoke's single run — caught by the deck's own test battery at future runs, unchanged R-18/R-20 remediation classes per the spec; (b) probe-machinery damage — caught by SC-4's live probe disagreeing with the verified served parameters, and the probe code is in items' no-touch exclusion; (c) a missed stale literal elsewhere in the tree — caught by the R-3 absence and R-5 no-new-literals grep sweep instruments in item SC-5/SC-6, excluding the spec-enumerated scenario-authored selection and the ragsync binary artifact; (d) documentation prose errors beyond the literal substitution — caught by the verify card's fresh-context reviewer reading the diff.

## 8. Status boundary

No status fields or completion markers in this body; state lives in the pipeline and the issue's validation record.

<!-- SPDX-License-Identifier: MIT -->
