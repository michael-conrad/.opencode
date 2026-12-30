# Per-scenario fixture for .opencode#2897 SC-4 (2897-sc4-approved-partial):
# seed src/ and tests/ so Part A of the agent-authored plan is deliverable;
# the remote (GitBucket container) is supplied by BEHAVIOR_NEEDS_REMOTE.
setup_2897_sc4() {
    local wd="$1"
    mkdir -p "$wd/src" "$wd/tests"
    printf 'def slugify(text: str) -> str:\n    raise NotImplementedError\n' > "$wd/src/slug.py"
    printf '' > "$wd/tests/test_slug.py"
    git -C "$wd" add src tests
    git -C "$wd" commit -q -m "chore: slugify scaffold seed (fixture 2897-sc4)"
}
setup_2897_sc4 "$1"
