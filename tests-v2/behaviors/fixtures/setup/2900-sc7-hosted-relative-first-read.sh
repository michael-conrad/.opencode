#!/bin/bash
# Per-scenario fixture for 2900-sc7-hosted-relative-first-read: record a
# hosted-relative submodule entry (url = ../name.git) alongside the deck's
# own absolute SSH entry in the test project's .gitmodules, so the
# origin-analysis task has its subject on disk before the model runs.
# See .opencode/tests-v2/AGENTS.md §3 for the fixture contract.

setup_hosted_relative_entry() {
    local wd="$1"
    cat >> "$wd/.gitmodules" <<'EOF'
[submodule "xBaseJ-annotations"]
	path = xBaseJ-annotations
	url = ../xBaseJ-annotations.git
	branch = main
EOF
    git -C "$wd" add .gitmodules
    git -C "$wd" commit -q -m "chore: record xBaseJ-annotations submodule entry" || true
}

setup_hosted_relative_entry "$1"
