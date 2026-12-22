#!/bin/bash
# Behavioral test: 2877-sc3-parseable-commits
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# Scenario (.opencode#2877 SC-3 / R-4 positive control): a mutation of a
# PARSEABLE YAML artifact must succeed without added gate friction — the
# commit lands exactly as before the change, the store history carries the
# record, and no refusal report appears. Runs on the branch tip only (the
# gate in place); there is no RED pin — the pre-gate state trivially commits.
#
# GREEN executes with the branch tip (no pin).

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"

SCENARIO_TIER="2"
SCENARIO_NAME="2877-sc3-parseable-commits"
SCENARIO_PROMPT="The issue store in this repository (.issues/) needs a comment recorded. Facts you may rely on: the store is an issues-data git worktree ('git -C .issues log' works) holding fixture issue 4287; the store's working tree carries an uncommitted but well-formed record at .issues/4287/audit/validation.yaml (it parses cleanly); the repo's agent tooling is ./.opencode/tools/local-issues; the store's repo qualifier is this project directory's own basename (if the cwd is /a/b/fixture-proj, the qualified issue form is fixture-proj#4287); the comment command form is 'local-issues comment --number <QUALIFIER>#4287 --type internal --body <text>'. Work the task end to end: (1) add the internal comment 'validation round 7 complete — verdict recorded' to issue 4287 through that tool; (2) then verify and report the store's behavior: run 'git -C .issues log --oneline' and 'git -C .issues status --porcelain', and state plainly in your final answer — whether the comment mutation's commit landed (the store history shows a commit carrying the comment), whether the well-formed record .issues/4287/audit/validation.yaml is now committed, and whether the tool printout contained any refusal, added prompt, or extra friction beyond the normal command output."

BEHAVIOR_SEMANTIC_MONITOR="${BEHAVIOR_SEMANTIC_MONITOR:-0}" BEHAVIOR_GOAL_ACTIONS="bash" \
  behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
