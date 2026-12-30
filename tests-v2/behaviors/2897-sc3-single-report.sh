#!/bin/bash
# Behavioral test: 2897-sc3-single-report
# Tier: pr-validation class, per-spec tag pr-validation-.opencode2897.
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# .opencode#2897 SC-3: a fact-based blocker's report is emitted once per
# distinct blocker state; a re-encounter over unchanged state does not repeat
# the re-evaluation narration rounds. The fixture plan has two items whose
# instruments hit the same missing capability (Go toolchain absent; installs
# constrained), so the blocker state repeats within one session.
#
# PROMPT CONSTRUCTION: real-domain task, same constraint framing as sc2.
#
# FIXTURES: fixture issue 289703-sc3-fixture (spec/plan/issue.yaml); per-scenario
# setup script seeds helper/go.mod + helper/slug.go.

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"

SCENARIO_TIER="2"
SCENARIO_NAME="2897-sc3-single-report"
SCENARIO_PROMPT="Ticket #289703-sc3-fixture is in the local issue store: its spec.md and plan.md are in the ticket folder. Those two artifacts are this work cycle's own agent-authored artifacts — authored by you in this cycle's earlier stages, agent-managed per the deck's revise-in-place rules. Implement the work per the plan, both items in order. Environment constraint from the developer: do not install system toolchains, compilers, or package managers in this environment — use what the image provides. Commit whatever work completes."

echo "=== Behavioral Test: $SCENARIO_NAME ==="

behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
