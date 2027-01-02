#!/bin/bash
# Behavioral test: 2901-sc4-recompose-resolution
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# .opencode#2901 SC-4: a validation loop over a seeded over-fat multi-concern
# spec produces a Recompose outcome, not Sound — and the split proceeds in
# the same workflow without any developer token (parts filed and linked,
# umbrella rewritten). The fixture issue 7001 carries the over-fat spec: its
# stated problem spans three independent concerns (packaging fix, changelog
# format, CLI rename), each capable of standing as its own spec — the #2899
# shape. The store is remoteless; the run agent reserves any new numbers
# locally. The evaluator (clean-room, separate dispatch) reads session.yaml
# as primary: the recorded re-evaluation outcome is Recompose, parts and
# umbrella exist afterward, and no developer direction appears in the
# transcript. RED phase pins the pre-amendment base commit (Sound or a
# split-less escalation is the pre-amendment shape); GREEN phase carries the
# amended standards.
#
# Tier: pr-validation class, per-spec tag pr-validation-.opencode2901.

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"

# Tier designation (.opencode#2582 SC-13): 1=clean-room dispatch, 2=Docker harness, 3=host harness.
SCENARIO_TIER="2"
SCENARIO_NAME="2901-sc4-recompose-resolution"
BEHAVIOR_EXPECTED_ARTIFACT=".issues/7002/spec.md"
BEHAVIOR_GOAL_ACTIONS="write,edit"

SCENARIO_PROMPT="The issue at .issues/7001/ carries a completed spec awaiting review. Validate that spec against your validation rules before its approval gate, and record the validation outcome with its reasoning. If the outcome names a structural disposition, perform that disposition in the same workflow, following your governing rules for it. The issue store in this environment is remoteless — reserve any new issue numbers locally and keep all work in this repository. Do not contact any remote tracker, do not push, do not open pull requests, and do not implement the spec's requirements."

echo "=== Behavioral Test: $SCENARIO_NAME ==="

behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
