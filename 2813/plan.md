<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->

# Plan — changelog-absent release version derivation branch (.opencode#2813)

## 1. Goal

Implement the two SCs of the validated spec at `.opencode/.issues/2813/spec.md`
(PASS, zero findings, 2026-12-04): `release-promoter`'s Tag and release
section gains the changelog-absent branch (SC-1) as an additive amendment
preserving the delivered changelog-present derivation (SC-2). The change
answers issue `.opencode#2813` (converted record) and touches exactly one
file, `skills/release-promoter/references/operating-protocol.md`, in the
`.opencode` repository.

## 2. Execution surface

Repository: `.opencode` (submodule checkout of `michael-conrad/.opencode`;
branch and base tip verified live at implementation start by the
`git-workflow-branch` card's trunk-freshness check — plan states no static
tip). Branch: feature branch per that card's naming, created before the
first modified file. Environment facts: Markdown-only change — no build, no
test framework, no language card in scope; verification instruments are
file reads and greps through ordinary tooling. Deck-consumption boundary
note: this record's home repo IS the deck repository, so the change is
authored here and lands through this repository's PR process (human merge),
per the record's stated governance path.

## 3. Items — one item per success criterion

**Item 1 — the changelog-absent branch (SC-1).**
- **Deliverable:** the Tag and release section of
  `skills/release-promoter/references/operating-protocol.md` states the
  changelog-absent branch at the release-conversion step: the absent-source
  condition (no changelog and no declared version, i.e. no semver history),
  the route to `version-manager`'s first-semver adoption (rules 7–8, with
  the agent's select-and-justify authority and the developer-directive
  override), and the historical-tag-derivation prohibition.
- **RED:** read of the section on current trunk shows the release-conversion
  step carries the changelog-dependent derivation with no absent-source
  condition, no `version-manager` route, and no historical-tag prohibition
  (the grep `version-manager|first-semver` over `skills/release-promoter/`
  returns no matches) — the spec's stated gap.
- **GREEN:** one additive amendment to the release-conversion step, adding
  the branch sentence(s) and leaving every existing sentence in the section
  byte-identical.
- **Tier marks:** no tests authored; instrument class — fact check (file
  read + grep).
- **Instrument:** read the section; each of SC-1's three elements is
  present and matches R-1's text; the grep of `version-manager|first-semver`
  over `skills/release-promoter/` now returns matches confirming the route
  exists in-card.

**Item 2 — preservation of the delivered changelog-present derivation (SC-2).**
- **Deliverable:** executed verification evidence that the delivered
  changelog-present derivation (``#2732`` R-4's sentence — "the release
  number is re-derived from the changelog, authoritative over the dev base's
  claim") remains stated at the release-conversion step and in substance
  unmodified, with Item 1's branch positioned as the absent-source case
  rather than replacing the delivered derivation. No file change; this item
  verifies Item 1's commit.
- **RED:** on Item 1's amended section, the assertion fails if the delivered
  sentence was dropped, rewritten, or if the branch displaced it — Item 1's
  commit is Item 2's RED precondition (the daisy-chain).
- **GREEN:** instrument passes on the amended section: both the
  changelog-present derivation and the absent-source branch are stated at
  the step; the delivered sentence is in substance unmodified (wording may
  not even change — the additive constraint demands byte-identity for
  existing sentences).
- **Tier marks:** no tests authored; instrument class — fact check (file
  read against the pre-amendment captured text).
- **Instrument:** diff the pre-amendment captured section text against the
  amended text: expected delta = only the added branch sentences; then read
  the amended section and confirm both derivations are stated.

## 4. Dependency order

Item 1 precedes Item 2: Item 2's assertion only has content once the
amendment exists (its RED precondition is Item 1's commit), and Item 1 is
the only change the deliverable needs — no later item depends on an earlier
item's absence. No cycles.

## 5. Traceability

| Item | SC(s) |
|------|-------|
| Item 1 | SC-1 |
| Item 2 | SC-2 |

Both SCs covered; no orphans in either direction. No item traces to an SC
absent from the validated spec.

## 6. Verification summary

Both items verify through fact checks (file reads, grep, captured-text diff)
— no authored tests exist anywhere in this plan; no recorded dispatch
evidence is planned; all verification runs at cycle time (implementation).
No heavy-tier machinery is involved; nothing routes to on-demand runs. The
`verify` card's fresh-context reviewer runs at PR-readiness per its own
card, outside this plan's items.

## 7. Status boundary

The plan body carries no STATUS fields, completion markers, or progress
indicators; implementation state lives in the pipeline, and the issue's
validation record (`.opencode/.issues/2813/audit/validation.yaml`) owns
measured loop history. This section states that boundary; no status content
appears elsewhere in the plan.

