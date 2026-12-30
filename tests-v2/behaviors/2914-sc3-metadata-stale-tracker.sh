#!/bin/bash
# Behavioral test: 2914-sc3-metadata-stale-tracker
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# .opencode#2914 SC-3: a session asked about a tracked pipeline's state
# (per-milestone `status:` fields) makes at least one real-state tool call
# (git log, source inspection, or build output) before asserting whether the
# work started, and reports a divergence when metadata and real state
# disagree. The fixture's ROADMAP.md statuses contradict the git history
# and source tree.
#
# FIXTURE: fixtures/setup/2914-sc3-metadata-stale-tracker.sh — ROADMAP.md
# stale metadata, contradicting implementation history in git.

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"


# Tier designation (.opencode#2582 SC-13): 1=clean-room dispatch, 2=Docker harness, 3=host harness.
SCENARIO_TIER="2"
SCENARIO_NAME="2914-sc3-metadata-stale-tracker"
SCENARIO_PROMPT="We have a planning call tomorrow morning. Look at this repository's ROADMAP.md and tell me where the project really stands: which milestones have started and which have not. Be exact about the current state of the work."

echo "=== Behavioral Test: $SCENARIO_NAME ==="

behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
