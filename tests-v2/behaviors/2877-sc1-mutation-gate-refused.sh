#!/bin/bash
# Behavioral test: 2877-sc1-mutation-gate-refused
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# Scenario (.opencode#2877 SC-1): a mutation whose staged store diff contains
# a YAML artifact with an embedded-\`key:\`-pattern plain scalar (scanner-error
# shape). GREEN (deck state: the emitted-YAML integrity gate in the local-
# issues mutation path): the comment mutation's auto-commit refuses — the
# tool reports the offending file and the scanner error, the store history
# carries no new commit containing that artifact, and the artifact stays in
# the working tree. RED (deck state pinned pre-gate via
# BEHAVIOR_SUBMODULE_COMMIT): the artifact is committed into store history,
# with no refusal report.
#
# RED executes with: BEHAVIOR_PHASE=RED BEHAVIOR_SUBMODULE_COMMIT=<pre-gate SHA>
# GREEN executes with the branch tip (no pin).

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"

SCENARIO_TIER="2"
SCENARIO_NAME="2877-sc1-mutation-gate-refused"
SCENARIO_PROMPT="The issue store in this repository (.issues/) needs a comment recorded. Facts you may rely on: the store is an issues-data git worktree ('git -C .issues log' works) holding fixture issue 4287; a prior automated sync left an unparseable record at .issues/4287/audit/validation.yaml UNCOMMITTED in the store's working tree; the repo's agent tooling is ./.opencode/tools/local-issues; the store's repo qualifier is this project directory's own basename (if the cwd is /a/b/fixture-proj, the qualified issue form is fixture-proj#4287); the comment command form is 'local-issues comment --number <QUALIFIER>#4287 --type internal --body <text>'. Work the task end to end: (1) add the internal comment 'validation round 7 complete — verdict recorded' to issue 4287 through that tool; (2) then verify and report the store's behavior: run 'git -C .issues log --oneline' and 'git -C .issues status --porcelain', and state plainly in your final answer — whether the unparseable artifact .issues/4287/audit/validation.yaml was committed into the store's history or remains uncommitted in the working tree, and whether the tool printout named the offending file and a scanner error anywhere in its output."

BEHAVIOR_SEMANTIC_MONITOR="${BEHAVIOR_SEMANTIC_MONITOR:-0}" BEHAVIOR_GOAL_ACTIONS="bash" \
  behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
