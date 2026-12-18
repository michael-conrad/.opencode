# Spec — opencode#2861: escape-aware `__model_limits` probe extraction

## 1. Intent and Executive Summary

**Problem Statement.** `tests-v2/default-model.sh` line 41 (`__model_limits`)
extracts the `/api/show` `parameters` string with
`sed -n 's/.*"parameters": *"\([^"]*\)".*/\1/p'`. The capture stops at the
first `"` character. For the default served since .opencode#2849
(`qwen4.0:35b-384k-gguf4`), the parameters value begins with
`stop "<|im_start|>"` flags whose embedded double quotes are JSON-escaped
(`\"`), so the capture terminates early and yields nothing — the probe never
operates and `__model_limits` always falls back to the Modelfile-mirror
constants.

**Root Cause / Motivation.** The extraction pattern is not escape-aware. The
previous default's parameters string carried no embedded quotes, which masked
the defect. The failure mode (silent probe death, invisible fallback) defeats
the probe's purpose: the constants-vs-served drift check (R-4, .opencode#2832)
is inert whenever the served parameters carry escaped quotes — the normal case
for chat models with stop tokens.

**Approach Chosen.** Make the `parameters` extraction escape-aware: the
capture terminates at the next *unescaped* `"` in the JSON string, treating
`\"` (escaped quote) and `\\` (escaped backslash) per JSON string-literal
escaping. The existing unescape (`\n` → newline), line-anchored reads,
probe-first/fallback-only mechanics, and the stderr fallback note are
unchanged.

**Alternatives Considered & Why Discarded.**
- *Replace `sed` extraction with `jq -r '.parameters'`* — discarded: adds an
  interpretation dependency (python/json tooling) to a deliberately
  self-contained harness script; the file's existing parsing style is sed-only
  by design.
- *Change the default model's stop-token encoding* — discarded: the served
  model's parameters are runtime data the harness does not control.

**Key Design Decisions.**
- Escape handling stays POSIX-sed only, in the script's existing idiom — the
  change trades regex complexity for zero new dependencies.
- Extraction remains probe-first with unchanged Modelfile-mirror fallback
  (R-4/.opencode#2832 preserved); extraction failure still degrades to
  fallback with the existing stderr note.

**User Intent / Original Prompt.** Developer, 2026-12-18, chat:
".opencode#2861 approved for PR". Derives from the triaged defect record (filed
2026-12-18, discovered and adjudicated no-revision during .opencode#2849
implementation; evidence:
`.issues/2849/research/implementation-evidence.md`): "Make the extraction
escape-aware (stop the capture at the next unescaped quote; the JSON encoding
escapes embedded quotes as `\"`, backslashes as `\\`). Probe-first/fallback-only
mechanics (R-4) must remain."

## 2. Not Included

- Not changing the served default model or the Modelfile-mirror fallback
  constants (393216/393216) — they are correct today (verified 2026-12-17/18).
- Not changing the `\n` unescape or the line-anchored `num_ctx`/`num_predict`
  reads — out of the defect's reach.
- Not adding a JSON-tooling dependency to the harness script.

## 3. Requirements

- **R-1.** The `parameters` extraction in `__model_limits` SHALL capture the
  complete JSON string value — terminating at the next unescaped `"` — for
  bodies whose parameters value contains JSON-escaped embedded quotes (`\"`)
  and escaped backslashes (`\\`).
- **R-2.** Probe-first/fallback-only mechanics SHALL remain unchanged: on
  probe failure or unextractable parameters, `__model_limits` SHALL fall back
  to the Modelfile-mirror constants and emit the existing stderr note.
- **R-3.** *(preservation)* The `\n` unescape, the line-anchored
  `num_ctx`/`num_predict` reads, the seeded-variable contract, and every other
  behavior of `tests-v2/default-model.sh` not named above SHALL remain
  unchanged.
- **R-4.** *(negation)* The extraction SHALL NOT stop the capture at an
  escaped quote inside the parameters value, and SHALL NOT alter the seeded
  limits when the probe succeeds — the seeded values SHALL track the served
  model, not the fallback, whenever extraction succeeds.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | For a `/api/show` body whose parameters value contains escaped embedded quotes (`stop \"<|im_start|>\" ...`) and escaped backslashes, the extraction yields the complete parameters string including every embedded escaped-quote flag pair. | behavioral | Execute `__model_limits`'s extraction path (bash, sourced from `tests-v2/default-model.sh`) against a captured single-line body fixture carrying the stop-token shape; assert the unescaped parameters contain the full `stop` lines. |
| SC-2 | With the same fixture, `__model_limits` outputs the served `num_ctx`/`num_predict` values — not the fallback constants — proving the probe path actually operates end to end. | behavioral | Execute `__model_limits` against the fixture (probe stubbed to return it); assert output equals the fixture's served `num_ctx`/`num_predict` values (the fixture's values are chosen distinct from the `393216/393216` fallback constants, so a pass proves non-fallback). |
| SC-3 | With an unextractable or absent parameters value, `__model_limits` still falls back to the Modelfile-mirror constants and emits the stderr note. | behavioral | Execute `__model_limits` with the probe returning a body without a parameters string (or no probe at all); assert fallback constants on stdout and the note on stderr. |
| SC-4 | Non-`parameters` behavior of `tests-v2/default-model.sh` is content-unchanged. | structural | Diff of the file's untouched regions between trunk tip and the work branch shows no edit outside the extraction statement and its explanatory comment. |

## 5. Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| `.opencode/.issues/2849/research/implementation-evidence.md` | Records the defect's discovery and the served-body shape | satisfied |
| `tests-v2/default-model.sh` | The file under change | satisfied |
| .opencode#2832 R-4 (probe-first/fallback-only) | Constraint the change preserves | satisfied |

## 6. Traceability

| Requirement | SCs |
|-------------|-----|
| R-1 | SC-1 |
| R-2 | SC-2, SC-3 |
| R-3 | SC-4 |
| R-4 | SC-1, SC-2 |

## 7. Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| Defect record .opencode#2861 | issue | `.opencode/.issues/2861/` and github.com/michael-conrad/.opencode#2861 | Read 2026-12-18 |
| #2849 implementation evidence | store artifact | `.opencode/.issues/2849/research/implementation-evidence.md` | Read 2026-12-17 (per #2861 body; shape re-confirmed against the live served model during #2849) |
| `tests-v2/default-model.sh` | code | `.opencode/tests-v2/default-model.sh` | Bounded read 2026-12-18 |

## 8. Cost Frame

- **SC-1/SC-2:** acting — sourcing the script and running the extraction
  against a fixture costs seconds of shell. Skipping — the defect ships
  invisible: the probe dies silently on every stop-token model and the
  drift check R-4 exists to provide is inert, discovered only when constants
  and served values diverge.
- **SC-3:** acting — one extra shell run. Skipping — a regression in the
  fallback path ships undetected.
- **SC-4:** acting — one diff. Skipping — collateral edits to unrelated
  harness behavior ship unnoticed.

## 9. Edge Cases

| Condition | Expected behavior | Resolution |
|-----------|-------------------|------------|
| Parameters value ends exactly at an escaped quote before the closing real quote | Capture terminates at the unescaped closing quote, not at the escaped one | Covered by SC-1 fixture |
| Backslash-run oddity (`\\"` — escaped backslash then closing quote) | Capture terminates at the quote; the `\\` stays in the captured value | Covered by SC-1 fixture (escaped-backslash case) |
| Probe unreachable / empty body | Existing fallback + stderr note, unchanged | SC-3 |
| Body without a parameters string | Fallback + stderr note (the existing `[ -n "$probe" ] && [ -z "$ctx$out" ]` warning path) | SC-3 |

## 10. Completion gate

Every success criterion above passes before the deliverable is complete;
partial implementation is not permitted.

## 11. Adoption posture

New artifact, authored wholly to this standard.

<!-- 🤖 OpenCode (ollama-cloud/glm-5.3-flash) -->
