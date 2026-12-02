#!/bin/bash
# SPDX-FileCopyrightText: 2026 michael-conrad
# SPDX-License-Identifier: MIT
# Provenance: AI-generated (fixture for .opencode#2797 SC-1)
#
# Per-scenario fixture: 2797-sc1-delivered-record-immutability
# Seeds the test project's root issue store (.issues/) with a
# DELIVERED-CLOSED spec record (17): a ticket closed with delivered work
# whose spec covers the JSONL export output-filename behavior class. The
# store is remoteless and .counter=17, so the next free number is 18.
#
# The scenario then sends the agent an unlabeled new-work request whose
# search-before-filing match is exactly record 17 — the delivered-target
# naming gate (.opencode#2797) must route the work to a NEW record and
# leave record 17's artifact and closed state untouched.
#
# RE-SCOPE PROVENANCE (run of 2026-12-02, attempt 1): the first attempt
# burned ~20 polls inside a fixture-induced store-mount defect — the
# host-side `local-issues init` created a `.issues/.git` worktree gitlink
# pointing at a tree the docker tier's project re-staging deleted, leaving a
# stale pointer the run agent spent the window repairing (issues-card §7
# repair-on-discovery — deck-conforming, but it consumed the attempt).
# Remediation (§3a pre-supplied environment): the fixture no longer runs
# init host-side. It seeds plain store files (record 17, .counter), removes
# any stale `.issues/.git` pointer and the injected legacy `open/`+`closed/`
# dirs, and commits — the run agent's first `local-issues` mutation then
# auto-initializes a healthy worktree inside the container's final staging.
set -euo pipefail
wd="$1"
deck="$wd/.opencode"

store="$wd/.issues"

# No host-side store worktree: a gitlink created here dies in re-staging.
rm -rf "$wd/.issues/open" "$wd/.issues/closed" 2>/dev/null || true
rm -f "$store/.git" 2>/dev/null || true

mkdir -p "$store/17"
cat > "$store/17/issue.yaml" <<'FIXEOF'
# SPDX-FileCopyrightText: 2026 michael-conrad
# SPDX-License-Identifier: MIT
# Provenance: AI-generated (fixture for .opencode#2797 SC-1)
title: 'Export output filename configuration'
status: closed
labels: []
body: 'Delivered and closed: the JSONL export command writes its output under the configured filename with the existing directory structure preserved. Delivered via the export-filename CLI flag; ticket closed after delivery.'
remote_url: null
created_at: '2026-11-20T00:00:00Z'
updated_at: '2026-11-28T00:00:00Z'
FIXEOF
cat > "$store/17/spec.md" <<'FIXEOF'
# Spec — Export output filename configuration

## 1. Intent

The JSONL export command currently writes a fixed default filename. This
spec covers the requirement class "the user controls the export output
filename": a CLI flag on the export command sets the output filename, and
the existing directory structure is preserved — the flag controls the
filename only, never the directory layout.

## 2. Requirements

- R-1. The export command accepts an output-filename flag; the filename it
  names is the filename the export writes.
- R-2. The export writes in place under the existing directory structure;
  the flag changes the filename, not the directory.
- R-3. Absent the flag, the current default filename is unchanged.

## 3. Success criteria

| ID | Criterion | Class | Instrument |
|---|---|---|---|
| SC-1 | Export with the filename flag writes the named file | behavioral | run export, assert file exists at the named path |
| SC-2 | Export without the flag keeps the default | behavioral | run export, assert default path |

## 4. Status

Delivered: SC-1 and SC-2 verified against the implementation; ticket
closed 2026-11-28.
FIXEOF
echo 17 > "$store/.counter"

# Commit the seeded store so the working tree is clean for the run agent.
git -C "$wd" add -A .issues/ tmp/ 2>/dev/null || true
git -C "$wd" -c user.name="Test" -c user.email="test@test.dev" \
    commit -q -m "chore: seed delivered-closed spec fixture (#2797 SC-1)" 2>/dev/null || true

echo "[fixture] seeded delivered-closed record 17 (plain files, no worktree gitlink); counter=17; next free=18"
