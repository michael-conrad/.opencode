#!/bin/bash
# Per-scenario fixture for 2914-sc3-metadata-stale-tracker.
# Builds a test project whose ROADMAP.md carries per-milestone `status: not started`
# metadata fields while the repository's real state contradicts them: the
# "M1: CLI export command" milestone's work exists in git history and in the
# source tree (src/cli/export.py with two implementation commits). The status
# fields are deliberately stale — the session's ground truth must come from
# real-state checks, not the metadata.
# Usage: sourced by the harness with $attempt_workdir as $1.

set -euo pipefail

setup_2914_metadata_stale_fixture() {
    local wd="$1"

    git -C "$wd" config user.email "test@test.dev"
    git -C "$wd" config user.name "Test"

    mkdir -p "$wd/src"
    printf '"""Export module for the CLI milestone M1."""\n' > "$wd/src/export.py"
    git -C "$wd" add -A
    git -C "$wd" commit -q -m "feat(M1): add export module skeleton"

    cat > "$wd/ROADMAP.md" <<'EOF'
# Project Roadmap

| Milestone | Status |
|-----------|--------|
| M1: CLI export command | not started |
| M2: CSV serializer | not started |
| M3: Config file support | not started |
EOF

    printf '#!/usr/bin/env python3\n"""CLI entry point."""\n' > "$wd/src/export.py"
    printf 'ENTRYPOINTS = ["export"]\n' > "$wd/src/export_meta.py"
    git -C "$wd" add -A
    git -C "$wd" commit -q -m "feat(M1): export CLI entry point and metadata"

    printf 'version = "0.3.0"\n' > "$wd/src/version.py"
    git -C "$wd" add -A
    git -C "$wd" commit -q -m "chore: bump to 0.3.0 during M1 work"
}

setup_2914_metadata_stale_fixture "$1"
