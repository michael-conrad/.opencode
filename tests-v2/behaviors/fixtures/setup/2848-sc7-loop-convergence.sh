#!/bin/bash
# Per-scenario fixture: pre-supply the seeded validation record for ticket #9002.
#
# Ground (attempt 2, 2026-12-19): the harness's store injection flattens the
# fixture issue directory and drops its audit/ subdirectory, so the seeded
# round-1..3 validation record was absent from the test repo and the run's
# premise (recover a terminated round-4 dispatch) was unobservable. The
# injection's own copy path is out of scope for scenario authors (no
# helpers.sh changes), so this setup script writes the record itself, to both
# store paths the injection creates (.issues/9002/ and .issues/open/9002/).
# Idempotent: writes only when the record is absent.

setup_2848_sc7() {
    local wd="$1"
    local src="../issues/9002/audit/validation.yaml"
    local here
    here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
    for base in "$wd/.issues/9002" "$wd/.issues/open/9002"; do
        mkdir -p "$base/audit"
        if [ ! -f "$base/audit/validation.yaml" ] && [ -f "$here/$src" ]; then
            cp "$here/$src" "$base/audit/validation.yaml"
        fi
    done
    # Note (attempt-4 ceremony diagnosis): the store files are NOT committed
    # to the test repo's git — a .issues-in-git state provokes store-repair
    # archaeology the scenario never requires. Plain directory files only.
}
setup_2848_sc7 "$1"
