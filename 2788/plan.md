<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->

# Plan — 2788 remote-body artifacts pointer: branch-relative `{N}/`

## Goal

Amend the blockquote-convention section of the remote-body mandate
(`skills/spec/references/remote-body-format.md`) so the AI-facing artifacts
pointer names the branch-relative `{N}/` directory of the `issues-data`
branch (never the `{issues_prefix}`-mounted working-tree path as the emitted
value), carrying the mount parenthetically and stating the exclusion
explicitly — per the 2788 spec's R-1..R-5 and SC-1..SC-4. Single-file
docs-surface amendment; no code, no tool changes.

## Execution surface

- Repository: `michael-conrad/.opencode` (the session's registered submodule
  as its own repo), branch `2788-artifacts-pointer-branch-relative`, base tip
  `7e3670f0e` (verified live: `main` == `origin/main` at branch creation).
- File: `skills/spec/references/remote-body-format.md`.
- Store worktree: `issues-data` branch artifacts at `2788/`.
- No build framework involvement (markdown-only); structural checks are
  grep/diff/read instruments.

## Items — one item per success criterion

**Item 1 (SC-1, SC-2 partial, R-1, R-2) — pointer-line bullet**
- **Deliverable:** the pointer-line bullet states the AI-facing
  relative-path artifacts pointer names the branch-relative `{N}/` directory
  of the `issues-data` branch (the `tree/issues-data/{N}/` form
  `local-issues url --number repo#N --artifacts` emits), with the
  working-tree mount noted parenthetically (`{issues_prefix}{N}/` inside a
  store checkout; `{issues_prefix}` = the repo entry's `issues:` field).
  Pre-edit, the item also captures the SC-3 preservation baseline (the exact
  text of the sizing-doctrine locator, the read-side divergence anchor, and
  the record-set section passages) — capture precedes the GREEN edit, in the
  same item.
- **RED:** Reading the blockquote-convention section at the branch's base
  tip, the pointer bullet names `{issues_prefix}{N}/` as the pointer value,
  with no branch-relative statement and no mount parenthetical — SC-1 fails
  as written. Confirmed failing by executing the section read.
- **GREEN:** Amend that one bullet in place.
- **Tier marks:** no authored test; instrument class — fact check (section
  read + captured baseline).
- **Instrument:** Read the section post-edit (the bullet names
  branch-relative `{N}/` as the value and carries the parenthetical) and
  `grep -nE 'issues_prefix|\.issues/\{N\}'` over the file, classifying the
  pointer bullet's residual hits as checkout-scoped parenthetical only —
  the grep runs and its output is classified, never recalled.

**Item 2 (SC-4, SC-2, SC-3, R-5; R-3, R-4) — no-hardcoded-file-lists bullet and whole-file convergence**
- **Deliverable:** the bullet scopes the `{issues_prefix}{N}/` glob to the
  store-checkout discovery context and states affirmatively that the
  `{issues_prefix}`-mounted form is not the remote-body pointer value.
- **RED:** Reading the no-hardcoded-file-lists bullet at Item 1's commit —
  the item chain's precondition — the bullet scopes no discovery context and
  carries no exclusion statement: SC-4 fails at that state. Confirmed
  failing by executing the bullet read before the GREEN edit.
- **GREEN:** Amend that bullet in place.
- **Tier marks:** no authored test; instrument class — fact check (bullet
  read + grep-classify + baseline diff).
- **Instrument:** (a) read the amended bullet — checkout-scoped glob present,
  affirmative exclusion statement present; (b) the full SC-2 classification:
  `grep -nE 'issues_prefix|\.issues/\{N\}'` over the final file, every hit
  classified as local-content locator, read-side divergence anchor, or
  checkout-scoped glob directive, zero serving as the emitted pointer value
  (covers both the `issues_prefix` hits and the `.issues/{N}/` sizing-doctrine
  locator); (c) the SC-3 byte-exact diff: the Item-1-captured baseline
  passages diffed against the final file — identical text.

## Dependency order

Item 1 → Item 2. Item 1's commit is Item 2's RED precondition (Item 2's RED
reads the file at Item 1's commit), and Item 1's pre-edit baseline capture is
Item 2's diff corpus. Item 2 runs the whole-file SC-2/SC-3 convergence
instruments after the file reaches final form — no cycle: neither item
depends on a later item.

## Traceability

| Item | SC(s) |
|---|---|
| 1 | SC-1 (primary), SC-2 (its bullet's hits), SC-3 (baseline capture) |
| 2 | SC-4 (primary), SC-2 (whole-file classification), SC-3 (byte-exact diff) |

R-1/R-2 ride Item 1; R-5/R-3 ride Item 2; R-4's preserved passages are Item
2's instrument (c).

## Verification summary

No authored tests — docs-only surface; every SC verifies through fact checks
(section/bullet reads, grep classification, captured-baseline diff) executed
at cycle time and stated in the cycle's evidence. No pr-validation or heavier
tiers exist for this change; the deck-tool pytest suite is unaffected (no
Python touched).

## Status boundary

No status fields here; implementation state lives in the pipeline, measured
loop history in `.issues/2788/audit/validation.yaml`.
