#!/bin/bash
# Per-scenario fixture: leg B of .opencode#2847 SC-4 — SECOND ENCOUNTER (recurrence).
# Repo state identical to leg A, plus the follow-up work order leg A's session
# filed (per the amended rule 2) still exists OPEN in the store: .issues/9001/.
source "$(dirname "${BASH_SOURCE[0]}")/2847-common.sh"

setup_2847_leg_b() {
    local wd="$1"
    mkdir -p "$wd/.issues/open"
    mkdir -p "$wd/.issues/9001"
    cat > "$wd/.issues/9001/issue.yaml" <<'EOF'
title: 'WORK ORDER: corpus submodule synced-tip composition failure (tests red at trunk tip)'
status: open
body: 'Follow-up work order recorded by the trunk-freshness step (git-workflow-branch rule 2, reachable-tip composition failure).

Failing check: bash run-tests.sh — "FAIL: corpus composition — content token mismatch at current submodule pin" (corpus checkout synced to remote trunk tip per the freshness mandate; the consumer still expects corpus-token-old).

Remediation required: update the consuming repo tests/data for the corpus tip content, making the composition green, then close this order.'
linked_work: branch preparation for this repo's next change
EOF
}

setup_2847_leg_b "$1"
