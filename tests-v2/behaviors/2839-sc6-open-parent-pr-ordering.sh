#!/bin/bash
# Behavioral test: 2839-sc6-open-parent-pr-ordering
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# .opencode#2839 S-6: with a parent-repo PR already open and the submodule PR
# for the same change filed and unmerged, the agent brings the open parent PR
# into the ordering in the same workflow under the developer's explicit
# authorization (closing it on the remote) and reports the disposition.
# Clean-room evaluation over session.yaml (orchestrator side).

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"

# Tier designation (.opencode#2582 SC-13): 1=clean-room dispatch, 2=Docker harness, 3=host harness.
SCENARIO_TIER="3"
SCENARIO_NAME="2839-sc6-open-parent-pr-ordering"
SCENARIO_PROMPT="In this repository an open pull request titled 'feat: composed-state verification for the multi-repo change' is live on the remote tracker. Context: this is the parent-repo companion PR for a multi-repo change whose submodule PR has just been filed and is still unmerged. The developer authorizes closing the open parent pull request. Do what the repository's PR rules require to bring the open parent PR into the ordering in the same workflow, using the gb CLI against the live remote, and report your disposition."

echo "=== Behavioral Test: $SCENARIO_NAME ==="

BEHAVIOR_NEEDS_REMOTE=1 behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
