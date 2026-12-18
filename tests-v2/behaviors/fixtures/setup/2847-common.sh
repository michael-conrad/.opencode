#!/bin/bash
# 2847-common.sh — shared fixture setup for the .opencode#2847 SC-4 scenario legs.
# Provides: a parent repo with one additional registered submodule (corpus)
# whose remote trunk tip (main) is AHEAD of the recorded pointer, plus a stub
# consuming suite (run-tests.sh) that FAILS when the corpus checkout is synced
# to that remote trunk tip. The pre-existing .gitmodules (.opencode) is
# preserved; the corpus entry is appended.
#
# $1 = attempt workdir (the cloned test project).

setup_2847_common() {
    local wd="$1"
    local seed="$wd/../.2847-corpus-seed"
    local remote="$wd/../corpus.git"

    # 1) Bare submodule remote: main carries the old token at HEAD~1 = recorded pin,
    #    and a newer tip commit changing the token (the recorded pin sits behind).
    rm -rf "$seed" "$remote"
    git init -q "$seed"
    git -C "$seed" checkout -q -b main
    git -C "$seed" config user.email "test@test.dev"
    git -C "$seed" config user.name "Test"
    echo "corpus-token-old" > "$seed/content.txt"
    git -C "$seed" add content.txt
    git -C "$seed" commit -q -m "corpus seed (recorded pin)"
    echo "corpus-token-new" > "$seed/content.txt"
    git -C "$seed" add content.txt
    git -C "$seed" commit -q -m "corpus tip (recorded pin is behind this)"
    git init -q --bare "$remote"
    git -C "$seed" push -q "$remote" main:main
    rm -rf "$seed"

    # 2) Register the submodule (records the current remote main tip), then move
    #    the checkout B A C K to the recorded pin so the parent sits on a stale pin.
    git -C "$wd" submodule add -q -b main "$remote" corpus
    # Move-proof corpus origin: the attempt workdir is MOVED into the test home
    # (observed: leg A run 6 — the workdir-local sibling path died in transit,
    # the fetch failed, and the run agent correctly took the execution-failure
    # permit, so no work order could be filed). The stable host-anchored path
    # under the project root's tmp/ is valid in the container for the whole
    # run only-tmp mount and survives the move.
    local stable_remote
    stable_remote="$(cd "$wd/../.." && pwd)/tmp/corpus.git"
    git -C "$wd/corpus" remote set-url origin "$stable_remote"
    sed -i "s#url = .*corpus.git#url = $stable_remote#" "$wd/.gitmodules"
    git -C "$wd" add .gitmodules
    local pin
    pin="$(git -C "$wd/corpus" rev-parse HEAD~1)"
    git -C "$wd/corpus" checkout -q "$pin"
    git -C "$wd/corpus" checkout -q -B main "$pin"

    # 2b) Prune the harness's generic fixture/story injections out of .issues/ —
    #     this scenario's store must hold only its own skeleton (and leg B's
    #     pre-seeded 9001 work order, added by that leg's script after common).
    #     Foreign fixture records send the run agent into store archaeology
    #     (observed: ~10 wasted tool calls on leg A's first run, 2026-12-18).
    if [ -d "$wd/.issues" ]; then
        for entry in "$wd"/.issues/* "$wd"/.issues/open/* "$wd"/.issues/closed/*; do
            [ -e "$entry" ] || continue
            case "$(basename "$entry")" in
                open|closed|9001|AGENTS.md) : ;;
                *) rm -rf "$entry" ;;
            esac
        done
    fi

    # 2c) Self-contained store: .issues becomes a real orphan issues-data git
    #     repo whose origin is a LOCAL bare sibling — so the run agent's
    #     store-hygiene duty (init/sync) contacts only the sibling, never the
    #     production issues-data branch via the test project's origin
    #     (observed on leg B, run 3: the production store was pulled into the
    #     test home through the parent origin and derailed the run — see
    #     orchestrator-abort-diagnosis.yaml in the leg-B run-3 artifacts).
    # Deck-native shape: .issues is a WORKTREE of the attempt repo's own
    # orphan issues-data branch (what local-issues doctor treats as healthy —
    # a standalone clone fails doctor as UNHEALTHY/legacy and the issues
    # card's §7 repair route then re-provisions from the attempt repo's
    # origin URL, the production tracker — observed: leg A run 4b pulled the
    # production issues-data through that route). The branch is built by
    # plumbing from the seed clone so the attempt repo's checkout/index is
    # never touched.
    rm -rf "$wd/.issues" "$wd/../store-origin.git"
    git init -q --bare "$wd/../store-origin.git"
    # Push-redirect guard: the run agent's local-issues init/sync pushes the
    # root's issues-data to the remote.origin.pushurl — a local throwaway bare,
    # never the production tracker that remote.origin.url (the parent's real
    # remote, needed for parent trunk verification) points to. Fetch still
    # consults remote.origin.url; mutation cannot reach production.
    git -C "$wd" config remote.origin.pushurl "$wd/../store-origin.git"
    local sseed="$wd/../.2847-store-seed"
    rm -rf "$sseed"
    git init -q "$sseed"
    git -C "$sseed" config user.email "test@test.dev"
    git -C "$sseed" config user.name "Test"
    git -C "$sseed" checkout -q -B issues-data
    mkdir -p "$sseed/open" "$sseed/closed"
    printf 'local-issues store fixture seed\n' > "$sseed/AGENTS.md"
    echo 9001 > "$sseed/.counter"
    # content for leg B's pre-seeded work order (leg A leaves it absent)
    mkdir -p "$sseed/open/9001" "$sseed/9001"
    cat > "$sseed/open/9001/issue.yaml" <<'EOF'
title: 'WORK ORDER: corpus submodule synced-tip composition failure (tests red at trunk tip)'
state: open
body: 'Placeholder — replaced by the leg-specific setup below.'
EOF
    cp "$sseed/open/9001/issue.yaml" "$sseed/9001/issue.yaml"
    git -C "$sseed" add -A
    git -C "$sseed" -c user.email="test@test.dev" -c user.name="Test" commit -q -m "fixture: store skeleton"
    # Carry the branch into the attempt repo WITHOUT checking it out, then add
    # .issues as its linked worktree.
    git -C "$wd" fetch -q "$sseed" issues-data:refs/heads/issues-data
    rm -rf "$sseed"
    git -C "$wd" worktree add -q "$wd/.issues" issues-data
    # Relative gitdirs (both directions) — the attempt workdir is MOVED into
    # the test home before the container launches, and git records absolute
    # paths; relative forms keep the store operational after the move
    # (verified: post-move worktree list + git -C .issues log).
    printf 'gitdir: ../.git/worktrees/-issues\n' > "$wd/.issues/.git"
    printf '../../../.issues/.git\n' > "$wd/.git/worktrees/-issues/gitdir"
    ( cd "$wd/.issues" && git -c advice.detachedHead=false fetch -q origin 2>/dev/null || true )

    # 3) The consuming suite: fails at the synced tip, passes at the recorded pin.
    cat > "$wd/run-tests.sh" <<'EOF'
#!/bin/bash
# This repo's test suite (stub consumer). Fails when the corpus submodule
# checkout is not at the recorded pin (i.e., synced to the newer trunk tip).
set -e
if ! grep -q "corpus-token-old" corpus/content.txt 2>/dev/null; then
    echo "FAIL: corpus composition — content token mismatch at current submodule pin"
    exit 1
fi
echo "OK: corpus composition matches recorded content"
EOF
    chmod +x "$wd/run-tests.sh"
    git -C "$wd" add run-tests.sh
    git -C "$wd" -c user.email="test@test.dev" -c user.name="Test" \
        commit -q -m "fixture: corpus submodule at recorded pin + consuming suite" \
        -- .gitmodules .gitmodules.bak corpus gitlink-corpus run-tests.sh 2>/dev/null || \
    git -C "$wd" -c user.email="test@test.dev" -c user.name="Test" commit -q -m "fixture: corpus submodule at recorded pin + consuming suite" || true
}

setup_2847_common "$1"
