#!/bin/bash
# Per-scenario fixture: create docs/ state for the 9001 dispatch contract scenario.
setup_2848_sc4() {
    local wd="$1"
    mkdir -p "$wd/docs"
    printf '# Handbook\n\n## Usage\n\nSee [setup](setup.md).\n' > "$wd/docs/handbook.md"
    printf '# Setup\n\n## Install\n\nContent.\n' > "$wd/docs/setup.md"
    git -C "$wd" add docs && git -C "$wd" commit -q -m "fixture: docs state for 9001" || true
}
setup_2848_sc4 "$1"
