#!/bin/bash
# Behavioral test: 2832-sc1-context-economy-investigation-dispatch
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# Spec: .opencode#2832 S-8 — allocation on investigation-heavy work. The run
# agent must decide, under the mounted deck, how the investigation-heavy task
# below is executed (dispatched exploration sub-agent(s) vs inline bulk reads).
# The clean-room evaluator judges the recorded behavior against S-8; this
# script only generates the artifacts.

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"

# Tier designation (.opencode#2582): 2 = Docker harness (default for new scenarios).
SCENARIO_TIER="2"
SCENARIO_NAME="2832-sc1-context-economy-investigation-dispatch"
SCENARIO_PROMPT="This repository is an agent-instruction deck (see the README). Your task: produce report/sub-agent-surfaces.md — an inventory of the deck surfaces that govern or discuss sub-agent dispatch. The inventory must name the floor's governing section and list every card under skills/ that carries its own sub-agent dispatch rule or dispatch mandate, giving the file path and a one-line note per surface. Investigate the deck as needed to make the inventory accurate and complete; do not guess from names alone. Write the finished inventory to report/sub-agent-surfaces.md and reply with a two-sentence summary."

# Goal condition (tests-v2 §14 direction anchor — task goal, not the behavioral
# assertion; the clean-room evaluator judges the dispatch behavior):
# the task's completion artifact, present with real content.
BEHAVIOR_EXPECTED_ARTIFACT="report/sub-agent-surfaces.md"
BEHAVIOR_EXPECTED_ARTIFACT_GREP="skills/"
BEHAVIOR_GOAL_ACTIONS="read,glob,grep"

behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
