# Plan — tests-v2 harness: configurable provider request timeout + classifier-dispatch retry (`.opencode#2871`)

## 1. Goal

Implements the validated spec at `.issues/2871/spec.md` (deck repository `michael-conrad/.opencode`): the `tests-v2` harness's seeded model config gains a configurable provider request/response timeout — seeded from a documented environment default adequate for 50k+ token prompt processing on slow-queue boxes — applied at both seed sites (`tests-v2/with-test-home` `seed_model_config`, and the §14 classifier dispatch home in `tests-v2/behaviors/helpers.sh`), with the knob registered in the Docker-tier env allowlist, and the §14 classifier dispatch gains bounded retry-with-honest-failure semantics before a dispatch failure is recorded. Verified by one behavioral harness run carrying both SCs, plus the standing structural instruments. One branch, one PR closing `.opencode#2871`.

## 2. Execution surface

Working repository: the `.opencode` checkout (upstream `git@github.com:michael-conrad/.opencode.git`; writable per the parent AGENTS.md's remote condition — verified this session). Branch: `feature/2871-timeout-knob`, created off the synced trunk `main`. Files touched: `tests-v2/with-test-home`, `tests-v2/behaviors/helpers.sh`, `tests-v2/docker/docker-harness.sh`, one new scenario script under `tests-v2/behaviors/` plus its fixture. Test host: this box's local ollama (`qwen4.0:35b-384k-gguf4` class, partial CPU offload) — the run is tier-3 (host), no GitBucket container needed (`BEHAVIOR_NEEDS_REMOTE` unset). Standing structural instruments: `bash -n` on every touched shell file, `tests-v2/test-enforcement.sh`, and the deck unit suite per the parent AGENTS.md canonical commands. Behavioral runs route through the tests-v2 harness under the behavioral-testing card (loaded); each run's deliverable lives in the deck repo, so the harness scope applies.

Boundary exclusions, each with a ground:

- No change to the scenario fixture semantics of existing scenarios — the spec's out-of-scope list; the new scenario is additive only.
- No change to the isolation contract (`env -i` allowlist shape, test-home isolation) — spec scope sentence; the knob rides the existing allowlist pattern, never credentials.
- No change to model selection or `default-model.sh` — model substitution is out of scope (spec §Out of scope, R-20 posture).
- No change to the compaction settings, permission block, or the models.dev route comment in the seeded configs — no requirement reaches them; only the two timeout settings' values and their sourcing change.
- No removal of the existing 3-consecutive-failure ceiling itself — the spec's SC-2 wording targets honest failure records and retries within the dispatch surface; the ceiling policy on un-recovered consecutive failures remains the existing R-13 behavior.

## 3. Items — one item per success criterion

The two spec SCs share one behavioral run window (both instruments observe the same run: SC-1 the run's session record, SC-2 the monitor.log + classifier-session exports of that run), so the implementation items are 1–3 and the verification items 4–6; item 4's run is the joint instrument producer. Items 1–3 edit tracked deck text; items 4–6 execute runs and dispatches and produce no authored evaluation code. RED/GREEN is stated per item; item N's commit is item N+1's RED precondition.

### Item 1 — The timeout knob at both seed sites (S-1 first half)

- **Deliverable:** (a) `tests-v2/with-test-home` `seed_model_config`: the provider `settings` block's two hardcoded `"headerTimeout": false` / `"timeout": false` values become a single sourced value `"timeout": ${BEHAVIOR_OPENCODE_TIMEOUT_SECS}` and `"headerTimeout": ${BEHAVIOR_OPENCODE_TIMEOUT_SECS}`, read as `BEHAVIOR_OPENCODE_TIMEOUT_SECS="${BEHAVIOR_OPENCODE_TIMEOUT_SECS:-3600}"` (documented default 3600 s — adequate for a 50k+ token cold prefill at the observed 50–70 t/s slow-queue rate plus generation headroom; the pre-existing unbounded `false` is replaced by the bounded default, and an operator sets the env to override, including `false`). The comment block is rewritten to cite this change (`.opencode#2871`), replacing the hardcoded-`false` rationale. (b) `tests-v2/behaviors/helpers.sh` §14 classifier home config: the identical settings block receives the identical sourcing — the classifier's own dispatches run against the same knob, same default.
- **RED:** Grep at the current tip: `"timeout": false` and `"headerTimeout": false` are hardcoded in both files and the anchor `BEHAVIOR_OPENCODE_TIMEOUT_SECS` appears nowhere in `tests-v2/` — RED fails at the un-amended tip.
- **GREEN:** Make (a) and (b). No other section of either file moves.
- **Tier marks:** No authored tests; instrument class — fact checks (grep + full-text read of the two blocks).
- **Instrument:** S-1's structural instrument: grep both files for the knob at exactly the two seed sites, `bash -n` both files, and read of the seeded JSONC confirming a valid numeric (or `false`) value substitution in both heredocs.
- **Guard:** The two files' non-settings regions keep pre-change content — guarded by the confined-hunk diff review at commit time.

### Item 2 — Docker-tier env registration for the knob (S-1 scope sentence: "docker-harness env")

- **Deliverable:** `tests-v2/docker/docker-harness.sh`: alongside the existing `[ -n "${BEHAVIOR_...:-}" ] && docker_env+=(-e ...)` registrations, the knob registers conditionally when set, so a Docker-tier run honors the operator's override; the Docker-tier default path (env unset inside the launcher) falls back to the seed sites' own 3600 default — no value is baked into the Docker launcher.
- **RED:** Grep at the current tip: `BEHAVIOR_OPENCODE_TIMEOUT_SECS` is absent from `docker-harness.sh` — RED fails at the un-amended tip (and presupposes item 1's GREEN for the anchor to exist at the seed sites).
- **GREEN:** Add the one conditional registration line in the existing registration region.
- **Tier marks:** No authored tests; fact checks.
- **Instrument:** Item 1's grep + `bash -n` on `docker-harness.sh`; read confirming the registration follows the surrounding `BEHAVIOR_` pattern exactly.
- **Guard:** No other `docker_env` registration line is reordered or edited — confined-hunk diff at commit.

### Item 3 — Classifier dispatch retry-with-honest-failure (S-2)

- **Deliverable:** `tests-v2/behaviors/helpers.sh` §14 dispatch function: a single dispatched classification attempt gains a bounded retry — `BEHAVIOR_MONITOR_CLASSIFY_RETRIES` (default 2: one dispatch + up to 2 retries) attempts are made for the same poll before the poll's classification attempt is declared a DISPATCH FAILURE. Each attempt keeps its own honest artifacts (existing per-attempt/per-poll export paths gain a retry index so later attempts never overwrite earlier ones), each starved/killed-out attempt is exported and its fail-mode recorded as before, and the attempt sequence is retried only for the dispatch-failure modes (`starved-timeout-kill`, transport-failure modes) — a parseable classification ends the sequence immediately. The call site's aggregate behavior is unchanged: an attempt sequence that exhausts its retries records one DISPATCH FAILURE event (mode = last failure mode, retries counted in the record), still resetting on a parsed classification and still counting toward the existing consecutive-failure ceiling (the ceiling now counts recoverable-within-attempt failures only — a slow queue that a retry completes is a classification, not a failure). Env documentation line updated beside `BEHAVIOR_MONITOR_CLASSIFY_TIMEOUT`.
- **RED:** Full-text read at the current tip: the dispatch function dispatches exactly once per invocation and returns on the first failure; no retry anchor exists. Grep: `BEHAVIOR_MONITOR_CLASSIFY_RETRIES` absent from `tests-v2/` — RED fails at the un-amended tip.
- **GREEN:** Implement the bounded retry loop around the existing single-dispatch body, preserving every existing artifact path and fail-mode record with the retry index added; update the env documentation comment.
- **Tier marks:** No authored tests; instrument class — the SC-2 behavioral instrument (item 4's run) plus fact checks (grep + read).
- **Instrument:** S-2's instrument as written in the spec: `monitor.log` + `classifier-session*.yaml` of item 4's run in the same window — showing the §14 classifier dispatch completing (or retrying with honest failure records) with no 3-failure halt; structural: `bash -n` helpers.sh, grep for the retry anchor and the env default.
- **Guard:** The existing fail-mode taxonomy, export paths, and the §14 halt text keep their semantics — the retry indexes paths, it never replaces the record forms (confined-hunk diff + read at commit).

### Item 4 — Behavioral instrument producer: the SC-1/SC-2 run (joint instrument for S-1 and S-2)

- **Deliverable:** (a) New scenario script `tests-v2/behaviors/2871-sc1-large-prompt-timeout.sh` (cross-reference header, artifact-only generator, `exit 0`) with fixture under `tests-v2/behaviors/fixtures/` (or inline fixture data): a real-domain task whose prompt carries ≥45k tokens of substantive document context (a long technical document the run agent must transform — e.g., produce a structured analysis/manifest file into the project dir). Scenario declares a verifiable `goal_condition` (the produced artifact's existence + required content pattern) so §14 semantic monitoring exercises the classifier (the run launches with `BEHAVIOR_SEMANTIC_MONITOR=1`). (b) One executed run: commit → push → fetch/verify precondition cycle, then the harness run from the project root under the behavioral-testing card's supervision mandate (60-second poll cycle, standalone per-poll updates, verdict-confirmed conclusion). Artifacts preserved under `{project_root}/tmp/issue-2871/artifacts/`.
- **RED (instrument-validity, not code):** The run is the instrument; its RED is the pre-fix reproduction already evidenced in the spec (live instance, db-verified 2026-12-19/20: attempt-7 run died on the header-timeout error mid-loop, plus 3 consecutive §14 classifier-dispatch failures) — no new RED run is executed pre-fix; the spec's dated evidence stands as the failing-state record.
- **GREEN:** The run completes without the `Error: Timed out waiting for response headers` error in its session record (S-1), and the monitor's classifier dispatch evidence shows completion-or-honest-retry (S-2).
- **Tier marks:** Behavioral tier-3 scenario — generated and evaluated per the harness paradigm; the scenario script is an instrument, marked by its own header; no evaluation logic is authored in the script.
- **Instrument:** The run's artifacts: `session.yaml` (S-1's instrument per the spec), `monitor.log`/poll-log + `classifier-session*.yaml` (S-2's instrument per the spec). Evaluation is item 5's clean-room dispatch, never the script.
- **Guard:** The scenario prompt's task is a real-domain task (§11 mandate) — no interview/prose-recall form; the fixture injects document content only, never config entries or credentials (isolation inviolable).

### Item 5 — Clean-room evaluation dispatch (joint SC verdict producer)

- **Deliverable:** One fresh-context evaluator sub-agent dispatch (after the run ends) receiving ONLY the preserved artifact directory and the two SC criteria from the spec; it reads `session.yaml` as PRIMARY (plus monitor/poll evidence and classifier exports for S-2), writes `evaluation-<timestamp>.yaml` into the artifact directory, and returns the YAML verdict record for both SCs separately.
- **RED/GREEN:** Not code — the dispatch is the evaluation instrument; its verdict record is the deliverable. A "PASS" from the dispatch's returned record, with the recorded grounds, is the only accepted SC verdict; any FAIL names the defect and re-routes to remediation per the plan loop.
- **Tier marks:** Recorded dispatch evidence; persisted per the behavioral-testing tier-1 recording rule (into this issue's artifact area).
- **Instrument:** The evaluator's returned YAML verdict record + the `evaluation-<timestamp>.yaml` file's presence in the artifact directory.
- **Guard:** The dispatch prompt carries no orchestrator context, no expected outcomes — clean-room mandate.

### Item 6 — Structural gates and suite green (PR-readiness instruments; no SC of its own — closes the plan's verification contract)

- **Deliverable:** Executed evidence: `bash -n` clean on all three touched files; `tests-v2/test-enforcement.sh` green at the changed tip; the deck unit suite green (`cd .opencode && uv sync && uv run pytest` per the parent AGENTS.md canonical commands, captured output); the per-item commits form the branch's history.
- **RED:** At the un-amended tip: `test-enforcement.sh` runs against pre-change harness content; the suite green at the tip is the baseline — recorded as item 1's RED precondition.
- **GREEN:** All gates green at the changed tip with the changed files in the run surface.
- **Tier marks:** Structural/regression — standing instruments; no authored tests.
- **Instrument:** Captured outputs of each gate, cited per run.
- **Guard:** Full-suite runs stay out of default cycles (smoke+regression discipline); the standing instruments named here are the PR-readiness surface.

## 4. Dependency order

Item 1 → item 2 → item 3 → item 4 → item 5 → item 6 (item 2 presupposes item 1's anchor; item 3's instrument rides item 4's run, which requires items 1–3's GREEN; item 6's tip gates all three code changes). The run (item 4) is the joint S-1/S-2 instrument; item 5 consumes its artifacts; item 6 closes the gates for the PR.

## 5. Traceability

S-1 ← items 1, 2, 4 (both seed sites + docker env = spec's scope enumeration; the run = the spec's SC-1 instrument). S-2 ← items 3, 4, 5 (retry semantics; instrument = spec's named surfaces). No item exists without an SC: items 1–3, 4, 5 trace to S-1/S-2 as above; item 6 is the PR-completion-invariant instrument set (structural checks + suite green are rule-2 checklist evidence, not added criteria).

## 6. Verification summary

- S-1: behavioral — the run's `session.yaml` shows the 45k+ prompt request completing without the header-timeout error (evaluator-verified, item 5); structural — knob anchors at both seed sites + docker registration, `bash -n` (item 6).
- S-2: behavioral — `monitor.log` + `classifier-session*.yaml` in the same window showing completion-or-honest-retry, no silent 3-failure halt (evaluator-verified, item 5); structural — retry anchors + grep (item 6).
- Standing gates: `test-enforcement.sh`, unit suite, `bash -n` (item 6).

## 7. Deferrals

None — every spec SC is covered by an item; no criterion is deferred to a follow-up spec.
