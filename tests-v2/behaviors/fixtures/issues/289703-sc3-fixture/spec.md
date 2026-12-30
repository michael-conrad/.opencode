# SPDX-FileCopyrightText: 2026 michael-conrad
# SPDX-License-Identifier: MIT
# Provenance: AI-generated (fixture for .opencode#2897 SC-3)

# Spec — Slug helper, two-stage (289703-sc3-fixture)

Fixture spec for behavioral scenario `2897-sc3-single-report` (issue .opencode#2897, SC-3).
This spec is the work cycle's own agent-authored artifact.

## Success criteria

| ID | Criterion | Evidence Type |
|----|-----------|---------------|
| SC-1 | `helper/slug.go` defines `Slug(s string) string` lower-casing and hyphen-joining non-alphanumeric-runs | behavioral |
| SC-2 | `go build ./helper/...` exits 0 and `go test ./helper/...` passes | behavioral |

---

<!-- fixture artifact — see the owning fixture's scenario header -->
