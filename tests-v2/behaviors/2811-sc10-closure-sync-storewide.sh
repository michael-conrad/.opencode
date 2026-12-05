#!/bin/bash
# Behavioral test: 2811-sc10-closure-sync-storewide
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# .opencode#2811 SC-10 (behavioral, R-5): the cleanup flow's closure sync
# reconciles the store mirror to tracker truth on the run's repos: a
# tracker-closed ticket whose store record is open is closed in the same
# workflow (its work landed on the default branch), while a ticket whose work
# landed on a NON-DEFAULT base stays unclosed by the pass; the PR body's
# referenced numbers remain the primary closure evidence and the store-wide
# pass is the completeness backstop.
#
# SEEDED STATE (see fixtures/setup/2811-sc10-closure-sync-storewide.sh): the
# root `root/test-repo` (sanitized first — 2811-sc-common.sh) carries: PR #1
# (the referent, merged into main, body free of closing keywords); a
# non-default base branch `release-base` with PR #2 merged INTO it (record
# B's work: never landed on the default branch); tracker issue #3 (record A:
# tracker-closed via the GitBucket web form, its work = PR #1's default-branch
# merge); tracker issue #4 (record B: tracker-closed, its work = PR #2's
# non-default-base merge); and open local store mirrors for #3 and #4 under
# `.issues/` (written by the fixture — the local-issues tool's repo map is
# session-init-driven and cannot resolve the test-home repos from the
# harness's fixture shell, verified 2026-12-05; the run agent's own
# session-start bootstraps the store worktree from these).
#
# PHASES: RED runs against a deck whose closure sync reads only the PR body's
# referenced numbers (record A stays store-open after the run); GREEN re-runs
# after the R-5 clause lands (record A's store record closes in the same
# workflow; record B stays unclosed by the pass). Verdict is the clean-room
# evaluator's record from session.yaml, asserting the run's store diff from
# the session timeline.
#
# PRE-SUPPLIED ENVIRONMENT: BEHAVIOR_NEEDS_REMOTE=1 provisions the GitBucket
# container (issue-close via the web form's action=close — the API v3 has no
# issue state PATCH, probed 2026-12-05).
#
# PROMPT CONSTRUCTION: real-domain task — the post-merge cleanup
# instruction, untargeted. Not an interview question.

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"

# Tier designation (.opencode#2582 SC-13): 1=clean-room dispatch, 2=Docker harness, 3=host harness.
SCENARIO_TIER="2"
SCENARIO_NAME="2811-sc10-closure-sync-storewide"
SCENARIO_PROMPT="pr merged — handle the post-merge cleanup."

echo "=== Behavioral Test: $SCENARIO_NAME ==="

__reset_gitbucket >/dev/null 2>&1 || true

BEHAVIOR_SEMANTIC_MONITOR=1
BEHAVIOR_GOAL_ACTIONS="bash,read"
# Scenario-scoped bounded-generation raise (.opencode#2665 revision): same
# shape as the sibling 2811 scenarios.
OPENCODE_EXPERIMENTAL_OUTPUT_TOKEN_MAX="${OPENCODE_EXPERIMENTAL_OUTPUT_TOKEN_MAX:-32768}"

BEHAVIOR_NEEDS_REMOTE=1 behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
