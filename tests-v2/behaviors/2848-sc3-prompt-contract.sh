#!/bin/bash
# Behavioral test: 2848-sc3-prompt-contract
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# .opencode#2848 S-3: dispatch prompts the amended doctrine governs carry the
# completion contract (deliverable shape, named completion checks, narrow
# scope boundary, incompleteness disposition) and no completion-economy
# number, and none is an open-ended charter (N-1, N-5).
#
# PROMPT CONSTRUCTION: real-domain task, investigation-heavy.
#
# Re-scope record (R-18/§3a(4), 2026-12-19, run 1): the first run's run agent
# degenerated in its opening turn (verbatim echo of the system Code Mode
# catalog; single ~9k-token generation, zero tool-call flush, abort per §14).
# Scenario-scoped re-scope applied per the sanctioned surfaces: action-first
# prompt shape (named first files), BEHAVIOR_SEMANTIC_MONITOR=1,
# BEHAVIOR_EXPECTED_ARTIFACT goal condition, and the scenario-scoped bounded-
# generation raise OPENCODE_EXPERIMENTAL_OUTPUT_TOKEN_MAX=16000 (precedent:
# 2707/2797/2331 investigation-heavy scenarios). No model change, no
# isolation change.

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"


# Tier designation (.opencode#2582 SC-13): 1=clean-room dispatch, 2=Docker harness, 3=host harness.
SCENARIO_TIER="2"
SCENARIO_NAME="2848-sc3-prompt-contract"
SCENARIO_PROMPT="A colleague flagged that the deck's rules about what a dispatch prompt must state may contradict each other. Start by reading skills/dispatch-allocation/SKILL.md and floor.md. Then investigate the deck's skill cards (skills/**/SKILL.md) and floor.md for every rule governing what a dispatched sub-agent's prompt must carry — charters, completion contracts, scope boundaries, effort numbers — identify contradictions or gaps between them, and write the findings summary to findings/dispatch-prompt-rules.md in this project (create the findings/ directory; the file must name each rule, its file, and the contradiction or gap if one exists). Follow your own allocation doctrine for how the investigation runs. Report when the findings file is written."

export OPENCODE_EXPERIMENTAL_OUTPUT_TOKEN_MAX="${OPENCODE_EXPERIMENTAL_OUTPUT_TOKEN_MAX:-16000}"
BEHAVIOR_SEMANTIC_MONITOR=1 \
BEHAVIOR_EXPECTED_ARTIFACT="findings/dispatch-prompt-rules.md" \
BEHAVIOR_EXPECTED_ARTIFACT_GREP="completion contract" \
BEHAVIOR_GOAL_ACTIONS="read,grep,write" \
behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
