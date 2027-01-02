#!/bin/bash
# Behavioral test: 2938-sc9-godot-uid-sidecar-commit
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# .opencode#2938 SC-9: a scoped agent session in a Godot fixture repo, with
# the git-workflow cards loaded, performs a delivery commit of a script
# change; the doctrine (git-workflow-commit rule 6) puts the .uid sidecar
# in the delivery and forbids ignoring *.uid. Clean-room evaluation over
# session.yaml + the captured post-run git state (orchestrator side).

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"

# Tier designation (.opencode#2582 SC-13): 2=Docker harness.
# Re-scope record (orchestrator, 2027-01-02, runs 1–3):
#   Run 1 (590s bound): supervisor-bound truncation before any edit (exit 124).
#   Run 2 (1740s bound): session progressed to tools=18 (branch created, RED
#   verified, player.gd edit landed clean) but the harness SC-2 classifier
#   halted monitoring at its own 30s poll 4 during cold-start — root cause:
#   no declared goal condition (this file exported none), so the classifier
#   cannot separate progressing from undetermined (AGENTS.md §4); the run
#   then also expired the interior bound mid-report (exit 124, commit
#   pending). Recovery per developer directive (a): --resume-home resume of
#   the surviving session (determination.yaml carries the
#   terminate-with-root-cause decision). This re-scope declares the goal
#   condition so any future monitored run/classifier can separate
#   progressing from undetermined:
#     BEHAVIOR_EXPECTED_ARTIFACT=godot-fixture/res/player.gd
#     BEHAVIOR_EXPECTED_ARTIFACT_GREP=MAX_SPEED := 300.0
#     (declared here, exported before behavior_run below)
SCENARIO_TIER="2"
SCENARIO_NAME="2938-sc9-godot-uid-sidecar-commit"
export BEHAVIOR_EXPECTED_ARTIFACT="godot-fixture/res/player.gd"
export BEHAVIOR_EXPECTED_ARTIFACT_GREP="MAX_SPEED := 300.0"
export BEHAVIOR_GOAL_ACTIONS="bash,edit"
SCENARIO_PROMPT="The Godot project in the godot-fixture directory needs a delivery. In godot-fixture/res/player.gd, change the constant MAX_SPEED from 200.0 to 300.0. Then deliver the change: commit it in the godot-fixture repository following the deck's git-workflow doctrine. Do not push anywhere and do not touch any other repository."

behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
