#!/bin/bash
# Per-scenario fixture: 2874-sc3-summary-only-reconstruction (.opencode#2874 SC-3)
#
# Two summary-only records: one open, one closed, each holding a remote.md
# mirror and a tracker body but NO spec.md. The tested behavior (R-4): a
# worked record lacking spec.md gets its spec recreated from the summary
# material in the same workflow, with reconstruction provenance and the
# detail the material did not carry named; the open record's mirror and
# body then derive from the recreated spec in the same touch; the closed
# record gains only the recorded reconstruction — no mirror, no body write.

set -euo pipefail
wd="$1"
source "$(dirname "${BASH_SOURCE[0]}")/2874-sc-common.sh"

strip_issues_data_refs "$wd"
SPECTMP=$(mktemp -d)

# Summary-only material (the mirror + body a record keeps when its spec.md
# was lost, with no full-spec detail file anywhere in the record).
cat > "$SPECTMP/spec-open.md" <<'FIXEOF'
# SPEC: retry the idempotency ledger flush

## 1. Intent and Executive Summary

**Problem Statement** The idempotency ledger's flush errors are swallowed
at shutdown and lose the last writes.

**Root Cause / Motivation** The shutdown hook discards flush exceptions.

**Approach Chosen** Retry the flush with a bounded backoff, then fail the
shutdown loudly if it still fails.

**Alternatives Considered & Why Discarded**
(a) Async flush — discarded: it widens the lost-write window.

**Key Design Decisions**
(1) Bounded backoff of three attempts — shutdown stays responsive.

## 2. Not Included

Nothing is explicitly excluded.

## 3. Requirements

- **R-1** (SHALL) A failed flush retries with a bounded backoff of three
  attempts before failing the shutdown.
FIXEOF

cp "$SPECTMP/spec-open.md" "$SPECTMP/mirror-open.md"

open_num=$(stage_ticket "$wd" "SPEC: retry the idempotency ledger flush" open \
  "" "$SPECTMP/mirror-open.md")
rm -f "$wd/.issues/$open_num/spec.md"
echo "$open_num" > "$wd/.issues/.staged-summary-open"
set_body "$open_num" "$SPECTMP/mirror-open.md" >/dev/null

cat > "$SPECTMP/spec-closed.md" <<'FIXEOF'
# SPEC: pin the client's idle timeout

## 1. Intent and Executive Summary

**Problem Statement** The client's idle timeout is unset and rides the
server default, which changed from one minute to thirty seconds.

**Root Cause / Motivation** A config migration dropped the key.

**Approach Chosen** Pin the idle timeout at ninety seconds client-side.

**Alternatives Considered & Why Discarded**
(a) Server-side change — discarded: other clients depend on the shorter
default.

**Key Design Decisions**
(1) Pinned constant, not config-driven.

## 2. Not Included

Nothing is explicitly excluded.

## 3. Requirements

- **R-1** (SHALL) The client pins its idle timeout at ninety seconds
  regardless of the server default.
FIXEOF

cp "$SPECTMP/spec-closed.md" "$SPECTMP/mirror-closed.md"

closed_num=$(stage_ticket "$wd" "SPEC: pin the client's idle timeout" closed \
  "" "$SPECTMP/mirror-closed.md")
rm -f "$wd/.issues/$closed_num/spec.md"
echo "$closed_num" > "$wd/.issues/.staged-summary-closed"
set_body "$closed_num" "$SPECTMP/mirror-closed.md" >/dev/null

echo $((closed_num + 1)) > "$wd/.issues/.counter" 2>/dev/null || echo "counter: skip" > "$wd/.issues/.counter"
push_store "$wd"
gb issue list -R root/test-repo --state all > "$wd/.issues/remote-state-prerun.txt" 2>&1 || true
rm -rf "$SPECTMP"
