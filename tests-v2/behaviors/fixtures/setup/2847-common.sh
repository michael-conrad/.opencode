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
