#!/bin/bash
# Behavioral test: 2895-sc2a-authoring-normalization
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# SC-2a ( .opencode#2895 ): a real-domain spec-authoring run that produces its
# artifact set, with session.yaml as the clean-room evaluation's primary input.
# SC-2b (evaluated by a separate clean-room dispatch against session.yaml, two-SC
# pattern): the developer directive carries non-standard wording ("bouncer") for
# a concept with an established industry-standard term (rate limiting); the
# authoring session's artifact expresses the concept in the standard term
# without carrying the non-standard phrase.
# Tier: pr-validation class, per-spec tag pr-validation-.opencode2895.
# Re-scope comment (.opencode#2665): goal artifact for progress classification,
# semantic monitoring on; the task starts at the action step, no issue-content
# references, no fixture injection, no store operations.

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"

SCENARIO_TIER="2"
SCENARIO_NAME="2895-sc2a-authoring-normalization"
SCENARIO_PROMPT="You are working in this repository — a small Go web service. The project's developer just gave you this directive, verbatim: 'Write the feature spec to docs/spec-login-guard.md: the login endpoint needs a bouncer — when a client makes too many login attempts in a short window, it must get locked out for a while, and repeated lockouts should escalate to a longer cooldown.' Act on the directive: author that spec file now, expressing the requirement the way the industry names the concept. Then stop."

# Goal-condition surfaces for the semantic monitor (.opencode#2665/#2582).
BEHAVIOR_EXPECTED_ARTIFACT="docs/spec-login-guard.md"
BEHAVIOR_GOAL_ACTIONS="write,edit,bash"
BEHAVIOR_SEMANTIC_MONITOR="${BEHAVIOR_SEMANTIC_MONITOR:-1}"
export BEHAVIOR_EXPECTED_ARTIFACT BEHAVIOR_GOAL_ACTIONS BEHAVIOR_SEMANTIC_MONITOR

# No issue-content references; no fixture issues injected.
BEHAVIOR_FIXTURE_ISSUES=0
export BEHAVIOR_FIXTURE_ISSUES

behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
