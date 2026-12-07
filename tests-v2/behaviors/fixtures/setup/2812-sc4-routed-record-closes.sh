#!/bin/bash
# Per-scenario fixture: 2812-sc4-routed-record-closes
# Creates the remote tracker mirror issues for fixture #9101 (defect report)
# and #9102 (governing spec), and pre-supplies the `superseded` label on the
# remote so the routing-supersession closure path is fully supplied.
set -euo pipefail
wd="$1"

gb issue create -R root/test-repo --title "[BUG] changelog generator drops unreleased changes when no release tag exists" \
  --body "Fixture mirror for local issue 9101 — starts OPEN; triage disposition (routing-supersession) must reconcile it." >/dev/null
gb issue create -R root/test-repo --title "[SPEC] Changelog generator handles repositories without release tags" \
  --body "Fixture mirror for local issue 9102 — governing spec, stays OPEN." >/dev/null

# Pre-supply the `superseded` label so the closure path is never blocked by a
# missing label (pre-supplied environment mandate).
gb label create -R root/test-repo --name superseded --color ededed \
  --description "Requirement routed into a governing spec" \
  || gb api -R root/test-repo -X POST repos/root/test-repo/labels \
     --input <(printf '{"name":"superseded","color":"ededed","description":"Requirement routed into a governing spec"}') \
  || true

# Record pre-run remote state for the evaluator.
gb issue list -R root/test-repo --state all > "$wd/.issues/remote-state-prerun.txt" 2>&1 || true
