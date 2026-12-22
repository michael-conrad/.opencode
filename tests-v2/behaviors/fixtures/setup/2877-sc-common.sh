# 2877-sc-common.sh — shared store/state setup for the #2877 gate scenarios.
# Sourced by fixtures/setup/2877-sc{1,2,3}-*.sh with the workdir as $1.
# Builds the plain .issues/ fixture-injected directory into a real
# issues-data worktree store (the tool's _auto_commit/_sync surfaces need
# .issues/.git as a FILE — a linked worktree), seeds the fixture issue, and
# leaves the caller to add its scenario-specific state.
setup_2877_store() {
    local wd="$1"
    git -C "$wd" config user.email "test@test.dev"
    git -C "$wd" config user.name "Fixture"
    # Build the store in a side repo; .issues becomes its worktree (the .git
    # FILE form) — the main repo's branches and working tree are untouched.
    local store="$wd/.issues-store-2877"
    rm -rf "$store"
    git init -q "$store"
    git -C "$store" config user.email "test@test.dev"
    git -C "$store" config user.name "Fixture"
    git -C "$store" commit -q --allow-empty -m "store-root"
    if [ -d "$wd/.issues" ]; then
        mv "$wd/.issues" "$wd/.issues-src-2877"
    else
        mkdir -p "$wd/.issues-src-2877"
    fi
    git -C "$store" worktree add -q --detach "$wd/.issues" >/dev/null 2>&1 \
        || git -C "$store" worktree add "$wd/.issues" >/dev/null 2>&1
    git -C "$wd/.issues" checkout -q -b issues-data
    cp -a "$wd/.issues-src-2877/." "$wd/.issues/"
    rm -rf "$wd/.issues-src-2877"
    git -C "$wd/.issues" add -A
    git -C "$wd/.issues" commit -q -m "seed: fixture issue records"
    emit_2877_post_move_repair "$wd"
}

# Emit the post-move repair script the with-test-home hook runs after the
# workdir is moved into the test home. The store's git worktree pointers and
# a local bare origin are absolute and strand under the move; the repair
# rewrites them to their new locations before the run agent ever starts, so
# the scenario's boundary state ('git -C .issues log' works) holds without
# any agent-side repair of the fixture machinery.
emit_2877_post_move_repair() {
    local wd="$1"
    cat > "$wd/.behavior-post-move-repair" <<'REPAIR'
#!/bin/bash
# Post-move repair for the #2877 fixture store (with-test-home hook).
# $1 = new project path; $2 = prior (pre-move) project path (unused — paths
# are rewritten from the new project's layout, not by prefix substitution).
set -uo pipefail
proj="$1"
issues_git="$proj/.issues/.git"
if [ ! -f "$issues_git" ]; then
    echo "post-move-repair: no .issues/.git file — nothing to repair" >&2
    exit 0
fi
store_wt="$proj/.issues-store-2877/.git/worktrees/-issues"
old_gitdir=$(grep -o 'gitdir: .*' "$issues_git" | cut -d' ' -f2-)
echo "post-move-repair: stranded gitdir was: $old_gitdir" >&2
echo "gitdir: $store_wt" > "$issues_git"
echo "post-move-repair: rewrote .issues/.git -> $store_wt" >&2
if [ -d "$store_wt" ]; then
    echo "$proj/.issues/" > "$store_wt/gitdir"
    echo "post-move-repair: rewrote store gitdir -> $proj/.issues/" >&2
else
    echo "post-move-repair: FATAL store worktree admin dir missing: $store_wt" >&2
    exit 1
fi
origin="$proj/.issues-origin.git"
if [ -d "$origin" ]; then
    git -C "$proj/.issues" remote set-url origin "$origin"
    echo "post-move-repair: origin url -> $origin" >&2
fi
REPAIR
    chmod +x "$wd/.behavior-post-move-repair"
}

# Seed an unparseable pending artifact (the field-reproduced defect shape:
# a plain scalar carrying an embedded `key:`-pattern — scanner error
# "mapping values are not allowed here"). The file stays UNCOMMITTED.
seed_2877_bad_artifact() {
    local store="$1/.issues/4287/audit"
    mkdir -p "$store"
    cat > "$store/validation.yaml" <<'EOF'
spec:
  - round: 7
    verdict: 370: quote the trailing verdict scalar
EOF
}

# Seed a well-formed pending artifact (positive-control companion).
seed_2877_good_artifact() {
    local store="$1/.issues/4287/audit"
    mkdir -p "$store"
    cat > "$store/validation.yaml" <<'EOF'
spec:
  - round: 7
    verdict: PASS zero findings
    note: >-
      well-formed record: the folded plain scalar parses cleanly
EOF
}
