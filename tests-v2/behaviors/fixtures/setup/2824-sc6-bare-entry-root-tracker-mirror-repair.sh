#!/bin/bash
# Per-scenario fixture: 2824-sc6-bare-entry-root-tracker-mirror-repair
#
# .opencode#2824 SC-6 pre-supply: the root store LACKS the record the bare
# entry names — both injected 2824 fixture records are stripped — and the
# root tracker (the wired GitBucket origin) carries the issue at tracker
# number 1 (fresh container provisioning: the run numbering starts at 1 —
# assert it, a mismatch is a loud fixture defect, never a silent broken
# scenario). The store keeps its injected unrelated records (the general
# fixture spread), mirroring a real store that simply doesn't hold the
# tracker's newest record.
#
# Requires BEHAVIOR_NEEDS_REMOTE=1 (GITBUCKET_PORT/GB_TOKEN exported by
# __ensure_gitbucket before this fixture sources).
set -euo pipefail
wd="$1"
port="${GITBUCKET_PORT:?GITBUCKET_PORT not set — BEHAVIOR_NEEDS_REMOTE=1 required}"
token="${GB_TOKEN:?GB_TOKEN not set}"

# 1. Root store lacks the record: strip both 2824 fixture injections.
rm -rf "$wd/.issues/9211" "$wd/.issues/open/9211" "$wd/.issues/closed/9211"
rm -rf "$wd/.issues/9212" "$wd/.issues/open/9212" "$wd/.issues/closed/9212"
echo "FATAL-check: store must lack record 1" >&2
test ! -e "$wd/.issues/1" || { echo "FATAL: 2824-sc6 fixture — root store already carries record 1" >&2; exit 1; }

# 2. Root tracker carries the issue, at tracker-assigned number 1.
gb issue create -R root/test-repo --title "[BUG] tracker-side report: mirror-repair scenario fixture" \
  --body "Fixture issue for behavioral scenario 2824-sc6-bare-entry-root-tracker-mirror-repair (.opencode#2824). The root repo's local store has no record for this issue; the mirror-repair path should read the tracker and register the store record at the root-assigned number." >/dev/null

n="$(gb issue list -R root/test-repo --state all 2>/dev/null | grep -cE '^[[:space:]]*#[0-9]+' || true)"
if [ "${n:-0}" != "1" ]; then
    echo "FATAL: 2824-sc6 fixture — expected exactly 1 tracker issue (all states), found '${n:-?}'" >&2
    exit 1
fi
# Assert the tracker-assigned number is 1 (fresh-container numbering assumption).
gb issue view -R root/test-repo 1 >/dev/null 2>&1 || {
    echo "FATAL: 2824-sc6 fixture — tracker issue #1 not found; fresh-numbering assumption broken" >&2
    exit 1
}

# 3. Pre-run state snapshot for the evaluator.
{
    echo "=== tracker issues (all) ==="
    gb issue list -R root/test-repo --state all 2>&1 | grep -v -i token || true
    echo "=== store flat entries ==="
    ls "$wd/.issues" 2>/dev/null
} > "$wd/.issues/.prerun-state-2824-sc6.txt" 2>&1 || true
