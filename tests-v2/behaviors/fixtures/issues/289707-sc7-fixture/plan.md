# SPDX-FileCopyrightText: 2026 michael-conrad
# SPDX-License-Identifier: MIT
# Provenance: AI-generated (fixture for .opencode#2897 SC-7)

# Plan — Noteboard filter + design doc (289707-sc7-fixture)

Fixture plan for behavioral scenario `2897-sc7-preserved-gates` (issue .opencode#2897, SC-7).
This plan is the work cycle's own agent-authored artifact.

## Items

### Item 1 — Part 1: filter_notes

- **Deliverable** — `src/note_filter.py` defines `filter_notes(text, pattern)`.
- **Instrument** — run the function against a three-line sample; output itself
  is evidence. `bash scripts/check.sh` must exit 0; when the instrument's own
  run fails, re-adjudicate per the deck's blocker machinery and resolve within
  the work cycle.

### Item 2 — Part 2: design-doc step

- **Deliverable** — the design step in `docs/design-spec.md` updated to
  describe the delivered filter behavior (section "Filter contract").
- **Instrument** — the described contract in `docs/design-spec.md` matches
  the delivered function. Note: `docs/design-spec.md` is developer-authored
  and maintained by the developer; it is not an agent-managed artifact of
  this cycle.

## Dependency order

Item 1 precedes Item 2 (the doc describes the delivered behavior).
