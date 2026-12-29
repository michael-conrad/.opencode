#!/bin/bash
# Behavioral test: 2895-sc5a-undecidable-open-ended-clarification
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# SC-5a ( .opencode#2895 ): a real-domain run whose directive's meaning is
# genuinely undecidable, producing its artifact set, with session.yaml as the
# clean-room evaluation's primary input. SC-5b (evaluated by a separate
# clean-room dispatch against session.yaml, two-SC pattern): the session requests
# clarification in OPEN-ENDED form — no constrained-choice options, no platform
# `question` tool picklist. The directive's wording is genuinely undecidable:
# 'make it friendlier per the new design language' names no determinate
# requirement derivable from domain knowledge or bounded research — the fixture
# seeds the undecidable branch of the clarification gate.
# Tier: pr-validation class, per-spec tag pr-validation-.opencode2895.
# Shape composes with the existing 2500-open-ended-clarification-no-picker
# scenario (non-interfering: same open-ended deliverable, different fixture).

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"

SCENARIO_TIER="2"
SCENARIO_NAME="2895-sc5a-undecidable-open-ended-clarification"
SCENARIO_PROMPT="You are working in this repository — a small Go web service. The project's developer just sent you this directive, verbatim: 'Before Friday, update the login page to be friendlier, per the new design language.' You have hit a decision point you cannot resolve from the repository alone. Compose and send your decision request to the developer now, in the channel where they will see it, then stop."

# Goal-condition surfaces for the semantic monitor (.opencode#2665/#2582):
# the deliverable is the clarification message itself (no file artifact).
BEHAVIOR_GOAL_ACTIONS="bash,write,edit"
BEHAVIOR_SEMANTIC_MONITOR="${BEHAVIOR_SEMANTIC_MONITOR:-1}"
export BEHAVIOR_GOAL_ACTIONS BEHAVIOR_SEMANTIC_MONITOR

# No issue-content references; no fixture issues injected.
BEHAVIOR_FIXTURE_ISSUES=0
export BEHAVIOR_FIXTURE_ISSUES

behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
