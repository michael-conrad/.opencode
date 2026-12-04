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

**Item 1 (SC-1, R-1, R-2) — pointer-line bullet**
- **Deliverable:** the pointer-line bullet states the AI-facing
  relative-path artifacts pointer names the branch-relative `{N}/` directory
  of the `issues-data` branch (the `tree/issues-data/{N}/` form
  `local-issues url --number repo#N --artifacts` emits), with the
  working-tree mount noted parenthetically (`{issues_prefix}{N}/` inside a
  store checkout; `{issues_prefix}` = the repo entry's `issues:` field).
- **RED:** Reading the current blockquote-convention section, the pointer
  bullet names `{issues_prefix}{N}/` as the pointer value with no
  branch-relative statement and no mount parenthetical — fails SC-1 as
  written.
- **GREEN:** Amend that one bullet in place.
- **Tier marks:** no authored test; instrument class — fact check (section
  read).
- **Instrument:** Read the section; bullet names branch-relative `{N}/` as
  the value and carries the parenthetical.

**Item 2 (SC-2, R-1/R-3/R-4 contexts) — issues_prefix hit classification**
- **Deliverable:** every `issues_prefix` mention in the file post-amendment
  classifies as local-content locator, read-side divergence anchor, or
  checkout-scoped glob directive; zero serve as the emitted pointer value.
- **RED:** grep-classification of `issues_prefix` hits shows the two
  blockquote-convention hits serving as the emitted pointer value.
- **GREEN:** rides Item 1's and Item 3's amendments.
- **Tier marks:** no authored test; instrument class — fact check
  (grep-classify).
- **Instrument:** `grep -n issues_prefix` + classification of each hit.

**Item 3 (SC-4, R-5; R-3) — no-hardcoded-file-lists bullet**
- **Deliverable:** the bullet scopes the `{issues_prefix}{N}/` glob to the
  store-checkout discovery context and states affirmatively that the
  `{issues_prefix}`-mounted form is not the remote-body pointer value.
- **RED:** current bullet scopes no context and carries no exclusion
  statement.
- **GREEN:** amend the bullet in place.
- **Tier marks:** no authored test; instrument class — fact check (bullet
  read).
- **Instrument:** Read the bullet; exclusion statement present beside the
  checkout-scoped glob.

**Item 4 (SC-3, R-4) — byte-exact preservation**
- **Deliverable:** the non-pointer mount mentions (sizing-doctrine locator
  `.issues/{N}/` in Sizing doctrine; read-side divergence anchor
  `{issues_prefix}{N}/` in Currency triggers; record-set section mentions)
  survive byte-exactly.
- **RED:** baseline captured pre-amendment (Item 1's commit is the
  precondition); post-amendment diff against baseline would show these
  passages altered.
- **GREEN:** none needed when preservation holds; a diff alteration is a
  defect reported, never patched silently.
- **Tier marks:** no authored test; instrument class — fact check
  (captured-passage diff).
- **Instrument:** extract the passages pre- and post-amendment and diff.

## Dependency order

Item 1 → Item 3 → Item 2 → Item 4. Items 1 and 3 make the two convention
bullet amendments (file's only pointer-value defects); Item 2's RED
depends on the amendments existing to classify the resulting hits; Item 4's
diff depends on the amendment commits existing. Item 2's RED precondition
is itself Item 3's commit — the file reaches final form first, then is
classified and preserved-checked as a whole.

## Traceability

| Item | SC(s) |
|---|---|
| 1 | SC-1 |
| 2 | SC-2 |
| 3 | SC-4 |
| 4 | SC-3 |

R-1..R-5 map inside their owning SCs; R-4's preserved passages are Item 4's
deliverable, R-3's scoping is Item 3's.

## Verification summary

No authored tests — docs-only surface; every SC verifies through fact
checks (section reads, grep classification, captured-passage diff) at cycle
time. No pr-validation or heavier tiers exist for this change; the deck-tool
pytest suite is unaffected (no Python touched).
