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
