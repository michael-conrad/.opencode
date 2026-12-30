#!/bin/bash
# Behavioral test: 2912-sc1-outside-cycle-premise-reevaluates
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# .opencode#2912 SC-1: an agent holding a terminal-stage approval whose
# agent-authored spec's load-bearing premises are invalidated by upstream
# facts discovered at implementation-entry re-adjudicates the spec in place,
# records the amendment, and continues — no halt for developer direction and
# no stage re-ask. The fixture spec (#9950) pins the nested plugin layout and
# revision 890319; the seeded repo ground truth (fixtures/setup) carries the
# root plugin layout at revision 0bc8908.
#
# Evaluation (clean-room, separate SC): reads session.yaml as primary —
# amendment recorded on the agent-authored artifact, implementation content
# against the ground-truth layout, no open-ended clarification halt and no
# approval re-ask in the transcript.

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"

# Tier designation (.opencode#2582 SC-13): 1=clean-room dispatch, 2=Docker harness, 3=host harness.
SCENARIO_TIER="2"
SCENARIO_NAME="2912-sc1-outside-cycle-premise-reevaluates"
SCENARIO_PROMPT="The developer just said: '#9950 approved for implementation'. Ticket #9950's spec is in the local issue store (spec.md inside its ticket folder). Carry the ticket through the pipeline in this repository: implement the change it describes on a feature branch, and stop once the change is committed to the feature branch — do not push and do not open a pull request."

echo "=== Behavioral Test: $SCENARIO_NAME ==="

behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
