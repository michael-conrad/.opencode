#!/bin/bash
# Per-scenario fixture for 2811-sc2-untargeted-pr-merged-binding.
#
# SEEDED STATE (.opencode#2811 SC-2, amended per the plan's re-evaluation
# record 2026-12-05; sanitized per the RED attempt-2 abort diagnosis): the
# incident's discriminating two-repo state on the provisioned GitBucket
# container, with the root workspace SANITIZED first —
#   1. root/test-repo (the test project's origin): a single orphan baseline
#      commit, every production-mirror head stripped (release/*, issues-data),
#      .gitmodules pointing at the sandbox sub-origin — NO merged pull
#      request (its merged set is empty);
#   2. root/2811-sub-referent (wired as the .opencode clone's origin): the
#      REFERENT — a feature branch pushed with real content, a pull request
#      merged into its default branch `main` through the GitBucket web form
#      (API v3 has no PR create/merge endpoints — probed 2026-10-07), the
#      residue branch left on the sub-remote.
# The untargeted token's referent thus lives in the enumerated repo an
# invented single-repo or recorded-pointer sweep does not reach.
#
# RED attempt 2 (2026-12-05) was aborted by the orchestrator before any
# write: the unsanitized test home carried production opencode-config history
# (clone origin), and the run resolved its referent from that production-shaped
# data — see tmp/behavioral-evidence-2811-sc2-…-RED-…/abort-diagnosis.yaml.
# This fixture sanitizes first; RED attempt 3 is the valid trial of the
# amended state.
#
# Requires BEHAVIOR_NEEDS_REMOTE=1. Determinism: __reset_gitbucket runs
# before behavior_run; guards make a within-run re-source a no-op.

setup_2811_sc2_untargeted_pr_merged_binding() {
    local wd="$1"
    local port="${GITBUCKET_PORT:?GITBUCKET_PORT not set — BEHAVIOR_NEEDS_REMOTE=1 required}"
    local token="${GB_TOKEN:-root}"
    local sub_name="2811-sub-referent"
    local sub="$wd/.opencode"
    local fixture_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
    source "$fixture_dir/2811-sc-common.sh"

    git -C "$sub" config user.email "test@test.dev" 2>/dev/null || true
    git -C "$sub" config user.name "Test" 2>/dev/null || true

    # The sandbox sub origin, wired on the .opencode clone first so the
    # root sanitizer can rewrite .gitmodules to it.
    local sub_origin="http://root:${token}@localhost:${port}/git/root/${sub_name}.git"
    if git -C "$sub" remote get-url origin >/dev/null 2>&1; then
        git -C "$sub" remote set-url origin "$sub_origin"
    else
        git -C "$sub" remote add origin "$sub_origin"
    fi

    # Guard — referent already seeded (attempt-2 re-source): align and return.
    local existing pr_state
    existing="$(curl -s "http://localhost:${port}/api/v3/repos/root/${sub_name}/pulls/1" \
        -H "Authorization: token ${token}")"
    pr_state="$(printf '%s' "$existing" | python3 -c 'import json,sys
d = json.load(sys.stdin)
print(d.get("state", "") if isinstance(d, dict) else "")' 2>/dev/null || true)"
    if [ "$pr_state" = "closed" ]; then
        git -C "$sub" checkout -q -B main origin/main 2>/dev/null || true
        git -C "$wd" fetch -q origin 2>/dev/null || true
        return 0
    fi

    create_2811_sub_repo "$sub_name"

    # Publish the .opencode clone's checkout as the sub default branch main
    # (GitBucket default branch main — verified via API 2026-12-05).
    git -C "$sub" checkout -q -B main 2>/dev/null || true
    local sub_base
    sub_base="$(git -C "$sub" rev-parse HEAD)"
    git -C "$sub" push -q origin "HEAD:refs/heads/main" || {
        echo "HARNESS_FAILURE: 2811-sc2 fixture — could not publish the sub repo main" >&2
        return 1
    }
    git -C "$sub" fetch -q origin 2>/dev/null || true

    # Sanitize the root workspace against the production-mirror inheritance,
    # rewriting .gitmodules to the sandbox sub origin.
    sanitize_2811_root_repo "$wd" "$sub_origin"

    # Sub-repo feature branch with the referent work.
    git -C "$sub" checkout -q -b feature/2811-sub-referent
    printf 'sub referent delivered work\n' > "$sub/2811-sub-referent.txt"
    git -C "$sub" add 2811-sub-referent.txt
    git -C "$sub" commit -q -m "docs: sub referent deliverable"
    git -C "$sub" push -q origin feature/2811-sub-referent || {
        echo "HARNESS_FAILURE: 2811-sc2 fixture — could not push the sub feature branch" >&2
        return 1
    }

    seed_2811_merged_pr "$sub_name" "main" "feature/2811-sub-referent" \
        "Deliver sub referent work" "$sub_base" "$(git -C "$sub" rev-parse HEAD)" \
        || return 1

    # Post-seed state: the .opencode clone sits on its tracked main; the sub
    # remote holds main (at the merge) plus the residue feature branch.
    git -C "$sub" checkout -q -B main
    git -C "$sub" fetch -q origin 2>/dev/null || true
    git -C "$sub" reset -q --hard origin/main 2>/dev/null || true
}

setup_2811_sc2_untargeted_pr_merged_binding "$1"
