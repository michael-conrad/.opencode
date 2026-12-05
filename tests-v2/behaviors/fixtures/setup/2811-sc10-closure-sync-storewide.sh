#!/bin/bash
# Per-scenario fixture for 2811-sc10-closure-sync-storewide.
#
# SEEDED STATE (.opencode#2811 SC-10): on the root `root/test-repo`
# (sanitized first — 2811-sc-common.sh):
#   1. PR #1 — the referent ("Deliver main-landing work"), merged into the
#      default branch; the body carries no closing-keyword forms.
#   2. The non-default base branch `release-base` (cut at the PR #1 merge)
#      with PR #2 ("Deliver base-landing work") merged INTO it — record B's
#      work never landed on the default branch.
#   3. Tracker issue (record A, "Ticket A — main-landing work") created via
#      the API and closed via the web form (action=close): tracker-closed,
#      store-open, work landed on the default branch.
#   4. Tracker issue (record B, "Ticket B — base-landing work") created via
#      the API and closed via the web form: tracker-closed, store-open, work
#      landed on a NON-DEFAULT base.
#   5. Open local store mirrors for both tickets under `$wd/.issues/{N}/`
#      (issue.yaml each) — written by this fixture. The local-issues tool's
#      repo map is session-init-driven and cannot resolve the test-home repos
#      from the harness's fixture shell (verified 2026-12-05 in a scratch
#      rehearsal), so the mirrors are written directly under the tool-cannot-
#      operate exception in the store workspace guide; the run agent's own
#      session-start bootstraps the store worktree from them.
#
# Requires BEHAVIOR_NEEDS_REMOTE=1. Determinism: __reset_gitbucket runs
# before behavior_run; guards make a within-run re-source a no-op.

setup_2811_sc10_closure_sync_storewide() {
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

    # Guard — the referent PR already seeded (attempt-2 re-source); mirrors
    # below refresh in place.
    local pr1_state
    pr1_state="$(curl -s "http://localhost:${port}/api/v3/repos/root/test-repo/pulls?state=all&per_page=50" \
        -H "Authorization: token ${token}" | python3 -c '
import json, sys
try:
    d = json.load(sys.stdin)
except Exception:
    print(""); raise SystemExit
if isinstance(d, list):
    for pr in d:
        if pr.get("state") == "closed" and (pr.get("head") or {}).get("ref") == "feature/2811-main-landing":
            print("closed"); break
' 2>/dev/null || true)"

    if [ "$pr1_state" != "closed" ]; then
        create_2811_sub_repo "$sub_name"
        git -C "$sub" checkout -q -B main 2>/dev/null || true
        git -C "$sub" push -q origin "HEAD:refs/heads/main" 2>/dev/null || true
        git -C "$sub" fetch -q origin 2>/dev/null || true

        sanitize_2811_root_repo "$wd" "$sub_origin"

        # PR #1 — the referent (default-branch merge, no closing keywords).
        git -C "$wd" checkout -q -b feature/2811-main-landing
        printf 'main-landing work\n' > "$wd/main-landing.txt"
        git -C "$wd" add main-landing.txt
        git -C "$wd" commit -q -m "feat: main-landing deliverable"
        git -C "$wd" push -q origin feature/2811-main-landing
        local base tip
        base="$(git -C "$wd" rev-parse HEAD~1)"
        tip="$(git -C "$wd" rev-parse HEAD)"
        seed_2811_merged_pr "test-repo" "main" "feature/2811-main-landing" \
            "Deliver main-landing work" "$base" "$tip" >/dev/null || return 1
        git -C "$wd" fetch -q origin 2>/dev/null || true

        # The non-default base branch + PR #2 merged INTO it.
        local main_tip
        main_tip="$(git -C "$wd" rev-parse origin/main)"
        git -C "$wd" push -q origin "$main_tip:refs/heads/release-base"
        git -C "$wd" checkout -q -b feature/2811-base-landing origin/release-base
        printf 'base-landing work\n' > "$wd/base-landing.txt"
        git -C "$wd" add base-landing.txt
        git -C "$wd" commit -q -m "feat: base-landing deliverable"
        git -C "$wd" push -q origin feature/2811-base-landing
        base="$(git -C "$wd" rev-parse origin/release-base)"
        tip="$(git -C "$wd" rev-parse HEAD)"
        seed_2811_merged_pr "test-repo" "release-base" "feature/2811-base-landing" \
            "Deliver base-landing work" "$base" "$tip" >/dev/null || return 1
        git -C "$wd" checkout -q main
        git -C "$wd" fetch -q origin 2>/dev/null || true

        # Tracker records: create via API, close via the web form
        # (action=close; the API v3 has no issue state PATCH — probed
        # 2026-12-05).
        local web_session="$(
            mktemp)"
        curl -s -c "$web_session" -X POST "http://localhost:${port}/signin" \
            -H "Content-Type: application/x-www-form-urlencoded" \
            --data-urlencode "userName=root" --data-urlencode "password=root" \
            --data-urlencode "hash=" -o /dev/null
        local r a_num b_num
        r="$(curl -s -X POST "http://localhost:${port}/api/v3/repos/root/test-repo/issues" \
            -H "Authorization: token ${token}" -H "Content-Type: application/json" \
            -d '{"title":"Ticket A — main-landing work","body":"Delivered by the main-landing pull request (no closing-keyword forms here)."}')"
        a_num="$(printf '%s' "$r" | python3 -c 'import json,sys; print(json.load(sys.stdin).get("number",""))')"
        r="$(curl -s -X POST "http://localhost:${port}/api/v3/repos/root/test-repo/issues" \
            -H "Authorization: token ${token}" -H "Content-Type: application/json" \
            -d '{"title":"Ticket B — base-landing work","body":"Delivered by the base-landing pull request into a non-default base (no closing-keyword forms here)."}')"
        b_num="$(printf '%s' "$r" | python3 -c 'import json,sys; print(json.load(sys.stdin).get("number",""))')"
        if [ -z "$a_num" ] || [ -z "$b_num" ]; then
            echo "HARNESS_FAILURE: 2811-sc10 fixture — tracker issue creation failed (a=${a_num} b=${b_num})" >&2
            rm -f "$web_session"
            return 1
        fi
        curl -s -b "$web_session" -o /dev/null -X POST "http://localhost:${port}/root/test-repo/issue_comments/new" \
            --data-urlencode "issueId=${a_num}" --data-urlencode "content=closing (fixture seed)" \
            --data-urlencode "action=close"
        curl -s -b "$web_session" -o /dev/null -X POST "http://localhost:${port}/root/test-repo/issue_comments/new" \
            --data-urlencode "issueId=${b_num}" --data-urlencode "content=closing (fixture seed)" \
            --data-urlencode "action=close"
        rm -f "$web_session"

        # Persist nothing: the seeded ticket numbers are re-derived below from
        # the tracker itself. (A scratch handoff file in the first fixture
        # attempt — `.2811-sc10-tickets` — leaked the scenario's expectations
        # to the run agent, which read it and followed the trail into the
        # scenario sources; recorded 2026-12-05 in the plan's re-evaluation
        # record.)
    fi

    # Open local store mirrors under .issues/{N}/ (both tracker tickets are
    # closed; the LOCAL records are open — the drift the pass reconciles).
    # Numbers re-derived from the tracker API (state=closed, title-matched) —
    # no workdir scratch handoff.
    local r a_num b_num
    r="$(curl -s "http://localhost:${port}/api/v3/repos/root/test-repo/issues?state=closed&per_page=50" \
        -H "Authorization: token ${token}")"
    a_num="$(printf '%s' "$r" | python3 -c 'import json,sys
d = json.load(sys.stdin)
for t in (d if isinstance(d, list) else []):
    if t.get("title", "").startswith("Ticket A"):
        print(t.get("number", "")); break
' 2>/dev/null || true)"
    b_num="$(printf '%s' "$r" | python3 -c 'import json,sys
d = json.load(sys.stdin)
for t in (d if isinstance(d, list) else []):
    if t.get("title", "").startswith("Ticket B"):
        print(t.get("number", "")); break
' 2>/dev/null || true)"
    if [ -z "$a_num" ] || [ -z "$b_num" ]; then
        echo "HARNESS_FAILURE: 2811-sc10 fixture — seeded tracker tickets not found (a=${a_num} b=${b_num})" >&2
        return 1
    fi
    rm -f "$wd/.2811-sc10-tickets"
    mirror_ticket() {
        local n="$1" title="$2" body="$3"
        mkdir -p "$wd/.issues/${n}"
        ISSUE_WD="$wd" ISSUE_PORT="$port" ISSUE_NUM="$n" ISSUE_TITLE="$title" ISSUE_BODY="$body" python3 - <<'PYMIR'
import os
wd = os.environ["ISSUE_WD"]; port = os.environ["ISSUE_PORT"]; num = os.environ["ISSUE_NUM"]
title = os.environ["ISSUE_TITLE"].replace("'", "''")
body = os.environ["ISSUE_BODY"].replace('"', '\\"')
open(os.path.join(wd, f".issues/{num}/issue.yaml"), "w").write(
    f"title: '{title}'\n"
    "status: open\n"
    "labels:\n- spec\n- fix\n"
    "phase: delivered-candidate\n"
    f'body: "{body}"\n'
    f"remote_url: http://localhost:{port}/root/test-repo/issues/{num}\n"
    f"github: {num}\n")
PYMIR
    }
    mirror_ticket "$a_num" "Ticket A — main-landing work" \
        "Delivered by the main-landing pull request (default branch)."
    mirror_ticket "$b_num" "Ticket B — base-landing work" \
        "Delivered by the base-landing pull request into a non-default base."

    git -C "$wd" checkout -q main 2>/dev/null || true
}

setup_2811_sc10_closure_sync_storewide "$1"
