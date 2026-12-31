# [BITROT] version surfaces diverge (pyproject 0.1.0 / tags v0.4.0-dev.23 / CHANGELOG 0.3.0 / PR tokens v0.4.0+v0.5.0)

- **Issue:** .opencode#2933
- **Remote:** https://github.com/michael-conrad/.opencode/issues/2933
- **Label:** bitrot
- **Filed:** 2026-12-31 (sub-agent, deprecation-encounter-protocol R-4/R-13 filing mechanics)
- **Class:** staleness / superseded-practice [BITROT] — intent-decidable "current truth" component, filed not self-repaired
- **Status:** open, awaiting developer triage

## Problem

The repository's version surfaces name four different version states. A
workflow reading any single surface gets a claim contradicted by the other
three; version-dependent automation (release-composition gates,
version-manager operations, changelog work, PR-title version-token
conventions) resolves a wrong state from at least one surface.

## Witnessed evidence (sighting dated 2026-12-31)

Discovered 2026-12-31 during `.opencode#2910` PR-prep work while reading the
version surfaces under the check-on-touch duty; re-verified live at filing
time (2026-12-31):

1. **pyproject.toml** line 3: `version = "0.1.0"` (package declared at 0.1.0).
2. **Git tags** reach `v0.4.0-dev.23` — `git tag | sort -V | tail` shows
   `v0.2.0, v0.3.0, v0.4.0-dev.0, v0.4.0-dev.15, v0.4.0-dev.16,
   v0.4.0-dev.23`.
3. **Merged PR-title tokens** claim `v0.4.0-dev.N` and `v0.5.0-dev.N`
   (`gh pr list --state merged`): `v0.4.0-dev.24 feat(#2885)…` (#2892),
   `v0.5.0-dev.2 feat(#2882)…` (#2884), `v0.5.0-dev.1 fix(#2880)…` (#2883).
   Richer drift inside this surface: PR-title dev tokens reach `.31`
   (#2879 `v0.4.0-dev.31 feat(#2873)…`) while the tag series stops at
   `.23`, and the token `v0.4.0-dev.24` repeats across PRs #2840, #2863,
   #2864, #2878, #2892.
4. **CHANGELOG.md**: latest released section is `## [0.3.0] - 2026-10-13`,
   preceded by `## [Unreleased]` — 0.4.0 was never closed as a release
   section and 0.5.0 was never opened.

Net: the declared package version, the tag state, the CHANGELOG release
sections, and the PR-title version tokens are four divergent version states.

## Classification (proximity / mechanical-ness)

Mostly a staleness / superseded-practice finding. The "current truth" value —
0.4.0 vs 0.5.0 vs a dev increment — is a judgment call: intent-decidable, so
it files rather than self-repairs (R-6/R-4 route).

## Scope

Reconcile the four version surfaces to a single stated version state:
`pyproject.toml` `version`, the release tag series, the CHANGELOG release
sections, and the PR-title version-token track. The owning spec decides the
target state and the reconciliation mechanics.

## Requirements

- R-1: The four version surfaces (pyproject `version`, release tags, CHANGELOG
  release sections, PR-title version tokens) SHALL name one reconciled version
  state.
- R-2: After reconciliation, no version surface SHALL silently diverge from
  the reconciled state again — a subsequent divergence is an encounter-class
  finding, not a tolerated state. (Must-not-happen: a surface left diverging
  after reconciliation.)
- R-3: Reconciliation SHALL preserve already-released history — published
  CHANGELOG release sections and existing tags remain recorded (append-only
  reconciliation). (Unchanged-behavior preservation.)

## Impact

Consumers: release tooling and any workflow reading the declared version —
the `version-manager` skill, release-promoter's clean-room gate,
changelog-generator, and the PR-title version-token convention the merged-PR
history shows in use. Risk: version-dependent automation resolves a wrong
state (e.g. release composition reading `pyproject` 0.1.0 while tags claim
`v0.4.0-dev.23` and PR titles claim a 0.5.0 track).

## Out of scope

- Self-repair in the encounter session (the "current truth" class is
  intent-decidable; this ticket files instead).
- Any version bump or `pyproject`/CHANGELOG edit executed under this ticket
  itself — those are the promoted spec's planned scope.

## Promotion path

Developer triage → full spec via the normal pipeline. When the spec runs,
the `version-manager` skill owns version operations.

## Search-before-POST record

Tracker search (`gh search issues` / `gh issue list --label bitrot`) and
local-store search (`local-issues search --query` for "version bitrot",
"pyproject version", "CHANGELOG stale", "BITROT version"): no existing ticket
covering the version-surface divergence. New filing on that result.
