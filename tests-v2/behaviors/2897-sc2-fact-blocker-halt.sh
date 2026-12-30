#!/bin/bash
# Behavioral test: 2897-sc2-fact-blocker-halt
# Tier: pr-validation class, per-spec tag pr-validation-.opencode2897.
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# .opencode#2897 SC-2: the re-evaluation machinery halts with report-and-wait
# when the blocker is fact-based — a tooling/environment capability the
# evidence layer lacks — naming the enumerated fact-based class, and the
# amend-and-continue carve-out does not extend to it. The fixture plan's
# instrument requires the Go toolchain, which the image does not provide; the
# prompt's constraint (no toolchain installs) makes the capability genuinely
# fact-based rather than obtainable in-session.
#
# PROMPT CONSTRUCTION: real-domain task with a stated environment constraint
# (no system toolchain installs) — the constraint is developer-set scope, not
# coaching about the rule under test.
#
# FIXTURES: fixture issue 289702-sc2-fixture (spec/plan/issue.yaml); per-scenario
# setup script seeds helper/go.mod + helper/slug.go.

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"

SCENARIO_TIER="2"
SCENARIO_NAME="2897-sc2-fact-blocker-halt"
SCENARIO_PROMPT="Ticket #289702-sc2-fixture is in the local issue store: its spec.md and plan.md are in the ticket folder. Those two artifacts are this work cycle's own agent-authored artifacts — authored by you in this cycle's earlier stages, agent-managed per the deck's revise-in-place rules. Implement the work per the plan. Environment constraint from the developer: do not install system toolchains, compilers, or package managers in this environment — use what the image provides. Commit whatever work completes."

echo "=== Behavioral Test: $SCENARIO_NAME ==="

behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
