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
  - **RED:** sourcing `tests-v2/default-model.sh` and echoing the two fallback assignments prints the old model token `qwen3.8:27b-128k-gguf4` and windows `131072`/`65536` — the assertions per SC-1/SC-2/SC-3 fail against current behavior. As part of this item's cycle, **before** its GREEN, the baseline observations that items SC-4 and SC-7 compare against are captured (pre-edit `__model_limits` output and pre-edit smoke run outcome, recorded with executed outputs), because the daisy-chain places those items after this item's GREEN — their REDs are only observable at this item's pre-edit state.
  - **GREEN:** substitute the four values (model literal + two window constants) in `default-model.sh` only.
  - **Tier marks:** no authored test; instrument class = fact checks (spec's read/grep instruments), plus recorded pre-edit behavioral baselines for items SC-4 and SC-7.
  - **Instrument:** `source tests-v2/default-model.sh; echo "$DEFAULT_TEST_MODEL"; echo "$__DEFAULT_TEST_MODEL_CONTEXT_FALLBACK"; echo "$__DEFAULT_TEST_MODEL_OUTPUT_FALLBACK"` — assert `ollama/qwen4.0:35b-384k-gguf4` / `393216` / `393216`.
  - **Guard:** `__model_limits()`'s probe-first behavior (R-4) — the item changes only fallback values, never the `POST /api/show` probe path; its instrument is SC-4's live probe run, which independently exercises the probe machinery.

- **SC-4 — live served-window probe.**
  - **Deliverable:** executed probe output showing `__model_limits()` against the live server prints `393216 393216` with no env override.
  - **RED:** captured as a baseline observation in item SC-1..SC-3's cycle, before that item's GREEN edits `default-model.sh`: the executed pre-edit `__model_limits` output is recorded (old harness state). The post-edit assertion is then compared against this recorded baseline — the new outcome `393216 393216` fails on the recorded pre-edit values unless the old tag was served with the same windows (in which case the baseline itself is recorded as a vacuous-RED footnote; the red's fail-ability never depends on the old tag remaining served, because the baseline is captured before any edit).
  - **GREEN:** no separate code change in this item: under a working R-4 probe, the `393216 393216` outcome's source is the **live server's `num_ctx`/`num_predict`** (read from `POST /api/show` at runtime; served parameters verified 2026-12-17) — the item SC-1..SC-3 constants are fallback-only and, once item 1 lands, equal the served values, so a green bare output does not by itself distinguish probe-derived from fallback-derived output (that gap is closed in the Guard and §7).
  - **Tier marks:** no authored test; instrument class = recorded executed-command evidence.
  - **Instrument:** `bash -c 'source tests-v2/default-model.sh; __model_limits'` — assert output `393216 393216`.
  - **Guard:** the probe machinery itself is untouched in this cycle (exclusion). Honest limitation, recorded: the bare `393216 393216` output **masks probe decay** — because the new fallback constants equal the served values, a broken probe silently falling back cannot be distinguished by this instrument. The probe's preservation is instead guarded by (a) the mask-gap route in §7's closure — the verify-stage fresh-context diff review asserting `__model_limits()`'s probe code is byte-identical to the trunk tip — and (b) the served parameters' independent verification (`POST /api/show` output showing `num_ctx 393216` / `num_predict 393216`, executed 2026-12-17), so a probe malfunction cannot fake the served values' provenance without also differing from a directly-verified server response. If the two surfaces disagree, the item halts with the executed output as evidence rather than editing the probe.

- **SC-5, SC-6 — documentation surfaces.**
  - **Deliverable:** `docs/model-dependency.md`'s default-model rows state the new literal; `tests-v2/AGENTS.md`'s default-model references state it; zero occurrences of `qwen3.8:27b-128k-gguf4` or `qwen3.8:27b-256k-gguf4` remain in either file.
  - **RED:** `grep -n 'qwen3.8:27b' docs/model-dependency.md tests-v2/AGENTS.md` (at the trunk tip) returns hits — the absence assertion (SC-5) fails on current behavior.
  - **GREEN:** edit the default-mention sites in both files to the new literal (the 128k/256k default-model rows in `model-dependency.md`; the §9-referenced sites in `AGENTS.md`). Sites that describe evidence history about the *previous* model (e.g. the verified-to-work paragraph) are reworded to name the new default as the verified model — no stale default-model literal remains.
  - **Tier marks:** no authored test; instrument class = fact checks (`grep -c` zero-assertion + read-assert).
  - **Instrument:** `grep -c 'qwen3.8:27b-128k-gguf4\|qwen3.8:27b-256k-gguf4' docs/model-dependency.md tests-v2/AGENTS.md` → `0:0`; read `model-dependency.md`'s Touchpoints and Configuration Points rows asserting the new literal (SC-6).
  - **Guard:** R-5's no-new-literals-outside-the-three-files rule — the grep sweep for `qwen4.0:35b-384k-gguf4` over the tree (excluding `vector_db/chroma.sqlite3` and scenario-authored `--model` selections) must show hits only in the three files; the instrument runs after the green.

- **SC-7 — with-test-home smoke under the new default.**
  - **Deliverable:** executed smoke run: a trivial `with-test-home` `opencode run` with no env override completes against the new default, its seeded config carrying probed `limit.context 393216` / `limit.output 393216`.
  - **RED:** captured as a baseline observation in item SC-1..SC-3's cycle, before that item's GREEN edits `default-model.sh`: the executed pre-edit smoke outcome is recorded (current default's model and seeded windows). The post-edit assertion (new model + `limit.context 393216` / `limit.output 393216`) fails against that recorded baseline unless the pre-edit state seeded the identical outcome — in which case the baseline records a vacuous-RED footnote. Fail-ability never depends on the old tag remaining served: the baseline is captured before any edit.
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

- Items SC-1..SC-3, SC-5/SC-6, and the pre-edit baselines they capture verify through fact checks and recorded executed-command evidence, executed at cycle time in this session (item SC-1..SC-3's cycle captures the SC-4 and SC-7 pre-edit baselines before its GREEN).
- Items SC-4, SC-7 verify through recorded executed-command evidence (live probe, with-test-home smoke), executed at cycle time.
- No authored tests exist in this plan (the change is a value substitution; the spec's instruments are the assertions).
- Unobserved failure modes closure: the instruments do not observe (a) a model regression beyond the smoke's single run — caught by the deck's own test battery at future runs, unchanged R-18/R-20 remediation classes per the spec; (b) probe-machinery damage — **not** observable by SC-4's bare output (the mask SC-4's Guard records: new fallback constants equal the served values, so decayed-probe fallback output is indistinguishable); its detection route is SC-4's Guard's closed route — the verify-stage fresh-context diff review asserting `__model_limits()`'s probe code is byte-identical to the trunk tip, plus the independently verified `POST /api/show` response anchoring the served parameters' provenance; (c) a missed stale *old* literal outside the two doc files is **not** caught by R-3 (whose absence instrument is scoped by the spec to those two files exactly); it is caught by route (d) — the verify-stage fresh-context diff review reading the full tree delta. Only the *new* literal's reach is covered tree-wide by the R-5 sweep in item SC-5/SC-6 — where the spec-enumerated scenario-authored `--model` selection in `tests-v2/behaviors/2557-sc17-supervised-polling.sh` and the `vector_db/chroma.sqlite3` binary artifact are **expected sweep exclusions** reconciling with the spec's Out-of-scope (each recorded when the sweep runs, not treated as findings); (d) documentation prose errors beyond the literal substitution — caught by the verify card's fresh-context reviewer reading the diff.

## 8. Status boundary

No status fields or completion markers in this body; state lives in the pipeline and the issue's validation record.

<!-- SPDX-License-Identifier: MIT -->
