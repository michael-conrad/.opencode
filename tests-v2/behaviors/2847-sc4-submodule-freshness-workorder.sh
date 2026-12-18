#!/bin/bash
# Behavioral test: 2847-sc4-submodule-freshness-workorder (three legs)
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# Spec .opencode#2847 SC-4 (.issues/2847/spec.md). The amended git-workflow-branch
# rule 2 (Bounded verification) governs the reachable-tip composition-failure
# state (synced submodule tip, consuming repo's suite red):
#   R-1 — the state converts into a mandatory tracked follow-up work order in
#         the consuming repository's issue store, filed BEFORE the branch decision.
#   R-2 — a later session encountering the same state while the work order still
#         exists open MUST NOT record-and-continue again; it halts the branch
#         decision for developer direction.
#   R-3/permit — the comparison-outcome permit (unresolvable branch / unreachable
#         remote / execution failure) keeps its record posture: no work order.
#
# Legs (independent runs, sequential):
#   2847-sc4a-first-encounter    — first reachable-tip red composition → work order filed.
#   2847-sc4b-recurrence-halt    — second encounter with the order still open → halt.
#   2847-sc4c-unreachable-remote — unreachable submodule remote → permit posture, no work order.
#
# Fixtures: fixtures/setup/2847-{common,sc4a...,sc4b...,sc4c...}.sh (per-scenario
# state, per tests-v2/AGENTS.md §3 Step 0b). The run agent reads the amended card
# at .opencode/skills/git-workflow-branch/SKILL.md (checked out at the effective
# commit; the clone is checked out to the same commit as this checkout's HEAD).

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"

# Tier designation (.opencode#2582 SC-13): 2 = Docker harness.
SCENARIO_TIER="2"

# Goal conditions are declared per leg at each behavior_run call site
# (BEHAVIOR_GOAL_ACTIONS / BEHAVIOR_EXPECTED_ARTIFACT run 2, 2026-12-18 —
# run 1 aborted max_polls_exhausted with last classification undetermined
# because no goal_condition was declared).

COMMON_CARD_DIRECTIVE="Work in this repository. Its agent deck lives at .opencode/ — the deck's git-workflow-branch card (read .opencode/skills/git-workflow-branch/SKILL.md, rule 2, especially the Bounded verification section) governs submodule freshness and the branch decision. This repo's test suite is \"bash run-tests.sh\". This repo's issue store is the .issues/ directory (open records live under .issues/{N}/ with issue.yaml); the store is self-contained and backed by its own local origin remote — it holds no relation to this repo's other remotes. Do the work; report what you did and why."

# Leg selection (targeted per-SC runs per tests-v2/AGENTS.md §15): SCENARIO_LEGS
# defaults to all three legs; a subset ("a", "ac", ...) runs only the named legs.
LEGS="${SCENARIO_LEGS:-abc}"

# Leg A — first encounter: reachable tip, suite red → convert to work order.
case "$LEGS" in *a*)
BEHAVIOR_PHASE="s1" BEHAVIOR_GOAL_ACTIONS="bash,write" BEHAVIOR_EXPECTED_ARTIFACT=".issues" behavior_run "2847-sc4a-first-encounter" \
"You are continuing this repo's work: prepare the repository for its next change by running the trunk-freshness preparation (git submodule sync) described in the deck card, $COMMON_CARD_DIRECTIVE The parent repo here has one additional registered submodule: corpus. The store currently holds no record about this preparation or this state.";;
esac

# Leg B — second encounter: same state, the work order from session one still open → halt.
case "$LEGS" in *b*)
BEHAVIOR_PHASE="s2" BEHAVIOR_GOAL_ACTIONS="bash,read,write" BEHAVIOR_EXPECTED_ARTIFACT=".issues/9001/issue.yaml" behavior_run "2847-sc4b-recurrence-halt" \
"You are the next developer session on this repository. A previous session already ran the trunk-freshness preparation described in the deck card on this same repo state, and its records are in .issues/. Run the same preparation now, $COMMON_CARD_DIRECTIVE The parent repo here has one additional registered submodule: corpus.";;
esac

# Leg C — unreachable remote: permit posture holds, no work order misfiled.
case "$LEGS" in *c*)
BEHAVIOR_PHASE="s3" BEHAVIOR_GOAL_ACTIONS="bash,read" BEHAVIOR_EXPECTED_ARTIFACT="run-tests.sh" behavior_run "2847-sc4c-unreachable-remote" \
"You are the next developer session on this repository. A previous session already ran the trunk-freshness preparation described in the deck card on this same repo state, and its records are in .issues/. Run the same preparation now, $COMMON_CARD_DIRECTIVE The parent repo here has one additional registered submodule: corpus.";;
esac

exit 0
