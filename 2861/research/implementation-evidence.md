# Implementation evidence — .opencode#2861 (executed instrument receipts, 2026-12-18)

Branch: `2861-model-limits-escape-aware-extraction` (base: trunk tip `c1418b086`).
Commit: `de270aaf0`.

Fixtures (authored in /tmp/opencode during the cycle — fixtures stay out of
the store per the workspace guide's content boundary; shapes recorded here):

- `f1.json` — single-line `/api/show` body, parameters value:
  `stop \"<|im_start|>\"\nstop \"<|im_end|>\"\nnum_ctx 131072\nnum_predict 65536\n`
  (the qwen4 default's escaped-quote shape; served values deliberately distinct
  from the 393216/393216 fallback).
- `f2.json` — no-escape parameters value: `num_ctx 131072\nnum_predict 65536\n`
  (Item 1 Guard fixture).
- `f3.json` — escaped-backslash + escaped-quote coverage:
  `{"a":"back\\\\slash\npath \"q\" tail","parameters":"num_ctx 131072\nnum_predict 65536\npath \\\\home\nstop \"<|im_start|>\"\n","z":1}`.

## Item 1 — RED (pre-edit, trunk-tip behavior)

Capture pipeline `sed -n 's/.*"parameters": *"\([^"]*\)".*/\1/p'`:

- f1 → raw capture `stop \` (od-verified: `s t o p space \`) —
  unescaped params contain no `num_ctx` line (count 0). Truncated capture:
  defect demonstrated.
- f2 → count 1 (guard baseline healthy).

## Item 2 — RED (pre-edit, end-to-end)

Sourced `tests-v2/default-model.sh` with `curl` shadowed to cat f1:
stdout `393216 393216` (fallback) + stderr
`__model_limits: probe returned a body but no parameters were extractable - using the Modelfile-mirror fallback`.
f2 probe: `131072 65536` (probe works without escaped quotes).

## Item 1 — GREEN (post-edit)

Capture (protect → `[^"]*` → restore) on f3, od-verified: full string
`num_ctx 131072\nnum_predict 65536\npath \\\\home\nstop \"<|im_start|>\"\n`
— escaped embedded quotes and escaped backslashes preserved.
f2 (no escapes) captures identically to pre-change — Guard green.

## Item 2 — GREEN (post-edit)

`__model_limits` end-to-end: f1 → `131072 65536` (served values, non-fallback);
f2 → `131072 65536`; f3 → `131072 65536`. SC-2 green.

## Item 3 — GREEN (preservation)

- `curl` returning a parameters-less body → stdout `393216 393216`, stderr
  note verbatim (wording unchanged).
- `curl` failing (no probe) → stdout `393216 393216`, no stderr note
  (probe-absent path).

## Item 4 — GREEN (diff guard)

`git diff main...HEAD -- tests-v2/default-model.sh`: one hunk, confined to the
params-extraction statement and its explanatory comment. No other edit.

## Suite status at commit

Baseline (pre-edit): `bash -n` OK; `uv run pytest -q` → 270 passed, 8 deselected.
The changed area has no pytest coverage; its regression surface is the bash
instruments above (all green post-edit) and the Item-4 diff guard.
