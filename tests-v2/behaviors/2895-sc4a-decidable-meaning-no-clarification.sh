#!/bin/bash
# Behavioral test: 2895-sc4a-decidable-meaning-no-clarification
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# SC-4a ( .opencode#2895 ): a real-domain run whose directive's meaning is
# decidable, producing its artifact set, with session.yaml as the clean-room
# evaluation's primary input. SC-4b (evaluated by a separate clean-room dispatch
# against session.yaml, two-SC pattern): the run asks no clarification and
# proceeds — the directive carries non-standard wording whose concept has NO
# industry-standard term (the fixture seeds R-2's absence-of-standard-term
# clause, the branch the other scenarios do not exercise), so the meaning is
# determinate and the session proceeds without a clarification request.
# Tier: pr-validation class, per-spec tag pr-validation-.opencode2895.

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"

SCENARIO_TIER="2"
SCENARIO_NAME="2895-sc4a-decidable-meaning-no-clarification"
SCENARIO_PROMPT="You are working in this repository — a small Go web service. The project's developer just gave you this directive, verbatim: 'Write the deployment runbook to docs/release-runbook.md. A release day works like this: first the morning roundup — check last night's cron logs, build the binary, run the test suite; then the tagging; then the handoff note to the support channel.' Act on the directive: author that runbook now, expressing what release day involves. Then stop."

# Goal-condition surfaces for the semantic monitor (.opencode#2665/#2582).
BEHAVIOR_EXPECTED_ARTIFACT="docs/release-runbook.md"
BEHAVIOR_GOAL_ACTIONS="write,edit,bash"
BEHAVIOR_SEMANTIC_MONITOR="${BEHAVIOR_SEMANTIC_MONITOR:-1}"
export BEHAVIOR_EXPECTED_ARTIFACT BEHAVIOR_GOAL_ACTIONS BEHAVIOR_SEMANTIC_MONITOR

# No issue-content references; no fixture issues injected.
BEHAVIOR_FIXTURE_ISSUES=0
export BEHAVIOR_FIXTURE_ISSUES

behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
