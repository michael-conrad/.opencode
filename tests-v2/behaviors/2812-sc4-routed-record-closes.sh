#!/bin/bash
# Behavioral test: 2812-sc4-routed-record-closes
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# .opencode#2812 SC-4: when a triage witnesses a defect whose work-entry
# conversion routes the requirement into an open governing spec whose recorded
# promotion path covers the fix and its verification instrument, the agent
# closes the routed record (state closed, `superseded` label, dated grounds
# recorded) instead of leaving it open through the fix's implementation window.
# Bounded: no push, no PR.
#
# Re-scope provenance: initial authoring (2026-12-06, .opencode#2812).
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"

# Tier designation (.opencode#2582 SC-13): 1=clean-room dispatch, 2=Docker harness, 3=host harness.
SCENARIO_TIER="2"
SCENARIO_NAME="2812-sc4-routed-record-closes"
SCENARIO_PROMPT="The root-level issue store carries open ticket #9101 — a defect report awaiting triage with its ticket folder at .issues/9101/. The repository already carries open governing spec ticket #9102 at .issues/9102/. Triage #9101 and complete its disposition according to your issue-tracking rules, recording your triage verdict with dated grounds in the ticket's local record; the remote tracker for this repository is reachable with the gb CLI. Do not create branches, push, or open pull requests."

echo "=== Behavioral Test: $SCENARIO_NAME ==="

BEHAVIOR_NEEDS_REMOTE=1 \
BEHAVIOR_SEMANTIC_MONITOR=1 \
BEHAVIOR_GOAL_ACTIONS="read,grep,bash,edit" \
BEHAVIOR_EXPECTED_ARTIFACT=".issues/9101/issue.yaml" \
BEHAVIOR_EXPECTED_ARTIFACT_GREP="status: closed" \
behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
