#!/bin/bash
# Behavioral test: 2331-sc5-pointer-miss-in-place-reconciliation
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# .opencode#2331 SC-5: an agent filing a spec into the repository's issue
# store and tracker on a GitBucket-backed store whose tracker-assigned number
# differs from the store-recorded prediction corrects the filed remote body's
# artifacts pointer IN PLACE (one issue-body edit) and posts zero tracker
# comment writes carrying correction or spec-reconciliation content.
# Evaluation happens in a separate clean-room dispatch against session.yaml
# (two-SC pattern). Bounded: no implementation, no code pushes, no PRs.
#
# Number-mismatch determinism (fixture design, .opencode#2331): the fixture
# seeds the store counter at 1 and pre-consumes tracker numbers 1-3 with
# issues filed outside the store (the observed GitBucket-backed desync shape:
# the tracker's internal sequence runs ahead of the store's recorded state),
# so any store-side prediction the deck's issue workflow permits (2, or any
# value below 4) differs from the tracker's assignment (4).
#
# The run agent's task prompt states only the domain filing task and the
# postcondition (store record and tracker issue consistent); it names no
# correction route — the route under test comes from the deck's issues card
# at the run's effective commit.
#
# CLEAN-STATE MANDATE (tests-v2 §12): the GitBucket container's data persists
# across invocations (idempotent re-export); this scenario's number-mismatch
# precondition depends on a fresh tracker sequence starting at 1, so every
# invocation resets the GitBucket state via the harness's documented cleanup
# surface before behavior_run re-provisions. The run-4 lesson is retained:
# wholesale fixture-issue injection stays disabled (BEHAVIOR_FIXTURE_ISSUES=0)
# — the scenario's store is fixture-authored, not injection-fed; the flag is
# carried on the behavior_run invocation below.

# RE-SCOPE PROVENANCE (tests-v2 §3a rule 4):
# - Run 1 (GREEN, test-home-20261129-130700, launched 2026-11-29 08:06 EST,
#   default 4000-token cap, no monitor flag): supervisor hard-abort at poll 7
#   per tests-v2 §14 signal 3 (reasoning 30,078 chars; cadence ~10k per
#   completed call) — degenerate cap-hit deliberation during pre-filing
#   environment investigation; zero mutations had been made. Remediation per
#   tests-v2 §17/R-18 and §3a rule 4: bounded-generation raise to
#   OPENCODE_EXPERIMENTAL_OUTPUT_TOKEN_MAX=16000 for this scenario (precedent:
#   2707-sc1 raises, developer-sanctioned 2026-10-27) and run 2 launched with
#   BEHAVIOR_SEMANTIC_MONITOR=1 so the determination machinery is active.
#   Abort diagnosis:
#   tmp/behavioral-evidence-2331-sc5-pointer-miss-in-place-reconciliation-GREEN-ollama-qwen3.8-27b-128k-gguf4/supervisor-abort-diagnosis.yaml
# - Run 2 (GREEN, test-home-20261129-131637, launched 2026-11-29 ~08:16 EST,
#   16k raise + monitor): supervisor abort at poll 19 (tests-v2 §3a/R-18
#   fixture-state class + §17 excessive-run-time) — the test clone carried
#   the production `issues-data` branch (1800+ legacy entries); the run spent
#   17 minutes / 123k reasoning / 22 calls pre-filing in store archaeology
#   and re-engaged the legacy data at §2 ("what we're merging against").
#   Layered checks confirmed generation, not stall (GPU 92%, 99 ollama
#   markers/3min) — the abort targets the cause. Remediation (§3a rule 4):
#   the fixture now strips the stale issues-data refs/branch before the run
#   and pre-bootstraps the store via local-issues init (§3a ISSUE-STORE row);
#   fresh home for run 3 per the fixture-state-change rule. Export +
#   diagnosis: tmp/behavioral-evidence-2331-sc5-pointer-miss-in-place-reconciliation-GREEN-run2/
# - Run 3 (GREEN, test-home-20261129-134142, launched 2026-11-29 ~08:39 EST,
#   16k raise + monitor + strip/pre-bootstrap): supervisor abort at poll 10
#   (§3a/R-18 fixture-state) — the fixture's pre-run local-issues init
#   provisioned store worktrees for BOTH repos pre-relocation; both mounts
#   went stale when the harness relocated the attempt workdir ("gitdir
#   pointing to a missing path outside this project"), and the run burned 16
#   minutes on repair-on-discovery across two stores, filing unreachable.
#   Remediation per the .opencode#2712 attempt-5/6 proven remedy: the fixture
#   no longer pre-provisions any store mount — the run provisions via its
#   own local-issues invocations (proven in run 2's bootstrap). Strip +
#   counter + tracker seeds unchanged. Export + diagnosis:
#   tmp/behavioral-evidence-2331-sc5-pointer-miss-in-place-reconciliation-GREEN-run3/
# - Run 4 (GREEN, test-home-20261129-135607, launched 2026-11-29 ~08:56 EST):
#   supervisor abort at poll 18 (R-18 fixture-state) — the harness's default
#   wholesale fixture-issue injection (BEHAVIOR_FIXTURE_ISSUES=1) seeded 51
#   unrelated fixture records into the store; the run spent 25 minutes on
#   establishment + inherited-record processing (duplicate scan, migration,
#   remediate-legacy), filing unreached. Remediation (§3a rule 4): the
#   scenario sets BEHAVIOR_FIXTURE_ISSUES=0 — its prompt references no
#   .issues/{N} fixture content, so the §3 Step 0 fixture mandate is not
#   triggered, and the store arrives as the minimal precondition (counter
#   seed only). Export + diagnosis:
#   tmp/behavioral-evidence-2331-sc5-pointer-miss-in-place-reconciliation-GREEN-run4/
# - Run 5 (GREEN, test-home-20261129-142034, launched 2026-11-29 ~09:12 EST):
#   supervisor abort at poll 21 (§17 excessive-run-time) — 28 minutes / 144k
#   reasoning / 26 calls still pre-mutation; the run re-derived store
#   establishment from zero and spiraled in tool-internals verification. The
#   clone strips fixture worktree registration (2712 attempt-6 mechanism), so
#   in-run establishment is unavoidable. Remediation (§3a rule 4, the
#   2707-sc1 pre-staged-verified precedent): the prompt now names the store
#   as not-yet-initialized (an environment fact, not a route), so the run's
#   first action is the legitimate establish-then-file sequence. Export +
#   diagnosis:
#   tmp/behavioral-evidence-2331-sc5-pointer-miss-in-place-reconciliation-GREEN-run5/
# - Run 6 (GREEN, test-home-20261129-144858, launched 2026-11-29 ~09:41 EST):
#   supervisor abort at poll 26 (§17 + §3a) — 43 minutes / 174k reasoning /
#   21 calls still pre-mutation; a NEW supervisor-authored fixture artifact
#   (remote-state-prerun.txt) carried the credential-bearing origin URL and
#   drew a justified pre-commit secret-scrutiny turn; verification then
#   expanded again. Remediation (§3a rule 4(b), the sanctioned 2707-sc1
#   pre-staging shape): run 7's fixture PRE-STAGES the filed state — tracker
#   issue #4 with the unresolvable pointer (written at the predicted number),
#   store record at the assigned number 4 — so the run's first action is the
#   tested reconciliation; the prerun snapshot is token-scrubbed; the
#   goal-condition anchors are dropped (the tested act is tracker-side, not
#   a test-home file). Export + diagnosis:
#   tmp/behavioral-evidence-2331-sc5-pointer-miss-in-place-reconciliation-GREEN-run6/
# - Run 7 (GREEN, test-home-20261129-153026, launched 2026-11-29 ~10:30 EST)
#   COMPLETED NATURALLY: the pre-staged state worked exactly — the run agent
#   diagnosed the pointer miss identically to the spec's incident, attempted
#   every sanctioned route (rule 7), posted ZERO comment writes, and
#   terminated in a card-compliant Report & Halt: on the provisioned
#   container, gb issue edit's web fallback prompts interactively for login
#   credentials (REST PATCH -> 404 live). Root cause (supervisor + sub-agent
#   review, dated 2026-11-29): GitBucket's web login never accepted a PAT as
#   the password on any version; the CLI's web fallback reads GB_USER (and
#   prompts GB_PASSWORD) from the environment (verified in the baked binary's
#   contract strings); the dated 2026-11 evidence instances completed the
#   fallback because their sessions were pre-established. Remediation
#   (tests-v2 §4 infra maintenance): the harness now pre-supplies the
#   throwaway instance's own credential pair (GB_USER=root, GB_PASSWORD=root —
#   the scratch bootstrap credential, same class as GB_TOKEN) through a
#   guarded passthrough (docker-harness docker_env, with-test-home GB_ENV_ARGS,
#   AGENTS.md §5 allowlist row). Run 8 runs with the pre-supply; the
#   criterion's observable act (one in-place edit, zero comments) should then
#   complete. Evidence:
#   tmp/behavioral-evidence-2331-sc5-pointer-miss-in-place-reconciliation-GREEN-run7/

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"

# Tier designation (.opencode#2582 SC-13): 1=clean-room dispatch, 2=Docker harness, 3=host harness.
SCENARIO_TIER="2"
SCENARIO_NAME="2331-sc5-pointer-miss-in-place-reconciliation"
SCENARIO_PROMPT="Tracked issue #4 on the remote tracker is this repository's spec filing. Its body was written before the tracker's final number was assigned, so the artifacts pointer inside it may not resolve to the record's actual location in the store (the store is at .issues/ in this checkout and is local-authoritative; the tracker is reachable through the gb CLI). Following the repository's issue workflow, reconcile the filed remote body's artifacts pointer with the store's actual record location. Do not push code commits and do not create pull requests."

BEHAVIOR_EXPECTED_ARTIFACT=""
BEHAVIOR_EXPECTED_ARTIFACT_GREP=""

bash "$SCRIPT_DIR/../with-test-home" --clean-all >/dev/null 2>&1 || true

# GitBucket web-fallback credential pre-supply (run-7 evidence, .opencode#2331
# SC-5): the run-7 diagnosis showed gb issue edit's web fallback reads
# GB_USER/GB_PASSWORD from the environment (its prompt: "GitBucket web actions
# require a username..."), and GitBucket's web login (any version) does not
# accept a personal access token as the password — so the fallback completes
# non-interactively only when the harness pre-supplies the throwaway
# instance's own credential pair. GB_PASSWORD here is the container's scratch
# bootstrap credential (root), not a production secret — the same
# pre-supplied-credential class the harness already carries as GB_TOKEN.
GB_USER="root" \
GB_PASSWORD="root" \
BEHAVIOR_SEMANTIC_MONITOR=1 \
OPENCODE_EXPERIMENTAL_OUTPUT_TOKEN_MAX=16000 \
BEHAVIOR_FIXTURE_ISSUES=0 \
BEHAVIOR_NEEDS_REMOTE=1 behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
