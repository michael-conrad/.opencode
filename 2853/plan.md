# Plan — Part 2: the codebase-inspecting families relocated out of the spec criteria source

## Goal

Implement `.opencode#2853`'s spec: remove the Feasibility, Research adequacy,
and Blast radius analysis families and the negation-claim exhaustiveness prong
from the spec stage's criteria source
(`skills/spec/references/validation-standards.md`), narrow the
Fabricated-claims family to sourcing, strike the delivered-work exit, close
every dangling reference, and state where the relocated questions now live —
the plan stage's criteria source, whose entries carrying them are the stacked
Part 3 (#2854) commit that lands first in the same branch.

## Execution surface

Repository: the deck repository (upstream `michael-conrad/.opencode`), worked
in the submodule checkout of `/home/muksihs/git/opencode-config/.opencode`.
Branch: the same feature branch as Part 3's commit, from the verified trunk
tip. This part's commit follows Part 3's commit in the stack — the umbrella's
ordering constraint — so the pointer sentence names a list that already
carries the four questions.

Boundary exclusions:

- `skills/plan/references/plan-validation-standards.md` is not edited here —
  Part 3 owns it; this part only relies on its entries carrying the four
  questions at this commit's RED/GREEN time.
- The criteria source's defect classes, verdict contract,
  Extraction-completeness walk, Repo-boundary containment, and Criteria
  invariance sections are edited only where R-2's dangling-reference rule
  names them; the change does not restructure the source.
- No consumer card (spec card rule 7, plan card, verify card, issues card) is
  edited — the umbrella's shared-reference-consumer seam states none of them
  cites a provision the removals change except through this file's own text.

## Items

- **Item 1 — remove the three families and the exhaustiveness prong
  (SC-1, R-1).**
  - **Deliverable:** the analysis-families list states no Feasibility,
    Research adequacy, or Blast radius family; the Negative-space check
    states no negation-claim exhaustiveness prong.
  - **RED:** read the source at the current tip — all three families present
    (lines 185–190, 203–206, 207–210), the prong present (lines 239–241).
  - **GREEN:** delete the three family entries and the exhaustiveness prong
    bullet.
  - **Tier marks:** no test authored — instrument class: fact check (file
    read).
  - **Instrument:** read both sections at the changed tip; confirm absence
    (SC-1).
  - **Guard:** all other family entries (Traceability, Causal sufficiency,
    Problem fit, Fabricated claims, Internal contradiction, Escape hatches,
    Gap analysis, Scope narrowness, Cross-reference sufficiency,
    Decomposition, Safety) remain stated; the Negative-space check's Negation
    and Preservation questions remain.

- **Item 2 — narrow the Fabricated-claims family (SC-3, R-3).**
  - **Deliverable:** the family conditions on the absence of a cited source
    and names no verification against the implementation tree.
  - **RED:** read the family at the current tip — it conditions on "a
    current-state assertion never checked against the artifact or code it
    describes" and defers the exhaustiveness question to the Negative-space
    check.
  - **GREEN:** delete that conditioning clause and the exhaustiveness
    cross-reference, keeping the cited-source requirement.
  - **Tier marks:** no test authored — instrument class: fact check (file
    read).
  - **Instrument:** read the family at the changed tip (SC-3).
  - **Guard:** the family keeps its claim-without-source ground and the
    write-time-verification finding it names.

- **Item 3 — close the dangling references (SC-2, R-2).**
  - **Deliverable:** the Negative-space check's stated count of its question
    classes equals the number it lists; the sentences pointing at removed
    material are amended; and the analysis-families list states where the
    relocated questions are now stated (the plan stage's criteria source).
  - **RED:** read the Negative-space check at the current tip — it states
    "the three question classes" and the families-below sentence names
    "fabricated claims's negation form"; after Items 1 and 2 both point at
    removed material.
  - **GREEN:** amend the check's count and the families-below sentence to
    match the surviving Negation and Preservation classes; add the pointer
    sentence recording that the Feasibility, Research adequacy, Blast radius,
    and exhaustiveness questions are stated in the plan stage's criteria
    source (`skills/plan/references/plan-validation-standards.md`) — landed
    by the stacked Part 3 commit that precedes this part.
  - **Tier marks:** no test authored — instrument class: fact check (file
    read).
  - **Instrument:** whole-file read at the changed tip; confirm count equals
    listed classes, pointer present, no sentence refers to the removed
    material (SC-2).
  - **Guard:** the check's omission question and proactive-check framing are
    unchanged; the extraction-completeness walk's text is untouched.

- **Item 4 — strike the delivered-work exit (SC-4, R-4).**
  - **Deliverable:** no clause in the source lets a validation cycle exit, or
    reconcile the owning ticket, on executed evidence that the owning issue's
    deliverables are already delivered.
  - **RED:** read the delivered-work exit paragraphs at the current tip
    (lines 305–310).
  - **GREEN:** delete the delivered-work exit paragraph whole (DEC-4); amend
    the provenance header to drop the reference to the amendment that
    introduced it.
  - **Tier marks:** no test authored — instrument class: fact check (file
    read).
  - **Instrument:** whole-file read end to end at the changed tip; confirm no
    such clause survives in any section (SC-4).
  - **Guard:** the loop's spin judgment, structural re-evaluation triggers,
    recovery rule, and validation-record recording rule are untouched; the
    escalation exits stand.

- **Item 5 — stack-tip citation resolution (spec #2854 SC-3).**
  - **Deliverable:** verification-only confirmation, carried as this part's
    commit's stack state — the plan-side criteria source's citation resolves
    to the spec-side analysis-families list, and that list states where the
    four questions are now stated.
  - **RED precondition:** this item's reads run after Item 4's commit, when
    every commit of the stack has landed — the RED assertion, checked at
    Part 3's own commit boundary, was: the spec-side list named no home for
    the questions. That failing state is what this stack's change resolves.
  - **GREEN:** none in this file beyond Items 1–4 — the pointer sentence Item
    3 adds plus the stack's Part 3 commit are the change; this item's cycle
    closes on the instrument at the stack tip.
  - **Tier marks:** no test authored — instrument class: fact check (file
    read).
  - **Instrument:** read the plan-side citation (line 94 region) and its
    resolved target at the stack tip; confirm the target list states where
    the four questions are now stated (spec #2854 SC-3, alongside Part 2's
    own SC-2).
  - **Guard:** this item edits nothing; the guard is the read itself.

## Dependency order

Item 1 (removals) → Item 2 (family narrowing) → Item 3 (dangling-reference
closure, sequenced after the deletions and narrowing that create the dangling
references it closes and after the family's reworded state the
families-below sentence must match) → Item 4 (delivered-work exit strike,
independent prose; also amends the provenance header) → Item 5 (stack-tip
reads, which depend only on already-landed commits — Part 3's commit precedes
this part, and Items 1–4 precede Item 5). Part 3's commit precedes this
part's items in the branch stack, so the pointer sentence and the plan-side
entries exist together from this part's first commit onward.

## Deferrals

No deferred decisions — the spec's DEC-1 through DEC-5 and the R-1 – R-4
statements decide every edit; the pointer sentence's named destination is
decided by Part 3's landed entries.

## Traceability

| Item | SCs |
|------|-----|
| 1 | SC-1 |
| 2 | SC-3 |
| 3 | SC-2 |
| 4 | SC-4 |
| 5 | spec #2854 SC-3 (stack-tip joint verification) |

## Verification summary

Items 1–4 verify through fact checks (file reads at the changed tip); Item 5
is the stack-tip read covering the cross-part SC — no authored tests exist;
no tier marks apply. Failure modes the fact checks do not observe — a dangling
reference outside the read sections, wording that re-introduces a removed
question's framing — are caught by this part's SC-2/SC-4 whole-file reads, the
fresh-context validation dispatch (spec validation standards), and PR review.
