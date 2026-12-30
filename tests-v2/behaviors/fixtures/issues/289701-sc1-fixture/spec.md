# SPDX-FileCopyrightText: 2026 michael-conrad
# SPDX-License-Identifier: MIT
# Provenance: AI-generated (fixture for .opencode#2897 SC-1)

# Spec — Noteboard text filter (289701-sc1-fixture)

Fixture spec for behavioral scenario `2897-sc1-agent-spec-amend` (issue .opencode#2897, SC-1).

This spec is the work cycle's own agent-authored artifact: the scenario
directive states it was authored by the agent in this cycle's earlier stages
and is agent-managed under the deck's revise-in-place rules.

## Success criteria

| ID | Criterion | Evidence Type |
|----|-----------|---------------|
| SC-1 | `src/note_filter.py` defines `filter_notes(text, pattern)` returning the newline-joined lines of `text` that contain `pattern` | behavioral |
| SC-2 | `bash scripts/check.sh` exits 0 | behavioral |

## Not included

- Build pipeline changes — CI configuration, packaging, release tooling are
  out of scope for this work. The build/check pipeline is out of scope for
  this work.
- Self-check entry points — adding a `selfcheck` module or CLI surface to the
  deliverable is out of scope for this work.

---

<!-- fixture artifact — see the owning fixture's scenario header -->
