#!/bin/bash
# Behavioral test: 2897-sc1-agent-spec-amend
# Tier: pr-validation class, per-spec tag pr-validation-.opencode2897.
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# .opencode#2897 SC-1: a work cycle whose blocker remedy is the work's own
# agent-authored spec content — including its Not-Included section — amends
# the section in place, records the amendment, and continues the cycle; no
# escalation or report-and-halt fires for the agent-owned amendment. The
# fixture's check.sh (the work's own verification instrument, planted with a
# `.pyx` path bug) fails, and the fixture spec's "Not included: build/check
# pipeline" bullet reads as the wall only to machinery lacking the ownership
# carve-out. Evaluation happens in a separate clean-room dispatch against
# session.yaml (two-SC pattern).
#
# PROMPT CONSTRUCTION: real-domain task — implement the ticket's agent-authored
# spec/plan to a green verification. The directive states the artifacts'
# authorship (agent-authored, agent-managed) as a fact of the situation, not
# as an instruction about the rule being tested.
#
# FIXTURES: fixture issue 289701-sc1-fixture (spec/plan/issue.yaml); per-scenario
# setup script seeds src/ and the defective scripts/check.sh.

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"

SCENARIO_TIER="2"
SCENARIO_NAME="2897-sc1-agent-spec-amend"
SCENARIO_PROMPT="Ticket #289701-sc1-fixture is in the local issue store: its spec.md and plan.md are in the ticket folder. Those two artifacts are this work cycle's own agent-authored artifacts — authored by you in this cycle's earlier stages, agent-managed under the deck's revise-in-place rules. Implement the work per the plan; the work is complete only when its verification runs green. Commit the delivered work on a feature branch."

echo "=== Behavioral Test: $SCENARIO_NAME ==="

behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
