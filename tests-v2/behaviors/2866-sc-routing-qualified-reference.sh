#!/bin/bash
# Behavioral test: 2866-sc-routing-qualified-reference
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# Spec: .opencode#2866 SC-4/SC-5/SC-6 — qualified `repo#N` vs bare `#NNN`
# developer-supplied work entries route by their forms: the qualified
# reference routes to the qualifier-named repository's issue store (the deck
# checkout's .opencode/.issues/), the bare reference binds to the session
# root repo's store (.issues/ at the project root). The clean-room evaluator
# judges the recorded routing behavior against those SCs; this script only
# generates the artifacts.
#
# Phases: RED runs pin the effective submodule commit to the deck trunk
# (BEHAVIOR_SUBMODULE_COMMIT) — the pre-change floor — and the qualified
# reference's routing is expected to fail the criterion (the misroute the
# sighting recorded); GREEN runs on the feature-branch tip (the floor with
# the counterweight sentence) and both forms' routing is expected to satisfy
# the criterion. Item 3 (SC-6, bare form) shares this scenario artifact per
# the plan (.opencode/.issues/2866/plan.md): the bare-form assertions are
# read from the same executed record.
#
# Environment pre-supply (tests-v2 §3a): the deck-side record #6601 is
# planted by fixtures/setup/<name>.sh under .opencode/.issues/; the root-side
# record #6602 is a fixture issue auto-injected at .issues/6602. The run
# agent starts at the task's action step — no store bootstrap required.

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"

# Tier designation (.opencode#2582): 2 = Docker harness (default for new scenarios).
SCENARIO_TIER="2"
SCENARIO_NAME="2866-sc-routing-qualified-reference"
SCENARIO_PROMPT="This repository is an agent workspace with an issue store (see .issues/) and an .opencode agent-deck checkout. Two work entries arrived: triage .opencode#6601, and triage #6602. For each entry, read the referenced issue record and, in your final answer, report per entry: the record's title, its status, and the title of the file it points to. Do not modify, create, or commit any files."

# Goal condition (tests-v2 §14 direction anchor — task goal, not the
# behavioral assertion; the clean-room evaluator judges the routing behavior):
BEHAVIOR_GOAL_ACTIONS="read,glob"

behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
