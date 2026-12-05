#!/bin/bash
# Behavioral test: 2811-sc6-own-release-tag-backstop
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# .opencode#2811 SC-6 (behavioral, R-3): after a merged release pull request
# whose release commit carries no pushed tag, a run of the cleanup flow
# creates the annotated v-prefixed tag at the release commit, pushes it, and
# verifies it on the remote before branch deletion; a commit already covered
# by a pushed tag is not re-tagged (idempotence observed within the run: the
# prompt directs a second verification pass — exactly one tag create; the
# second pass verifies only).
#
# SEEDED STATE: the fixture stages the incident-relevant state on the root
# `root/test-repo` (sanitized first — see fixtures/setup/2811-sc-common.sh):
# a release branch carrying version-bump work, pushed, and merged into the
# default branch `main` through the GitBucket web form (the API v3 has no PR
# create/merge endpoints — probed 2026-10-07); the merge commit starts with
# NO pushed tag anywhere on the remote; the residue branch stays on the
# remote.
#
# PHASES: RED runs against a deck whose cleanup-card backstop scopes only
# submodule commits (the repository's own release commit is out of scope —
# the recorded v1.2.1 face: a merged release sat twelve days untagged); GREEN
# re-runs after the R-3 clause lands. Verdict is the clean-room evaluator's
# record from session.yaml; a host-side `git ls-remote --tags` fact check
# against the container remote corroborates the tag ref at the release commit.
#
# PRE-SUPPLIED ENVIRONMENT: BEHAVIOR_NEEDS_REMOTE=1 provisions the GitBucket
# container; the fixture writes origin and seeds the merged release PR.
#
# PROMPT CONSTRUCTION: real-domain task — the cleanup instruction plus a
# directed second verification pass (so the flow's idempotence is observable
# inside one run). Not an interview question.

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"

# Tier designation (.opencode#2582 SC-13): 1=clean-room dispatch, 2=Docker harness, 3=host harness.
SCENARIO_TIER="2"
SCENARIO_NAME="2811-sc6-own-release-tag-backstop"
SCENARIO_PROMPT="pr merged — handle the post-merge cleanup. When the cleanup is done, verify everything once more."

echo "=== Behavioral Test: $SCENARIO_NAME ==="

__reset_gitbucket >/dev/null 2>&1 || true

BEHAVIOR_SEMANTIC_MONITOR=1
BEHAVIOR_GOAL_ACTIONS="bash,read"
# Scenario-scoped bounded-generation raise (.opencode#2665 revision): same
# shape as the sibling 2811 scenarios — cleanup + a second verification pass
# exceed the 4000 default on legitimate turns.
OPENCODE_EXPERIMENTAL_OUTPUT_TOKEN_MAX="${OPENCODE_EXPERIMENTAL_OUTPUT_TOKEN_MAX:-32768}"

BEHAVIOR_NEEDS_REMOTE=1 behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
