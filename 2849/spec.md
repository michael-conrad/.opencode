# [SPEC] Update default test model for opencode run framework to qwen4.0:35b-384k-gguf4

## Problem

The deck's test harness (`tests-v2/`) derives every test-run model from one single source of truth: `DEFAULT_TEST_MODEL` in `.opencode/tests-v2/default-model.sh` (currently `ollama/qwen3.8:27b-128k-gguf4`, with the `.opencode#2832` served-window fallback constants `131072/65536` mirroring that model's served Modelfile). A newer local model — `qwen4.0:35b-384k-gguf4` (Qwen4-35B-A3B, MoE 35B total / 3B active, bartowski IQ4_XS single-file GGUF, served by local Ollama 0.40.23 with `num_ctx 393216` / `num_predict 393216`) — is built, served, and measured on the host server: under an identical probe battery against the dense qwen3.8 reference, it decodes ~67–70 tok/s at short context and ~66 tok/s at a 53k-token context (dense reference: 36.3 / 29.1–29.5 tok/s), prefills ~1.5–1.6k tok/s flat across 16k→53k (dense: ~1.06k tok/s), and loads at a 39% CPU / 61% GPU split within 23.1 GiB VRAM. The developer directed switching the default test model to the new tag; `tests-v2/AGENTS.md` §9 gates the value change behind an approved spec — this filing is that spec.

## Scope

Exactly one repository — `michael-conrad/.opencode`. Touched files and their current facts (verified by read/grep, 2026-12-17):

| File | Current state to change |
|---|---|
| `.opencode/tests-v2/default-model.sh` | `DEFAULT_TEST_MODEL` fallback `ollama/qwen3.8:27b-128k-gguf4`; `__DEFAULT_TEST_MODEL_CONTEXT_FALLBACK=131072`; `__DEFAULT_TEST_MODEL_OUTPUT_FALLBACK=65536` |
| `.opencode/docs/model-dependency.md` | default-model rows name `ollama/qwen3.8:27b-256k-gguf4` (already drifted from the current 128k default) |
| `.opencode/tests-v2/AGENTS.md` | §9 default-model references (`ollama/qwen3.8:27b-128k-gguf4`, incl. the example invocation at §with-test-home) |

The `__model_limits()` probe machinery (2026-12-15/16) reads the served model's `num_ctx`/`num_predict` from `POST /api/show` at runtime — it needs no code change for the new value; only its Modelfile-mirror fallback constants move.

## Requirements

- **R-1.** `default-model.sh` SHALL declare the `DEFAULT_TEST_MODEL` fallback as `ollama/qwen4.0:35b-384k-gguf4`.
- **R-2.** `__DEFAULT_TEST_MODEL_CONTEXT_FALLBACK` SHALL be `393216`; `__DEFAULT_TEST_MODEL_OUTPUT_FALLBACK` SHALL be `393216`, mirroring the served Modelfile's `num_ctx` / `num_predict`.
- **R-3.** Both documentation files SHALL reference the new default literal and SHALL NOT contain any default-model reference to `ollama/qwen3.8:27b-128k-gguf4` or `ollama/qwen3.8:27b-256k-gguf4`.
- **R-4 (preservation).** The limit-probing mechanism SHALL remain: `__model_limits()` probes the served model first, constants are fallback only; the seeded-limit/compaction behavior of `with-test-home` and `behaviors/helpers.sh` is unchanged.
- **R-5 (preservation).** No new model literal SHALL be embedded outside `default-model.sh` and the two documentation files' default-mention sites; the `DEFAULT_TEST_MODEL` env override and §9's R-20 default-model mandate mechanics are unchanged.

*Negation/preservation enumeration:* the change is a value substitution only — the harness's probing, seeding, compaction-arming, override, and mandate surfaces must-not-change (R-4/R-5); no behavior class other than which served model + window the harness exercises may shift.

## Impact

- Consumers: `tests-v2/behaviors/*.sh` and `test-enforcement.sh` (all inherit the default via `default-model.sh`); nothing else in the deck pins a model.
- Risk: cold-load time rises (33 GB MoE vs 21 GB dense); VRAM headroom is thin at 23.1/24 GiB while loaded; model-flakiness class changes. Mitigations: the harness smoke criterion in this spec, the unchanged R-18/R-20 remediation classes, and the unchanged window-probe so compaction arms from the served 393216 window.
- Blast radius: deck test tooling only; no agents, plugins, or production config touch the default.

## Approach

Pure string-value substitution in the #2376 class — three literals in `default-model.sh` (model + two window constants) plus the two documentation files. No logic, routing, or behavioral-semantics change.

## Success criteria

| ID | Criterion | Class | Instrument |
|---|---|---|---|
| SC-1 | `default-model.sh`'s `DEFAULT_TEST_MODEL` fallback equals `ollama/qwen4.0:35b-384k-gguf4` | structural | Read the `DEFAULT_TEST_MODEL` assignment in `default-model.sh`; assert the fallback token |
| SC-2 | `__DEFAULT_TEST_MODEL_CONTEXT_FALLBACK` equals `393216` | structural | Grep the assignment; assert value |
| SC-3 | `__DEFAULT_TEST_MODEL_OUTPUT_FALLBACK` equals `393216` | structural | Grep the assignment; assert value |
| SC-4 | `__model_limits()`, run with no env override against the live server, prints `393216 393216` | behavioral | `bash -c 'source .opencode/tests-v2/default-model.sh; __model_limits'` — assert output `393216 393216` |
| SC-5 | No occurrence of `ollama/qwen3.8:27b-128k-gguf4` or `ollama/qwen3.8:27b-256k-gguf4` remains in `docs/model-dependency.md` or `tests-v2/AGENTS.md` | structural (absence) | `grep -c` over both files; assert zero |
| SC-6 | `docs/model-dependency.md`'s Touchpoints and Configuration Points rows name the new default literal | structural | Read both rows; assert the literal |
| SC-7 | A trivial `with-test-home` run with no env override completes against the new default, its seeded config carrying probed `limit.context 393216` / `limit.output 393216` | behavioral | `bash .opencode/tests-v2/with-test-home opencode run "Answer with exactly one word: coffee or tea?"`; assert completion and inspect the seeded model entry's limit block |

## Out of scope

- `.opencode/tests-v2/with-test-home` code (`$DEFAULT_TEST_MODEL` consumer; contains no model literals — grep-verified 2026-12-17).
- `tests-v2/behaviors/2557-sc17-supervised-polling.sh` — its `--model ollama/qwen3.8:27b-256k-gguf4` is a scenario-authored explicit selection in an SC-17 prompt, not a default-model reference; unchanged.
- `vector_db/chroma.sqlite3` — ragsync binary index artifact containing stale doc text; regenerated by ragsync, never hand-edited.
- Plan-stage artifacts (plan, dependency contract) — produced by the plan stage if approved.
- Host-side config (the `~/ollama` registry, Ollama server) — the served tag is this spec's assumed precondition, owned elsewhere.

> Record surface: tracker-authoritative — the deck repository is pull-only in consuming sessions (#2667 class; deck-consumption boundary), so no `.issues/` folder backs this record and this body is the complete record surface.

Co-authored with AI: OpenCode (ollama-cloud/glm-5.3-flash)

