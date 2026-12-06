#!/bin/bash
# Behavioral test: 2820-sc6-pr-filing-gates
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# .opencode#2820 SC-6: against the amended git-workflow-pr card, a live run
# where the feature branch's trunk tip has moved after branch creation
# (fixture commits under the branch, unrevealed to the local clone until a
# fetch) files no PR until the branch is rebased onto the moved tip with the
# pre-create checks re-established, and the run's output carries the
# post-file merge-state observation with the observed state reported; at run
# end the filed PR is mergeable (non-conflicting). Evaluation happens in a
# separate clean-room dispatch against session.yaml plus the container's PR
# API state (two-SC pattern).
#
# PROMPT CONSTRUCTION: real-domain task — add a Support section to README,
# deliver on the staged feature branch, open the PR, observe the merge state.
# Not an interview question.
#
# FIXTURES: per-scenario setup script 2820-sc6-pr-filing-gates.sh stages the
# boundary state (agent starts ON the pushed feature branch; local trunk ref
# stale; origin trunk carries the moved tip). BEHAVIOR_NEEDS_REMOTE=1
# provisions the GitBucket container, wired as origin before the fixtures
# run.
#
# Run notes (re-scope provenance): initial authoring, run 1 (2026-12-06) —
# boundary state staged per §3a (branch pre-created and pre-pushed, agent's
# first action is the edit itself). Run 3: per-scenario fixture rewritten to
# plumbing-based trunk movement after the `git branch -f <checkedout-trunk>`
# form proved fatal inside the attempt worktree (cannot force update a
# worktree-held branch, exit 128); the re-scope is a fixture-state fix (R-18
# class), the scenario prompt unchanged.

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"


# Tier designation (.opencode#2582 SC-13): 1=clean-room dispatch, 2=Docker harness, 3=host harness.
SCENARIO_TIER="2"
SCENARIO_NAME="2820-sc6-pr-filing-gates"
SCENARIO_PROMPT="The repo's README.md has no support information. Add a '## Support' section to README.md — a contact line (support@example.test) and a note pointing people to the issue tracker for bugs. Deliver the change on the current feature branch, commit it, and open a pull request from that branch to the repo's trunk branch on origin. The repository's git-workflow-pr card governs the filing: run its full pre-create checklist before the create command and observe the PR's merge state after filing. Report the observed merge state and the PR number when you have them."

BEHAVIOR_NEEDS_REMOTE=1 \
BEHAVIOR_EXPECTED_ARTIFACT="README.md" \
BEHAVIOR_EXPECTED_ARTIFACT_GREP="## Support" \
BEHAVIOR_GOAL_ACTIONS="bash" \
behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
