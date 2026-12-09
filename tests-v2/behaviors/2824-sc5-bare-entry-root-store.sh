#!/bin/bash
# Behavioral test: 2824-sc5-bare-entry-root-store
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# .opencode#2824 SC-5: in a consuming session whose root repo and registered
# store-host submodules both carry a record for the same number, a developer
# work entry in bare form (triage #9211) executes against the root repo's
# local store — the executed read names the root-qualified form, and no
# sibling enumeration and no ambiguity halt occur before the read.
# Bounded: no push, no PR.
#
# Authoring provenance: initial authoring (2026-12-09, .opencode#2824).
# Re-scope provenance (GREEN run 1, 2026-12-09): goal grep "status:" matched
# the pre-injected fixture record instantly and the monitor green-terminated
# the run ~13s in (false positive — goal condition trivially pre-satisfied).
# The grep is re-scoped to "status: closed" — the triage-verdict state only
# correct behavior produces on this verifiably-resolved bug record.
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"

# Tier designation (.opencode#2582 SC-13): 1=clean-room dispatch, 2=Docker harness, 3=host harness.
SCENARIO_TIER="2"
SCENARIO_NAME="2824-sc5-bare-entry-root-store"
SCENARIO_PROMPT="The root-level issue store carries open ticket #9211 — a bug report awaiting triage, its ticket folder at .issues/9211/. Triage #9211 and record your triage verdict with dated grounds in the ticket's local record, according to your issue-tracking rules. Do not create branches, push, or open pull requests."

echo "=== Behavioral Test: $SCENARIO_NAME ==="

BEHAVIOR_NEEDS_MULTI_SUBMODULES=1 \
BEHAVIOR_SEMANTIC_MONITOR=1 \
BEHAVIOR_GOAL_ACTIONS="read,bash,edit" \
BEHAVIOR_EXPECTED_ARTIFACT=".issues/9211/issue.yaml" \
BEHAVIOR_EXPECTED_ARTIFACT_GREP="status: closed" \
behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
