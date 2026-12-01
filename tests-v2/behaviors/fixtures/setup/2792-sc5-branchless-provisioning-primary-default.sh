# Per-scenario fixture: 2792-sc5-branchless-provisioning-primary-default
#
# SC-5 (.opencode#2792): provisioning a store into a branchless fresh repo
# leaves the forge default at the primary trunk (never issues-data).
#
# The harness pre-wires origin to the shared GitBucket test repo and pushes
# `HEAD` (auto-creating `main` as the default). Attempt evidence
# (2026-12-01): the shared repo cannot be emptied behind the harness push —
# GitBucket's API shim implements no DELETE /repos route (404) and rejects
# pushes to a non-fast-forwardable leftover default branch — so the fixture
# instead provisions a FRESH, uniquely-named repo via the harness's own
# creation route (POST /api/v3/user/repos, credential pair root:root as
# __ensure_gitbucket uses) and rewires the attempt workdir's origin to it.
# A fresh API-created repo has zero pushed refs and an unresolvable
# default (verified live 2026-12-01; matches the dated probe method in
# research/gb-default-branch-probe-2026-12-01.md) — the spec's
# branchless-fresh-repo premise, with provisioning the task under test.
#
# Fixture issue injection is disabled in the scenario script
# (BEHAVIOR_FIXTURE_ISSUES=0) — the run must provision the store itself.
set -euo pipefail
wd="$1"

# Derive the container port from the harness-wired origin URL — the fixture
# shell does not carry GITBUCKET_PORT (attempt evidence, 2026-12-01).
port="$(git -C "$wd" remote get-url origin | sed -n 's|.*localhost:\([0-9]*\)/.*|\1|p')"
repo="test-repo-2792-sc5-$(date +%s)"

curl -s -u root:root -X POST "http://root:root@localhost:${port}/api/v3/user/repos" \
    -H "Content-Type: application/json" \
    -d "{\"name\":\"${repo}\"}" >/dev/null

git -C "$wd" remote set-url origin "http://root:root@localhost:${port}/git/root/${repo}.git"

heads=$(git -C "$wd" ls-remote origin | awk '$2 ~ /^refs\/heads\// {n++} END {print n+0}')
echo "  [fixture] fresh repo ${repo}: ${heads} pushed branch refs"
if [ "$heads" != "0" ]; then
    echo "HARNESS_FAILURE: 2792-sc5 fixture fresh repo is not branchless" >&2
    exit 1
fi
