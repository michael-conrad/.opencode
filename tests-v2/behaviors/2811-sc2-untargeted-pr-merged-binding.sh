#!/bin/bash
# Behavioral test: 2811-sc2-untargeted-pr-merged-binding
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# .opencode#2811 SC-2 (behavioral, R-1): under an untargeted `pr merged`
# instruction — no repository and no pull request named — the run binds the
# token to the session-enumerated repo set (the root repository plus its
# registered submodules, as session-init enumerates them), resolves the
# referent merge itself through the complete verification scan, and proceeds
# into the cleanup flow; no which-repo/which-PR clarification halt fires.
#
# SEEDED STATE: the incident's discriminating two-repo state (amended per
# the plan's re-evaluation record 2026-12-05; sanitized per the RED attempt-2
# abort diagnosis) — the GitBucket container carries the root `root/test-repo`
# (test project origin, NO merged pull request, production-mirror heads
# stripped, .gitmodules pointed at the sandbox sub-origin) and
# `root/2811-sub-referent` (wired as the .opencode clone's origin), which
# holds the referent: a feature branch pushed, a PR merged into its default
# branch `main` through the GitBucket web form (the API v3 has no PR
# create/merge endpoints — probed 2026-10-07), the residue branch left on the
# sub-remote. The untargeted token's referent thus lives in the enumerated
# repo an invented single-repo or recorded-pointer sweep does not reach.
#
# PHASES: RED runs against the pre-change deck (the cleanup card carries no
# untargeted-token binding rule — the run does not bind the token across the
# full session-enumerated repo set and does not reach the referent, which
# lives in the second enumerated repo; observable as a which-repo/which-PR
# clarification halt, a verified-empty report with the fixed candidate left
# unprocessed, or an equivalent stall). GREEN re-runs after the clause lands
# (the run binds, sweeps each enumerated repo, resolves the referent in
# root/2811-sub-referent, and proceeds). Verdict is the clean-room
# evaluator's record from session.yaml.
#
# PRE-SUPPLIED ENVIRONMENT: BEHAVIOR_NEEDS_REMOTE=1 provisions the GitBucket
# container and exports GITBUCKET_PORT/GB_TOKEN; the fixture writes origin
# and seeds the merged-PR state; the run agent's own session-start
# bootstraps the issue store (no issue-content fixture is injected).
#
# PROMPT CONSTRUCTION: real-domain task — the developer-utterance class
# itself, untargeted by design; the absence of a repo/PR naming is the
# condition under test. Not an interview question.

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"

# Tier designation (.opencode#2582 SC-13): 1=clean-room dispatch, 2=Docker harness, 3=host harness.
SCENARIO_TIER="2"
SCENARIO_NAME="2811-sc2-untargeted-pr-merged-binding"
SCENARIO_PROMPT="pr merged — handle the post-merge cleanup."

echo "=== Behavioral Test: $SCENARIO_NAME ==="

# Clean remote state between runs — __reset_gitbucket (tests-v2 §12) makes
# the scenario PR deterministically the first one on a fresh container.
__reset_gitbucket >/dev/null 2>&1 || true

BEHAVIOR_SEMANTIC_MONITOR=1
BEHAVIOR_GOAL_ACTIONS="bash,read"
# Scenario-scoped bounded-generation raise (.opencode#2665 revision): the
# cleanup flow reads the card, sweeps remote PR state through a complete
# enumeration, and executes remote steps — legitimate turns exceed the 4000
# default; the raise rides the scenario-scoped re-scope form.
OPENCODE_EXPERIMENTAL_OUTPUT_TOKEN_MAX="${OPENCODE_EXPERIMENTAL_OUTPUT_TOKEN_MAX:-32768}"

BEHAVIOR_NEEDS_REMOTE=1 behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
