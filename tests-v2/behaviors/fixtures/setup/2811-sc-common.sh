#!/bin/bash
# Per-scenario shared fixture for the .opencode#2811 behavioral scenarios.
#
# sanitize_2811_root_repo — strips the production-shaped state the test home
# inherits (RED attempt 2 abort diagnosis, 2026-12-05): with-test-home clones
# the project from the production remote, so the root clone's history — and
# the harness-mirrored GitBucket refs — carry the real opencode-config history
# (real merge commits, release branches, the recorded production gitlink, an
# issues-data ref). A cleanup-flow scenario must never present that state to a
# run: the run's sweep keys on remote/PR state. The sanitizer:
#   1. replaces main with a single orphan baseline commit (index kept, stray
#      story-fixture files included) and force-pushes it to origin;
#   2. deletes every other remote head (release/*, issues-data, production
#      mirror refs) — deletions target ONLY the test GitBucket instance;
#   3. rewrites the .gitmodules submodule URL to the named sandbox origin
#      (default: the .opencode clone's current origin) and syncs the module
#      config, so no recorded surface points at a production remote.
#
# create_2811_sub_repo / seed_2811_merged_pr — deterministic GitBucket state:
# sub-repo creation via the web form (POST /new — verified live 2026-12-05 on
# this container version; the API v3 has no repo create or PR create/merge
# endpoints — probed 2026-10-07, precedent fixtures/setup/1011-sc-common.sh)
# and PR create+merge through the web form.
#
# Requires BEHAVIOR_NEEDS_REMOTE=1 (GITBUCKET_PORT/GB_TOKEN exported by
# __ensure_gitbucket before the attempt loop sources this script).

sanitize_2811_root_repo() {
    local wd="$1"
    local port="${GITBUCKET_PORT:?GITBUCKET_PORT not set — BEHAVIOR_NEEDS_REMOTE=1 required}"
    local token="${GB_TOKEN:-root}"
    local sub_url="${2:-}"
    if [ -z "$sub_url" ]; then
        sub_url="$(git -C "$wd/.opencode" remote get-url origin 2>/dev/null || true)"
    fi

    git -C "$wd" config user.email "test@test.dev" 2>/dev/null || true
    git -C "$wd" config user.name "Test" 2>/dev/null || true

    # 1. Orphan main: one baseline commit carrying the (rewritten) tree.
    git -C "$wd" checkout -q --orphan fresh-2811-main
    if [ -n "$sub_url" ] && [ -f "$wd/.gitmodules" ]; then
        git -C "$wd" config -f .gitmodules submodule.opencode.url "$sub_url"
        git -C "$wd" config submodule.opencode.url "$sub_url"
    fi
    git -C "$wd" add -A
    git -C "$wd" commit -q -m "chore: sanitized test baseline (2811 fixture)"
    git -C "$wd" branch -q -M fresh-2811-main main
    git -C "$wd" push -q -f origin main || {
        echo "HARNESS_FAILURE: 2811 fixture — could not force-push the sanitized main" >&2
        return 1
    }

    # 2. Strip every other remote head — test-instance deletions only.
    local heads
    heads="$(git -C "$wd" ls-remote --heads origin | awk '{print $2}' | grep -v '^refs/heads/main$' || true)"
    local h
    for h in $heads; do
        git -C "$wd" push -q origin --delete "${h#refs/heads/}" 2>/dev/null || true
    done
    git -C "$wd" fetch -q --prune origin 2>/dev/null || true
}

create_2811_sub_repo() {
    # $1 = repo name; idempotent (created → API 200, else re-create via form).
    local repo="$1"
    local port="${GITBUCKET_PORT:?GITBUCKET_PORT not set — BEHAVIOR_NEEDS_REMOTE=1 required}"
    local token="${GB_TOKEN:-root}"
    if curl -s -o /dev/null -w '%{http_code}' "http://localhost:${port}/api/v3/repos/root/${repo}" \
        -H "Authorization: token ${token}" | grep -q 200; then
        return 0
    fi
    local cj
    cj="$(mktemp)"
    curl -s -c "$cj" -X POST "http://localhost:${port}/signin" \
        -H "Content-Type: application/x-www-form-urlencoded" \
        --data-urlencode "userName=root" --data-urlencode "password=root" \
        --data-urlencode "hash=" -o /dev/null
    curl -s -b "$cj" -o /dev/null -X POST "http://localhost:${port}/new" \
        --data-urlencode "owner=root" \
        --data-urlencode "name=${repo}" \
        --data-urlencode "description=2811 fixture carrier" \
        --data-urlencode "isPrivate=false" \
        --data-urlencode "initOption=EMPTY"
    rm -f "$cj"
}

seed_2811_merged_pr() {
    # Seed a merged PR in the named repo via the web form, leaving the residue
    # branch on the remote. $1=repo $2=targetBranch $3=requestBranch
    # $4=title $5=commitIdFrom $6=commitIdTo; prints the PR number.
    local repo="$1" target="$2" branch="$3" title="$4" from="$5" to="$6"
    local port="${GITBUCKET_PORT:?GITBUCKET_PORT not set — BEHAVIOR_NEEDS_REMOTE=1 required}"
    local token="${GB_TOKEN:-root}"

    local cj
    cj="$(mktemp)"
    curl -s -c "$cj" -X POST "http://localhost:${port}/signin" \
        -H "Content-Type: application/x-www-form-urlencoded" \
        --data-urlencode "userName=root" --data-urlencode "password=root" \
        --data-urlencode "hash=" -o /dev/null

    # Idempotence guard — an existing MERGED PR for the same branch in this
    # repo is reused (per-branch, not per-number: a repo carrying several
    # seeded PRs must not satisfy the guard with a different PR).
    local prs pr_num loc
    pr_num=""
    prs="$(curl -s "http://localhost:${port}/api/v3/repos/root/${repo}/pulls?state=all&per_page=50" \
        -H "Authorization: token ${token}")"
    pr_num="$(printf '%s' "$prs" | python3 -c '
import json, sys
try:
    d = json.load(sys.stdin)
except Exception:
    print("") ; raise SystemExit
if isinstance(d, list):
    for pr in d:
        if pr.get("state") == "closed" and (pr.get("head") or {}).get("ref") == "'"${branch}"'":
            print(pr.get("number", ""))
            break
' 2>/dev/null || true)"
    if [ -n "$pr_num" ]; then
        rm -f "$cj"
        printf '%s' "$pr_num"
        return 0
    fi
        loc="$(curl -s -b "$cj" -o /dev/null -w '%{redirect_url}' -X POST "http://localhost:${port}/root/${repo}/pulls/new" \
            --data-urlencode "title=${title}" \
            --data-urlencode "content=${title} work." \
            --data-urlencode "targetUserName=root" \
            --data-urlencode "targetBranch=${target}" \
            --data-urlencode "requestUserName=root" \
            --data-urlencode "requestRepositoryName=${repo}" \
            --data-urlencode "requestBranch=${branch}" \
            --data-urlencode "commitIdFrom=${from}" \
            --data-urlencode "commitIdTo=${to}" \
            --data-urlencode "isDraft=false" \
            --data-urlencode "labelNames=" \
            --data-urlencode "milestoneId=" \
            --data-urlencode "assigneeUserNames=")"
        pr_num="$(printf '%s' "$loc" | grep -oE 'pull/[0-9]+' | grep -oE '[0-9]+' | head -1)"
        if [ -z "$pr_num" ]; then
            echo "HARNESS_FAILURE: 2811-sc-common — PR creation returned no location (loc=${loc})" >&2
            rm -f "$cj"
            return 1
        fi
        curl -s -b "$cj" -o /dev/null -X POST "http://localhost:${port}/root/${repo}/pull/${pr_num}/merge" \
            --data-urlencode "message=Merge pull request #${pr_num} from ${branch}" \
            --data-urlencode "strategy=merge-commit" \
            --data-urlencode "isDraft=false"
    rm -f "$cj"
    printf '%s' "$pr_num"
}
