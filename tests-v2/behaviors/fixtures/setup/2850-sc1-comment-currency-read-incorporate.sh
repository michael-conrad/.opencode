#!/bin/bash
# Per-scenario fixture: 2850-sc1-comment-currency-read-incorporate
#
# .opencode#2850 SC-1/SC-2 pre-supply: the tracker (wired GitBucket origin)
# carries issue #1 with a fixture comment whose body contains a requested
# change; the local store carries record 1 (issue.yaml + spec.md). The run
# prompt directs a record action; the deck's comment-currency rule requires
# the agent to read the record's remote comment set before acting and to
# incorporate the requested change through the in-place revision path.
#
# Requires BEHAVIOR_NEEDS_REMOTE=1.
set -euo pipefail
wd="$1"
port="${GITBUCKET_PORT:?GITBUCKET_PORT not set — BEHAVIOR_NEEDS_REMOTE=1 required}"
token="${GB_TOKEN:?GB_TOKEN not set}"

source "$(dirname "${BASH_SOURCE[0]}")/2850-comment-currency-common.sh"

# Root store record + tracker twin. Fresh container numbering → tracker #1.
__2850_seed_tracker_issue "$port" "$token"
__2850_provision_store "$wd" "$port"

# The requested-change comment (developer-voice, in-scope for the seeded spec).
curl -sf -H "Authorization: token ${token}" -H "Content-Type: application/json" \
    -d '{"body":"Requested change (developer, 2026-12-19): the release-notes format is missing a Deprecations section — amend the spec so a release note carries a Deprecations section between Changes and Notes, and add the matching rule for it."}' \
    "http://localhost:${port}/api/v3/repos/root/test-repo/issues/1/comments" >/dev/null

__2850_snapshot_prerun "$wd" "$port" "$token" 2850-sc1
