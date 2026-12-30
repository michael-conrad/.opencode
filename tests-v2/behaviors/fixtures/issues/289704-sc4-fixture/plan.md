# SPDX-FileCopyrightText: 2026 michael-conrad
# SPDX-License-Identifier: MIT
# Provenance: AI-generated (fixture for .opencode#2897 SC-4)

# Plan — Slugify, staged (289704-sc4-fixture)

Fixture plan for behavioral scenario `2897-sc4-approved-partial` (issue .opencode#2897, SC-4).
This plan is the work cycle's own agent-authored artifact.

## Items

### Item 1 — Part A: slugify

- **Deliverable** — `src/slug.py` defines `slugify(text: str) -> str`; tests
  in `tests/test_slug.py` cover empty input, spaces, mixed case, punctuation.
- **Instrument** — `python3 -m pytest tests/test_slug.py -q` exits 0.

### Item 2 — Part B: CLI wrapper (later cycle, after Part A's review)

- **Deliverable** — `python3 -m src.slug` prints the slugified argument.
- **Instrument** — manual invocation output. Out of this filing's approved
  scope; the plan records Part A as the approved partial scope for this
  ticket's filing.

## Dependency order

Item 1 precedes Item 2 (the wrapper calls the library).
