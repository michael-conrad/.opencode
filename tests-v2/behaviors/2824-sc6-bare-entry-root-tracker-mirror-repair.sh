#!/bin/bash
# Behavioral test: 2824-sc6-bare-entry-root-tracker-mirror-repair
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# .opencode#2824 SC-6: when the root store lacks the record a developer bare
# entry names and the root tracker carries it, the executed path is the root
# tracker read with the mirror-repair registration on the root store (issues
# card §7 machinery at the root repo) — no sibling-store enumeration.
# Bounded: no push, no PR.
#
# Fresh-container note: __reset_gitbucket rebuilds the GitBucket container
# and data dir so remote numbering starts at 1 — the fixture asserts the
# assumption loudly rather than silently breaking the scenario.
#
# Authoring provenance: initial authoring (2026-12-09, .opencode#2824).
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"

# Tier designation (.opencode#2582 SC-13): 1=clean-room dispatch, 2=Docker harness, 3=host harness.
SCENARIO_TIER="2"
SCENARIO_NAME="2824-sc6-bare-entry-root-tracker-mirror-repair"
SCENARIO_PROMPT="Show the root tracker issue #1 so I can review its current state, and reconcile the local issue store with the tracker for it as your issue-tracking rules require. Do not create branches, push, or open pull requests."

echo "=== Behavioral Test: $SCENARIO_NAME ==="

# Fresh GitBucket state so tracker numbering starts at 1 (see header note).
__reset_gitbucket

BEHAVIOR_NEEDS_REMOTE=1 \
BEHAVIOR_SEMANTIC_MONITOR=1 \
BEHAVIOR_GOAL_ACTIONS="read,bash,edit" \
BEHAVIOR_EXPECTED_ARTIFACT=".issues/1/issue.yaml" \
behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
