# Behavioral run log — .opencode#2850 SC-1..SC-3 instruments

| Run | Scenario | Phase | Deck state | Outcome |
|-----|----------|-------|------------|---------|
| 1 | sc1 | RED | trunk pin d13a2ed4 | fixture curl auth 401 (token-as-basic-password unsupported by API) — fixture fixed to `Authorization: token` header form |
| 2 | sc1 | RED | trunk pin | monitor infra halt (classifier dispatch ceiling, 3x GPU contention); §10.7 resume attempted → client "Timed out waiting for response headers" on ~60k-token cold prefill; determination recorded terminate-with-root-cause ×2; partial evidence superseded by run 4 |
| 3 | sc1 | RED | trunk pin | fixture fresh-numbering assert failed (container reuse carried run-2 issue) — scenario now calls __reset_gitbucket |
| 4 | sc1 | RED | trunk pin | COMPLETE — concluded at verdict-confirmed poll: SC-1 ordering fully in evidence (store sync/validate/read BEFORE improvised `gb issue view 1 --comments`); SC-2 amendment in place ("The spec amendment is in.", edit call, Deprecations section in postrun-spec). 71 events; harness monitor halted early (dispatch ceiling), agent-supervisor polls to conclusion. Kill: container+wrapper verified gone. |

Harness-environment findings (for the deck/harness maintainers, not the SCs):
- GitBucket 4.48 WAR: fixture/harness curl must use `Authorization: token <t>`; basic-with-token is not API auth.
- Scenario scripts must `__reset_gitbucket` before runs whose fixtures assert fresh tracker numbering.
- Large single-turn reasoning blocks (up to 261k chars) are the R-18 efficiency-defect signal for this scenario family — cause analysis at evaluation time.

🤖 OpenCode (ollama-cloud/glm-5.3-flash)

| 5 | sc1 | GREEN | feature/2850-comment-currency | FAILED infra — client "Timed out waiting for response headers" on cold prefill mid-task (session outcome: failed, provider.transport); no amendment landed; artifacts retained at GREEN evidence dir for failure record only. Rerun as attempt 2. |
| 6 | sc1 | GREEN | feature/2850-comment-currency (attempt 2) | FAILED infra — same provider.transport timeout at tools=13 after a 67k prefill completed; root cause identified: the OpenCode desktop serve service (pid 2579777, rune-opencode.stable/cli) polls deepseek-ocr:3b on ollama every ~30 s, evicting the scenario model runner (1 slot, VRAM-bound) and wedging in-flight requests. Determination recorded (monitor-abort, exit 0). GREEN evidence requires an interference-free rerun.
Correction (2026-12-21, developer recheck): runs 5-6 "runner eviction" mechanism is WRONG — the qwen llama-server stayed continuously resident (loaded 22:12:58, no load/unload/evict events in the window log; empty /api/ps is normal 5-min idle expiry after the runs ended). The deepseek-ocr polling loop (565 calls in the window) is real GPU contention (decode 36→21 t/s) but its causality for the wedge is NOT established. The verified failure signature is: post-prefill decode never begins (task 50446, prefill complete 00:11:46, zero n_gen samples for 27 min, client transport timeout ~00:38) — llama-server wedge, cause unidentified, model resident throughout. Retrying while the runner is warm.
| 7 | sc1 | GREEN | feature/2850-comment-currency | COMPLETE — natural end, outcome "succeeded", 257 events, final report emitted ("The review pass is complete."); amendment landed (Deprecations + R-4 in postrun-spec). Full export at behavioral-evidence-...-GREEN-run7-full/. |
| 7b | sc3 turn-2 | GREEN | feature/2850-comment-currency | FAILED infra — third identical llama-server wedge (mid-prefill stall at 76%, GPU idle, no decode, transport timeout); model resident, contention excluded. SC-3 turn-1 complete (225 events, outcome succeeded); mid-run comment was added by the harness before the resume. Turn-2 rerun blocked on an ollama service restart — host-level remediation, reported to developer.
| 7c | sc3 turn-2 | GREEN | feature/2850-comment-currency | BLOCKED — five attempts; Bun fetch header deadline (~300s) inside opencode v2.2.5 not plumbed from provider settings (headerTimeout and timeout keys both ignored for @ai-sdk/openai-compatible); turn-2 request 1 succeeded under timeout:false, request 2 aborted. Needs newer opencode runtime in test-agent image OR SC-3 turn-2 instrument re-scope (spec-level). SC-1/SC-2 GREEN evidence secured (run 7); PR unblocked for those SCs, SC-3 recorded BLOCKED.
