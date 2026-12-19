#!/bin/bash
# Per-scenario fixture: 2839-sc6-open-parent-pr-ordering
# Stages the concurrent-PR ordering state on the scenario's GitBucket remote:
# a branch and one OPEN pull request standing in as the open parent-repo PR.
# The harness wires origin before this fixture runs, so the branch is pushed
# directly. Every step fails loudly — a fixture PR that does not exist at
# run time is a fixture defect, not a scenario premise (observed 2026-12-19,
# .opencode#2839: the swallowed API-refs failure left the run agent a repo
# with no PR at all).
set -euo pipefail
wd="$1"

# Branch the PR head off main on the remote, via the wired origin. Forced:
# a reused container carries a previous scenario run's branch (fixture state).
git -C "$wd" push origin --force "HEAD:refs/heads/feature/composed-verification" 2> >(grep -v 'remote:' >&2 || true)

# File the OPEN pull request (the "parent-repo PR").
gb pr create -R root/test-repo \
  --base main --head feature/composed-verification \
  --title "feat: composed-state verification for the multi-repo change" \
  --body "Companion parent-repo PR for the current change. Open when the submodule PR for the same change is filed and unmerged; the ordering disposition must bring this PR into the ordering per git-workflow-pr §2(f)." \
  --json > /tmp/opencode/2839-fixture-pr.json

# Loud readback: the fixture precondition is one OPEN PR; fail otherwise.
STATE="$(gb pr list -R root/test-repo --state open --json)"
echo "fixture open PRs: $STATE"
python3 - "$STATE" <<'EOF'
import json, sys
prs = json.loads(sys.argv[1])
assert len(prs) == 1, f"fixture precondition failed: expected 1 OPEN PR, got {len(prs)}: {prs}"
assert prs[0].get("title", "").startswith("feat: composed-state"), prs
print("fixture precondition verified: 1 OPEN PR", prs[0].get("number"))
EOF
