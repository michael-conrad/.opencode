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

**Item 1 (SC-1).**
- **Deliverable:** defect class text in `validation-standards.md` stating
  the dangling-deferral defect (a deferral marker — work named as deferred,
  scheduled outside the current spec's own scope — resolving to no matching
  implementer), the three closed resolution routes — (a) a named implementer:
  an existing store/tracker record in any pipeline state (including pending),
  named by qualified `{owner}/{repo}#N`-form reference and carrying the
  deferred item at the review's time; (b) explicit exclusion under the spec
  structure standard's §2 Not Included; (c) the item inside the current
  spec's own scope — and the finding consequence for a non-resolving deferral.
- **RED:** content read of the current page finds no defect class covering a
  deferral marker with no matching implementer — the gap the class fills.
- **GREEN:** one new enumerated class, added after class 11, phrased as
  reviewer judgment (marker recognition and route resolution are judgment;
  no keyword scan), carrying the class's re-application duty (the
  implementer's existence is verified at the review's time, so a record that
  closed or emptied without delivering is no implementer at that review).
- **Tier marks:** no authored test — instrument class is a fact check
  (content read of the delivered page).
- **Instrument:** SC-1's content read: the class text is present, carries
  all three routes and the finding consequence, and contains no
  keyword/trigger-word machinery.
- **Guard:** sibling classes 1–11 and the page's other sections — SC-3's
  branch-diff instrument is the preserving guard for all pre-existing text.

**Item 2 (SC-2).**
- **Deliverable:** the class's placement inside the page's "Defect classes"
  enumeration (numbered member 12, between class 11 and "## Analysis
  families") — not a detached note elsewhere on the page.
- **RED:** as item 1 leaves the page, the new class is not an enumerated
  member of the Defect classes list until the placement commit exists
  (daisy-chain: item 1's commit is this item's precondition).
- **GREEN:** the insertion lands directly inside the enumeration.
- **Tier marks:** no authored test — instrument class is a fact check
  (placement content read).
- **Instrument:** SC-2's content read: the class is an enumerated member; the
  page carries no separate activation mechanism for it.
- **Guard:** the enumeration's numbering continuity — the placement read
  confirms classes 1–11 keep their numbers and only the new member sits
  behind class 11.

**Item 3 (SC-3).**
- **Deliverable:** the preservation assertion over the delivered page —
  additions only at the two insertion points; zero renumbering or rewording
  of defect classes 1–11 and of the analysis families, negative-space check,
  extraction-completeness walk, repo-boundary containment, loop, and
  criteria-invariance sections.
- **RED:** a branch diff read of the delivery PR would show any change
  outside the class's insertion points, any renumbering, or any rewording if
  items 1–2 implemented those defects (the assertion fails against such a
  state).
- **GREEN:** remediate any found alteration in place — restrict the diff to
  the class insertion (no spec §3 change route exists; the criterion is
  preservation).
- **Tier marks:** no authored test — instrument class is a fact check
  (branch diff content read).
- **Instrument:** SC-3's branch-diff content read against the pre-change
  state on the delivery PR's branch.
- **Guard:** the guard here is the instrument itself — the branch diff is
  the closed-set check over every section the change could alter; no
  additional guard exists or is needed for a single-file additive change.

## 4. Dependency order

Item 1 → item 2 → item 3. Item 1 authors the class text; item 2 cannot place
what does not exist; item 3's diff assertion is only meaningful against the
completed page state. No cycles: no item's RED or GREEN reads a later item.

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
| 1 | SC-1 |
| 2 | SC-2 |
| 3 | SC-3 |

## 7. Verification summary

- All three items verify through fact checks (content reads) — no authored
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
