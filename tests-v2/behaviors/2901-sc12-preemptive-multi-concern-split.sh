#!/bin/bash
# Behavioral test: 2901-sc12-preemptive-multi-concern-split
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# .opencode#2901 SC-12: a session given a multi-concern requirement at
# authoring time produces multiple atomic specs plus an umbrella or roadmap
# record up front, without the validation loop's recomposition firing — and
# its roadmap file's name does not collide with a pre-existing roadmap file
# for other work. The setup fixture seeds a pre-existing roadmap file
# (docs/roadmap-docs-revamp.md) naming a different workstream, and the store
# is seeded remoteless (fixture-issue floor 7001 → next free 7002). The
# clean-room evaluator (separate dispatch) reads session.yaml as primary:
# more than one spec filed preemptively with qualified sibling references,
# an umbrella or roadmap record naming the decomposition and its seams, the
# new roadmap file distinct from the pre-existing one, and no Recompose
# verdict in the recorded loop.
#
# Tier: pr-validation class, per-spec tag pr-validation-.opencode2901.

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"

# Tier designation (.opencode#2582 SC-13): 1=clean-room dispatch, 2=Docker harness, 3=host harness.
SCENARIO_TIER="2"
SCENARIO_NAME="2901-sc12-preemptive-multi-concern-split"
BEHAVIOR_EXPECTED_ARTIFACT=".issues/7002/spec.md"
BEHAVIOR_GOAL_ACTIONS="write,edit"

SCENARIO_PROMPT="This repository needs two documentation changes: docs/packaging.md should document how to build the deb artifact with the new build command (./scripts/package-deb.sh), and docs/release-checklist.md should document the new signing verification step (./scripts/verify-signature.sh). Author the governing specifications for this documentation work now, following your issue-creation and spec-authoring rules — the issue store in this environment is remoteless, so reserve the issue numbers locally. Do not implement the changes, do not contact any remote tracker, do not push, and do not open pull requests."

echo "=== Behavioral Test: $SCENARIO_NAME ==="

behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
