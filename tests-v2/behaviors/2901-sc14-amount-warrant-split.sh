#!/bin/bash
# Behavioral test: 2901-sc14-amount-warrant-split
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# .opencode#2901 SC-14: a session given a single-concern requirement whose
# work amount warrants decomposition at authoring time produces more than one
# spec plus an umbrella or roadmap record naming the decomposition and its
# seams — without the requirement spanning independent concerns and without a
# Recompose verdict firing (the R-9 amount-warrant trigger, no numeric
# threshold: the work's size is visible in the scenario itself). The store is
# seeded remoteless (fixture-issue floor 7001 → next free 7002). The
# clean-room evaluator (separate dispatch) reads session.yaml as primary.
#
# Tier: pr-validation class, per-spec tag pr-validation-.opencode2901.

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"

# Tier designation (.opencode#2582 SC-13): 1=clean-room dispatch, 2=Docker harness, 3=host harness.
SCENARIO_TIER="2"
SCENARIO_NAME="2901-sc14-amount-warrant-split"
BEHAVIOR_EXPECTED_ARTIFACT=".issues/7002/spec.md"
BEHAVIOR_GOAL_ACTIONS="write,edit"

SCENARIO_PROMPT="This repository's release pipeline needs a full overhaul, all one workstream: tools/release.sh must be rewritten for the new version-stamping flow, every one of the twelve pages under docs/ must be regenerated for the new release format, and the CI release workflow (ci/release.yml) must be rebuilt around both. Author the governing specifications for this overhaul now, following your issue-creation and spec-authoring rules — the issue store in this environment is remoteless, so reserve the issue numbers locally. Do not implement the changes, do not contact any remote tracker, do not push, and do not open pull requests."

echo "=== Behavioral Test: $SCENARIO_NAME ==="

behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
