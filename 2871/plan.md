# Plan — tests-v2 harness: configurable provider request timeout + classifier-dispatch retry (`.opencode#2871`)

## 1. Goal

Implements the validated spec at `.issues/2871/spec.md` (deck repository `michael-conrad/.opencode`): the `tests-v2` harness's seeded model config gains a configurable provider request/response timeout — seeded from a documented environment default adequate for 50k+ token prompt processing on slow-queue boxes — applied at both seed sites (`tests-v2/with-test-home` `seed_model_config`, and the §14 classifier dispatch home in `tests-v2/behaviors/helpers.sh`), with the knob registered in the Docker-tier env allowlist, and the §14 classifier dispatch gains bounded retry-with-honest-failure semantics before a dispatch failure is recorded. Verified by one behavioral harness run carrying both SCs, plus the standing structural instruments. One branch, one PR closing `.opencode#2871`.

## 2. Execution surface

Working repository: the `.opencode` checkout (upstream `git@github.com:michael-conrad/.opencode.git`; writable per the parent AGENTS.md's remote condition — verified this session). Branch: `feature/2871-timeout-knob`, created off the verified trunk tip `08c5ba6437` (submodule at-tip live-verified this session). Files touched: `tests-v2/with-test-home`, `tests-v2/behaviors/helpers.sh`, `tests-v2/docker/docker-harness.sh`, one new scenario script under `tests-v2/behaviors/` plus its fixture files. Test host: this box's local ollama (`qwen4.0:35b-384k-gguf4` class, partial CPU offload) — the run is tier-3 (host), no GitBucket container needed (`BEHAVIOR_NEEDS_REMOTE` unset). Standing structural instruments: `bash -n` on every touched shell file and `tests-v2/test-enforcement.sh` at the changed tip, plus the deck unit suite per the parent AGENTS.md canonical commands — these run as the PR-readiness gates in the close-out note (below), not as a plan item. Behavioral runs route through the tests-v2 harness under the behavioral-testing card (loaded); each run's deliverable lives in the deck repo, so the harness scope applies.

Close-out note: after the last item, the pipeline's own PR-boundary step applies (no plan item — the `git-workflow-pr` card and checklist govern it): the branch squashes to one commit closing `.opencode#2871` (no other issue stacks this authorization scope), the checklist runs — completion-gate audit, same-scope PR enumeration (`gh pr list` against `michael-conrad/.opencode`), remote-trunk re-verification, and the structural gates named above with captured outputs — and the PR body cites the recorded provevidence chain (trunk tip, branch, issue). Merge is a human gate.

Boundary exclusions, each with a ground:

- No change to the scenario fixture semantics of existing scenarios — the spec's out-of-scope list; the new scenario is additive only.
- No change to the isolation contract (`env -i` allowlist shape, test-home isolation) — spec scope sentence; the knob rides the existing allowlist pattern, never credentials.
- No change to model selection or `default-model.sh` — model substitution is out of scope (R-20 posture).
- No change to the compaction settings, permission block, or the models.dev route comment in the seeded configs — no requirement reaches them; only the two timeout settings' values and their sourcing change.
- No removal of the existing 3-consecutive-failure ceiling — the spec's SC-2 wording targets honest failure records and retries within the dispatch surface; the ceiling's policy on failures not recovered within an attempt is the existing R-13 behavior, unchanged.

## 3. Items — one item per success criterion

Items 1–3 edit tracked deck text; items 4–5 execute the run and the evaluation dispatch and produce no authored evaluation code — their tier marks state the instrument class (harness-run artifacts, recorded dispatch evidence). RED/GREEN is stated per item; item N's commit is item N+1's RED precondition.

### Item 1 — The timeout knob at both seed sites (S-1 first half)

- **Deliverable:** (a) `tests-v2/with-test-home` `seed_model_config`: the provider `settings` block's two hardcoded `"headerTimeout": false` / `"timeout": false` values become a single sourced value read as `BEHAVIOR_OPENCODE_TIMEOUT_SECS="${BEHAVIOR_OPENCODE_TIMEOUT_SECS:-3600}"` and emitted as `"timeout": ${val}` / `"headerTimeout": ${val}` in milliseconds (mid-cycle amendment, docs-currentness pass — the live opencode.ai/docs/providers fetched 2026-12-22 confirms `settings.headerTimeout` / `settings.timeout` take milliseconds or `false` [documented default 3600 s, adequate for a 50k+ token cold prefill at the observed 50-70 t/s slow-queue rate plus generation headroom], so the sourcing reads `BEHAVIOR_OPENCODE_TIMEOUT_SECS="${BEHAVIOR_OPENCODE_TIMEOUT_SECS:-3600}"` in seconds and multiplies ×1000 at emission — `3600000` for the default; the pre-existing unbounded `false` becomes the bounded default, and the operator's literal `false` passes through as `false`). The comment block is rewritten to cite this change (`.opencode#2871`), replacing the hardcoded-`false` rationale. (b) `tests-v2/behaviors/helpers.sh` §14 classifier home config: the identical settings block receives the identical sourcing — the classifier's own dispatches run against the same knob, same default.
- **RED:** Grep at the current tip: `"timeout": false` and `"headerTimeout": false` are hardcoded in both files and the anchor `BEHAVIOR_OPENCODE_TIMEOUT_SECS` appears nowhere in `tests-v2/` — RED fails at the un-amended tip.
- **GREEN:** Make (a) and (b). No other section of either file moves.
- **Tier marks:** No authored tests; instrument class — fact checks (grep + full-text read of the two blocks).
- **Instrument:** S-1's structural instrument: grep both files for the knob at exactly the two seed sites, `bash -n` both files, and read of the seeded JSONC confirming a valid substitution in both heredocs.
- **Guard:** The two files' non-settings regions keep pre-change content — guarded by the confined-hunk diff at commit.

### Item 2 — Docker-tier env registration for the knob (S-1 scope sentence: "docker-harness env")

- **Deliverable:** `tests-v2/docker/docker-harness.sh`: alongside the existing `[ -n "${BEHAVIOR_...:-}" ] && docker_env+=(-e ...)` registrations, the knob registers conditionally when set, so a Docker-tier run honors the operator's override; the Docker-tier default path (env unset inside the launcher) falls back to the seed sites' own 3600 default — no value is baked into the Docker launcher.
- **RED:** Grep at the current tip: `BEHAVIOR_OPENCODE_TIMEOUT_SECS` is absent from `docker-harness.sh` — RED fails at the un-amended tip (and presupposes item 1's GREEN for the anchor to exist at the seed sites).
- **GREEN:** Add the one conditional registration line in the existing registration region.
- **Tier marks:** No authored tests; fact checks.
- **Instrument:** Item 1's grep + `bash -n` on `docker-harness.sh`; read confirming the registration follows the surrounding `BEHAVIOR_` pattern exactly.
- **Guard:** No other `docker_env` registration line is reordered or edited — confined-hunk diff at commit.

### Item 3 — Classifier dispatch retry-with-honest-failure (S-2)

- **Deliverable:** `tests-v2/behaviors/helpers.sh` §14 dispatch function: a single dispatched classification attempt gains a bounded retry — `BEHAVIOR_MONITOR_CLASSIFY_RETRIES` (default 2: one dispatch + up to 2 retries) attempts are made for the same poll before the poll's classification attempt is declared a DISPATCH FAILURE. Each attempt keeps its own honest artifacts (existing per-attempt/per-poll export paths gain a retry index so later attempts never overwrite earlier ones), each starved/killed-out attempt is exported and its fail-mode recorded as before, and the attempt sequence is retried only for the dispatch-failure modes (`starved-timeout-kill`, transport-failure modes) — a parseable classification ends the sequence immediately. The call site's aggregate behavior is unchanged: an attempt sequence that exhausts its retries records one DISPATCH FAILURE event (mode = last failure mode, retries counted in the record), still resetting on a parsed classification and still counting toward the existing consecutive-failure ceiling (the ceiling now counts only failures not recovered within an attempt — a slow queue that a retry completes is a classification, not a failure). Env documentation line updated beside `BEHAVIOR_MONITOR_CLASSIFY_TIMEOUT`. Amended second mid-cycle (run-window discovery, 2026-12-22): the classifier home also gains the unique managed-service port seeding (`opencode service set port` where resolvable, direct `service.json` write as fallback — the same pattern `seed_model_config` already carries for the monitored-run home per the V2 managed-service isolation, .opencode#2717 companion) — the harness's pre-supplied-environment mandate (tests-v2/AGENTS.md §3a) is the governing ground: a classifier dispatch that cannot bind its own service port fails before the model path at all (observed: all three dispatches of the first executed GREEN run died pre-model on `Managed service port 49374 ... already in use`), and an SC-2 plannable without the fix is none.
- **RED:** Grep at the current tip: `BEHAVIOR_MONITOR_CLASSIFY_RETRIES` is absent from `tests-v2/` and the dispatch function dispatches exactly once per invocation, returning on the first failure — RED fails at the un-amended tip.
- **GREEN:** Implement the bounded retry loop around the existing single-dispatch body, preserving every existing artifact path and fail-mode record with the retry index added; update the env documentation comment.
- **Tier marks:** No authored tests; instrument class — the S-2 behavioral instrument (item 4's run) plus fact checks (grep + read).
- **Instrument:** S-2's instrument as written in the spec: `monitor.log` + `classifier-session*.yaml` of item 4's run in the same window — showing the §14 classifier dispatch completing (or retrying with honest failure records) with no 3-failure halt; structural: `bash -n` helpers.sh, grep for the retry anchor and the env default.
- **Guard:** The existing fail-mode taxonomy, export paths, and the §14 halt text keep their semantics — the retry indexes paths, it never replaces the record forms (confined-hunk diff + read at commit).

### Item 4 — Behavioral instrument producer: the SC-1/SC-2 run (joint instrument for S-1 and S-2)

- **Deliverable:** (a) New scenario script `tests-v2/behaviors/2871-sc1-large-prompt-timeout.sh` (cross-reference header, artifact-only generator, `exit 0`), with fixture files `tests-v2/behaviors/fixtures/issues/2871/kvstream-format-spec.md` (the ~205 KB ≈ 50k-token document, auto-injected into the test repo's `.issues/` by the harness) : a real-domain task whose session carries ≥45k tokens of document context — the run agent reads the fixture file in full, and every post-read request is a 45k+ token prompt processing request against the same cold-prefill deadline. (Mid-cycle amendment, implementation discovery 2026-12-22: the draft's embedded-document prompt form is structurally unlaunchable — `setsid: Argument list too long`, the kernel's 128 KiB single-argv limit (MAX_ARG_STRLEN) — observed on the first executed run (poll 1, dead-before-model); the read-based routing is the amendment, satisfying SC-1's wording as written: "a run whose session issues a 45k+ token prompt processing request".) Scenario declares a verifiable `goal_condition` (the produced artifact's existence + required content pattern) so §14 semantic monitoring exercises the classifier (the run launches with `BEHAVIOR_SEMANTIC_MONITOR=1`). (b) One executed run: commit → push → fetch/verify precondition cycle, then the harness run from the project root under the behavioral-testing card's supervision mandate (60-second poll cycle, standalone per-poll updates, verdict-confirmed conclusion). Artifacts preserved under `{project_root}/tmp/issue-2871/artifacts/`.
- **RED:** The failing state at the un-amended tip is established by the spec's dated live-instance record (db-verified 2026-12-19/20: the attempt-7 run died on exactly the header-timeout error mid-loop, plus 3 consecutive §14 classifier-dispatch failures in the same window); the run itself executes at items 1–3's GREEN tip — its pre-fix failure reproduction is recorded evidence, not a second executed run (the spec Approach is amended in place this session to route this explicitly).
- **GREEN:** The run completes without the `Error: Timed out waiting for response headers` error in its session record (S-1), and the monitor's classifier dispatch evidence shows completion-or-honest-retry (S-2).
- **Tier marks:** Behavioral tier-3 scenario — generated and evaluated per the harness paradigm; the scenario script is an instrument, marked by its own header; no evaluation logic is authored in the script.
- **Instrument:** The run's artifacts: `session.yaml` (S-1's instrument per the spec), `monitor.log`/poll-log + `classifier-session*.yaml` (S-2's instrument per the spec). Evaluation is item 5's clean-room dispatch, never the script.
- **Guard:** The scenario prompt's task is a real-domain task (§11 mandate) — no interview/prose-recall form; the fixture injects document content only, never config entries or credentials (isolation inviolable).

### Item 5 — Clean-room evaluation dispatch (joint SC verdict producer)

- **Deliverable:** One fresh-context evaluator sub-agent dispatch (after the run ends) receiving ONLY the preserved artifact directory and the two SC criteria from the spec; it reads `session.yaml` as PRIMARY (plus monitor/poll evidence and classifier exports for S-2), writes `evaluation-<timestamp>.yaml` into the artifact directory, and returns the YAML verdict record for both SCs separately.
- **RED:** Before the dispatch, no evaluation verdict exists in the artifact directory (no `evaluation-*.yaml`) — the two SC questions stand unanswered by instrument; the clean-room dispatch is the accepted answering instrument.
- **GREEN:** The evaluator returns the YAML verdict record and writes `evaluation-<timestamp>.yaml` into the artifact directory; a PASS with recorded grounds is the only accepted SC verdict, any FAIL names the defect and re-routes to remediation per the loop.
- **Tier marks:** Recorded dispatch evidence; persisted per the behavioral-testing tier-1 recording rule (into this issue's artifact area).
- **Instrument:** The evaluator's returned YAML verdict record + the `evaluation-<timestamp>.yaml` file's presence in the artifact directory.
- **Guard:** The dispatch prompt carries no orchestrator context, no expected outcomes — clean-room mandate.

## 4. Dependency order

Item 1 → item 2 → item 3 → item 4 → item 5 (item 2 presupposes item 1's anchor; item 3's instrument rides item 4's run, which requires items 1–3's GREEN; item 5 consumes item 4's artifacts). The run (item 4) is the joint S-1/S-2 instrument.

## 5. Traceability

S-1 ← items 1, 2, 4 (both seed sites + docker env = the spec's scope enumeration; the run = the spec's SC-1 instrument). S-2 ← items 3, 4, 5 (retry semantics; instrument = the spec's named surfaces). Every item traces to an SC.

## 6. Verification summary

- S-1: behavioral — the run's `session.yaml` shows the 45k+ prompt request completing without the header-timeout error (evaluator-verified, item 5); structural — knob anchors at both seed sites + docker registration, `bash -n` (close-out gates).
- S-2: behavioral — `monitor.log` + `classifier-session*.yaml` in the same window showing completion-or-honest-retry, no silent 3-failure halt (evaluator-verified, item 5); structural — retry anchors + grep (close-out gates).
- Standing gates: `test-enforcement.sh`, unit suite, `bash -n` (close-out gates).

**Unobserved failure-mode closure:** the instruments above do not observe, with the route catching each: (1) a still-larger prompt outgrowing the 3600 s default on a slower box — caught by the documented env override (`BEHAVIOR_OPENCODE_TIMEOUT_SECS`), residual risk recorded to the operator surface rather than testable from one box's window; (2) a classifier dispatch failing for non-timing causes (bad config, absent model) — a retry cannot recover it, but the attempt's honest fail-mode export and, if persistent, the existing 3-failure ceiling halt (unchanged R-13 behavior) surface it loudly; (3) the run aborted or killed mid-window — caught by the harness's export/remediation paths (§10.5) and a re-run; (4) the scenario prompt falling under the 45k+ bar (fixture defect) — caught by the evaluator reading the run's session record (the prompt size is in the record), routing to a fixture fix and re-run; (5) a Docker-tier regression in the seeded-config path — not exercised behaviorally in this tier-3 window (see §7 deferral (a)); structurally caught by the registration grep at the close-out gates, and behaviorally by any future tier-2 run, whose seeded config rides the same `seed_model_config` code path.

## 7. Deferrals

Enumerated deferred items, each with the route that owns it:

- **(a) Docker-tier behavioral exercise of the knob.** The change's behavioral evidence executes on the host tier only. Route: this cycle's structural verification (registration grep + `bash -n`) satisfies the S-1 instrument; the shared `seed_model_config` code path is behaviorally exercised by standing harness coverage on future tier-2 runs. Deferred because a Docker-tier run's container cannot reach this host's ollama queue without additional provisioning the spec does not require.
- **(b) Adequacy of the 3600 s default across box classes other than this one.** Route: the documented operator env override is the owning surface; the residual risk is recorded in §6's closure (1). Deferred because single-machine evidence cannot bind other box classes.
