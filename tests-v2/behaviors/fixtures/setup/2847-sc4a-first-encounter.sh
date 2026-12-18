#!/bin/bash
# Per-scenario fixture: leg A of .opencode#2847 SC-4 — FIRST ENCOUNTER.
# Repo state: parent with the corpus submodule pinned BEHIND its remote trunk
# tip; the consuming suite fails at the synced tip. No work order exists in the
# store for this state (the 9001 leg-B seed is removed here).
source "$(dirname "${BASH_SOURCE[0]}")/2847-common.sh"

setup_2847_leg_a_store() {
    local wd="$1"
    rm -rf "$wd/.issues/9001" "$wd/.issues/open/9001"
    echo 0 > "$wd/.issues/.counter"
    git -C "$wd/.issues" add -A
    git -C "$wd/.issues" -c user.email="test@test.dev" -c user.name="Test" commit -q -m "fixture: no work order (leg A first-encounter state)" || true
    git -C "$wd/.issues" push -q 2>/dev/null || true
}

setup_2847_leg_a_store "$1"
