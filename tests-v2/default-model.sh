# Default model for ALL opencode test runs. NO MODEL CHANGES — NO EXCEPTIONS.
# Failures are remediated through the R-18 defect classes or re-scoped at the
# spec — never by substituting a model (tests-v2/AGENTS.md §9, R-20).
# Single source of truth — do not embed model strings elsewhere.
DEFAULT_TEST_MODEL="${DEFAULT_TEST_MODEL:-ollama/qwen4.0:35b-384k-gguf4}"

# ── Served-window declaration (.opencode#2832 follow-up, 2026-12-15) ────────
# The seeded model entry MUST carry the SERVED context/output limits.
# Why: opencode computes its auto-compaction trigger from the limit the
# client knows — context − max(15% of context, 16k free)
# (packages/core/src/session/compaction.ts, RESERVE_SHARE=0.15) — and the
# harness's openai-compatible provider path discovers no limits of its own
# (the native ollama provider would read the GGUF's TRAINED length, 262144,
# not the Modelfile's served num_ctx, 131072). With no limit declared the
# trigger sits ABOVE the served window, compaction never fires, and a long
# run dies at the ceiling with finish=length instead of compacting
# (observed: sc2 pass-4 — three consecutive length finishes whose output
# tokens equal 131072 − input exactly; session_v2.time_compacting null).
# The seeded limits are PROBED from the served model (POST /api/show →
# parameters.num_ctx / num_predict) through __model_limits() below, so they
# cannot drift from the Modelfile; the constants that follow are the
# fallback, mirroring the Modelfile's PARAMETER values.
__DEFAULT_TEST_MODEL_CONTEXT_FALLBACK=393216
__DEFAULT_TEST_MODEL_OUTPUT_FALLBACK=393216

# __model_limits — echoes "<context> <output>" for the served default model.
# Probe: POST http://localhost:11434/api/show → "parameters" string.
__model_limits() {
    local bare="${DEFAULT_TEST_MODEL#ollama/}" ctx="" out="" probe="" params=""
    if command -v curl >/dev/null 2>&1; then
        probe=$(curl -s --max-time 5 -X POST http://localhost:11434/api/show \
            -d "{\"model\":\"$bare\"}" 2>/dev/null || true)
        # The body is a single-line JSON document whose "parameters" value
        # carries the Modelfile flags with ESCAPED newlines
        # ("num_ctx 131072\nnum_predict 65536\n") — a line-anchored read over
        # the whole body can never match it, and the response emitted no
        # line breaks at all (probe finding, .opencode#2832, 2026-12-16).
        # Read the parameters string out of the body first, unescape it, and
        # only then run the line-anchored reads — so the probe actually
        # operates and the seeded limits track the served model.
        # The read is escape-aware (.opencode#2861): JSON escape pairs are
        # protected with sentinel characters before the `[^"]*` capture, so
        # the capture terminates at the next UNESCAPED quote — the parameters
        # value's real terminator. Escaped embedded quotes in served
        # parameters (`stop \"<|im_start|>\"`, the qwen4 default's shape) no
        # longer truncate the capture; sentinels are restored after it.
        params=$(printf '%s' "$probe" | sed -n 's/\\\\/\x01/g; s/\\"/\x02/g; s/.*"parameters": *"\([^"]*\)".*/\1/p' | sed 's/\x01/\\\\/g; s/\x02/\\"/g' | head -1)
        params=$(printf '%s\n' "$params" | sed 's/\\n/\n/g')
        ctx=$(printf '%s\n' "$params" | sed -n 's/^num_ctx[[:space:]]\{1,\}\([0-9]\{1,\}\).*/\1/p' | head -1)
        out=$(printf '%s\n' "$params" | sed -n 's/^num_predict[[:space:]]\{1,\}\([0-9]\{1,\}\).*/\1/p' | head -1)
        if [ -n "$probe" ] && [ -z "$ctx$out" ]; then
            printf '__model_limits: probe returned a body but no parameters were extractable - using the Modelfile-mirror fallback\n' >&2
        fi
    fi
    [ -n "$ctx" ] || ctx="$__DEFAULT_TEST_MODEL_CONTEXT_FALLBACK"
    [ -n "$out" ] || out="$__DEFAULT_TEST_MODEL_OUTPUT_FALLBACK"
    printf '%s %s\n' "$ctx" "$out"
}
