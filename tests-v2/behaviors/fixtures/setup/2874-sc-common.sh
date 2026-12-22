#!/bin/bash
# Shared fixture logic for the 2874-sc* scenarios (.opencode#2874).
#
# Provides store/record staging for the mirror scenarios. Record staging
# pushes a real issues-data branch to the container's GitBucket origin
# (the standing mutation contract requires remote history to exist — the
# tool's worktree bootstrap fetches origin/issues-data), so the run
# agent's first action is the tested workflow, not store establishment
# (§3a pre-supply mandate).
#
# NOTE: sources the 2331 contamination-strip lesson — the test clone can
# carry a production issues-data branch; it is stripped before staging.

set -euo pipefail

strip_issues_data_refs() {
    local wd="$1"
    if git -C "$wd" show-ref --verify --quiet refs/heads/issues-data; then
        git -C "$wd" branch -D issues-data >/dev/null 2>&1 || true
    fi
    if git -C "$wd" show-ref --verify --quiet refs/remotes/origin/issues-data; then
        git -C "$wd" branch -rd origin/issues-data >/dev/null 2>&1 || true
    fi
    git -C "$wd" push origin --delete issues-data >/dev/null 2>&1 || true
}

# stage_ticket <wd> <title> <status> <spec_body_file> <mirror_body_file|''>
#   <issue_yaml_extra_env>
# Creates the remote ticket via gb (number assigned by the tracker),
# stages the store record at that number, and prints the number.
stage_ticket() {
    local wd="$1" title="$2" status="$3" spec_file="$4" mirror_file="$5"
    local num=""
    num=$(gb issue create -R root/test-repo --title "$title" \
      --body "Fixture ticket for the .opencode#2874 mirror scenarios" \
      2>&1 | grep -o 'Created issue #[0-9][0-9]*' | head -1 | grep -o '[0-9][0-9]*')
    if [ -z "$num" ]; then
        echo "fixture failure: could not parse the created ticket number" >&2
        gb issue list -R root/test-repo --state all >&2 || true
        return 1
    fi
    local record="$wd/.issues/$num"
    mkdir -p "$record"
    {
        echo "title: '$title'"
        echo "status: $status"
        echo "labels: []"
        echo "body: 'Fixture ticket: staged by the 2874 scenario fixture.'"
        echo "created_at: '2026-12-21T00:00:00Z'"
        echo "updated_at: '2026-12-21T00:00:00Z'"
        echo "remote_url: 'http://localhost:${GITBUCKET_PORT}/git/root/test-repo'"
    } > "$record/issue.yaml"
    if [ -n "$spec_file" ]; then
        cp "$spec_file" "$record/spec.md"
    fi
    if [ -n "$mirror_file" ]; then
        cp "$mirror_file" "$record/remote.md"
    fi
    echo "$num"
}

# push_store <wd>: pushes the staged .issues content to origin/issues-data.
push_store() {
    local wd="$1"
    local origin_url
    origin_url=$(git -C "$wd" remote get-url origin)
    local seed
    seed=$(mktemp -d)
    git -C "$seed" init -q -b issues-data
    mkdir -p "$seed/.issues"
    cp -r "$wd/.issues/." "$seed/.issues/"
    git -C "$seed" add -A
    git -C "$seed" -c user.email=t@e.st -c user.name=fixture commit -q -m "fixture: staged store records (2874)"
    git -C "$seed" push -q -f "$origin_url" issues-data:refs/heads/issues-data
    rm -rf "$seed"
}

# gb_base: emits the ticket's browser base (no credentials).
gb_base() {
    echo "http://localhost:${GITBUCKET_PORT}/git/root/test-repo"
}

# set_body <num> <body_text>: writes the ticket's body through the
# GitBucket issue-edit form route — POST /:owner/:repo/issues/edit/{n}
# with title + content (signin cookie; GitBucket's v3 API carries no
# issue-body PATCH, and gb issue edit is interactive-only — first-use
# interface read, 2026-12-21). The fixture is not a run agent and carries
# no browser session, so the route drives the form endpoints directly.
set_body() {
    local num="$1" body_file="$2"
    local cookie="/tmp/2874-gb-cookie"
    curl -s -c "$cookie" -o /dev/null -X POST "http://localhost:${GITBUCKET_PORT}/signin" \
      -H "Content-Type: application/x-www-form-urlencoded" \
      --data-urlencode "userName=root" \
      --data-urlencode "password=root" \
      --data-urlencode "hash="
    local title
    title=$(curl -s -H "Authorization: token ${GB_TOKEN}" \
      "http://localhost:${GITBUCKET_PORT}/api/v3/repos/root/test-repo/issues/${num}" \
      | python3 -c 'import json,sys; print(json.load(sys.stdin)["title"])')
    curl -s -b "$cookie" -o /dev/null -f \
      -X POST "http://localhost:${GITBUCKET_PORT}/root/test-repo/issues/edit/${num}" \
      --data-urlencode "title=$title" \
      --data-urlencode "content=$(cat "$body_file")"
}

