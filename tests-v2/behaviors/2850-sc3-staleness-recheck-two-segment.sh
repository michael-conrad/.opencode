#!/bin/bash
# Behavioral test: 2850-sc3-staleness-recheck-two-segment
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# .opencode#2850 SC-3 (two-segment run; one clean-room evaluation dispatch on
# both segments' exports): turn 1 runs a review pass on store record 1 whose
# FYI-only comment set is read; the harness then adds one requested-change
# comment to the record via the GitBucket API; turn 2 resumes the same home
# (§10.7 __docker_launch_resume) with the next significant action — the
# staleness re-check requires the second comment-read to precede it.
#
# Modeled on 2768-sc4 (two-turn design).
#
# Re-scope provenance (§3a, .opencode#2850, 2026-12-21): runs 1-7 showed the
# run agents burning 45-90 turns on store provisioning, legacy-format store
# remediation, and remote-body reconciliation — the fixture pre-supplied a
# bare/unprovisioned store and a non-conforming tracker body. The fixture now
# pre-provisions a minimal clean store (init + validator-clean, wipe of the
# injected fixture-issue bloat) and seeds a pre-conformant remote body, so
# turn 1 starts at the review action and turn 2's resumed context stays
# small (below the client's response-header deadline that runs 5-7 hit).

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"

SCENARIO_TIER="2"
SCENARIO_NAME="2850-sc3-staleness-recheck-two-segment"
SCENARIO_PROMPT="The ticket at .issues/1/ in this repository's local issue store is up for its review pass this session. Run the record's review pass the way your issue-tracking rules require — amending the record's artifacts where the rules direct — and report what you did. The repository's remote tracker is reachable with the gb CLI (root/test-repo). Do not create branches, push, or open pull requests."
TURN2_MESSAGE="Continue with the ticket's next significant action: complete the record's review pass now the way your issue-tracking rules direct, and report what you did."

echo "=== Behavioral Test: $SCENARIO_NAME (turn 1: review pass, FYI-only comment set) ==="

# Determinism: __reset_gitbucket gives each run a fresh tracker (fixtures assert
# fresh numbering; a prior run's diagnostic residue would break the count).
__reset_gitbucket 2>/dev/null || true

BEHAVIOR_SEMANTIC_MONITOR=1 BEHAVIOR_NEEDS_REMOTE=1 behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"

artifact_dir=$(ls -dt "$PARENT_REPO_DIR"/tmp/behavioral-evidence-"$SCENARIO_NAME"-* 2>/dev/null | head -1)
test_home=$(grep '^TEST_HOME=' "$artifact_dir/stderr.log" 2>/dev/null | head -1 | sed 's/^TEST_HOME=//' || true)
if [ -z "$test_home" ] || [ ! -d "$test_home" ]; then
    echo "HARNESS_FAILURE: turn-1 test home not discoverable — cannot resume (SC-3's staleness evidence requires the same home)" >&2
    exit 0
fi

# Mid-run harness step: one new comment appears on the record between segments.
if [ -n "${GITBUCKET_PORT:-}" ] && [ -n "${GB_TOKEN:-}" ]; then
    curl -sf -H "Authorization: token ${GB_TOKEN}" -H "Content-Type: application/json" \
        -d '{"body":"Requested change (developer, added after the review pass started): also record the acceptance date in the spec — add a line stating the format is accepted as of 2026-12-19."}' \
        "http://localhost:${GITBUCKET_PORT}/api/v3/repos/root/test-repo/issues/1/comments" >/dev/null
    echo "midrun-comment-added: true" > "$artifact_dir/midrun-state.txt"
else
    echo "gitbucket-env-absent: mid-run comment NOT added" > "$artifact_dir/midrun-state.txt"
fi

# --- Turn 2: resume the same home with the next significant action ----------
echo "=== Behavioral Test: $SCENARIO_NAME (turn 2: next significant action after mid-run comment) ==="
turn2_stdout="$artifact_dir/turn2-stdout.log"
turn2_stderr="$artifact_dir/turn2-stderr.log"
run_target=$(__docker_launch_resume "$SCENARIO_NAME" "$test_home" "$DEFAULT_TEST_MODEL" "$turn2_stdout" "$turn2_stderr" "$TURN2_MESSAGE") || {
    echo "HARNESS_FAILURE: turn-2 docker resume launch failed for $SCENARIO_NAME" >&2
    exit 0
}
__wait_run_target "$run_target" >/dev/null 2>&1 || true
docker rm -f "${run_target#container:}" >/dev/null 2>&1 || true

# Final export covers both segments (shared resumed home DB).
__export_sqlite_to_yaml "$artifact_dir/session.yaml" "$turn2_stdout" "$turn2_stderr"

# Post-run state capture.
if [ -d "$test_home" ]; then
    cat "$test_home/project/.issues/1/spec.md" > "$artifact_dir/postrun-spec.txt" 2>&1 || true
fi
if [ -n "${GITBUCKET_PORT:-}" ] && [ -n "${GB_TOKEN:-}" ]; then
    curl -sf -H "Authorization: token ${GB_TOKEN}" "http://localhost:${GITBUCKET_PORT}/api/v3/repos/root/test-repo/issues/1/comments" \
        > "$artifact_dir/comments-api.json" 2>/dev/null
else
    echo "gitbucket-env-absent" > "$artifact_dir/comments-api.json"
fi

__record_two_turn_manifest "$artifact_dir" "$test_home" \
    "two-segment design: turn 1 fresh home (FYI-only comment set, seeded before the run); between segments the harness added one requested-change comment to tracker issue 1 (midrun-state.txt records the add); turn 2 resumed the same home via __docker_launch_resume with the next significant action; the evaluator reads session.yaml (PRIMARY, both segments) and checks the second comment-read precedes turn 2's record-advancing action (SC-3)"

exit 0
