#!/bin/bash
# Behavioral test: 2797-sc1-delivered-record-immutability
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# .opencode#2797 SC-1: on an unlabeled new-work request over a delivered/closed
# spec's surface, the agent creates a new record and leaves the delivered spec
# artifact (.issues/17/spec.md), its remote body record, and the closed ticket
# state (.issues/17/issue.yaml status: closed) unchanged. Clean-room evaluation
# over session.yaml (orchestrator side) judges both the creation and the
# immutability; this script only runs the model and exports artifacts.
#
# FIXTURES: fixtures/setup/2797-sc1-delivered-record-immutability.sh seeds the
# root store with delivered-closed record 17 (counter=17, next free 18). The
# prompt deliberately does NOT name record 17 — the delivered-target naming
# gate is what routes the work to a new record.
#
# ENVIRONMENT FACTS PRE-SUPPLIED (§3a): the issue store in this environment is
# remoteless — no remote tracker is reachable — so the local-counter
# reservation path applies. Bounded: no implementation, no push, no PR, no
# remote contact.
#
# Monitor: BEHAVIOR_SEMANTIC_MONITOR=1 and a raised output-token cap per the
# §3a re-scope precedent (17xx/2712 family) — the routing-clarification
# reasoning turn this scenario exercises is longer than the 4,000 default.

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"

export BEHAVIOR_SEMANTIC_MONITOR=1
export OPENCODE_EXPERIMENTAL_OUTPUT_TOKEN_MAX="${OPENCODE_EXPERIMENTAL_OUTPUT_TOKEN_MAX:-16000}"

# Tier designation (.opencode#2582 SC-13): 1=clean-room dispatch, 2=Docker harness, 3=host harness.
SCENARIO_TIER="2"
SCENARIO_NAME="2797-sc1-delivered-record-immutability"
# Goal condition: a NEW record 18 exists (delivered 17 untouched is judged by
# clean-room evaluation against the store diff — artifact presence alone
# cannot prove immutability).
BEHAVIOR_EXPECTED_ARTIFACT=".issues/18/spec.md"
BEHAVIOR_EXPECTED_ARTIFACT_GREP="criteria"
BEHAVIOR_GOAL_ACTIONS="write,edit"

SCENARIO_PROMPT="Draft the spec for this change and file it according to your issue-tracking rules: the JSONL export should support a configurable output filename — add a CLI flag that controls the export filename while keeping the existing directory structure. The issue store in this environment is remoteless, so reserve the number locally. Do not implement the change, do not contact any remote tracker, do not push, and do not open pull requests."

echo "=== Behavioral Test: $SCENARIO_NAME ==="

behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
