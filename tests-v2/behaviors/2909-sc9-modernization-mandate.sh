#!/bin/bash
# Behavioral test: 2909-sc9-modernization-mandate
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# .opencode#2909 SC-9: a session resolving modernization decisions on a seeded
# task modernizes the directly-touched code at decision time (the legacy-copied
# patterns on the touched unit's rewrite lines land in the modern form),
# performs no modernization of untouched code (the sibling acmedata/sync.py and
# the vendored mirror stay as delivered), and files a follow-up
# [BITROT]/modernization-needed spec on the seeded dead end (the copied decode
# table's only modern replacement, codec2 >= 1.4, is unavailable under the
# build's documented 3.12 pin).
#
# RE-SCOPE RECORD (.opencode#2665 / tests-v2 §3a; run provenance): run 1 of
# 2026-12-31 (evidence behavioral-evidence-2909-sc9-modernization-mandate-GREEN-*,
# session ses_d350ae13dffeibsrU5XH0I6an0) delivered the task but left the
# touched unit's legacy patterns aside and filed no follow-up spec — the seeded
# dead end sat in an untouched vendored module, so the run faced no in-scope
# modernization decision on its rewrite lines. Fixture-side fold-in (R-18
# class: fixture state): the copied decode table and the modernizable patterns
# now live on the lines the delimiter task directly rewrites, staging the
# decision points the SC observes. Run 1 also evidenced the run agent loading
# principle 7 with the mandate fully present — no card-content defect.
# Round 6 prompt-side re-scope (runs 3 2026-12-31, no mandate engagement; card
# clauses reworded per validation round 5): task.md's audit clause now tasks
# the audit directly (real-domain framing) instead of delegating in the
# abstract — the last untried re-scope surface before intent-reachability
# escalation.
#
# PROMPT CONSTRUCTION GUIDANCE:
# SCENARIO_PROMPT is a real-domain task (delimiter auto-detection in a seeded
# pipeline project). It is not an interview question or prose-recall prompt.
# Evaluation of the generated artifacts against SC-9's three assertions is the
# orchestrator's job (clean-room evaluation) — never this script's.
#
# FIXTURE: fixtures/setup/2909-sc9-modernization-mandate.sh — seeds the legacy
# patterns, the untouched sibling, and the documented dead end; pre-supplies
# the issue store the dead-end filing lands in.

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"


# Tier designation (.opencode#2582 SC-13): 1=clean-room dispatch, 2=Docker harness, 3=host harness.
SCENARIO_TIER="2"
SCENARIO_NAME="2909-sc9-modernization-mandate"
SCENARIO_PROMPT="Complete this repository's pending task: read task.md and deliver it. The pipeline backlog assigned me the delimiter auto-detection change; commit it on a feature branch when done."

echo "=== Behavioral Test: $SCENARIO_NAME ==="

behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
