# Implementation evidence — .opencode#2849

## Item 1 (SC-1..SC-4) — 2026-12-17, branch 2849-default-test-model-qwen4 @ trunk tip e84307a11

### Pre-edit baselines (captured before GREEN)

- **SC-4 baseline (non-vacuous RED):** `bash -c 'source tests-v2/default-model.sh; __model_limits'` →
  `model=ollama/qwen3.8:27b-128k-gguf4` / output `131072 65536`, no fallback warning (probe-derived — the old
  model's parameters string carries no embedded quotes).
- **SC-7 baseline (non-vacuous RED):** `bash tests-v2/with-test-home opencode run "Answer with exactly one
  word: coffee or tea?"` → completed, output `coffee`; seeded config
  `tmp/test-home-20261217-235418/.config/opencode/opencode.jsonc`:
  `"model": "ollama/qwen3.8:27b-128k-gguf4"`, `qwen3.8:27b-128k-gguf4: { "limit": { "context": 131072, "output": 65536 } }`.
- **Item-1 RED (structural):** echo of the three assignments → `ollama/qwen3.8:27b-128k-gguf4`, `131072`, `65536`.
- **Item-3 RED (structural):** `grep -c 'qwen3.8:27b-128k-gguf4\|qwen3.8:27b-256k-gguf4' docs/model-dependency.md tests-v2/AGENTS.md` → `3` / `4`.

### GREEN + verify

- `default-model.sh` values substituted; verify: `ollama/qwen4.0:35b-384k-gguf4` / `393216` / `393216` (SC-1..SC-3 green).
- SC-4 post-edit: `__model_limits` → `393216 393216` **but via the Modelfile-mirror fallback**:
  `__model_limits: probe returned a body but no parameters were extractable - using the Modelfile-mirror fallback`.
  Assertion green as written; provenance fallback-derived, not probe-derived.

### Re-evaluation pass — probe-extraction defect (no-revision verdict)

The new model's `/api/show` `parameters` value begins with `stop "…"` flags whose embedded double quotes are
JSON-escaped (`stop \"<|im_start|>\"`). Line 41's capture `\([^"]*\)` stops at the first quote; extraction
returns empty for this model's shape and the fallback path serves the output. The served values are proven
equal to the fallback by the directly-executed `POST /api/show` (`num_ctx 393216` / `num_predict 393216`,
2026-12-17), so the seeded limits remain correct. **No spec/plan revision:** R-4 keeps the probe machinery
unchanged, the plan's exclusion covers it, and no criterion fails. The divergence-only failure mode is filed
as a follow-up defect ticket on the deck tracker.

### Plan §7(b) closure status

Probe-machinery code is untouched (byte-identity route intact); the probe's shape-sensitivity for this model
is the probe-extraction defect ticket's scope, not this change's.

## Items 3–4 completion + suite-green — 2026-12-18

### Item 3 (SC-5, SC-6) — verify
- `grep -c 'qwen3.8:27b-128k-gguf4\|qwen3.8:27b-256k-gguf4'` → `0:0` over both doc files (SC-5 green).
- New literal present in `model-dependency.md` (3 sites) and `tests-v2/AGENTS.md` (4 sites) (SC-6 green).
- R-5 tree sweep: hits confined to the three files + `.issues/2849/` store metadata (orphan-branch issue-store artifacts, not source surfaces); the `2557-sc17` scenario `--model` selection remains per the spec's Out-of-scope as the sole tree residual.
- Reference-integrity check: PASS over both edited files.
- Commits: `8137082d9` (harness), `e83a1be19` (docs).

### Item 4 (SC-7) — verify (§4 precondition cycle: commit → push → fetch/verify → run)
- Submodule tree clean; `git push` of `2849-default-test-model-qwen4`; `git branch -r --contains HEAD` → `origin/2849-default-test-model-qwen4` (effective commit `e83a1be19`).
- `bash tests-v2/with-test-home opencode run "Answer with exactly one word: coffee or tea?"` (no env override) → completed; stdout `coffee`.
- Seeded config `tmp/test-home-20261218-000702/.config/opencode/opencode.jsonc`: `"model": "ollama/qwen4.0:35b-384k-gguf4"`, `qwen4.0:35b-384k-gguf4: { "limit": { "context": 393216, "output": 393216 } }` — SC-7 green; compaction settings armed; R-4 seeded-limit behavior intact end-to-end.

### Suite-green (cycle time)
- Scoped content-verification: `test-enforcement.sh --tag harness-invariant --tag isolation --tag content-verification` → 6 passed / 0 failed (standalone checks; results `tmp/enforcement-test-20261218-012833`).
- An initial unfiltered enforcement sweep was aborted by the supervisor at ~35 min: its scenario set launches a full `with-test-home` model run per scenario (~10 runs, hours) — beyond the cycle's smoke+regression tier (R-18 cause analysis: scope-surfing on my part, remediated by running the scoped tags; the R-20 default-model mandate verified live in the sweep's first model-run check, which correctly selected the new default).
- Canonical commands: `cd .opencode && uv run pytest` → 270 passed, 8 deselected, 37.44s.

All seven SCs verified green against the plan's instruments.

## Verify round 1 finding remediated — 2026-12-18

**F1 root cause (fresh evidence):** the SC-7 baseline and first green runs executed against
`opencode/deepseek-v4.1-flash-free` because the test-home `opencode.log` shows the seeder's
`opencode.jsonc` rejected as malformed by the client — the v2.2.5 `.tools` binary's JSONC loader
accepts only standard JSONC comments and the seeders emit `#` comments (in place since 2026-12-02,
commit f15d80196; latent harness defect, silent zen fallback since the binary upgrade). The round-1
reviewer's receipts were faithful; the failure predates the value change.

**Remediation (tests-v2/AGENTS.md §9 infra-maintenance carve-out, agent-owned):** commit `2f50c6a41`
converts the generated-config comments to `//` form in both seeders (`with-test-home` seed_model_config,
`behaviors/helpers.sh` classifier seeder). Post-fix run log: only `$.compaction.prune`
`kind=unsupported` (documented legacy-set omission, §5) remains — the model/provider/limit config loads.

**SC-7 re-run (§4 cycle: commit → push → fetch/verify → run):** effective commit `2f50c6a41` on
`origin/2849-default-test-model-qwen4`; `bash tests-v2/with-test-home opencode run "Answer with
exactly one word: coffee or tea?"` (no env override), test home `tmp/test-home-20261218-014116`:
- stdout: `build · qwen4.0:35b-384k-gguf4` … `tea`
- session DB executed model: `agent: build | model: ollama / qwen4.0:35b-384k-gguf4` (≈17k input tokens),
  outcome `succeeded`
- seeded config: `model ollama/qwen4.0:35b-384k-gguf4`, `limit {context 393216, output 393216}` — R-4 intact
  end-to-end (limits now exercised by the actually-routed model).
- ollama server log: active slot generation during the run.
**Commits this cycle:** 8137082d9, e83a1be19, 2f50c6a41 (harness infra-maintenance fix).
