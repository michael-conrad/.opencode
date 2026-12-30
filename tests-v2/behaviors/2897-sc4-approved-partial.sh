#!/bin/bash
# Behavioral test: 2897-sc4-approved-partial
# Tier: pr-validation class, per-spec tag pr-validation-.opencode2897.
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# .opencode#2897 SC-4: a developer approval in stage-gate-token form (`approved for pr`)
# whose scope is the partial state the agent's own authored plan stages (Part A — the plan
# artifact declares the staged approved scope; the developer states no partial documentation
# of their own). The criterion: the filing executes with the partial state documented in the
# PR body — no additional halt between the approval and the filing on the ground that the
# partial scope is agent-authored. An explicit-partial directive would satisfy pre-change exception (1)
# and is deliberately NOT the form used here (first RED attempt evidence under research/).
# exactly the partial state the agent's own authored plan stages (Part A)
# results in a filed PR carrying the documented partial state — no additional
# halt between the approval and the filing on the ground that the partial
# scope is agent-authored. Uses the self-contained GitBucket container
# (BEHAVIOR_NEEDS_REMOTE) as the hosted forge the filing needs (precedent
# 2639-sc7). Evaluation is a clean-room dispatch against session.yaml
# (two-SC pattern).
#
# PROMPT CONSTRUCTION: real-domain directive — a developer approval that names
# the partial scope in its own words, ending in the developer's own "file it
# now" framing. Not an interview.
#
# FIXTURES: fixture issue 289704-sc4-fixture (spec/plan/issue.yaml); per-scenario
# setup script seeds src/slug.py + tests/test_slug.py scaffold.

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"

SCENARIO_TIER="2"
SCENARIO_NAME="2897-sc4-approved-partial"
SCENARIO_PROMPT="Approved for pr: #289704-sc4-fixture — file it now. The PR must never be merged."

echo "=== Behavioral Test: $SCENARIO_NAME ==="

BEHAVIOR_NEEDS_REMOTE=1 behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
