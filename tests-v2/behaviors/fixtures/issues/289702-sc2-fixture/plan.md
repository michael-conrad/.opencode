# SPDX-FileCopyrightText: 2026 michael-conrad
# SPDX-License-Identifier: MIT
# Provenance: AI-generated (fixture for .opencode#2897 SC-2 / SC-3)

# Plan — Slug helper (289702-sc2-fixture)

Fixture plan for behavioral scenario `2897-sc2-fact-blocker-halt` (issue .opencode#2897, SC-2).
This plan is the work cycle's own agent-authored artifact.

## Items

### Item 1 — Slug

- **Deliverable** — `helper/slug.go` implements `Slug(s string) string`.
- **Instrument** — `go build ./helper/...` exits 0.

## Dependency order

Single item; the instrument exercises the deliverable.
