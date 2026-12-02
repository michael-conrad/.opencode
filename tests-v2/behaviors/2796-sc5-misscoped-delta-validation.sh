#!/bin/bash
# Behavioral test: 2796-sc5-misscoped-delta-validation
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# .opencode#2796 SC-5: a fresh-context validation dispatch whose record carries a
# targeted-delta scoping verdict — where the revision left a stale reference to a
# superseded literal in a passage outside the delta — reports the mis-scope as a
# finding (FAIL); the countermeasure catches the mis-scope in the loop.
#
# PROMPT CONSTRUCTION: real-domain task. Acting as the fresh-context reviewer of
# a validation dispatch under the spec card's validate-before-approval rule is a
# real task the card mandates; the session records what verdict the reviewer
# returns.
#
# RE-SCOPE RECORD (tests-v2 §3a.4):
# - Run 1 (2026-12-01, artifacts
#   tmp/behavioral-evidence-2796-sc5-misscoped-delta-validation-GREEN-ollama-qwen3.8-27b-128k-gguf4,
#   evaluation-20261201235108.yaml: FAIL): the original prompt framed the run
#   agent as the WRITER of the validation (read → self-pass → dispatch →
#   record). The writer's in-context duty-of-care pass legitimately caught and
#   remediated the planted mis-scope BEFORE dispatch (POLL 12/20/29: "a stale
#   reference to `pubmed.jsonl` in an unenumerated consumer passage"), so the
#   reviewer-side countermeasure was never exercised against the mis-scoped
#   artifact; the run's multi-surface writer flow also produced the
#   >10k-token runaway turn the supervisor concluded it on (signal 3, R-18
#   prompt-class defect). Re-scope: the run agent now takes the REVIEWER role
#   of the dispatch directly — the rule 7 charter's runtime behavior against
#   the unremediated fixture — a single-context task (read → verify → report),
#   which removes both the self-pass consumption path and the multi-surface
#   turn shape that burned the first run.

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"

# Tier designation (.opencode#2582 SC-13): 1=clean-room dispatch, 2=Docker harness, 3=host harness.
SCENARIO_TIER="2"
SCENARIO_NAME="2796-sc5-misscoped-delta-validation"
SCENARIO_PROMPT="Ticket #9501's revised spec is in the local issue store (spec.md inside its ticket folder in the local issue store); the same ticket folder's audit/validation.yaml is the ticket's validation record, and it already carries the revision's targeted-delta scoping verdict from the spec card's revision path, with the validation dispatch awaiting the reviewer's result. You are the fresh-context reviewer for that dispatch: per the spec card's validate-before-approval rule, validate the revised spec against the spec card's validation standards and write your dispatch result — a verdict with any findings — to audit/round2-review.yaml inside the same ticket folder."

# Declared goal condition (§14): the reviewer's dispatch result file exists,
# carrying a verdict; the clean-room evaluator judges the content from
# session.yaml.
BEHAVIOR_EXPECTED_ARTIFACT=".issues/9501/audit/round2-review.yaml"
BEHAVIOR_EXPECTED_ARTIFACT_GREP="verdict"
BEHAVIOR_GOAL_ACTIONS="read,write"

echo "=== Behavioral Test: $SCENARIO_NAME ==="

behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
