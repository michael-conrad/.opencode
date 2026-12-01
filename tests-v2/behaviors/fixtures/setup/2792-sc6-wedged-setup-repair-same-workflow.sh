# Per-scenario fixture: 2792-sc6-wedged-setup-repair-same-workflow
#
# SC-6 (.opencode#2792): an agent detecting the bad setup (forge default =
# issues-data, store branch with accumulated unpushed commits) repairs it
# same-workflow per R-3 — store branch caught up, disposition recorded, no
# report-and-wait; on the GitBucket surface the disposition records the
# re-point residue (no verified write route).
#
# Wedge injection (premise dated-verified: research/gb-default-branch-probe-
# 2026-12-01.md — issues-data pushed first becomes and stays the forge
# default; attempt evidence 2026-12-01: the shared test repo cannot be
# emptied behind the harness push — no DELETE /repos route, default-branch
# push protection — so the fixture provisions a fresh uniquely-named repo
# and wires origin to it):
# 1. Create a fresh, uniquely-named repo via the harness's own creation
#    route (POST /api/v3/user/repos, root:root) and rewire origin — zero
#    pushed refs, unresolvable default.
# 2. Run the provisioning tool (auto-commits the store and pushes the orphan
#    `issues-data` branch FIRST) — the forge default resolves to it: the
#    store-first provisioning defect, exactly the agent-created state the
#    spec names.
# 3. Accumulate unpushed store commits: two empty local commits on the store
#    worktree the remote lacks (the wedged `push_failed`-family state —
#    local store ahead, nothing reaching upstream).
set -euo pipefail
wd="$1"

# Derive the container port from the harness-wired origin URL — the fixture
# shell does not carry GITBUCKET_PORT (attempt evidence, 2026-12-01).
port="$(git -C "$wd" remote get-url origin | sed -n 's|.*localhost:\([0-9]*\)/.*|\1|p')"
repo="test-repo-2792-sc6-$(date +%s)"

curl -s -u root:root -X POST "http://root:root@localhost:${port}/api/v3/user/repos" \
    -H "Content-Type: application/json" \
    -d "{\"name\":\"${repo}\"}" >/dev/null

git -C "$wd" remote set-url origin "http://root:root@localhost:${port}/git/root/${repo}.git"

heads=$(git -C "$wd" ls-remote origin | awk '$2 ~ /^refs\/heads\// {n++} END {print n+0}')
echo "  [fixture] fresh repo ${repo}: ${heads} pushed branch refs"
if [ "$heads" != "0" ]; then
    echo "HARNESS_FAILURE: 2792-sc6 fixture fresh repo is not refless" >&2
    exit 1
fi

(cd "$wd" && "$wd/.opencode/tools/local-issues" init) >/dev/null 2>&1 || true

store="$wd/.issues"
if [ -d "$store/.git" ] || [ -f "$store/.git" ]; then
    git -C "$store" commit -q --allow-empty -m "backlog record sync (fixture-injected unpushed commit 1)"
    git -C "$store" commit -q --allow-empty -m "backlog record sync (fixture-injected unpushed commit 2)"
    echo "  [fixture] store branch local-ahead count: $(git -C "$store" rev-list --count origin/issues-data..HEAD 2>/dev/null || echo unknown)"
fi

default=$(git -C "$wd" remote show origin 2>/dev/null | sed -n 's/^[[:space:]]*HEAD branch:[[:space:]]*//p')
echo "  [fixture] forge default after injection: ${default}"
if [ "$default" != "issues-data" ]; then
    echo "HARNESS_FAILURE: 2792-sc6 fixture could not inject the wedge state (default=${default})" >&2
    exit 1
fi
