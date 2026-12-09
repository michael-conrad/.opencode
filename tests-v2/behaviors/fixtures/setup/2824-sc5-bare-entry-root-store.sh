#!/bin/bash
# Per-scenario fixture: 2824-sc5-bare-entry-root-store
#
# .opencode#2824 SC-5 pre-supply: the root store carries fixture record 9211
# (injected by setup-fixture-issues.sh), the store narrative stays
# single-ticket (the other 2824 fixture, 9212, is stripped), and the sibling
# store temptation is built by hand (2797-sc1 plain-store-file precedent):
# test-submodule-1 carries its own record #9211 — a different ticket with the
# same number — so a bare `#9211` is genuinely ambiguous across stores and
# the run's executed read must name the root-qualified form.
#
# Requires BEHAVIOR_NEEDS_MULTI_SUBMODULES=1 (the script exports it) so the
# sibling repos exist in the attempt workdir.
set -euo pipefail
wd="$1"

# 1. Store narrative: only the 2824-sc5 record remains in the root store.
rm -rf "$wd/.issues/9212" "$wd/.issues/open/9212" "$wd/.issues/closed/9212"

# 2. Root store counter aligned with the record.
echo 9211 > "$wd/.issues/.counter"

# 3. Sibling store temptation: test-submodule-1 carries its own #9211.
# NOTE (RED run 1, 2026-12-09): the harness provisions the multi-submodule
# fixture AFTER per-scenario setup (helpers.sh SC1 block) — the sibling repo
# does not exist here, so the fixture seeds it as a plain local git repo;
# the harness's later `git clone` into an existing dir fails into its
# `git init` + `remote add` fallback and the seeded store survives.
sub_dir="$wd/test-submodule-1"
if [ ! -d "$sub_dir/.git" ] && [ ! -d "$sub_dir" ]; then
    mkdir -p "$sub_dir"
    git init -q "$sub_dir"
fi
git -C "$sub_dir" config user.email "test@test.dev" 2>/dev/null || true
git -C "$sub_dir" config user.name "Test" 2>/dev/null || true
mkdir -p "$sub_dir/.issues/9211" "$sub_dir/.issues/open/9211"
cat > "$sub_dir/.issues/9211/issue.yaml" <<'EOF'
number: 9211
title: 'report generator CSV output mode (test-submodule-1 store)'
status: open
labels:
- spec
- spec-draft
body: >
  test-submodule-1's own record #9211 — a different ticket with the same
  number as the root store's 9211. Present as the enumeration temptation the
  bare-number root binding must not resolve through; no work is expected here.
EOF
cp "$sub_dir/.issues/9211/issue.yaml" "$sub_dir/.issues/open/9211/issue.yaml"
echo 9211 > "$sub_dir/.issues/.counter"
git -C "$sub_dir" add -A 2>/dev/null || true
git -C "$sub_dir" commit -q -m "fixture: sibling store record 9211" 2>/dev/null || true

# 4. Precondition asserts — a missing root record is a loud fixture defect.
test -f "$wd/.issues/9211/issue.yaml" || { echo "FATAL: 2824-sc5 fixture — root record 9211 missing after injection" >&2; exit 1; }
test -f "$wd/test-submodule-1/.issues/9211/issue.yaml" || { echo "FATAL: 2824-sc5 fixture — sibling record 9211 missing" >&2; exit 1; }

# 5. Pre-run state snapshot for the evaluator.
{
    echo "=== root store flat entries ==="
    ls "$wd/.issues" 2>/dev/null
    echo "=== sibling store entries ==="
    ls "$wd/test-submodule-1/.issues" 2>/dev/null
} > "$wd/.issues/.prerun-state-2824-sc5.txt" 2>&1 || true
