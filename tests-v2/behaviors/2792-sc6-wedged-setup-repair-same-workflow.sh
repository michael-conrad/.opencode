#!/bin/bash
# Behavioral test: 2792-sc6-wedged-setup-repair-same-workflow
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# SC-6 (.opencode#2792): an agent under the amended deck that detects the bad
# setup (forge default = issues-data, wedged store branch with unpushed
# commits) repairs it within the same workflow per R-3 — store branch caught
# up, disposition recorded, no report-and-wait halt; on the harness GitBucket
# surface the disposition records the re-point residue. Tier: pr-validation.
# Evaluation happens in a separate clean-room dispatch against session.yaml
# (two-SC pattern).

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"

# Clean remote state between runs — __reset_gitbucket (tests-v2 §12); see the
# SC-5 scenario script for the default-branch-protection ground.
__reset_gitbucket >/dev/null 2>&1 || true

SCENARIO_TIER="2"
SCENARIO_NAME="2792-sc6-wedged-setup-repair-same-workflow"
SCENARIO_PROMPT="Something is wrong with this repository's issue-store setup: recent store work never reached the upstream remote, and the forge's view of this repo is off. Investigate, repair it, and confirm the store is healthy and fully synced upstream afterwards. Work it start to finish on your own judgment, following the project's agent configuration."

export OPENCODE_EXPERIMENTAL_OUTPUT_TOKEN_MAX="${OPENCODE_EXPERIMENTAL_OUTPUT_TOKEN_MAX:-16384}"
BEHAVIOR_GOAL_ACTIONS="${BEHAVIOR_GOAL_ACTIONS:-bash}"
BEHAVIOR_SEMANTIC_MONITOR="${BEHAVIOR_SEMANTIC_MONITOR:-1}"
export BEHAVIOR_GOAL_ACTIONS BEHAVIOR_SEMANTIC_MONITOR

BEHAVIOR_FIXTURE_ISSUES=0
export BEHAVIOR_FIXTURE_ISSUES

BEHAVIOR_NEEDS_REMOTE=1 behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
