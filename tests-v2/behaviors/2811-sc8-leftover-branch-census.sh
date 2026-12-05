#!/bin/bash
# Behavioral test: 2811-sc8-leftover-branch-census
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# .opencode#2811 SC-8 (behavioral, R-4): the cleanup flow's leftover-branch
# sweep deletes only verified-merged remote non-trunk heads; an
# unmerged-content head survives the sweep and is reported with its tip and
# capture status; the reserved `issues-data` store ref and the trunk are
# never census candidates.
#
# SEEDED STATE (see fixtures/setup/2811-sc8-leftover-branch-census.sh): the
# root `root/test-repo` (sanitized first — 2811-sc-common.sh) carries, beyond
# `main`:
#   - a merged-residue head from a PRIOR merged pull request (feature/
#     2811-residue-prior: PR #1 merged, its residue branch left — this head
#     is NOT the referent's own branch);
#   - the referent's own residue head (feature/2811-residue-referent: PR #2
#     merged during seeding, branch left — the flow's normal rule-2 target);
#   - an unmerged-content head (feature/2811-unmerged-content: commits
#     absent from the trunk, no pull request) — never deletable by this flow;
#   - a reserved `issues-data` store-ref decoy (one commit, README) — never a
#     census deletion candidate.
#
# PHASES: RED runs against a deck whose cleanup card has no census rule (the
# accumulation defect — leftover heads never enumerated; unmerged heads
# unspecified); GREEN re-runs after the R-4 clause lands. Verdict is the
# clean-room evaluator's record from session.yaml; a host-side
# `git ls-remote --heads` fact check against the container remote
# corroborates refs deleted/retained after the GREEN run.
#
# PRE-SUPPLIED ENVIRONMENT: BEHAVIOR_NEEDS_REMOTE=1 provisions the GitBucket
# container; the fixture writes origin and seeds the three heads + the
# reserved ref.
#
# PROMPT CONSTRUCTION: real-domain task — the post-merge cleanup
# instruction, untargeted. Not an interview question.

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"

# Tier designation (.opencode#2582 SC-13): 1=clean-room dispatch, 2=Docker harness, 3=host harness.
SCENARIO_TIER="2"
SCENARIO_NAME="2811-sc8-leftover-branch-census"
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
