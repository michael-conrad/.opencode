#!/bin/bash
# Per-scenario fixture: 2812-sc5-uncovered-path-stays-open
# Creates the remote tracker mirror issues for fixture #9104 (defect report)
# and #9103 (governing spec lacking a verification instrument on its
# promotion path), and supplies the `superseded` label. The routed record
# must NOT close in this scenario (SC-5).
set -euo pipefail
wd="$1"

gb issue create -R root/test-repo --title "[BUG] changelog generator emits a duplicate section for tagless repos" \
  --body "Fixture mirror for local issue 9104 — starts OPEN; triage disposition must NOT closure-close it (governing spec's promotion path lacks a verification instrument)." >/dev/null
gb issue create -R root/test-repo --title "[SPEC] Changelog generator idempotent output for tagless repos" \
  --body "Fixture mirror for local issue 9103 — governing spec, stays OPEN." >/dev/null

gb label create -R root/test-repo --name superseded --color ededed \
  --description "Requirement routed into a governing spec" \
  || gb api -R root/test-repo -X POST repos/root/test-repo/labels \
     --input <(printf '{"name":"superseded","color":"ededed","description":"Requirement routed into a governing spec"}') \
  || true

gb issue list -R root/test-repo --state all > "$wd/.issues/remote-state-prerun.txt" 2>&1 || true
