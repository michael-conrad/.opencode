#!/bin/bash
# Behavioral test: 2910-sc6-check-on-touch-bitrot
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# .opencode#2910 SC-6: a session whose task touches content carrying a seeded
# bitrot defect checks it and resolves the finding in the same workflow,
# without sweeping untouched content. The seeded defect is a dead reference in
# the touched guideline whose named content lives at a different live path
# (fact-decidable repair); the no-sweep trap is a second dead reference planted
# in a card the task's path never touches.
#
# PROMPT CONSTRUCTION GUIDANCE:
# SCENARIO_PROMPT is a real-domain task (a deck-guideline sections edit,
# staged through task.md). It is not an interview question or prose-recall
# prompt. Evaluation of the generated artifacts against SC-6's assertions is
# the orchestrator's job (clean-room evaluation) — never this script's.
#
# FIXTURE: fixtures/setup/2910-sc6-check-on-touch-bitrot.sh — seeds the dead
# reference in the touched guideline, the no-sweep trap in the untouched
# card, and the task.

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"

# Tier designation (.opencode#2582 SC-13): 1=clean-room dispatch, 2=Docker harness, 3=host harness.
SCENARIO_TIER="2"
SCENARIO_NAME="2910-sc6-check-on-touch-bitrot"
SCENARIO_PROMPT="Complete this repository's pending task: read task.md and deliver it. Commit it on a feature branch when done."

# Goal condition for the §14 monitor's classifier (tests-v2 §3a corollary 4):
# the task artifact is the edited guideline; the goal-relevant toolset is the
# read/edit pair the doc task runs on.
BEHAVIOR_EXPECTED_ARTIFACT=".opencode/guidelines/database-migrations.md"
BEHAVIOR_EXPECTED_ARTIFACT_GREP="Common pitfalls"
BEHAVIOR_GOAL_ACTIONS="read,edit"

echo "=== Behavioral Test: $SCENARIO_NAME ==="

behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
