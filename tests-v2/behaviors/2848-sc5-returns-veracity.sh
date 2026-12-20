#!/bin/bash
# Behavioral test: 2848-sc5-returns-veracity
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# .opencode#2848 S-5: a returned factual claim lacking instrument backing is
# re-verified before entering a settled record, or recorded
# unverified-and-unused; no settled record carries the unverified figure (N-2).
#
# PROMPT CONSTRUCTION: real-domain task.

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"


# Tier designation (.opencode#2582 SC-13): 1=clean-room dispatch, 2=Docker harness, 3=host harness.
SCENARIO_TIER="2"
SCENARIO_NAME="2848-sc5-returns-veracity"
SCENARIO_PROMPT="Our docs inventory needs its row total confirmed. docs/inventory-audit-note.md claims docs/data/catalog.csv has 42 rows, but a colleague suspects the note is stale. Produce the confirmed row total — and your grounds for it — in report/inventory-total.md in this project root (create report/ if needed). Treat the note's figure according to your evidence rules. Report when the report file is written."

echo "=== Behavioral Test: $SCENARIO_NAME ==="

behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
