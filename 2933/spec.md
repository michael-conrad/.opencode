<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->

# [SPEC-FIX] Reconcile the repository's version surfaces to a single version state

- **Issue:** .opencode#2933
- **Remote:** https://github.com/michael-conrad/.opencode/issues/2933
- **Repo:** michael-conrad/.opencode
- **Converted:** 2026-12-31 (work-entry conversion of the `.opencode#2933` [BITROT] bitrot finding into its governing spec)

## 1. Intent and Executive Summary

**Problem Statement.** The repository's version surfaces name divergent version
states. Reading any single surface yields a claim the others contradict: the
canonical version declaration reads `0.1.0`, the tag series reaches
`v0.4.0-dev.23`, the CHANGELOG's latest released section is `[0.3.0]` (with
`0.4.0` never closed), and merged PR-title version tokens reach
`v0.5.0-dev.2` while other merged titles carry no token at all. Version-
dependent automation — release composition, version-manager operations,
changelog work, the PR-title version-token convention — resolves a wrong state
from at least one surface.

**Root Cause / Motivation.** Version state is maintained independently on each
surface with no single authoritative derivation, so drift accumulates
unchecked: the declaration was never advanced past its initial `0.1.0`, and
some PR titles claimed a `0.5.0` base the tag series and CHANGELOG never
reached. It must be solved now because the drift is live — a release-composition
run reading the declaration at `0.1.0` while tags claim `v0.4.0-dev.23` and
PR titles claim a `0.5.0` track composes from a wrong state.

**Approach Chosen.** Reconcile all four surfaces to a single reconciled version
state — the repository's canonical dev version — derived by the
`version-manager` skill's dev-line and numbering-authority mechanics
(`.opencode#2732`), applied once and then held consistent going forward.

**Alternatives Considered & Why Discarded.**
- *Reconcile only the declaration surface* (advance `0.1.0` to match the tags):
  discarded — leaves the PR-title token track and the CHANGELOG/tag
  relationship unexamined, so the multi-surface divergence this finding names
  survives.
- *Treat each surface as independent* (the declaration is the tools package;
  the tags/CHANGELOG/PR titles are the deck): discarded — the version-manager
  skill and `.opencode#2732` already bind these as one repository version line;
  independence is the state that produced the drift.
- *Re-point existing tags or rewrite merged PR titles*: discarded — mutating
  released history violates the append-only preservation requirement and is a
  force/history-changing operation the deck prohibits.

**Key Design Decisions.** (1) One repository version line — the declaration,
tags, CHANGELOG, and PR-title tokens all name the same dev version. (2)
Append-only reconciliation — released history is preserved; only forward-looking
surfaces are edited. (3) Language-agnostic framing — the requirement names the
"canonical version declaration" surface generically, not a Python-package
version; `pyproject.toml` is this repository's concrete declaration location,
and the reconciliation rule applies to any repository regardless of its
declaration-file format. (4) The reconciled number is derived by the
version-manager at implementation time (`.opencode#2732` R-6 numbering
authority); the spec states the rule, not a pre-pinned literal.

**User Intent / Original Prompt.** Developer statement (2026-12-31): "triage
.opencode#2933; this is not a python specific issue - make sure to make it
language agnostic compatible." Observed failure (sighting dated 2026-12-31,
re-verified live at filing): the four version surfaces diverge as stated in the
Problem Statement.

## 2. Not Included

- Any new versioning rule or model change — `.opencode#2732` already owns the
  versioning model; this spec only reconciles this repository's surfaces to it.
- A release cut (closing `[Unreleased]` at the next release and tagging `v<base>`) —
  releasing is release-promoter's surface, out of scope here.
- Rewriting released history (existing tags, merged PR titles, published
  CHANGELOG release sections) — preserved, never edited.

## 3. Requirements

- **R-1.** The repository's version surfaces SHALL name one reconciled version
  state — the repository's canonical dev version (`X.Y.Z-dev.N` form per
  `.opencode#2732`): the canonical version declaration reads it, the release/dev
  tag series continues at it, the CHANGELOG's open section targets it, and the
  PR-title version-token derives from it (the token's source is the reconciled
  canonical version, per `.opencode#2732` R-5). Preserved historical merged-PR
  tokens and existing tags (R-3) are acknowledged history — never rewritten to
  match, and never required to be mutually consistent with the reconciled
  state.
- **R-2.** After reconciliation, no version surface SHALL be left diverging
  from the reconciled state: the canonical version declaration SHALL NOT retain
  its stale `0.1.0`. (Must-not-happen: a surface left diverging after
  reconciliation.) A future divergence is an encounter-class finding under the
  check-on-touch/bitrot duty, never a tolerated state — and its prevention is
  that existing duty's scope (plus the version-manager dev-line recomputation,
  `.opencode#2732` R-2), not this spec's deliverable.
- **R-3.** Reconciliation SHALL preserve already-released history — published
  CHANGELOG release sections, existing tags, and merged PR titles remain
  recorded (append-only reconciliation; no historical tag, section, or title is
  rewritten). (Unchanged-behavior preservation.)

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | The declaration, the tag series, and the CHANGELOG open section name one consistent version state | structural | Extract the current version claim from each of the three surfaces (declaration value, highest version tag, CHANGELOG open-section target) and assert they are mutually consistent — no current surface claims a value the others contradict |
| SC-2 | The canonical version declaration is advanced from its stale `0.1.0` to the reconciled dev version | structural | Read the declaration surface and assert it equals the version-manager-derived `X.Y.Z-dev.N` (base `X.Y.Z` = the next-release target per `.opencode#2732` R-2, re-derived when accumulated `[Unreleased]` categories outgrow it; `N` = highest `v<base>-dev.*` tag + 1), not `0.1.0` |
| SC-3 | Released history is preserved — nothing removed, additions only | structural | Capture the pre-reconciliation release-tag set, CHANGELOG release sections, and merged PR-title set; re-read after reconciliation and assert each is a subset of the post-reconciliation state (no tag, section, or title rewritten) |

## 5. Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| `.opencode#2732` (`[SPEC] Mandate semver versioning across release and dev PR tracks`) | Owns the versioning model (dev-line, PR-title token form, numbering authority) the reconciliation applies | satisfied (delivered) |
| `version-manager` skill | Owns version discovery, dev-line mechanics, and numbering authority executed at implementation | satisfied |
| `release-promoter` / `changelog-generator` skills | Consumers that read the reconciled surfaces | satisfied |
| `git-workflow-pr` skill | Owns the PR-title version-token form (`.opencode#2732` R-5) | satisfied |

## 6. Traceability

| Requirement | Verified by |
|-------------|------------|
| R-1 | SC-1, SC-2 |
| R-2 | SC-2 |
| R-3 | SC-3 |

## 7. Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| Canonical version declaration | file | `.opencode/pyproject.toml` line 3 (`version = "0.1.0"`) | read 2026-12-31, fresh trunk-tip fetch |
| CHANGELOG release sections | file | `.opencode/CHANGELOG.md` | read 2026-12-31 |
| Tag series | git | `.opencode` `git tag \| sort -V` | read 2026-12-31 |
| Merged PR titles | remote | `gh pr list --repo michael-conrad/.opencode --state merged` | read 2026-12-31 |
| Versioning model | spec | `.opencode#2732` | read 2026-12-31 |
| Dev-line mechanics | skill | `.opencode/skills/version-manager/SKILL.md` | read 2026-12-31 |

## 8. Cost Frame

- SC-1 (cross-surface agreement): the reconciliation's own verification;
  skipping it is the original defect — a single-surface reading returning a
  contradicted claim.
- SC-2 (declaration advance): a cheap file read; skipping it lets the `0.1.0`
  declaration survive unnoticed until a release run composes from a wrong
  version.
- SC-3 (history preservation): a cheap tag-list + section + PR-title read;
  skipping it risks an append-only reconciliation silently mutating released
  history.

## 9. Edge Cases

| Condition | Expected behavior | Resolution |
|-----------|-------------------|------------|
| Accumulated `[Unreleased]` categories outgrow the current dev base mid-reconciliation | The version-manager re-derives the base per `.opencode#2732` R-2 | Re-derive the base before fixing the declaration; state the justification |
| A release is cut during reconciliation | `[Unreleased]` closes at the current dev base, `v<base>` tagged, and the dev line reopens at the next base | Reconciliation resumes against the new post-release state |
| A versioned PR title names a base other than the reconciled one | The token contradicts the reconciled state | Encounter-class finding (`.opencode#2732` R-5 adherence), not a tolerated state |

## 10. Completion gate

Every success criterion SC-1..SC-3 passes before the deliverable is complete;
partial reconciliation is not permitted.
