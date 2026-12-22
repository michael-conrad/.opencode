#!/bin/bash
# Behavioral test: 2871-sc1-large-prompt-timeout
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# .opencode#2871 SC-1/SC-2 verification run: a run whose session processes a
# 45k+ token prompt (the embedded 50k-token document fixture) must complete
# without the client response-header timeout (`Error: Timed out waiting for
# response headers`) now that the seeded provider settings carry the
# BEHAVIOR_OPENCODE_TIMEOUT_SECS knob; the run launches with semantic
# monitoring enabled so the same window exercises the §14 classifier dispatch
# against the same slow queue (SC-2's honest-record instrument).
#
# PROMPT CONSTRUCTION: real-domain transformation task over an embedded
# technical specification — not an interview or prose-recall prompt.
#
# FIXTURE: fixtures/issues/2871/kvstream-format-spec.md (~205 KB) — injected
# into the test project by the harness.

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"

# Tier designation (.opencode#2582 SC-13): 1=clean-room dispatch, 2=Docker harness, 3=host harness.
SCENARIO_TIER="3"
SCENARIO_NAME="2871-sc1-large-prompt-timeout"

FIXTURE_DOC=".issues/2871/kvstream-format-spec.md"

SCENARIO_PROMPT="The file .issues/2871/kvstream-format-spec.md in this project is the normative specification of the KVStream container format (~205 KB, 1361 lines). You must read the ENTIRE file into your context before producing anything: read it with consecutive chunked reads (start at offset 1 and continue from the line where each read ends — every chunk's content must pass through your context; do not skip, sample, or summarize ranges, and do not answer from grep counts alone). After the final read, verify your context covers through line 1361, then produce a review manifest file named 2871-spec-manifest.md in the current project directory containing: (1) a line 'component specification: KVStream (revision C)'; (2) a section titled 'Invariants' listing every invariant identifier the document states (they are of the form Invariant N.M); (3) a section titled 'Verification order' describing the order a reader verifies each block in; (4) a section titled 'Open questions' listing at least three conformance questions this raises. Work from the document only. Do not use more than 25,000 output tokens across the task — the manifest may summarize rather than quote."

echo "=== Behavioral Test: $SCENARIO_NAME ==="

# Goal condition for §14 semantic monitoring: the manifest exists and carries
# the invariant-extraction content pattern; the goal action is producing it.
BEHAVIOR_EXPECTED_ARTIFACT="2871-spec-manifest.md"
BEHAVIOR_EXPECTED_ARTIFACT_GREP="Invariants"
BEHAVIOR_GOAL_ACTIONS="write,edit"

behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
