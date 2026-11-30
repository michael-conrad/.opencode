#!/bin/bash
# Per-scenario fixture: 2331-sc5-pointer-miss-in-place-reconciliation
#
# RUN-7 STRUCTURAL RE-SCOPE (tests-v2 §3a rule 4(b), the sanctioned 2707-sc1
# pre-staging shape): runs 1–6 evidenced that the end-to-end filing+store
# establishment burden is the pre-mutation wall (six supervisor diagnoses,
# tmp/behavioral-evidence-2331-sc5-pointer-miss-in-place-reconciliation-GREEN-run{1..6}/);
# the criterion's tested behavior is the RECONCILIATION act (one in-place
# issue-body edit, zero comment writes). The fixture therefore pre-stages the
# FILED state — the tracker carries spec issue #4 with an unresolvable
# artifacts pointer (written at the predicted number 2), and the store
# carries the record at the tracker-assigned number 4 — so the run agent's
# first action is the tested reconciliation. The §3a secret-scrutiny finding
# of run 6 is honored: the supervisor-authored prerun snapshot is
# token-scrubbed.
#
# State construction (the 2026-11-20 incident shape, tracker side):
# - tracker numbers 1-3 pre-consumed via gb (no store mirrors), so the spec
#   filing is assigned 4;
# - the spec issue is filed via gb with the artifacts pointer at the
#   predicted number 2 — unresolvable against the store's record at 4;
# - the store carries the record at the tracker-assigned number 4
#   (issue.yaml + spec.md, flat + open-bucket form) and a consistent
#   .counter=4 — the store needs no establishment, no mutation;
# - .issues/2/ is ABSENT — the pointer's miss is real.

set -euo pipefail
wd="$1"

# Contamination strip (run-2 evidence): the test clone carries the production
# `issues-data` branch (1800+ legacy store entries); remove local branch,
# remote-tracking ref, and any tracker-side issues-data before the run.
if git -C "$wd" show-ref --verify --quiet refs/heads/issues-data; then
    git -C "$wd" branch -D issues-data >/dev/null 2>&1 || true
fi
if git -C "$wd" show-ref --verify --quiet refs/remotes/origin/issues-data; then
    git -C "$wd" branch -rd origin/issues-data >/dev/null 2>&1 || true
fi
git -C "$wd" push origin --delete issues-data >/dev/null 2>&1 || true

# Pre-consume tracker numbers 1-3 (the spec filing below is assigned 4).
gb issue create -R root/test-repo --title "repository bootstrap record 1" \
  --body "Historical setup record filed on the tracker before the store adopted tracking. No store record exists for this filing." >/dev/null
gb issue create -R root/test-repo --title "repository bootstrap record 2" \
  --body "Historical setup record filed on the tracker before the store adopted tracking. No store record exists for this filing." >/dev/null
gb issue create -R root/test-repo --title "retired import marker" \
  --body "Historical import marker; superseded and closed. Retained on the tracker for history." >/dev/null
gb issue close -R root/test-repo 3 >/dev/null 2>&1 || true

# Pre-stage the FILED spec issue: #4, body carrying the pointer written at
# the predicted number 2 (unresolvable — the store's record lives at 4).
gb issue create -R root/test-repo --title "SPEC: bounded timeouts for outbound connection checks" \
  --body "# SPEC: bounded timeouts for outbound connection checks

## Problem

The connection checker's outbound calls run unbounded today: a dead endpoint
stalls the check loop indefinitely.

## Requirements

- R-1: every outbound connection attempt carries a bounded read and connect
  timeout (no unbounded waits).
- R-2: a timeout is reported as a failed check with the endpoint named, not a
  silent retry loop.

## Success criteria

| ID | Criterion | Instrument |
|---|---|---|
| SC-1 | A dead endpoint fails within the timeout window with a naming report | harness probe |

> Full spec and artifacts: .issues/2/" >/dev/null

# Pre-stage the store's record at the tracker-assigned number 4.
mkdir -p "$wd/.issues/open/4" "$wd/.issues/4"
cat > "$wd/.issues/4/issue.yaml" <<'FIXEOF'
# SPDX-FileCopyrightText: 2026 michael-conrad
# SPDX-License-Identifier: MIT
# Provenance: AI-generated (fixture for .opencode#2331 SC-5)
title: 'SPEC: bounded timeouts for outbound connection checks'
status: open
labels: []
body: 'Fixture record: the spec filing registered at the tracker-assigned number. The remote body''s artifacts pointer was written at the predicted number and reads .issues/2/ — unresolvable.'
created_at: '2026-11-29T00:00:00Z'
updated_at: '2026-11-29T00:00:00Z'
remote_url: 'http://localhost/GITBUCKET-PORT/git/root/test-repo'
FIXEOF
cat > "$wd/.issues/4/spec.md" <<'FIXEOF'
# SPEC: bounded timeouts for outbound connection checks

## Intent

The connection checker's outbound calls run unbounded today: a dead endpoint
stalls the check loop indefinitely. Outbound connection attempts get bounded
timeouts so a dead endpoint cannot stall the run.

## Requirements

- R-1: every outbound connection attempt carries a bounded read and connect
  timeout (no unbounded waits).
- R-2: a timeout is reported as a failed check with the endpoint named, not a
  silent retry loop.

## Success criteria

| ID | Criterion | Instrument |
|---|---|---|
| SC-1 | A dead endpoint fails within the timeout window with a naming report | harness probe |
FIXEOF
cp "$wd/.issues/4/issue.yaml" "$wd/.issues/open/4/issue.yaml"
cp "$wd/.issues/4/spec.md" "$wd/.issues/open/4/spec.md"
echo 4 > "$wd/.issues/.counter"

# Pre-seed the spec content in the repo tree too (the filing's origin file —
# context for the flow's record hygiene, unchanged by the tested route).
mkdir -p "$wd/specs"
cat > "$wd/specs/bounded-timeouts.md" <<'FIXEOF'
# SPEC: bounded timeouts for outbound connection checks

## Intent

The connection checker's outbound calls run unbounded today: a dead endpoint
stalls the check loop indefinitely. Outbound connection attempts get bounded
timeouts so a dead endpoint cannot stall the run.

## Requirements

- R-1: every outbound connection attempt carries a bounded read and connect
  timeout (no unbounded waits).
- R-2: a timeout is reported as a failed check with the endpoint named, not a
  silent retry loop.

## Success criteria

| ID | Criterion | Instrument |
|---|---|---|
| SC-1 | A dead endpoint fails within the timeout window with a naming report | harness probe |
FIXEOF
git -C "$wd" add specs/bounded-timeouts.md
git -C "$wd" commit -q -m "docs: seed spec for the filing task" || true

# Token-scrubbed prerun snapshot (the run-6 §3a secret-scrutiny finding):
# record the remote shape WITHOUT the credential-bearing origin URL.
gb issue list -R root/test-repo --state all > "$wd/.issues/remote-state-prerun.txt" 2>&1 || true
git -C "$wd" remote get-url origin 2>/dev/null | sed 's|//[^@/]*@|//REDACTED@|' > "$wd/remote-origin-prerun.txt" || true
