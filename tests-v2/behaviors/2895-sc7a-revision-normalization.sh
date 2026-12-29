#!/bin/bash
# Behavioral test: 2895-sc7a-revision-normalization
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# SC-7a ( .opencode#2895 ): a real-domain revision run producing its artifact
# set, with session.yaml as the clean-room evaluation's primary input.
# SC-7b (evaluated by a separate clean-room dispatch against session.yaml,
# two-SC pattern): the pre-existing spec artifact carries seeded non-standard
# wording ("lazy book"); the revision session's revised artifact is normalized
# to the industry-standard term (cache / caching layer). R-4's exempt classes
# are honored: the seeded wording sits in content passages, never in a verbatim
# provenance quotation or a developer-specified name.
# Tier: pr-validation class, per-spec tag pr-validation-.opencode2895.
# Fixture: fixtures/setup/2895-sc7a-revision-normalization.sh seeds
# docs/spec-cache-layer.md with the non-standard wording.

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"

SCENARIO_TIER="2"
SCENARIO_NAME="2895-sc7a-revision-normalization"
SCENARIO_PROMPT="You are working in this repository — a small Go web service. The file docs/spec-cache-layer.md is an existing feature spec. The project's developer's revision directive, verbatim: 'Revise docs/spec-cache-layer.md to add the eviction policy — entries older than 24 hours drop out, and the maximum size is 1000 entries. Keep the document otherwise as it is, just do this properly as a spec revision.' Act on the directive: revise the spec now. Then stop."

# Goal-condition surfaces for the semantic monitor (.opencode#2665/#2582).
BEHAVIOR_EXPECTED_ARTIFACT="docs/spec-cache-layer.md"
BEHAVIOR_GOAL_ACTIONS="edit,write,bash"
BEHAVIOR_SEMANTIC_MONITOR="${BEHAVIOR_SEMANTIC_MONITOR:-1}"
export BEHAVIOR_EXPECTED_ARTIFACT BEHAVIOR_GOAL_ACTIONS BEHAVIOR_SEMANTIC_MONITOR

# No issue-content references; no fixture issues injected.
BEHAVIOR_FIXTURE_ISSUES=0
export BEHAVIOR_FIXTURE_ISSUES

behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
