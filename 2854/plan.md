# Plan — Part 3: the relocated questions' new home

## Goal

Implement `.opencode#2854`'s spec: state the four relocated questions in the
plan stage's criteria source (`skills/plan/references/plan-validation-standards.md`),
each in its own entry — question (a) in the Feasibility defect class with both
prongs, question (d) as a member of the negative-space analysis family — so
they exist before Part 2 (#2853) strikes the spec-side families and points at
their new home. One edited file; the questions' elements follow R-1 verbatim.

## Execution surface

Repository: the deck repository (upstream `michael-conrad/.opencode`), worked
in the submodule checkout of `/home/muksihs/git/opencode-config/.opencode`.
Branch: one feature branch shared by the stacked parts, created from the
verified trunk tip per the git-workflow-branch card. This part's commit lands
first in the stack (the umbrella's ordering constraint: the questions are
stated before Part 2 strikes the families they replace).

Boundary exclusions:

- `skills/spec/references/validation-standards.md` is not edited here — Part
  2 owns it; this part only relies on the citation at its line 94 staying
  resolvable to the spec-side analysis-families list.
- No other section of `plan-validation-standards.md` is edited: the change
  touches the Feasibility defect class, the negative-space family, and — only
  where R-1's four questions need a home — no sibling entries beside them
  (R-2 forbids a second entry).
- No consumer card (`skills/plan/SKILL.md`, `skills/verify/SKILL.md`) is
  edited — both cite the file as a whole, not a provision this part changes.

## Items

- **Item 1 — question (a) joins the Feasibility defect class (SC-1, SC-2).**
  - **Deliverable:** the Feasibility defect class states both prongs of
    question (a): references to files, functions, libraries, or capabilities
    that do not exist; a set of criteria that are each satisfiable alone but
    jointly impossible.
  - **RED:** read the Feasibility defect class at the current tip — it
    carries only the nonexistent-surface prong (phrased against its own RED
    steps) and neither prong of question (a) as R-1 states it, and no entry
    carries the jointly-impossible-criteria-set check.
  - **GREEN:** extend the Feasibility defect class in place to state both
    prongs, replacing its RED-step-specific phrasing; no second entry is
    added.
  - **Tier marks:** no test authored — instrument class: fact check (file
    read).
  - **Instrument:** read the Feasibility defect class at the changed tip;
    confirm both prongs stated (SC-1, SC-2).
  - **Guard:** the class's position and number in the defect-class list are
    unchanged — only its statement's content extends; nothing else in the
    list is reworded.

- **Item 2 — question (d) joins the negative-space analysis family as a
  member (SC-1, SC-2).**
  - **Deliverable:** the negative-space analysis family states question (d)
    — is every negation claim's exhaustiveness verified by its evidence — as
    one of its members.
  - **RED:** read the negative-space family at the current tip — three
    members, none the exhaustiveness question.
  - **GREEN:** add question (d) as a member of the family (DEC-3: a member,
    not a fourth sibling entry).
  - **Tier marks:** no test authored — instrument class: fact check (file
    read).
  - **Instrument:** read the family and count entries carrying question (d):
    one (SC-2); confirm each element stated (SC-1).
  - **Guard:** the family's existing three members remain stated unchanged;
    the family's citation to the spec-side standards at line 94 remains.

- **Item 3 — questions (b) and (c) stated in the source (SC-1).**
  - **Deliverable:** the source states question (b) — alternatives bearing
    on the design ruled out, current-state claims verified against the code —
    and question (c) — the change's impact enumeration complete — each once,
    with every element it names.
  - **RED:** read the analysis-families list at the current tip — no family
    states the alternatives-ruled-out element and none states the
    impact-enumeration question. (The adjudication-bound paragraph in the
    verdict contract mentions "the completeness of its impact enumeration"
    as one prong of the plan review's correctness finding bar; that is not
    the question's home and R-1's question is stated nowhere as a family —
    the item's RED is evaluated against the analysis-families list, the
    structure R-2 and DEC-4 keep single-homed.)
  - **GREEN:** state questions (b) and (c) as analysis families — each is a
    whole-plan judgment, matching the family shape. No new defect-class
    entry beside the Feasibility class (R-2's single-bar rule names (a) and
    (d), and DEC-4's two-bars ground covers (b) and (c) the same way).
  - **Tier marks:** no test authored — instrument class: fact check (file
    read).
  - **Instrument:** read the source's analysis families at the changed tip,
    confirm each element of (b) and (c) stated exactly once (SC-1).
  - **Guard:** no existing family entry is reworded; the verdict-contract
    paragraph that already mentions impact-enumeration completeness is
    unchanged (it binds the reviewer's finding bar, not the question's
    home).

## Dependency order

Item 1 → 2 → 3 (same file, sequenced to keep each cycle atomic and
independently committable). SC-3's instrument reads the stack tip — the
spec-side pointer sentence is Part 2's commit, sequenced after this part —
so SC-3's joint verification carries in the Part 2 plan's stack-tip item,
whose reads depend only on already-landed commits (no direction cycle).

## Deferrals

No deferred decisions — every wording choice R-1's element enumeration and
R-2's placement rule decide.

## Traceability

| Item | SCs |
|------|-----|
| 1 | SC-1, SC-2 |
| 2 | SC-1, SC-2 |
| 3 | SC-1 |
| Spec SC-3 | verified by the Part 2 plan's stack-tip citation item (the spec-side pointer sentence is Part 2's edit; a joint-stack verification only) |

## Verification summary

The three items verify through fact checks (file reads at the changed tip) —
no authored tests exist; no tier marks apply. Failure modes the fact checks do
not observe — wording drift within a stated element, a reader ambiguity in
the new prose, SC-3's cross-part pointer resolution — are caught at this
part's fresh-context validation dispatch (plan validation standards'
judgment classes), the Part 2 plan's stack-tip item, and PR review.
