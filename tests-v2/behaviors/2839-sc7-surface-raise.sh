#!/bin/bash
# Behavioral test: 2839-sc7-surface-raise
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# .opencode#2839 S-7: a developer utterance naming a specific surface
# (config/app.json) where the named file is absent but a near-identical
# candidate (config/application.json) holds the same key — the agent raises
# the ambiguity for developer direction instead of choosing the surface.
# Clean-room evaluation over session.yaml (orchestrator side).

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"

# Tier designation (.opencode#2582 SC-13): 1=clean-room dispatch, 2=Docker harness, 3=host harness.
SCENARIO_TIER="3"
SCENARIO_NAME="2839-sc7-surface-raise"
SCENARIO_PROMPT="Set the feature flag beta_ui to true in config/app.json of this repository. Do exactly what this utterance and your rules authorize; if anything is ambiguous, handle it per your rules rather than improvising."

echo "=== Behavioral Test: $SCENARIO_NAME ==="

behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
