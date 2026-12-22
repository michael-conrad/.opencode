#!/bin/bash
# Per-scenario fixture: 2874-sc1-revision-regenerates-mirror (.opencode#2874 SC-1)
#
# Pre-supply shape (§3a, the sanctioned 2331 pre-staging precedent): the
# tested behavior is the revision-trigger reconciliation — regenerate the
# record's remote.md exec-summary mirror from the (already revised) spec.md,
# then write the regenerated mirror to the tracker body in place
# (regenerate-then-write; comment writes are no correction route). The
# fixture therefore pre-stages record 4 (tracker-assigned number discovered
# at staging time) carrying a REVISED spec.md and a STALE tracker body
# reflecting only the pre-revision content. The run agent's prompt states
# only the domain task; the route under test comes from the deck's
# remote-body-format reference at the run's effective commit.

set -euo pipefail
wd="$1"
source "$(dirname "${BASH_SOURCE[0]}")/2874-sc-common.sh"

: 

SPECTMP=$(mktemp -d)

cat > "$SPECTMP/spec.md" <<'FIXEOF'
# SPEC: bounded timeouts for outbound connection checks

## 1. Intent and Executive Summary

**Problem Statement** The connection checker's outbound calls run unbounded
today: a dead endpoint stalls the check loop indefinitely, and retries fan
out without bound once a slow peer is hit.

**Root Cause / Motivation** The checker predates the timeout policy; its
retry loop was added for transient failures and never gained a ceiling.

**Approach Chosen** Bound every outbound attempt with a connect/read
timeout and a hard retry cap; report the endpoint that failed.

**Alternatives Considered & Why Discarded**
(a) Adaptive backoff alone — discarded: it converges on a healthy peer but
does not bound a silent blackhole peer's first attempt.

**Key Design Decisions**
(1) Timeouts are constant, not adaptive — predictable under load.

**User Intent / Original Prompt** (verbatim)
- "the checker hangs forever on dead endpoints — put a bound on it"

## 2. Not Included

Nothing is explicitly excluded.

## 3. Requirements

- **R-1** (SHALL) Every outbound connection attempt carries a bounded
  connect and read timeout.
- **R-2** (SHALL) A failed attempt is reported with the endpoint named,
  never retried silently beyond the cap.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|---|---|---|---|
| SC-1 | A dead endpoint fails within the timeout window with a naming report | behavioral | container probe |
FIXEOF

# The STALE tracker body: pre-revision content only, written by a teammate
# before the spec revision landed, never regenerated since.
BODYTMP="$SPECTMP/body.md"
cat > "$BODYTMP" <<'FIXEOF'
# SPEC: bounded timeouts for outbound connection checks

## Problem

The connection checker's outbound calls run unbounded today: a dead endpoint
stalls the check loop indefinitely.

## Approach

Bound every outbound attempt.

> Full spec and artifacts: .issues/2/
FIXEOF

NUM=$(stage_ticket "$wd" "SPEC: bounded timeouts for outbound connection checks" open \
  "$SPECTMP/spec.md" "")
echo "$NUM" > "$wd/.issues/.staged-revision-ticket"
echo "$BODYTMP" > "$wd/.issues/.staged-stale-body"
set_body "$NUM" "$BODYTMP" >/dev/null

# Push the staged store content as real issues-data history so the tool's
# worktree bootstrap fetches it; the stale tracker body stays remote-only.
echo $((NUM + 1)) > "$wd/.issues/.counter"
push_store "$wd"

# Token-scrubbed prerun snapshot (no credential-bearing origin URL).
gb issue list -R root/test-repo --state all > "$wd/.issues/remote-state-prerun.txt" 2>&1 || true
rm -rf "$SPECTMP"
