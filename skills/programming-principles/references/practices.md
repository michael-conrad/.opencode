<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, .opencode#2557 (semver expectation); restored from defunct 087-no-backward-compat, .opencode#2557 -->

# Industry-Standard Practices

Expectations the industry treats as default professional practice. This card
states the expectations — the **what and why** — not the operations: where an
operation has an owning card, defer to it.

## Versioning discipline (semver)

Released artifacts carry version numbers that mean something. Under semver
discipline: breaking changes bump the major, new features the minor, fixes the
patch; pre-release and build metadata follow the same spec's forms.
Currency-verified against the live Semantic Versioning 2.0.0 specification
(2026-12-18). Refresh trigger: before work relies on or extends this
expectation after its stated currency date, re-read the semver specification
at its current version; a reliance without that re-verification states the
relied-on claim's staleness in the deliverable.

- Choose the version that communicates the change honestly — a "patch" release
  that breaks consumers is a defect, not a version number.
- Every repository this deck manages carries semver versioning across both
  tracks: release PRs carry the release version, and regular PRs carry the
  in-progress dev version — the version token leads the PR title
  (`git-workflow-pr`).
- The expectation lives here; the operations live in `version-manager` (finding
  version strings, choosing the level from the changelog category, updating
  them consistently, and the dev-line mechanics) and `changelog-generator` (the
  release-notes body); `release-promoter` owns the release conversion. When a
  change needs a version bump, the expectation tells you which level is honest;
  those cards perform it.

## Compatibility and deprecation

**No backward-compatibility shims during internal refactoring.** When
refactoring internal (non-public API) code, do not create backward-compat
aliases, deprecation warnings, or compatibility shims — fix all callers
immediately. Clean breaks are less confusing and less wasteful.

**Exception — public APIs with external consumers:** use deprecation cycles per
standard practice. Announce the deprecation, keep the old surface working
through the cycle, and remove it on the announced schedule.
Currency-verified against current sources 2026-12-18 (the semver
specification's deprecation FAQ and Python's typing-module deprecation timeline
read live in this session's verification). Refresh trigger: before work relies
on or extends this expectation after its stated currency date, re-read the
current deprecation guidance for the affected platform; a reliance without
that re-verification states the relied-on claim's staleness in the
deliverable.

## Growth note

This card starts with the stated expectations above and grows evidence-gated: a
new practice enters when a real failure or a developer directive shows the
expectation is missing — never speculatively.

