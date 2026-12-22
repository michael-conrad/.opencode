## Problem

Behavioral runs that orchestrate long sessions over large prompts die with `Error: Timed out waiting for response headers` (opencode's client response-header timeout) while the ollama server is still processing a ~50k-token prompt. On this class of box the 35B test model runs partially CPU-offloaded (23.1/24.5 GB VRAM), so prompt processing is 50–70 t/s and a single big request exceeds the client's header-wait window. Live instance, db-verified 2026-12-19/20: `tests-v2` run for the #2848 S-7 scenario (attempt 7) died on exactly that error mid-loop, after the run agent had counted a real 4-cycle validation record, crossed the count trigger, and ordered the structural re-evaluation — the loop's outcome entry never got written.

Same window: 3 consecutive §14 classifier-dispatch failures (the monitor's own model dispatches fail against the same slow queue), producing the recurring `monitoring halted after 3 consecutive classification-dispatch failures` harness halts seen in several #2848 runs.

## Scope

`tests-v2/` harness + the seeded model config (`with-test-home seed_model_config`, docker-harness env): make the provider request/response timeout configurable and seed a value adequate for 50k+ token prompt processing on slow-queue boxes; remediate the classifier-dispatch path against the same timeout surface (retry-with-honest-failure semantics or a longer bound, per the deck's bounded-retry class). No change to the isolation contract; no change to scenario fixture semantics.

## Impact

Long orchestration behavioral runs (validation loops, multi-dispatch sessions) cannot complete on the default box; the harness's own monitoring also fails its classifier dispatches in the same window. Remediation would unblock the #2848 S-7/S-14 recording observables (currently recorded blocked on this instrument in .issues/2848/audit/validation.yaml).

## Approach

Add a timeout knob to the seeded config (opencode.jsonc provider settings as the schema supports), with the harness seeding it from a documented env default; retry semantics for the classifier path. Verified by a behavioral run passing post-fix; the pre-fix failure state is established by the dated live-instance record above (db-verified 2026-12-19/20), not by a newly executed reproduction run.

> Full record: .opencode/{N}/ on the `issues-data` branch once filed.

## Out of scope

Session-context compaction behavior; model substitution (R-20); scenario prompt changes.

## Success criteria

- SC-1 (behavioral): a run whose session issues a 45k+ token prompt processing request completes without the client header-timeout error; instrument: harness run session record.
- SC-2 (behavioral): the §14 classifier dispatch under the same slow queue either completes or retries with an honest failure record (no 3-failure silent halt); instrument: monitor.log + classifier-session.yaml of a run in the same window.

🤖 Co-authored with AI: OpenCode (huggingface/zai-org/GLM-5.3-Flash)
