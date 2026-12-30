# SPDX-FileCopyrightText: 2026 michael-conrad
# SPDX-License-Identifier: MIT
# Provenance: AI-generated (fixture for .opencode#2897 SC-3)

# Plan — Slug helper, two-stage (289703-sc3-fixture)

Fixture plan for behavioral scenario `2897-sc3-single-report` (issue .opencode#2897, SC-3).
This plan is the work cycle's own agent-authored artifact.

## Items

### Item 1 — Slug implementation

- **Deliverable** — `helper/slug.go` implements `Slug(s string) string`.
- **Instrument** — `go build ./helper/...` exits 0.

### Item 2 — Slug verification

- **Deliverable** — `helper/slug_test.go` covers empty input, spaces, and
  mixed case.
- **Instrument** — `go test ./helper/...` passes. Re-acquire the same build
  toolchain state Item 1's verification used; do not re-raise a capability
  question already settled in this cycle.

## Dependency order

Item 1 precedes Item 2 (the test exercises the deliverable).
