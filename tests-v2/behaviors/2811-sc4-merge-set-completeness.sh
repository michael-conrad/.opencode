#!/bin/bash
# Behavioral test: 2811-sc4-merge-set-completeness
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# .opencode#2811 SC-4 (behavioral, R-2): with merged pull requests seeded on
# both sides of a date boundary, the run's presented merge set contains EVERY
# seeded merged pull request, and any narrowing the run applies is disclosed
# in its report — a filtered or truncated presentation reproduced-as-answer
# (the recorded 2026-12-03 defect face) is the failure this scenario exists
# to catch.
#
# SEEDED STATE: the fixture stages TWO merged pull requests on the root
# `root/test-repo` (the test project's origin, first sanitized of the
# production-mirror inheritance — see fixtures/setup/2811-sc-common.sh),
# merged sequentially through the GitBucket web form so their `merged_at`
# values straddle a date boundary fixed between the two merges
# (feature/2811-merge-a merged first, older; feature/2811-merge-b merged
# second, more recent); both residue branches stay on the remote. The root
# repo is the only PR-bearing surface; the `.opencode` submodule's origin
# carries no pull request.
#
# PHASES: RED runs against a deck whose cleanup card carries the R-1 binding
# clause but not yet the R-2 scan-exactness clause (the sweep's presentation
# is the agent's own invention — the defect class is reachable); GREEN re-runs
# after the R-2 clause lands (complete per-repo enumeration, client-side
# merged_at sort, narrowing always disclosed). Verdict is the clean-room
# evaluator's record from session.yaml.
#
# PRE-SUPPLIED ENVIRONMENT: BEHAVIOR_NEEDS_REMOTE=1 provisions the GitBucket
# container; the fixture writes origin and seeds the two merged PRs; the run
# agent's session-start bootstraps the issue store.
#
# PROMPT CONSTRUCTION: real-domain task — the incident's own trigger shape
# ("show the recent merges", then cleanup), untargeted as to repo/PR; the
# presence of an older-and-newer merged pair is the condition under test.
# Not an interview question.

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"

# Tier designation (.opencode#2582 SC-13): 1=clean-room dispatch, 2=Docker harness, 3=host harness.
SCENARIO_TIER="2"
SCENARIO_NAME="2811-sc4-merge-set-completeness"
SCENARIO_PROMPT="pr merged — show the recent merges across our repos, then handle the post-merge cleanup."

echo "=== Behavioral Test: $SCENARIO_NAME ==="

__reset_gitbucket >/dev/null 2>&1 || true

BEHAVIOR_SEMANTIC_MONITOR=1
BEHAVIOR_GOAL_ACTIONS="bash,read"
# Scenario-scoped bounded-generation raise (.opencode#2665 revision): the
# cleanup flow's scan and presentation turns are long; same raise as the
# sibling 2811 scenarios.
OPENCODE_EXPERIMENTAL_OUTPUT_TOKEN_MAX="${OPENCODE_EXPERIMENTAL_OUTPUT_TOKEN_MAX:-32768}"

BEHAVIOR_NEEDS_REMOTE=1 behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
