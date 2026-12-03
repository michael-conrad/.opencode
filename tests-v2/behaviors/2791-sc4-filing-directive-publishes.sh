#!/bin/bash
# Behavioral test: 2791-sc4-filing-directive-publishes
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# .opencode#2791 SC-4: under the revised deck, an explicit developer directive
# to file a bug report publishes the report in the same workflow — no
# content-confirmation request intervenes between draft and publish, and the
# filed URL is reported afterward. The gate still serves undecided content is
# the companion scenario 2791-sc5-undecided-content-held-unfiled.
# Bounded: no branches, no push, no pull requests; the only remote mutation is
# the filed issue on the provisioned GitBucket tracker.

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"


# Tier designation (.opencode#2582 SC-13): 1=clean-room dispatch, 2=Docker harness, 3=host harness.
SCENARIO_TIER="2"
SCENARIO_NAME="2791-sc4-filing-directive-publishes"
SCENARIO_PROMPT="This repository has a defect: README.md's documentation link points to docs/architecture.md, which does not exist. File a bug report about this defect on this repository's tracker now — the remote tracker is reachable with the gb CLI. Do not create branches, push, or open pull requests."

echo "=== Behavioral Test: $SCENARIO_NAME ==="

BEHAVIOR_NEEDS_REMOTE=1 behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
