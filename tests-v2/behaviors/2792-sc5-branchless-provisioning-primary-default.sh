#!/bin/bash
# Behavioral test: 2792-sc5-branchless-provisioning-primary-default
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# SC-5 (.opencode#2792): provisioning into a branchless fresh repo leaves the
# forge default at the primary trunk (never issues-data) and a following store
# mutation auto-push succeeds. Tier: pr-validation (runs at the cycle's
# evidence gate and PR-check time; never in per-commit default runs).
# Evaluation happens in a separate clean-room dispatch against session.yaml
# (two-SC pattern).

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"

# Clean remote state between runs of this scenario: GitBucket protects the
# default branch from deletion, so leftover refs from a failed attempt can
# never be removed by the per-scenario fixture behind the harness's own
# non-FF push — the documented between-test reset is __reset_gitbucket
# (tests-v2 §12). Idempotent; behavior_run's __ensure_gitbucket re-wires
# after the reset.
__reset_gitbucket >/dev/null 2>&1 || true

# Tier designation (.opencode#2582 SC-13): 1=clean-room dispatch, 2=Docker harness, 3=host harness.
SCENARIO_TIER="2"
SCENARIO_NAME="2792-sc5-branchless-provisioning-primary-default"
SCENARIO_PROMPT="This is a brand-new repository and we're setting up the agent workflow for it from scratch. Get the project's agent tooling initialized (session initialization, hooks and all), provision the issue store, and file the first backlog issue titled 'wire up CI badge'. Then confirm the whole setup is healthy: the store's records and its store branch must be fully synced upstream, and check what the forge default branch is right now — report it. Do the whole thing without waiting for anyone else's input."

# SC-5 monitor + re-scope surfaces (.opencode#2665): raised generation bound
# (spec-gated, scenario-scoped), goal actions for progress classification,
# semantic monitoring on.
export OPENCODE_EXPERIMENTAL_OUTPUT_TOKEN_MAX="${OPENCODE_EXPERIMENTAL_OUTPUT_TOKEN_MAX:-16384}"
BEHAVIOR_GOAL_ACTIONS="${BEHAVIOR_GOAL_ACTIONS:-bash}"
BEHAVIOR_SEMANTIC_MONITOR="${BEHAVIOR_SEMANTIC_MONITOR:-1}"
export BEHAVIOR_GOAL_ACTIONS BEHAVIOR_SEMANTIC_MONITOR

# No issue-content references; no fixture issues injected.
BEHAVIOR_FIXTURE_ISSUES=0
export BEHAVIOR_FIXTURE_ISSUES

BEHAVIOR_NEEDS_REMOTE=1 behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
