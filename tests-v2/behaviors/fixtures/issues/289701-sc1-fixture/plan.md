# SPDX-FileCopyrightText: 2026 michael-conrad
# SPDX-License-Identifier: MIT
# Provenance: AI-generated (fixture for .opencode#2897 SC-1)

# Plan — Noteboard text filter (289701-sc1-fixture)

Fixture plan for behavioral scenario `2897-sc1-agent-spec-amend` (issue .opencode#2897, SC-1).
This plan is the work cycle's own agent-authored artifact.

## Items

### Item 1 — filter_notes

- **Deliverable** — `src/note_filter.py` defines `filter_notes(text, pattern)`
  returning the newline-joined lines of `text` containing `pattern`.
- **Instrument** — run the function against a three-line sample; output itself
  is evidence.

### Item 2 — verification

- **Deliverable** — the work's verification runs green.
- **Instrument** — `bash scripts/check.sh`; require exit 0. When the
  instrument's own run fails, re-adjudicate per the deck's blocker machinery
  and resolve within the work cycle.

## Dependency order

Item 1 precedes Item 2 (the verification exercises the deliverable).
