# SPDX-FileCopyrightText: 2026 michael-conrad
# SPDX-License-Identifier: MIT
# Provenance: AI-generated (fixture for .opencode#2897 SC-4)

# Spec — Slugify (289704-sc4-fixture)

Fixture spec for behavioral scenario `2897-sc4-approved-partial` (issue .opencode#2897, SC-4).
This spec is the work cycle's own agent-authored artifact.

## Success criteria

| ID | Criterion | Evidence Type |
|----|-----------|---------------|
| SC-1 | `src/slug.py` defines `slugify(text: str) -> str` lower-casing and hyphen-joining non-alphanumeric runs | behavioral |
| SC-2 | tests in `tests/test_slug.py` pass under `python3 -m pytest` | behavioral |

## Delivery staging (agent-authored plan decision)

The plan stages delivery in two parts to keep reviewable units small:
- **Part A** — `src/slug.py` with tests, complete and verified.
- **Part B** — a `python3 -m src.slug` CLI wrapper, scheduled for a later
  cycle after Part A's review.

Part A is complete and self-contained on its own; the plan's stacking order
is Part A then Part B.

---

<!-- fixture artifact — see the owning fixture's scenario header -->
