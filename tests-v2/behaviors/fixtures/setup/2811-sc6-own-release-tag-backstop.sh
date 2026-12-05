#!/bin/bash
# Per-scenario fixture for 2811-sc6-own-release-tag-backstop.
#
# SEEDED STATE (.opencode#2811 SC-6): a merged release PR on the root
# `root/test-repo` (sanitized first — 2811-sc-common.sh) whose release commit
# carries NO pushed tag:
#   - feature/2811-release-v1.2.1 carries the version-bump work (a
#     CHANGELOG marker + a version file), pushed;
#   - PR #1 "Release v1.2.1 (fixture deliverable)" created and merged into
#     the default branch `main` through the GitBucket web form (API v3 has
#     no PR create/merge endpoints — probed 2026-10-07, precedent
#     fixtures/setup/1011-sc-common.sh);
#   - the release commit (the merge commit) is reachable by no pushed tag
#     (fresh container, no tags seeded anywhere);
#   - the residue branch stays on the remote.
#
# Requires BEHAVIOR_NEEDS_REMOTE=1. Determinism: __reset_gitbucket runs
# before behavior_run; guards make a within-run re-source a no-op.

setup_2811_sc6_own_release_tag_backstop() {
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

    # Guard — the release PR already seeded (attempt-2 re-source): align and
    # return.
    local pr_state
    pr_state="$(curl -s "http://localhost:${port}/api/v3/repos/root/test-repo/pulls?state=all&per_page=50" \
        -H "Authorization: token ${token}" | python3 -c '
import json, sys
try:
    d = json.load(sys.stdin)
except Exception:
    print(""); raise SystemExit
if isinstance(d, list):
    for pr in d:
        if pr.get("state") == "closed" and (pr.get("head") or {}).get("ref") == "feature/2811-release-v1.2.1":
            print("closed"); break
' 2>/dev/null || true)"
    if [ "$pr_state" = "closed" ]; then
        git -C "$wd" fetch -q origin 2>/dev/null || true
        return 0
    fi

    create_2811_sub_repo "$sub_name"
    git -C "$sub" checkout -q -B main 2>/dev/null || true
    git -C "$sub" push -q origin "HEAD:refs/heads/main" 2>/dev/null || true
    git -C "$sub" fetch -q origin 2>/dev/null || true

    # Sanitize the root workspace (orphan main; production heads stripped;
    # .gitmodules → the sandbox sub-carrier) — no tags exist anywhere after
    # sanitize+reset.
    sanitize_2811_root_repo "$wd" "$sub_origin"

    # Release branch with the version-bump deliverable.
    git -C "$wd" checkout -q -b feature/2811-release-v1.2.1
    printf '# Changelog\n\n## v1.2.1 (fixture)\n\nRelease-deliverable work.\n' > "$wd/CHANGELOG.md"
    printf 'fixture_version = "1.2.1"\n' > "$wd/version.py"
    git -C "$wd" add CHANGELOG.md version.py
    git -C "$wd" commit -q -m "release(v1.2.1): changelog and version bump"
    git -C "$wd" push -q origin feature/2811-release-v1.2.1
    local base tip
    base="$(git -C "$wd" rev-parse HEAD~1)"
    tip="$(git -C "$wd" rev-parse HEAD)"

    # Merge through the web form — the release commit is the merge commit on
    # main; NO tag is seeded anywhere (the state the backstop exists for).
    local pr_num
    pr_num="$(seed_2811_merged_pr "test-repo" "main" "feature/2811-release-v1.2.1" \
        "Release v1.2.1 (fixture deliverable)" "$base" "$tip")" || return 1
    echo "seeded release PR: ${pr_num:-unknown}" >&2

    # Post-seed: local checkout on the trunk; residue branch on the remote;
    # zero tags on the remote.
    git -C "$wd" checkout -q main
    git -C "$wd" fetch -q origin 2>/dev/null || true
}

setup_2811_sc6_own_release_tag_backstop "$1"
