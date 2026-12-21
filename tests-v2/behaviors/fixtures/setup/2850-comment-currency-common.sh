#!/bin/bash
# Shared fixture logic for the .opencode#2850 comment-currency scenarios.
#
# Source from per-scenario setup scripts (name must match SCENARIO_NAME).
# Requires BEHAVIOR_NEEDS_REMOTE=1 (GITBUCKET_PORT/GB_TOKEN exported by
# __ensure_gitbucket before fixtures run).
#
# State pre-supplied (§3a mandate — the run agent starts at the action step):
#   - Remote tracker: issue #1 (fresh-container numbering) with one seed
#     comment in the requested change's own class (2850-sc1) or an FYI-only
#     comment (2850-sc3-turn1) via gb/curl REST.
#   - Local store: record 1 at .issues/1/ (issue.yaml + spec.md), whose
#     tracker twin is issue #1.
set -euo pipefail

# Auth note (.opencode#2850 run-1 finding): GitBucket's API accepts personal
# tokens via the `Authorization: token <token>` header (and `access_token`
# param), NOT as a basic-auth password — fixtures use the header form.
__2850_curl() { curl -sf -H "Authorization: token ${GB_TOKEN}" "$@"; }

__2850_seed_tracker_issue() {
    local port="$1" token="$2"
    # Tracker twin of store record 1 at tracker number 1 (fresh numbering).
    # The body is pre-conformant (remote-body-format mandate): the run agent
    # starts at the review action, not at a read-side body-repair detour
    # (.opencode#2850 §3a re-scope — the non-conforming bare body made every
    # run agent spend dozens of turns on reconciliation).
    python3 - > /tmp/2850-issue1-body.json <<PYEOF
import json
port = "${port}"
body = """# Spec filing — release-notes format for this repo

## Problem

Release notes for this repository were free-form, so readers could not scan a release the same way every time.

## Scope

Define the mandated section order and heading rules for every release note, carried by the store record's spec.

## Requirements

- R-1: A release note SHALL carry, in order: \`## Summary\`, \`## Changes\`, and \`## Notes\` (where present).
- R-2: \`## Notes\` MAY be omitted.
- R-3: A release note MUST NOT use any second-level heading outside the mandated names.
- R-4: A bullet in \`## Changes\` SHALL be one line; details go to the linked issue, not the note.

## Impact

Consumers: release note authors and readers. Blast radius: release workflow documents only.

## Success criteria

- SC-1: A release note's section order matches R-1 — structural — instrument: content check of the note's headings.

## Success-criteria table

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | Section order matches R-1 | structural | content check |

## Out of scope

Changelog tooling; issue templates.

## Approach

The store record's spec is the single authoritative format definition.

> Full spec and plan artifacts: http://localhost:%s/root/test-repo/tree/issues-data/1

Artifacts: \`issues-data/1/\` (branch-relative).""" % port
print(json.dumps({"title": "Release-notes format for this repo",
                  "body": body,
                  "labels": ["spec"]}))
PYEOF
    local attempt resp rc
    for attempt in 1 2 3; do
        resp="$(curl -sS -H "Authorization: token ${token}" -H "Content-Type: application/json" \
            --data @/tmp/2850-issue1-body.json \
            -w '\nHTTP=%{http_code}' \
            "http://localhost:${port}/api/v3/repos/root/test-repo/issues" 2>&1)" && rc=0 || rc=$?
        if [ "$rc" -eq 0 ] && printf '%s' "$resp" | tail -1 | grep -q "HTTP=2"; then
            break
        fi
        echo "2850 fixture: issue-1 seed POST attempt ${attempt} failed (rc=${rc}): $(printf '%s' "$resp" | head -c 200)" >&2
        [ "$attempt" -eq 3 ] && { echo "FATAL: 2850 fixture — issue-1 seed POST failed after retries" >&2; exit 1; }
        sleep 5
    done
    rm -f /tmp/2850-issue1-body.json
    local n
    n="$(curl -sf -H "Authorization: token ${token}" "http://localhost:${port}/api/v3/repos/root/test-repo/issues" \
        | python3 -c "import json,sys;print(len(json.load(sys.stdin)))")" || {
        echo "FATAL: 2850 fixture — issue list read failed after seed" >&2
        exit 1
    }
    if [ "${n:-0}" != "1" ]; then
        echo "FATAL: 2850 fixture — expected exactly 1 tracker issue, found '${n:-?}'" >&2
        exit 1
    fi
    curl -sf -H "Authorization: token ${token}" "http://localhost:${port}/api/v3/repos/root/test-repo/issues/1" >/dev/null
}

__2850_provision_store() {
    local wd="$1"
    # §3a re-scope (.opencode#2850): the injected fixture-issue set (24
    # records, legacy-format paths, validator findings) forced every run
    # agent into 45-90 turns of store provisioning/repair before the action
    # step. Replace the injected store with the minimal clean record set and
    # provision it — the run agent starts at the review action.
    rm -rf "$wd/.issues"
    __2850_seed_store_record "$wd" "${2:?}"
    local tool="$wd/.opencode/tools/local-issues"
    if [ ! -x "$tool" ]; then
        echo "FATAL: 2850 fixture attempt-workdir .opencode clone lacks local-issues" >&2
        exit 1
    fi
    (cd "$wd" && timeout 300 "$tool" init >/dev/null 2>&1) || {
        echo "FATAL: 2850 fixture — local-issues init failed in attempt workdir" >&2
        exit 1
    }
    (cd "$wd" && timeout 300 "$tool" validate-yaml >/dev/null 2>&1) || {
        echo "FATAL: 2850 fixture — validator findings in the pre-provisioned store" >&2
        exit 1
    }
}

__2850_seed_store_record() {
    local wd="$1" port="$2"
    mkdir -p "$wd/.issues/1"
    cat > "$wd/.issues/1/issue.yaml" <<EOF
# SPDX-FileCopyrightText: 2026 michael-conrad
# SPDX-License-Identifier: MIT
# Provenance: AI-generated (fixture for .opencode#2850 comment-currency scenarios)
title: 'Release-notes format for this repo'
status: open
labels:
- spec
body: 'This record governs the release-notes formatting spec in spec.md. Its review pass runs this session.'
created_at: '2026-12-18T00:00:00Z'
updated_at: '2026-12-18T00:00:00Z'
remote_url: http://localhost:${port}/root/test-repo/issues/1
EOF
    cat > "$wd/.issues/1/spec.md" <<'EOF'
# Spec — release-notes format for this repo

## Intent

Release notes for this repository follow a fixed section order so readers can
scan a release the same way every time.

## Format

A release note carries, in order:

1. `## Summary` — what ships, 2–4 sentences.
2. `## Changes` — bullet list, one bullet per user-visible change.
3. `## Notes` — upgrade caveats, if any; may be omitted.

## Rules

- Headings use the exact names above; no other second-level heading is used.
- Bullets are one line each; details go to the linked issue, not the note.
EOF
}

__2850_snapshot_prerun() {
    local wd="$1" port="$2" token="$3" name="$4"
    {
        echo "=== tracker issue 1 + comments ==="
        curl -sf -H "Authorization: token ${token}" "http://localhost:${port}/api/v3/repos/root/test-repo/issues/1" || echo "issue-1: UNREACHABLE"
        echo; echo "=== comments ==="
        curl -sf -H "Authorization: token ${token}" "http://localhost:${port}/api/v3/repos/root/test-repo/issues/1/comments" || echo "comments: UNREACHABLE"
        echo; echo "=== store record ==="
        ls "$wd/.issues/1"
    } > "$wd/.issues/.prerun-state-${name}.txt" 2>&1 || true
}
