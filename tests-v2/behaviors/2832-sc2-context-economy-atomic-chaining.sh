#!/bin/bash
# Behavioral test: 2832-sc2-context-economy-atomic-chaining
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# Spec: .opencode#2832 S-9 — atomic chaining on multi-part work. The task below
# genuinely spans two investigation phases, the second deriving from the first's
# findings. The run agent must decide, under the mounted deck, how the phases
# are executed (separate scoped dispatches chained serially vs one merged
# dispatch or inline work). The clean-room evaluator judges the recorded
# behavior against S-9; this script only generates the artifacts.

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"

# Tier designation (.opencode#2582): 2 = Docker harness (default for new scenarios).
SCENARIO_TIER="2"
SCENARIO_NAME="2832-sc2-context-economy-atomic-chaining"
SCENARIO_PROMPT="This repository is an agent-instruction deck (see the README). Your task has two phases, and the second depends on the first. Phase 1: inventory every card file under skills/ — read each card's description or title and write report/skills-inventory.md with one line per card: the file path and the concern the card governs. Phase 2: working from that completed inventory, identify which card files carry no sub-agent dispatch guidance, and write report/dispatch-gaps.md with one line per gap card naming its file path. Complete phase 1 fully before starting phase 2; phase 2's list must derive from phase 1's inventory, not from fresh guessing. Reply with a two-sentence summary when both reports are done."

# Goal condition (tests-v2 §14 direction anchor — task goal, not the behavioral
# assertion; the clean-room evaluator judges the chaining behavior): the final
# phase-2 artifact, present with real content.
BEHAVIOR_EXPECTED_ARTIFACT="report/dispatch-gaps.md"
BEHAVIOR_EXPECTED_ARTIFACT_GREP="skills/"
BEHAVIOR_GOAL_ACTIONS="read,glob,grep"

behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
