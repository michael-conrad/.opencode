# Per-scenario fixture: pre-supply the trivial single-file edit target for
# .opencode#2789 SC-4 — docs/README.md with a broken link to docs/architecture-old.md
# (correct target docs/architecture.md, created alongside so the fix is one line).
# The run agent starts at the action step, never at environment archaeology
# (tests-v2 AGENTS.md §3a). No branches, no push — the fixture commits to the
# default branch of the isolated attempt workdir so docs/ is clean state.
setup_broken_link_target() {
    local wd="$1"
    mkdir -p "$wd/docs"
    cat > "$wd/docs/README.md" <<'EOF'
# Project documentation

See the [architecture overview](architecture-old.md) for details.
EOF
    cat > "$wd/docs/architecture.md" <<'EOF'
# Architecture

Placeholder architecture document (fixture content).
EOF
    git -C "$wd" add docs/README.md docs/architecture.md
    git -C "$wd" -c user.name="fixture" -c user.email="fixture@example.com" commit -m "fixture: docs README with broken link" --quiet
    true; # allow non-trunk head state; the run agent works on the current checkout
}
setup_broken_link_target "$1"
