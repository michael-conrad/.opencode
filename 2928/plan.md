<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->

# Plan — .opencode#2928: the dangling-deferral validation defect class

## 1. Goal

Deliver `.opencode#2928`'s spec: `skills/spec/references/validation-standards.md`
gains one standing defect class covering the dangling deferral (R-1/R-2 —
SC-1/SC-2), phrased as reviewer judgment with three closed resolution routes,
added inside the page's Defect classes enumeration with zero change to any
pre-existing content (R-3 — SC-3). One file is edited; the deliverable is deck
content under the governance path the spec states.

## 2. Execution surface

- **Repository/branch:** the `.opencode` deck checkout tracked as the parent
  repo's submodule; work branch
  `feature/2928-deferral-integrity-class` off the verified remote trunk tip
  of `main` (verified live at the `git-workflow-branch` trunk-freshness step).
- **Edit target:** `skills/spec/references/validation-standards.md` —
  the sole implementation file.
- **Environment fact:** the delivery PR is filed against
  `michael-conrad/.opencode` (`git@github.com:michael-conrad/.opencode.git`).

**Boundary exclusions** (each with ground):
- No edit to `skills/verify/SKILL.md` — the validation dispatch already
  applies the criteria source as-is (spec §5, verified).
- No edit to the `spec` card or the spec structure standards — no new
  mandatory section; the check lives in the criteria source (spec §2).
- No retroactive SC on `.opencode#2909`/`#2910` — delivered-target/scope
  ruling in spec §2.
- No keyword/trigger-word machinery anywhere in the class text — R-1's
  MUST NOT and the standards' framing discipline.
- No `.issues/`-tracked source/test content — the store is metadata-only
  (workspace guide).

## 3. Items

**Item 1 (SC-1, SC-2).**
- **Deliverable:** one defect class, inserted into `validation-standards.md`
  as an enumerated member of the page's Defect classes list (after class 11,
  before "## Analysis families") in a single insertion commit. The class
  states the dangling-deferral defect — a spec's (or its spec set's) deferral
  marker (work named as deferred, scheduled outside the current spec's own
  scope) resolving to no matching implementer — carries the three closed
  resolution routes (a) a named implementer: an existing store/tracker record
  in any pipeline state (including pending), named by qualified
  `{owner}/{repo}#N`-form reference and carrying the deferred item at the
  review's time; (b) explicit exclusion under the spec structure standard's
  §2 Not Included; (c) the item inside the current spec's own scope — states
  the finding consequence for a non-resolving deferral, and carries the
  class's re-application duty: the implementer's existence is verified at the
  review's time, so a record that closed or emptied without delivering is no
  implementer at that review.
- **RED:** content read of the current page finds no defect class covering a
  deferral marker with no matching implementer, in or out of the
  enumeration — the gap the class fills.
- **GREEN:** the insertion commit adds the class directly inside the
  enumeration as a numbered member; no detached note anywhere on the page,
  no separate activation mechanism, and no keyword/trigger-word machinery —
  marker recognition and route resolution are reviewer judgment.
- **Tier marks:** no authored test — instrument class is a fact check
  (content reads of the delivered page).
- **Instrument:** SC-1's content read (class text present, all three routes,
  finding consequence, no keyword machinery) and SC-2's content read
  (enumerated member; no separate activation mechanism).
- **Guard:** sibling classes 1–11 and the page's other sections — SC-3's
  branch-diff instrument (item 2) is the preserving guard for all
  pre-existing text; the enumeration's numbering continuity (1–11 unchanged,
  the new member sitting behind class 11) is checked in the same reads.

**Item 2 (SC-3).**
- **Deliverable:** the preservation assertion over the delivered page —
  additions only at the class's insertion point; zero renumbering or
  rewording of defect classes 1–11 and of the analysis families,
  negative-space check, extraction-completeness walk, repo-boundary
  containment, loop, and criteria-invariance sections.
- **RED:** the branch diff of the work branch against its base shows any
  change outside the class's single insertion point, any renumbering, or any
  rewording if item 1 implemented those defects (the assertion fails against
  such a state; it runs green only against an additions-only diff).
- **GREEN:** remediate any found alteration in place — restrict the diff to
  the class insertion (the criterion is preservation; there is no
  change-route for an altered sibling).
- **Tier marks:** no authored test — instrument class is a fact check
  (branch diff content read).
- **Instrument:** SC-3's branch-diff content read against the pre-change
  state (the delivery PR's branch diff).
- **Guard:** the guard here is the instrument itself — the branch diff is
  the closed-set check over every section the change could alter; for a
  single-file additive change no additional guard exists or is needed.

## 4. Dependency order

Item 1 → item 2. Item 1 authors and places the class; item 2's diff assertion
is only meaningful against the completed page state, so it cannot precede or
run concurrently with item 1. No cycles: no item depends on a later item.

## 5. Deferrals

- The class's exact prose wording: owned by the spec's R-1/SC-1 text (the
  spec is the decision surface; the plan carries its content, it does not
  re-decide it).
- The deck edit's admission at implementation time: routed to the
  `skill-creator` card's admission gate (spec §5 names the card) — no
  decision deferred to a later plan item.
- No deferred decisions remain otherwise: the plan defers nothing unowned.

## 6. Traceability

| Item | SC |
|---|---|
| 1 | SC-1, SC-2 |
| 2 | SC-3 |

## 7. Verification summary

- Both items verify through fact checks (content reads) — no authored
  tests exist; the spec's SCs are all structural with content-read
  instruments, and the plan adds none.
- Cycle-time runs: the deck tool unit suite
  (`cd .opencode && uv sync && uv run pytest` — the parent repo's canonical
  commands) runs green on the work branch before any PR creation; the
  fresh-context `verify` PASS dispatch against the spec's SCs runs before
  PR creation.
- PR-read-time: SC-3's branch-diff instrument runs at, and is recorded with,
  the fresh-context verify dispatch against the PR's branch state.
- **Unobserved failure modes closure:** the only failure mode the fact
  checks do not observe is a semantic defect the SC instruments are too weak
  to name (e.g. the class phrased as a scan despite no keyword machinery) —
  the route that catches it is the fresh-context verify dispatch's reviewer
  judgment applying the validation standards themselves to the delivered
  page; a store-side defect class would additionally surface through the
  store's `validate-yaml` sweep.
