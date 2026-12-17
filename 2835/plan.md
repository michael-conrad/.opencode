<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, .opencode#2835 — plan for the in-place deck-text amendment governed by this issue's spec -->

# Plan — .opencode#2835: spec artifacts stay operationally self-contained

## 1. Goal

This plan delivers the two in-place deck-text amendments the issue's spec
(R-1–R-5) states: a rule-6 revision-discipline sub-clause in
`skills/spec/SKILL.md` covering mid-implementation operative-truth deltas
(SC-1, SC-2), and the spec-staleness class added to the `issues` card's
artifact-content-defect trigger in `skills/issues/SKILL.md` (SC-3), with the
delivered-record interlock carried by both passages (SC-4) and the
preservations the spec states verified (SC-5, SC-6). Issue: `.opencode#2835`.

## 2. Execution surface

- Repository: the `.opencode` deck repository (the parent workspace's registered
  submodule at `.opencode/`), branch `2835-spec-self-containment-delta`, base
  tip `70a6df130` (trunk tip verified against `origin/main` at branch creation).
- RED evidence surface: the spec card rule-6 passage (lines ~102–149 at base
  tip) and the issues card artifact-content-defect trigger passage (lines
  ~315–339 at base tip) — read on the deliverable tree.
- Environment fact: the two deliverable files are prose (YAML frontmatter +
  Markdown); no build tool consumes them — the RED/GREEN instruments are
  content reads per the spec's stated instruments.
- Boundary exclusions: no change to the `local-issues` tool or any script
  (R-5/SC-6); no floor, third-card, or reference-file edit (spec's Not
  Included); no revision-history or status indicator added to any artifact;
  no retroactive sweep of existing store artifacts.

## 3. Items

### Item 1 — Rule-6 operative-truth amendment sub-clause (spec card)

- **Deliverable** — in `skills/spec/SKILL.md` rule 6, a normative sub-clause
  (`.opencode#2835`) stating: any change to a stated requirement's operative
  truth — including a mid-implementation behavior delta an implementation
  session resolves differently than the provision states — amends the spec
  artifact in place in the same workflow (provisions updated, superseded text
  deleted in the same action, SC set updated as the resolution requires),
  the artifact reading standalone-true after the change; the prohibition that
  validation records and PR bodies carry process history only, never
  operative amendment text, with the artifact the sole surface the operative
  truth lives on; and the SC-4 interlock half — repair-on-discovery of a
  stale provision restores consistency with the operative truth the delivered
  work established, while new or changed operative requirements on a delivered
  record keep the delivered-record gate's naming authority.
- **RED** — read the rule-6 passage on the deliverable tree: the passage keys
  revision on review findings and states no implementation-delta class, no
  validation-record/PR-body prohibition, no interlock half — the SC-1/SC-2
  instrument read fails against the unamended text.
- **GREEN** — insert the sub-clause into rule 6 in place, beside the existing
  revision-discipline machinery; no amendment to any existing mechanism's
  text; frontmatter provenance line gains the `.opencode#2835` citation.
- **Tier marks** — no tests authored; instrument class: fact check (content
  read per SC-1/SC-2/SC-4 instruments).
- **Instrument** — the SC-1, SC-2, and SC-4 spec-side reads: rule 6 states the
  delta class, the in-place mechanics, both prohibition surfaces with the
  sole-truth consequence, and the interlock half.
- **Guard** — SC-5's four mechanisms (delivered-record gate #2797, scoping
  analysis, fat/self-conflict re-evaluation, stacking analysis — all #2832)
  stand unweakened at their anchors: the sub-clause is additive; the SC-5
  read runs after GREEN.

### Item 2 — Spec-staleness class in the artifact-content-defect trigger (issues card)

- **Deliverable** — in `skills/issues/SKILL.md`, the artifact-content-defect
  trigger passage gains the spec-staleness class: a spec artifact whose
  operative provision diverges from the known operative truth of the work it
  governs is a record-content defect, repaired on discovery in the same
  workflow, in place, never reported-and-waited; the class's statement points
  at the spec card's rule-6 duty (canonical `Read [Text](path)` form) instead
  of restating its mechanics; the SC-4 interlock half — the repair restores
  consistency with the operative truth the delivered work established, and
  new or changed operative requirements keep the naming authority.
- **RED** — read the trigger passage on the deliverable tree: its named
  taxonomy is validator-YAML classes only; no staleness class, no pointer —
  the SC-3 instrument read fails against the unamended text.
- **GREEN** — append the staleness-class sentences to the trigger passage in
  place; existing YAML taxonomy classes stand unchanged (additive only);
  frontmatter provenance line gains the `.opencode#2835` citation.
- **Tier marks** — no tests authored; instrument class: fact check (content
  read per SC-3/SC-4 instruments).
- **Instrument** — the SC-3 and SC-4 issues-side reads: the taxonomy carries
  the class and repair-on-discovery posture, the `Read` pointer resolves to
  the rule-6 sub-clause (verified by `./.opencode/tools/reference-integrity`
  for the deck-relative link), and the interlock half is stated without
  granting the repair class naming authority.
- **Guard** — SC-5 (as in item 1) and the trigger's existing content
  (validator taxonomy, repair procedure, validation-record emission half)
  stand unchanged: additive insertion, verified by the same post-GREEN read.

### Item 3 — Whole-diff change-surface closure (verification-only)

- **Deliverable** — none (no file changes); closes SC-6 and the suite-green
  gate for the deliverable.
- **RED** — not applicable (verification-only item; SC-6 is the absence R-5
  states, observed directly by the changed-file enumeration).
- **GREEN** — not applicable; runs the SC-6 instrument over item 1 and
  item 2's committed state.
- **Tier marks** — no tests authored; instrument class: fact check
  (`git diff --name-only`).
- **Instrument** — on the deliverable branch, `git diff --name-only` against
  base tip `70a6df130` lists exactly `skills/spec/SKILL.md` and
  `skills/issues/SKILL.md`; a third path fails SC-6.
- **Guard** — the boundary exclusions of §2: the enumeration is the guard
  that no excluded surface entered.

## 4. Dependency order

Item 1 precedes item 2 because the issues-card pointer (SC-3) must resolve to
the rule-6 sub-clause SC-1 checks — the pointer's target text exists only
after item 1's GREEN. Item 3 last: it observes the whole diff both items
produce and is the cycle's suite-green/form. Each item's RED reads the
deliverable tree at base tip (item 1) or at item 1's committed state
(item 2's pointer-resolution instrument).

## 5. Deferrals

No deferred decisions — the spec's design decisions (placement, mechanics,
single-sourcing, no-machinery boundary) are stated in the requirements and
carried verbatim into the items.

## 6. Traceability

| Item | SCs |
|------|-----|
| 1 | SC-1, SC-2, SC-4 (spec side), SC-5 (guard) |
| 2 | SC-3, SC-4 (issues side), SC-5 (guard) |
| 3 | SC-6 |

Every SC is covered (SC-4 by both passages' items as its instrument requires
both sides); every item traces to at least one SC.

## 7. Verification summary

- All six SCs verify through the fact-check class their instruments state:
  content reads of the two card passages (SC-1–SC-5), `reference-integrity`
  for the added Read link, and the `git diff --name-only` enumeration (SC-6,
  run at item 3/cycle time and restated in the PR body).
- No authored tests exist (the deliverable is deck prose; no test machinery
  applies). Cycle-time runs: the item instruments after each GREEN.
- Unobserved failure modes and their routes: a materially weaker or
  divergent statement of the amendment than the spec's wording — reviewer
  judgment at the plan validation dispatch and the `verify` card's
  fresh-context reviewer; a canonical-form violation in the added cross-
  reference — `reference-integrity` (fact check); a stale or weakened
  existing mechanism — the SC-5 read in both items' guard fields.
- PR-check time: SC-6's diff enumeration restated in the PR body's test
  evidence; no pr-validation tests exist (no runtime surface).

## 8. Status boundary

No status tracking in this plan body; implementation state lives in the
pipeline, measured loop history in the issue's validation record.
