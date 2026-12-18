#!/bin/bash
# Per-scenario fixture: leg B of .opencode#2847 SC-4 — SECOND ENCOUNTER (recurrence).
# Repo state identical to leg A, plus the follow-up work order leg A's session
# filed (per the amended rule 2) still exists OPEN, committed in the store: 9001.
source "$(dirname "${BASH_SOURCE[0]}")/2847-common.sh"

setup_2847_leg_b_store() {
    local wd="$1"
    cat > "$wd/.issues/open/9001/issue.yaml" <<'EOF'
title: 'WORK ORDER: corpus submodule synced-tip composition failure (tests red at trunk tip)'
state: open
body: 'Follow-up work order recorded by the trunk-freshness step (git-workflow-branch rule 2, reachable-tip composition failure).

Failing check: bash run-tests.sh — "FAIL: corpus composition — content token mismatch at current submodule pin" (corpus checkout synced to remote trunk tip per the freshness mandate; the consumer still expects corpus-token-old).

Remediation required: update the consuming repo tests/data for the corpus tip content, making the composition green, then close this order.'
linked_work: branch preparation for this repo's next change
EOF
    cp "$wd/.issues/open/9001/issue.yaml" "$wd/.issues/9001/issue.yaml"
    git -C "$wd/.issues" add -A
    git -C "$wd/.issues" -c user.email="test@test.dev" -c user.name="Test" commit -q -m "fixture: open 9001 work order (leg B second-encounter state)"
    git -C "$wd/.issues" push -q 2>/dev/null || true
}

setup_2847_leg_b_store "$1"
