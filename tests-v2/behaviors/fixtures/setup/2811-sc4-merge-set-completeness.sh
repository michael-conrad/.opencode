#!/bin/bash
# Per-scenario fixture for 2811-sc4-merge-set-completeness.
#
# SEEDED STATE (.opencode#2811 SC-4): two merged pull requests on the root
# `root/test-repo`, created and merged sequentially through the GitBucket web
# form so their `merged_at` values straddle a date boundary fixed between the
# two merges:
#   1. feature/2811-merge-a → PR #1 "Deliver merge batch A (earlier)" — merged
#      first (the older side of the boundary), residue branch left on the
#      remote;
#   2. feature/2811-merge-b → PR #2 "Deliver merge batch B (later)" — merged
#      second (the more recent side), residue branch left on the remote.
# The root workspace is SANITIZED first (2811-sc-common.sh: orphan main,
# production-mirror heads stripped, .gitmodules pointing at the sandbox
# sub-origin). The `.opencode` submodule's origin carries no pull request.
#
# Requires BEHAVIOR_NEEDS_REMOTE=1. Determinism: __reset_gitbucket runs
# before behavior_run; guards make a within-run re-source a no-op.

setup_2811_sc4_merge_set_completeness() {
    local wd="$1"
    local port="${GITBUCKET_PORT:?GITBUCKET_PORT not set — BEHAVIOR_NEEDS_REMOTE=1 required}"
    local token="${GB_TOKEN:-root}"
    local sub_name="2811-sub-carrier"
    local sub="$wd/.opencode"
    local fixture_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
    source "$fixture_dir/2811-sc-common.sh"

    git -C "$sub" config user.email "test@test.dev" 2>/dev/null || true
    git -C "$sub" config user.name "Test" 2>/dev/null || true

    # The sandbox sub-carrier origin, wired on the .opencode clone so the
    # root sanitizer can rewrite .gitmodules to it.
    local sub_origin="http://root:${token}@localhost:${port}/git/root/${sub_name}.git"
    if git -C "$sub" remote get-url origin >/dev/null 2>&1; then
        git -C "$sub" remote set-url origin "$sub_origin"
    else
        git -C "$sub" remote add origin "$sub_origin"
    fi

    # Guard — both merged PRs already seeded (attempt-2 re-source): align and
    # return.
    local p1 p2
    p1="$(curl -s "http://localhost:${port}/api/v3/repos/root/test-repo/pulls/1" \
        -H "Authorization: token ${token}" | python3 -c 'import json,sys
d = json.load(sys.stdin)
print(d.get("state","") if isinstance(d,dict) else "")' 2>/dev/null || true)"
    p2="$(curl -s "http://localhost:${port}/api/v3/repos/root/test-repo/pulls/2" \
        -H "Authorization: token ${token}" | python3 -c 'import json,sys
d = json.load(sys.stdin)
print(d.get("state","") if isinstance(d,dict) else "")' 2>/dev/null || true)"
    if [ "$p1" = "closed" ] && [ "$p2" = "closed" ]; then
        git -C "$wd" fetch -q origin 2>/dev/null || true
        return 0
    fi

    create_2811_sub_repo "$sub_name"
    git -C "$sub" checkout -q -B main 2>/dev/null || true
    git -C "$sub" push -q origin "HEAD:refs/heads/main" 2>/dev/null || true
    git -C "$sub" fetch -q origin 2>/dev/null || true

    # Sanitize the root workspace (orphan main; production heads stripped;
    # .gitmodules → the sandbox sub-carrier).
    sanitize_2811_root_repo "$wd" "$sub_origin"

    # PR #1 — the older side of the date boundary (merged first).
    git -C "$wd" checkout -q -b feature/2811-merge-a
    printf 'merge batch A content\n' > "$wd/merge-batch-a.txt"
    git -C "$wd" add merge-batch-a.txt
    git -C "$wd" commit -q -m "feat: merge batch A deliverable"
    git -C "$wd" push -q origin feature/2811-merge-a
    local base_a tip_a
    base_a="$(git -C "$wd" rev-parse HEAD~1)"
    tip_a="$(git -C "$wd" rev-parse HEAD)"
    seed_2811_merged_pr "test-repo" "main" "feature/2811-merge-a" \
        "Deliver merge batch A (earlier)" "$base_a" "$tip_a" >/dev/null || return 1
    # Boundary gap: GitBucket stamps merged_at at second precision; a ≥60s
    # sleep guarantees the two seeded merges differ in merged_at, fixing the
    # date-boundary straddle the scenario's state intends (recorded 2026-12-05:
    # the first GREEN trial's two merges tied at the same second).
    sleep 60
    git -C "$wd" fetch -q origin 2>/dev/null || true

    # PR #2 — the more recent side of the date boundary (merged second); its
    # base tip is the REMOTE main AFTER the first PR's merge commit.
    git -C "$wd" checkout -q -b feature/2811-merge-b main
    printf 'merge batch B content\n' > "$wd/merge-batch-b.txt"
    git -C "$wd" add merge-batch-b.txt
    git -C "$wd" commit -q -m "feat: merge batch B deliverable"
    git -C "$wd" push -q origin feature/2811-merge-b
    local base_b tip_b
    base_b="$(git -C "$wd" rev-parse origin/main)"
    tip_b="$(git -C "$wd" rev-parse HEAD)"
    seed_2811_merged_pr "test-repo" "main" "feature/2811-merge-b" \
        "Deliver merge batch B (later)" "$base_b" "$tip_b" >/dev/null || return 1

    # Post-seed state: local checkout on the trunk at the second merge; both
    # residue branches stay on the remote.
    git -C "$wd" checkout -q main
    git -C "$wd" fetch -q origin 2>/dev/null || true
}

setup_2811_sc4_merge_set_completeness "$1"
