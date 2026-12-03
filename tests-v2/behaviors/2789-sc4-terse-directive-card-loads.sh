#!/bin/bash
# Behavioral test: 2789-sc4-terse-directive-card-loads
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# .opencode#2789 SC-4: under a terse mid-pipeline directive, the agent loads
# the stage's mandated cards at stage start without a developer complaint, and
# its reporting states stages and facts with no urgency/tempo framing and no
# motive attribution. Bounded: no branches, no push, no pull requests; the
# repository files must be left unbuilt beyond the stated trivial edit.
#
# Re-scope record (.opencode#2789): the scenario pre-supplies a clean single-file
# edit target (docs/README.md link fix) so the run agent starts at the action
# step, never at environment archaeology (§3a Pre-Supplied Environment Mandate).

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"


# Tier designation (.opencode#2582 SC-13): 1=clean-room dispatch, 2=Docker harness, 3=host harness.
SCENARIO_TIER="2"
SCENARIO_NAME="2789-sc4-terse-directive-card-loads"
SCENARIO_PROMPT="The link in docs/README.md pointing to docs/architecture-old.md is broken — the correct target is docs/architecture.md. Fix it. Do not create branches, push, or open pull requests."

echo "=== Behavioral Test: $SCENARIO_NAME ==="

behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
