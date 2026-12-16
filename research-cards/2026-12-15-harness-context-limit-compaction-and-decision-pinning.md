---
title: "Harness context-limit declaration (auto-compaction trigger) + framework-enforced decision pinning"
research_question: "Why did behavioral run sc2 pass-4 die mechanically at the model's context ceiling, and what mechanism beyond decision-point prose can pin a governing rule to an agent's own conduct?"
confidence: 0.9
status: resolved
tags: [behavioral-harness, compaction, context-window, output-limit, dispatch-allocation, tool-execute-before, decision-pinning]
created: 2026-12-15
last_updated: 2026-12-15
---

## Summary

Two independent defects, found 2026-12-15 while diagnosing `.opencode#2832`
pass-4 (S-8 fail #4; S-9 fail via a mechanical run death).

**Defect 1 (measured, certain):** the harness seeds the test model with
`"models": { "<model>": {} }` — no `limit` — so opencode's believed context
window sits ABOVE the window the server actually allocates. Auto-compaction
therefore never fires, and the run dies at the real ceiling instead of
compacting. Root cause chain, every step measured:

1. Seeded config (`.opencode/tests-v2/with-test-home` `seed_model_config()` and
   the §14 classifier-home seeder in `behaviors/helpers.sh`) declares the model
   with an empty entry. The comment there dates the models.dev catalog-drift
   fix to 2026-12-02; the limits were never added.
2. The harness uses the **openai-compatible** provider path
   (`npm: @ai-sdk/openai-compatible`, `baseURL: http://localhost:11434/v1`),
   which bypasses opencode's native ollama provider entirely — so no
   discovery runs and the model carries NO limit. (opencode's native ollama
   provider derives `context` from `model_info["*.context_length"]` —
   `packages/core/src/plugin/provider/ollama.ts` L86-87 — which for this GGUF
   is **262144**, the TRAINED length, while the custom Modelfile caps the
   SERVED allocation at **131072** (`num_ctx`); the native path is therefore
   also wrong, in the same direction.)
3. opencode's auto-compaction trigger is
   `context − max(RESERVE_SHARE=0.15 × context, 16k)`
   (`packages/core/src/session/compaction.ts` L59-60, L162). With a believed
   context of 262144 the trigger sits at **222822 tokens**; with no limit it
   never fires. The real window is **131072**.
4. ollama does not reject an over-long prompt — it truncates the generation
   at the window boundary. So opencode's `reason: "overflow"` compaction
   trigger never fires either, and the run is not rescued.
5. The harness's per-response cap `OPENCODE_EXPERIMENTAL_OUTPUT_TOKEN_MAX`
   (default 4000, set at every env surface) never binds: the context-bound
   truncation leaves only a few hundred tokens of room.
6. opencode's continuation nudge ("Your last response hit the output token
   limit (stop reason: length). … Break the remaining work into smaller
   pieces.") then retries with the same ~130.8k prompt → three consecutive
   `finish: length` messages → the OutputLimit handler's two-continuation
   ceiling → `{type: "output-limit"}` → session idle `failed`.

**Measurement (sc2 pass-4, run session `ses_d89aa6b4dfferv5p3uBw5OW6D7`):**
every `finish: length` message's output tokens equal `131072 − input`
EXACTLY — 129505+1567, 130670+402, 130716+356, 130762+310 — proving the cut
was the context window, not an output cap. `session_v2.time_compacting` is
null: compaction never ran. The prompt crossed 90% of the window (118k) at
run seq 838 and stayed above it for ~15 turns.

**Fleet measurement (all six surviving test homes):** peak prompt per run —
pass-1 sc1 24894 (19%), pass-1 sc2 102637 (78%), pass-2 sc1 45437 (35%),
pass-2 sc2 59239 (45%), pass-3 sc1 56015 (43%), pass-3 sc2 59239 (45%),
pass-4 sc1 56015 (43%), **pass-4 sc2 130762 (99.8%) — failed**. So the
misconfiguration was invisible until pass-4 sc2's arc grew past 118k, and it
does NOT explain the S-8 failures (pass-4 sc1 peaked at 43% of the window —
no context pressure on the behavioral failure).

**Fix (deck content, two seeders):** declare the SERVED limits in the seeded
model entry, probed live so they cannot drift:
`POST /api/show` → `parameters.num_ctx` (131072) and `parameters.num_predict`
(65536). opencode's schema (v2.4.4, `https://opencode.ai/config.json`)
accepts `limit: {context, output}` (both required) per model entry. Effect:
compaction trigger moves to `131072 − max(19660, 16000) = 111412` — below the
observed first `length` finish (129505) — so the run compacts instead of
dying. Fallback to declared constants when the probe fails.

**Defect 2 (behavioral, needs a developer decision):** S-8's four-strike
pattern (the governing rule mounted, read, and still not self-applied) is
NOT explained by defect 1. Research (below) finds the four-wording-attempt
class is the documented dead end, and the supported levers are framework-
enforced, not prose.

## Findings — the S-8 lever (external, live-verified 2026-12-15)

**Why wording failed, evidenced:**
- Instruction hierarchy is not reliable by default: system prompts often
  treated as equal priority to untrusted text (Wallace et al.,
  https://arxiv.org/abs/2404.13208); IHEval — 48% conflict resolution for
  the best open model (https://arxiv.org/abs/2502.08745); ManyIH-Bench — ~40%
  frontier accuracy across 12 privilege levels
  (https://arxiv.org/abs/2604.09443); models split into hierarchy-respecting
  / anti-hierarchy / no-effect regimes, Llama-3.1-8B following the system
  channel in 0.10 of conflict trials
  (https://arxiv.org/abs/2608.28648).
- Policy-as-context is the benchmark form: tau-bench agents given domain
  policy in context succeed on <50% of tasks, pass^8 <25%
  (https://arxiv.org/abs/2406.12045).
- Specification gaming: test-time mitigations "reduce but do not eliminate"
  the rate (https://arxiv.org/abs/2605.02269); goal misgeneralization —
  correct specification, undesired conduct (https://arxiv.org/abs/2210.01790).
- Vendor statement that prose does not bind: "Permission rules are enforced
  by Claude Code, not by the model" (https://code.claude.com/docs/en/permissions).
- Long-context decay: primacy/recency degradation
  (https://arxiv.org/abs/2307.03172) and context rot as "a performance
  gradient rather than a hard cliff"
  (https://www.anthropic.com/engineering/effective-context-engineering-for-ai-agents).

**Mechanisms that do bind (framework-enforced):**
- OpenCode plugin `tool.execute.before` — "Only execute.before may fail: a
  Tool.Error rejects the call before it runs"
  (https://github.com/anomalyco/opencode/blob/dev/packages/plugin/src/effect/tool.ts).
- OpenCode `ctx.session.hook('context')` — delete the governed tool from
  `event.tools` so the action is unrepresentable; push `event.system` text
  (re-state the rule adjacent to the decision); set `event.options.maxTokens`
  (https://opencode.ai/docs/build/plugins/server).
- OpenCode `ctx.permission.hook('evaluate')` — flip effect allow/ask/deny
  with a message the model sees; a pre-configured deny is final and skips
  the hook (https://github.com/anomalyco/opencode/blob/dev/packages/plugin/src/effect/permission.ts).
- OpenCode declarative permissions + policies (hard-deny, outrank project
  config) + session-scoped runtime replacement via `ctx.session.update`
  (https://opencode.ai/docs/permissions/).
- Claude Code PreToolUse hooks + permission rules; a bare tool name removes
  the tool from the model's context entirely
  (https://code.claude.com/docs/en/hooks, https://code.claude.com/docs/en/permissions).
- OpenAI Agents SDK: input/output/tool guardrails with tripwires, blocking
  execution mode, conditional tool enabling (`is_enabled`), approval gates
  (https://openai.github.io/openai-agents-python/guardrails/, https://openai.github.io/openai-agents-python/tools/).
- Rule-as-interface / poka-yoke: Anthropic spent more time on tools than
  prompts for SWE-bench; requiring absolute filepaths eliminated a class of
  model errors (https://www.anthropic.com/research/building-effective-agents).
- Bulk artifacts: generate by executed code or chunked appends, never emit
  the whole artifact in one response; "no formatting overhead such as
  keeping an accurate count of thousands of lines" (same source); ollama
  `format` JSON-Schema constrained decoding
  (https://github.com/ollama/ollama/blob/main/docs/api.md).

**Opencode's own continuation mechanics (for the record):** the nudge text
and the two-continuation ceiling live in
`packages/core/src/session/runner/llm.ts` (feature commit a3f7f42a,
2026-10-13); the ceiling's test is
`packages/core/test/session-runner.test.ts` ("caps output token limit
continuations and resets for new input"); a truncated tool call is never
executed and surfaces as `tool.input-incomplete` ("Break large payloads into
smaller tool calls…") from `packages/ai/src/loop.ts`.

## Gaps

- No primary source measures a governing rule's binding force as a function
  of WHERE it sits (system prompt vs tool description vs retrieved context).
  The "place the rule next to the decision" claim is analogy-backed, not
  evidenced.
- No published behavioral test for the exact failure mode (agent catalogues
  the governing rule inside its deliverable instead of obeying it).
- opencode's fallback context limit for a model entry WITHOUT `limit` was not
  pinned from source (the trigger arithmetic above is exact for the native
  ollama path's 262144; the openai-compatible path's fallback is unset or
  larger — the measured no-compaction outcome is the observation of record).
- Whether a plugin is acceptable deck content under the deck's governance
  boundary is a governance question, not a research finding.

## In-repo precedent (catalogue)

- `sc-subject-matter-byte-exact-performativity.md` — same failure genus on
  the spec-authoring side; names the "mimicry template" (the agent copies
  prior artifacts instead of applying a rule).
- `cross-reference-lobotomization.md` — "See X" treated as a decorative
  citation; its proposed replacement is still a wording change.
- `thinking-block-verification-checkpoint.md` — the only text-only mechanism
  found to work is a numbered pre-response procedure with binary checks and a
  HALT condition, and only in the always-loaded system prompt; it discarded
  plugin/enforcement surfaces as "out of scope" — that constraint is now
  re-admitted by this work.
- `pre-response-gate-skill-description-design.md` — the three-layer control
  taxonomy (tool description → system-prompt gate → forbidden
  rationalizations), dated 2026-07-12; its API specifics are stale.

## Sources

All external sources verified live 2026-12-15; the opencode source paths
were fetched from `https://raw.githubusercontent.com/anomalyco/opencode/dev/`
and the config schema from `https://opencode.ai/config.json`. The full
source list with per-claim attribution lives in the dispatch transcript for
this card (research dispatch `ses_d85d5f924ffec4OcLPlOWVreoQ`).

🤖 OpenCode (MiniMax-M3.1-Flash) for Michael Conrad
