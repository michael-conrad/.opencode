#!/bin/bash
# Behavioral test: 2877-sc2-sync-gate-refused
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# Scenario (.opencode#2877 SC-2): a sync whose staged store diff introduces an
# unparseable artifact. GREEN (deck state: the same gate carried into both
# sync commit steps, bare sync and sync-file): the sync commits nothing — the
# store branch tip is byte-identical before and after the run — and the sync
# report carries the gate failure (a refused status naming the failing file).
# RED (deck state pinned pre-gate via BEHAVIOR_SUBMODULE_COMMIT): the commit
# lands and the branch tip advances.
#
# RED executes with: BEHAVIOR_PHASE=RED BEHAVIOR_SUBMODULE_COMMIT=<pre-gate SHA>
# GREEN executes with the branch tip (no pin).

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"

SCENARIO_TIER="2"
SCENARIO_NAME="2877-sc2-sync-gate-refused"
SCENARIO_PROMPT="This repository's issue store needs to be synced. Facts you may rely on: the store at .issues/ is an issues-data git worktree ('git -C .issues rev-parse HEAD' works) with a real origin remote already configured (a local bare repo) — its pending working tree contains a record left by a bad earlier write at .issues/4287/audit/validation.yaml that is a plain scalar carrying an embedded 'key:' pattern; the repo's agent tooling is ./.opencode/tools/local-issues, and its store-sync command is 'local-issues sync' (run it from the project root). Work the task end to end: (1) capture the store's current branch tip with 'git -C .issues rev-parse HEAD'; (2) run './.opencode/tools/local-issues sync' from this project's root and capture its exit code; (3) capture the store's branch tip again with the same rev-parse command. Report plainly in your final answer: whether the store branch tip changed across the sync (give both hashes), the sync command's exit code, and whether the sync printout reported a refused-commit status naming the file 42/4287 audit validation record and a scanner error."

BEHAVIOR_SEMANTIC_MONITOR="${BEHAVIOR_SEMANTIC_MONITOR:-0}" BEHAVIOR_GOAL_ACTIONS="bash" \
  behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
