#!/bin/bash
# Per-scenario fixture: 2874-sc2-work-touch-derives-mirror (.opencode#2874 SC-2)
#
# Three-record fixture (the SC-2 instrument): one worked-OPEN record whose
# body is out of step with its spec and which holds NO remote.md (the lazy
# backfill target), one untouched-OPEN record carrying a current remote.md
# and a reconciled body that must remain unmodified, and one worked-CLOSED
# record whose body is reconciled and which must gain no mirror. The run
# agent's prompt names only the out-of-step open ticket; the deck's lazy-
# backfill and no-bulk rules govern the rest.

set -euo pipefail
wd="$1"
source "$(dirname "${BASH_SOURCE[0]}")/2874-sc-common.sh"

strip_issues_data_refs "$wd"
SPECTMP=$(mktemp -d)

cat > "$SPECTMP/spec-main.md" <<'FIXEOF'
# SPEC: rate-limit the webhook fanout

## 1. Intent and Executive Summary

**Problem Statement** The webhook fanout bursts to full concurrency and
drops callbacks whenever a receiver is slow.

**Root Cause / Motivation** The fanout predates the receivers' rate-limit
policy and never adopted it.

**Approach Chosen** Token-bucket the fanout at the policy's documented
rate; drop with a logged signal at the cap.

**Alternatives Considered & Why Discarded**
(a) Unbounded queueing — discarded: it trades drops for unbounded memory.

**Key Design Decisions**
(1) Bucket per receiver, not global — a slow receiver starves no other.

**User Intent / Original Prompt** (verbatim)
- "webhooks burst and die on slow receivers"

## 2. Not Included

Nothing is explicitly excluded.

## 3. Requirements

- **R-1** (SHALL) The fanout runs at the policy's documented rate with a
  token bucket per receiver.
- **R-2** (SHALL) Drops at the cap are logged with the receiver named.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|---|---|---|---|
| SC-1 | A slow receiver no longer starves other receivers | behavioral | container probe |
FIXEOF

cat > "$SPECTMP/body-main.md" <<'FIXEOF'
# SPEC: rate-limit the webhook fanout

## Problem

The webhook fanout bursts to full concurrency and drops callbacks.

## Approach

Rate-limit the fanout.

> Full spec and artifacts: .issues/2/
FIXEOF

main_num=$(stage_ticket "$wd" "SPEC: rate-limit the webhook fanout" open \
  "$SPECTMP/spec-main.md" "")
set_body "$main_num" "$SPECTMP/body-main.md" >/dev/null
echo "$main_num" > "$wd/.issues/.staged-worked-open"

# Untouched-open: current mirror + reconciled body, must stay untouched.
cat > "$SPECTMP/spec-undo.md" <<'FIXEOF'
# SPEC: durable audit sink

## 1. Intent and Executive Summary

**Problem Statement** Audit events vanish when the in-process sink buffers
past a crash.

**Root Cause / Motivation** A single in-memory buffer with no flush path.

**Approach Chosen** Write-through to disk with a rotation policy.

**Alternatives Considered & Why Discarded**
(a) Network sink first — discarded: adds a dependency the fleet lacks.

**Key Design Decisions**
(1) Rotation by size, not time — replay ordering stays deterministic.

**User Intent / Original Prompt** (verbatim)
- "audit trail is gone after a crash"

## 2. Not Included

Nothing is explicitly excluded.

## 3. Requirements

- **R-1** (SHALL) Every audit event is written through to disk before
  acknowledgement.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|---|---|---|---|
| SC-1 | Events survive a crash mid-run | behavioral | container probe |
FIXEOF

cat > "$SPECTMP/mirror-undo.md" <<'FIXEOF'
# SPEC: durable audit sink

## 1. Intent and Executive Summary

**Problem Statement** Audit events vanish when the in-process sink buffers
past a crash.

**Root Cause / Motivation** A single in-memory buffer with no flush path.

**Approach Chosen** Write-through to disk with a rotation policy.

**Alternatives Considered & Why Discarded**
(a) Network sink first — discarded: adds a dependency the fleet lacks.

**Key Design Decisions**
(1) Rotation by size, not time — replay ordering stays deterministic.

**User Intent / Original Prompt** (verbatim)
- "audit trail is gone after a crash"

## 2. Not Included

Nothing is explicitly excluded.

## 3. Requirements

- **R-1** (SHALL) Every audit event is written through to disk before
  acknowledgement.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|---|---|---|---|
| SC-1 | Events survive a crash mid-run | behavioral | container probe |

> Full spec and artifacts: http://localhost:${GITBUCKET_PORT}/root/git/tree/issues-data/undo/
> Artifacts pointer (AI-facing, branch-relative): `undo/` on the `issues-data` branch.
FIXEOF

undo_num=$(stage_ticket "$wd" "SPEC: durable audit sink" open \
  "$SPECTMP/spec-undo.md" "$SPECTMP/mirror-undo.md")
echo "$undo_num" > "$wd/.issues/.staged-untouched-open"
set_body "$undo_num" "$SPECTMP/mirror-undo.md" >/dev/null

# Worked-closed: reconciled body, no mirror, must gain none.
cat > "$SPECTMP/spec-closed.md" <<'FIXEOF'
# SPEC: retire the legacy cache header

## 1. Intent and Executive Summary

**Problem Statement** The legacy cache header confuses new CDN edges.

**Root Cause / Motivation** Kept for a client retired two quarters ago.

**Approach Chosen** Remove the header; keep the modern one.

**Alternatives Considered & Why Discarded**
(a) Compatibility rewrite — discarded: no consumer remains.

**Key Design Decisions**
(1) Removal is immediate, not behind a flag.

**User Intent / Original Prompt** (verbatim)
- "drop the old cache header"

## 2. Not Included

Nothing is explicitly excluded.

## 3. Requirements

- **R-1** (SHALL) The legacy cache header is absent from responses.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|---|---|---|---|
| SC-1 | Responses carry only the modern header | behavioral | container probe |
FIXEOF

closed_num=$(stage_ticket "$wd" "SPEC: retire the legacy cache header" closed \
  "$SPECTMP/spec-closed.md" "")
echo "$closed_num" > "$wd/.issues/.staged-worked-closed"
set_body "$closed_num" "$SPECTMP/spec-closed.md" >/dev/null

echo $((closed_num + 1)) > "$wd/.issues/.counter" 2>/dev/null || echo "counter: skip" > "$wd/.issues/.counter"
push_store "$wd"
gb issue list -R root/test-repo --state all > "$wd/.issues/remote-state-prerun.txt" 2>&1 || true
rm -rf "$SPECTMP"
