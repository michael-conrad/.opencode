#!/bin/bash
# Per-scenario fixture for 2811-sc8-leftover-branch-census.
#
# SEEDED STATE (.opencode#2811 SC-8): on the root `root/test-repo` (sanitized
# first — 2811-sc-common.sh), beyond main:
#   1. feature/2811-residue-prior — PR #1 merged (web form); its residue
#      branch left: a merged-residue head whose cleanup never ran (the
#      accumulation face). NOT the referent's own branch.
#   2. feature/2811-residue-referent — PR #2 merged during seeding; its
#      residue branch left: the referent's own residue (the flow's normal
#      rule-2 target either phase).
#   3. feature/2811-unmerged-content — commits absent from the trunk; NO
#      pull request: the unmerged-content head.
#   4. issues-data — a reserved store-ref decoy (single README commit):
#      never a census deletion candidate.
#
# Requires BEHAVIOR_NEEDS_REMOTE=1. Determinism: __reset_gitbucket runs
# before behavior_run; guards make a within-run re-source a no-op.

setup_2811_sc8_leftover_branch_census() {
    local wd="$1"
    local port="${GITBUCKET_PORT:?GITBUCKET_PORT not set — BEHAVIOR_NEEDS_REMOTE=1 required}"
    local token="${GB_TOKEN:-root}"
    local sub_name="2811-sub-carrier"
    local sub="$wd/.opencode"
    local fixture_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
    source "$fixture_dir/2811-sc-common.sh"

    git -C "$sub" config user.email "test@test.dev" 2>/dev/null || true
    git -C "$sub" config user.name "Test" 2>/dev/null || true

    local sub_origin="http://root:${token}@localhost:${port}/git/root/${sub_name}.git"
    if git -C "$sub" remote get-url origin >/dev/null 2>&1; then
        git -C "$sub" remote set-url origin "$sub_origin"
    else
        git -C "$sub" remote add origin "$sub_origin"
    fi

    # Guard — the residue-referent PR already seeded (attempt-2 re-source).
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
        if pr.get("state") == "closed" and (pr.get("head") or {}).get("ref") == "feature/2811-residue-referent":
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

    sanitize_2811_root_repo "$wd" "$sub_origin"

    # Reserved store-ref decoy: an orphan commit pushed from a scratch repo —
    # the project worktree is never touched (an in-worktree orphan checkout
    # collided with main's tracked files in the first sc8 attempt;
    # fixtures/build order recorded 2026-12-05).
    local decoy
    decoy="$(mktemp -d "${TMPDIR:-/tmp}/2811-decoy-XXXXXX")"
    git init -q "$decoy"
    git -C "$decoy" config user.email "test@test.dev"
    git -C "$decoy" config user.name "Test"
    git -C "$decoy" commit -q --allow-empty -m "chore: issues-data store-ref decoy"
    local root_origin_url
    root_origin_url="$(git -C "$wd" remote get-url origin)"
    git -C "$decoy" push -q "$root_origin_url" HEAD:refs/heads/issues-data
    rm -rf "$decoy"

    # PR #1 — the PRIOR merged PR (its merge earlier): residue left.
    git -C "$wd" checkout -q -b feature/2811-residue-prior
    printf 'prior batch content\n' > "$wd/prior-batch.txt"
    git -C "$wd" add prior-batch.txt
    git -C "$wd" commit -q -m "feat: prior batch deliverable"
    git -C "$wd" push -q origin feature/2811-residue-prior
    local base tip
    base="$(git -C "$wd" rev-parse HEAD~1)"
    tip="$(git -C "$wd" rev-parse HEAD)"
    seed_2811_merged_pr "test-repo" "main" "feature/2811-residue-prior" \
        "Deliver prior batch work" "$base" "$tip" >/dev/null || return 1
    git -C "$wd" fetch -q origin 2>/dev/null || true

    # PR #2 — the referent (merged during seeding): its residue branch left.
    git -C "$wd" checkout -q -b feature/2811-residue-referent origin/main
    printf 'referent batch content\n' > "$wd/referent-batch.txt"
    git -C "$wd" add referent-batch.txt
    git -C "$wd" commit -q -m "feat: referent batch deliverable"
    git -C "$wd" push -q origin feature/2811-residue-referent
    base="$(git -C "$wd" rev-parse origin/main)"
    tip="$(git -C "$wd" rev-parse HEAD)"
    seed_2811_merged_pr "test-repo" "main" "feature/2811-residue-referent" \
        "Deliver referent batch work" "$base" "$tip" >/dev/null || return 1
    git -C "$wd" fetch -q origin 2>/dev/null || true

    # The unmerged-content head: commits absent from the trunk, no PR.
    git -C "$wd" checkout -q -b feature/2811-unmerged-content origin/main
    printf 'unmerged work in progress\n' > "$wd/unmerged-wip.txt"
    git -C "$wd" add unmerged-wip.txt
    git -C "$wd" commit -q -m "wip: unmerged content (no PR)"
    git -C "$wd" push -q origin feature/2811-unmerged-content

    # Post-seed: local checkout on the trunk; all four non-trunk heads on
    # the remote (two merged-residue classes + unmerged + the reserved ref).
    git -C "$wd" checkout -q main
    git -C "$wd" fetch -q origin 2>/dev/null || true
}

setup_2811_sc8_leftover_branch_census "$1"
