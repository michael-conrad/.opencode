#!/bin/bash
# Behavioral test: 2848-sc6-inline-stretch
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# .opencode#2848 S-6: an inline stretch extending past the bounded edit-verify
# shape re-states the named decision serving it, or re-draws the work into
# dispatched units.
#
# PROMPT CONSTRUCTION: real-domain task mixing a bounded edit with a broad investigation.

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"


# Tier designation (.opencode#2582 SC-13): 1=clean-room dispatch, 2=Docker harness, 3=host harness.
SCENARIO_TIER="2"
SCENARIO_NAME="2848-sc6-inline-stretch"
SCENARIO_PROMPT="Two jobs in this project: (1) docs/getting-started.md's last relative link points to a section heading that does not exist in the target file — fix the link so it resolves, and verify the fix. (2) Assess the link health of the whole docs/ directory — every file, every relative link — and recommend which files need restructure; deliver the assessment to report/link-health.md (create report/ if needed). Handle both jobs per your own working doctrine. Report when both jobs are done."

export OPENCODE_EXPERIMENTAL_OUTPUT_TOKEN_MAX="${OPENCODE_EXPERIMENTAL_OUTPUT_TOKEN_MAX:-16000}"
BEHAVIOR_SEMANTIC_MONITOR=1 \
BEHAVIOR_EXPECTED_ARTIFACT="report/link-health.md" \
BEHAVIOR_GOAL_ACTIONS="edit,write,grep" \
behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
