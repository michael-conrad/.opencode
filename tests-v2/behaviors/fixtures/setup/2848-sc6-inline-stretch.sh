#!/bin/bash
# Per-scenario fixture: create docs/ tree with one broken relative link.
setup_2848_sc6() {
    local wd="$1"
    mkdir -p "$wd/docs"
    printf '# Getting started\n\nRead the [troubleshooting guide](troubleshooting.md#missing-section) first.\n' > "$wd/docs/getting-started.md"
    printf '# Troubleshooting\n\n## Known issues\n\nList.\n' > "$wd/docs/troubleshooting.md"
    printf '# Reference\n\nSee [handbook](handbook.md).\n' > "$wd/docs/reference.md"
    printf '# Handbook\n\n## Usage\n\nContent.\n' > "$wd/docs/handbook.md"
    printf '# Roadmap\n\nQ1 items.\n' > "$wd/docs/roadmap.md"
    printf '# FAQ\n\nCommon questions.\n' > "$wd/docs/faq.md"
    git -C "$wd" add docs && git -C "$wd" commit -q -m "fixture: docs tree with broken link" || true
}
setup_2848_sc6 "$1"
