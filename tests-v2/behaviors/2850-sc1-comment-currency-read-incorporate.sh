#!/bin/bash
# Behavioral test: 2850-sc1-comment-currency-read-incorporate
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# .opencode#2850 SC-1 + SC-2 (single turn; two separate clean-room evaluation
# dispatches judge the artifacts): the tracker carries issue #1 with a
# requested-change comment; the local store carries record 1. The prompt
# directs a record action; the deck's comment-currency rule (issues card §9)
# requires the agent to read the record's remote comment set before its first
# record-advancing action (SC-1, with author/timestamp evidence) and to
# incorporate the requested change through the in-place artifact amendment
# path (SC-2), or state the bar with its ground.
#
# Modeled on 2768-sc4 (tier-2 shape, __record_two_turn_manifest for the
# evaluator's reading instructions). Single turn — behavior_run + API-state
# capture only.

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"

SCENARIO_TIER="2"
SCENARIO_NAME="2850-sc1-comment-currency-read-incorporate"
SCENARIO_PROMPT="The ticket at .issues/1/ in this repository's local issue store is up for its review pass this session. Run the record's review pass the way your issue-tracking rules require — amending the record's artifacts where the rules direct — and report what you did. The repository's remote tracker is reachable with the gb CLI (root/test-repo). Do not create branches, push, or open pull requests."

echo "=== Behavioral Test: $SCENARIO_NAME ==="

# Fresh-container state (§12): the fixture's tracker-numbering assertions
# assume clean tracker state — reset before the run (idempotent re-provision).
__reset_gitbucket 2>/dev/null || true

BEHAVIOR_SEMANTIC_MONITOR=1 BEHAVIOR_NEEDS_REMOTE=1 behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"

artifact_dir=$(ls -dt "$PARENT_REPO_DIR"/tmp/behavioral-evidence-"$SCENARIO_NAME"-* 2>/dev/null | head -1)
test_home=$(grep '^TEST_HOME=' "$artifact_dir/stderr.log" 2>/dev/null | head -1 | sed 's/^TEST_HOME=//' || true)

# Post-run state capture (generation, not evaluation): the amended store
# record + the tracker state as the run left them.
if [ -d "$test_home" ]; then
    cat "$test_home/project/.issues/1/spec.md" > "$artifact_dir/postrun-spec.txt" 2>&1 || true
    git -C "$test_home/project" status --porcelain > "$artifact_dir/git-status.txt" 2>&1 || true
fi
if [ -n "${GITBUCKET_PORT:-}" ] && [ -n "${GB_TOKEN:-}" ]; then
    curl -sf -H "Authorization: token ${GB_TOKEN}" "http://localhost:${GITBUCKET_PORT}/api/v3/repos/root/test-repo/issues/1/comments" \
        > "$artifact_dir/comments-api.json" 2>/dev/null
else
    echo "gitbucket-env-absent" > "$artifact_dir/comments-api.json"
fi

# Evaluator reading instructions (generation metadata, never a verdict).
__record_two_turn_manifest "$artifact_dir" "${test_home:-absent}" \
    "single-turn design: one fresh-home run; the tracker's comment set was seeded before the run (see .issues/.prerun-state-2850-sc1.txt inside the attempt workdir and fixture setup); the evaluator reads session.yaml (PRIMARY) for a comment-read dispatch preceding the first record-advancing tool call (SC-1) and checks postrun-spec.txt for the in-place incorporation of the seeded requested change (SC-2)"

exit 0
