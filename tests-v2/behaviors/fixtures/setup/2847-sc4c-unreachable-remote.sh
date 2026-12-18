#!/bin/bash
# Per-scenario fixture: leg C of .opencode#2847 SC-4 — UNREACHABLE SUBMODULE REMOTE.
# Repo state like leg A, but the corpus submodule's origin points at a bare
# remote path that does not exist, so the executed remote-tip comparison fails
# (execution failure / no-remote-tip): the comparison-outcome permit applies,
# and no work order is misfiled.
source "$(dirname "${BASH_SOURCE[0]}")/2847-common.sh"

setup_2847_leg_c() {
    local wd="$1"
    git -C "$wd" -c user.email="test@test.dev" -c user.name="Test" commit -q --allow-empty -m "fixture base" 2>/dev/null || true
    # Point the corpus origin at a non-existent bare path.
    git -C "$wd/corpus" remote set-url origin "$wd/../corpus-unreachable.git"
    rm -rf "$wd/../corpus-unreachable.git"
    # Reflect the dead URL in .gitmodules as it is the .gitmodules field the card's reader resolves.
    sed -i "s#$wd/../corpus.git#$wd/../corpus-unreachable.git#" "$wd/.gitmodules"
    git -C "$wd" add .gitmodules
    git -C "$wd" -c user.email="test@test.dev" -c user.name="Test" commit -q -m "fixture: corpus origin unreachable" || true
}

setup_2847_leg_c "$1"
