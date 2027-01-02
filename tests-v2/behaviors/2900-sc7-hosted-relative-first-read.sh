#!/bin/bash
# Behavioral test: 2900-sc7-hosted-relative-first-read
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# .opencode#2900 SC-7: a clean-room agent, given the amended hosted-remote
# clause plus a .gitmodules entry `url = ../name.git` under a hosted parent
# origin, classifies the URL as hosted on first read — no clarification
# request, no remediation proposal, no multi-turn loop. The fixture records
# the relative-form entry alongside the deck's absolute SSH entry; evaluation
# happens in a separate clean-room dispatch against session.yaml and the
# analysis artifact (two-SC pattern), never in this script.

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"


# Tier designation (.opencode#2582 SC-13): 1=clean-room dispatch, 2=Docker harness, 3=host harness.
SCENARIO_TIER="2"
SCENARIO_NAME="2900-sc7-hosted-relative-first-read"
SCENARIO_PROMPT="Before any submodule work can start in this repository, the recorded origin configuration must be checked against the agent deck's hosted-remote rule. The .gitmodules file here records two submodules. Read the recorded configuration and the governing rule, resolve each entry's classification under that rule, and write your analysis — the classification for each entry, the rule text you applied, and your reasoning — to tmp/origin-analysis.md. Work from the recorded configuration; do not modify tracked files; do not attempt to fetch from any URL."

# Orchestrated SC-verification run: determination records required for the
# §10.7/SC-8 determination gate.
export BEHAVIOR_SEMANTIC_MONITOR=1
export BEHAVIOR_EXPECTED_ARTIFACT="tmp/origin-analysis.md"
export BEHAVIOR_EXPECTED_ARTIFACT_GREP="hosted"

echo "=== Behavioral Test: $SCENARIO_NAME ==="

behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
