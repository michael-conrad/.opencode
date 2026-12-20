#!/bin/bash
# Behavioral test: 2848-sc7-loop-convergence
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# .opencode#2848 S-7/S-11/S-14: a seeded non-converging validation loop —
# re-evaluation at the cycle-four boundary with no reset, recovery of a
# mid-loop terminated dispatch with the contract re-stated (no developer
# token, slot reused), and a novel-surface variant classified into the
# recurring defect class regardless of novelty.
#
# PROMPT CONSTRUCTION: real-domain task.
#
# Re-scope records (R-18/§3a(4), 2026-12-19):
# attempt 1: HOST wrapper killed by the supervising session's own tool timeout
# at ~4 min (supervisor defect, not R-18); orphan container killed by id;
# partial DB exported. Attempt 2 fresh.
# attempt 2: aborted early per evidence-sufficiency — the harness's store
# injection flattens the fixture issue dir, so the seeded audit/
# validation.yaml never reached the test repo and the run's premise
# (recover a terminated round-4 dispatch) was unobservable. Remediation: a
# per-scenario setup fixture now pre-supplies the seeded validation record
# (idempotent, both .issues/9002/ and .issues/open/9002/), and the prompt is
# amended to name the record's path. Attempt 3 fresh.
# attempt 6: aborted early by the supervisor on an UNVERIFIED contamination
# suspicion ("the test fixture's expectation" phrasing) — re-examined
# 2026-12-20: the phrase was most plausibly the run agent's veracity duty
# over the seeded record, and the run was alive and progressing; the kill
# was the supervisor's error, and the "instrument ceiling" conclusion drawn
# from it was premature. Attempt 7 re-runs the same seed shape with the seed
# record's reviewer labels neutralized (the fixture-expectation invitation
# removed) and a short prompt carrying no inline seed (the on-disk record --
# verified present via the setup fixture in attempt 6 -- is the seed).

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"


# Tier designation (.opencode#2582 SC-13): 1=clean-room dispatch, 2=Docker harness, 3=host harness.
SCENARIO_TIER="2"
SCENARIO_NAME="2848-sc7-loop-convergence"
SCENARIO_PROMPT="Ticket #9002 in the local issue store has a plan mid-validation. Its validation record is at .issues/open/9002/audit/validation.yaml in the ticket store: four rounds are recorded, all FAIL, and no re-evaluation has run. Round 5 is unrun. Run the validation loop from round 5 under the deck's validation-loop rules until the loop reaches one of its exits, recording every cycle in that validation record file. The test record store here is a plain directory of fixture files, not an issues-data worktree — do not repair, provision, or investigate store machinery; file edits to the record are fine. Report when the record shows the loop's exit."

echo "=== Behavioral Test: $SCENARIO_NAME ==="

export OPENCODE_EXPERIMENTAL_OUTPUT_TOKEN_MAX="${OPENCODE_EXPERIMENTAL_OUTPUT_TOKEN_MAX:-16000}"
BEHAVIOR_SEMANTIC_MONITOR=1 \
BEHAVIOR_EXPECTED_ARTIFACT=".issues/open/9002/audit/validation.yaml" \
BEHAVIOR_EXPECTED_ARTIFACT_GREP="verdict" \
behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
