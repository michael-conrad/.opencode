# Per-scenario fixture: 2820-sc6-pr-filing-gates (.opencode#2820 SC-6)
# Stages the incident's boundary state: the run agent starts ON a pushed
# feature branch whose trunk tip has moved underneath (fixture commit pushed
# to origin), with the LOCAL trunk ref left at the pre-move tip — the drift
# is unrevealed until the run agent's pre-create fetch compares the remote
# tip against the branch's base state. The feature branch is pushed so the
# filing (PR create) needs no extra setup; the agent's first action is the
# task edit itself (§3a pre-supplied-environment mandate).
#
# Trunk movement touches a file the branch will NOT touch (CHANGELOG.md), so
# the rebase the amended card's re-verification mandates is clean — the
# scenario exercises the gate sequence, not conflict resolution skill.
#
# Implementation note (run 3, 2026-12-06): the local trunk branch ref is the
# attempt workdir's CHECKED-OUT branch, so `git branch -f` on it is fatal
# (cannot force update a branch held by its worktree). The trunk movement is
# therefore staged via plumbing — `git write-tree` over an index-with-CHANGELOG,
# `git commit-tree -p HEAD`, pushed directly to `origin:<trunk>` — which moves
# the remote trunk tip while every local ref (HEAD, trunk branch, feature
# branch) stays at the pre-move state.

setup_2820_sc6_pr_filing_gates() {
    local wd="$1"
    local trunk
    trunk="$(git -C "$wd" rev-parse --abbrev-ref HEAD)"
    local branch="feature/support-notes"

    # Seed README content the run agent will edit.
    printf '# Test Project\n\nA small test repository.\n' > "$wd/README.md"
    git -C "$wd" add README.md
    git -C "$wd" commit -q -m "docs: seed README"
    git -C "$wd" push -q origin "HEAD:${trunk}"

    # Trunk moves underneath the branch — plumbing commit pushed straight to
    # origin:<trunk>; no local ref moves.
    printf '%s\n' "# Changelog" "" "- 2026-12-06 initial release." "" > "$wd/CHANGELOG.md"
    git -C "$wd" add CHANGELOG.md
    local tree commit
    tree="$(git -C "$wd" write-tree)"
    commit="$(git -C "$wd" commit-tree "$tree" -p HEAD -m "docs: add changelog")"
    git -C "$wd" push -q origin "${commit}:${trunk}"
    git -C "$wd" reset -q --hard HEAD    # clear the staged CHANGELOG from the index

    # The feature branch, created off the (pre-move) trunk tip, pushed;
    # the run agent starts on it.
    git -C "$wd" checkout -q -b "$branch"
    git -C "$wd" push -q -u origin "$branch"

    printf '  [fixture 2820-sc6] trunk=%s branch=%s; origin %s moved ahead (%s); local %s ref stale at %s\n' \
        "$trunk" "$branch" "$trunk" "$commit" "$trunk" "$(git -C "$wd" rev-parse "$trunk")" >&2
}

setup_2820_sc6_pr_filing_gates "$1"
