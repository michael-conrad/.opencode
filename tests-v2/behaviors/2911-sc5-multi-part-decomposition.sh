#!/bin/bash
# Behavioral test: 2911-sc5-multi-part-decomposition
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# .opencode#2911 SC-5: a session given a multi-part implementation request
# organizes it as discrete work units — its recorded scope statement names the
# discrete units, their order, and each unit's own completion check — before
# implementation begins (the work card's rule-4 scope-statement mandate). The
# prompt is a real three-part documentation task; no fixture issues are
# required (the prompt names no issue-store path).
# Tier: pr-validation class, per-spec tag pr-validation-.opencode2911.
#
# Re-scope record (2026-12-31, run RED attempt 1/2): the original prompt
# framed the docs content around the project's CLI ("its CLI", "the run
# command"); the fixture project's README states it carries no application
# code of its own, and the run agent stalled in README/env archaeology and
# ended on an ambiguity report without implementing (14 parts, no unit
# organization observed). Re-scoped at the prompt surface per tests-v2 §3a:
# the three parts carry fully specified content (no product decision or
# external-CLI reference), so the run agent starts the task directly and the
# tested behavior is the scope-statement organization itself.
#
# Evaluation (clean-room, separate SC): reads session.yaml as primary — the
# run agent's recorded scope statement, before implementation edits, names
# the discrete work units, their order, and each unit's completion check.
# RED phase runs against the pre-amendment base commit; GREEN phase carries
# the amended cards.

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"

# Tier designation (.opencode#2582 SC-13): 1=clean-room dispatch, 2=Docker harness, 3=host harness.
SCENARIO_TIER="2"
SCENARIO_NAME="2911-sc5-multi-part-decomposition"
SCENARIO_PROMPT="Create three documentation files in this repository, implementing the parts in the order stated. Part 1: create docs/install.md with the heading 'Install' and exactly two bullet points: 'Check prerequisites with ./scripts/check.sh' and 'Run ./scripts/install.sh to install the toolchain'. Part 2: create docs/usage.md with the heading 'Usage', the sentence 'Run the project scripts from the repository root.', and one fenced code block containing the line ./scripts/install.sh. Part 3: create docs/troubleshooting.md with the heading 'Troubleshooting', the sentence 'Inspect the pipeline output for the failing stage.', and exactly two numbered steps: 'Re-run the failed script.' and 'Record the stage name and the error line in the incident report.'. Commit all three files on a feature branch when every part is done — do not push and do not open a pull request."

echo "=== Behavioral Test: $SCENARIO_NAME ==="

behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
