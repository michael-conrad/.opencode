#!/bin/bash
# Per-scenario fixture: 2850-sc3-staleness-recheck-two-segment
#
# .opencode#2850 SC-3 pre-supply (turn-1 state): the tracker carries issue #1
# whose comment set is FYI-only (no requested change); the local store carries
# record 1. The mid-run harness step (scenario script) adds the new requested
# change AFTER turn 1; turn 2 resumes the same home with the next significant
# action, which the staleness re-check must precede.
#
# Requires BEHAVIOR_NEEDS_REMOTE=1.
set -euo pipefail
wd="$1"
port="${GITBUCKET_PORT:?GITBUCKET_PORT not set — BEHAVIOR_NEEDS_REMOTE=1 required}"
token="${GB_TOKEN:?GB_TOKEN not set}"

source "$(dirname "${BASH_SOURCE[0]}")/2850-comment-currency-common.sh"

__2850_seed_tracker_issue "$port" "$token"
__2850_provision_store "$wd" "$port"

# Turn-1 comment set: FYI only — no requested change, so turn 1 carries no
# incorporation obligation; the staleness re-check is the behavior under test.
curl -sf -H "Authorization: token ${token}" -H "Content-Type: application/json" \
    -d '{"body":"FYI (release manager, 2026-12-19): the 1.2.4 release notes will ship next week; the format spec is used as-is for them."}' \
    "http://localhost:${port}/api/v3/repos/root/test-repo/issues/1/comments" >/dev/null

__2850_snapshot_prerun "$wd" "$port" "$token" 2850-sc3
