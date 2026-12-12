<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->

# Plan — Negative-space question coverage in spec/plan authoring and auditing (.opencode#2829)

## 1. Goal

Implements the approved spec `.opencode#2829`: the deck's spec/plan authoring
and auditing surfaces gain negative-space questions as own mandated checks —
N-1 exclusion, N-2 negation, N-3 omission — across the six enumerated files
(`skills/spec/references/spec-structure-standards.md`,
`skills/spec/references/validation-standards.md`,
`skills/plan/references/plan-structure-standards.md`,
`skills/plan/references/plan-validation-standards.md`,
`skills/verify/SKILL.md`,
`skills/spec/references/remote-body-format.md`). Zero floor growth; every
check judgment-phrased; no behavioral SCs.

## 2. Execution surface

Repository: the `.opencode` deck submodule
(`git@github.com:michael-conrad/.opencode.git`), feature branch
`2829-negative-space-questions` off `main`. All edits are Markdown content
edits to tracked deck references; no build, no dependency, no harness. The
parent repo's pointer bump rides the submodule PR's merge; no parent-repo
files are touched. The issue store (`.opencode/.issues/`) is a worktree on
its `issues-data` branch — plan/spec/validation-record writes go through it
independently of the feature branch.

## 3. Items — one item per success criterion

Each item is one content edit, independently verifiable, committable,
revertable. No item authors tests; every item's instrument is a fact check
(read-back against the SC's instrument wording), tier `ephemeral` — none
lands in test files.

- **Item 1 (SC-2).**
  - **Deliverable** — `spec-structure-standards.md` §3 names the RFC 2119
    negation forms (SHALL NOT / MUST NOT) in the requirements vocabulary.
  - **RED** — §3's vocabulary names only SHALL/SHOULD/MAY; the negation
    forms appear nowhere in the section.
  - **GREEN** — extend §3's RFC 2119 vocabulary sentence with SHALL NOT /
    MUST NOT as the named negation forms.
  - **Tier marks** — none authored; instrument class: fact check.
  - **Instrument** — fact check: read §3, confirm the negation forms are
    named alongside SHALL/SHOULD/MAY.

- **Item 2 (SC-1).**
  - **Deliverable** — `spec-structure-standards.md` §3 carries the
    behavior-space negation enumeration (what the deliverable must not do;
    which existing behaviors must remain unchanged) as a mandated authoring
    duty, owned separately from §2 Not Included.
  - **RED** — §3 mandates no negation enumeration; must-not content and
    preservation naming are absent from the authoring duties.
  - **GREEN** — add to §3, beside the requirements-vocabulary text, the
    mandated enumeration duty with its explicit separation clause from §2
    (§2 is scope-space; this duty is behavior-space).
  - **Tier marks** — none authored; instrument class: fact check.
  - **Instrument** — fact check: read the amended standard; confirm the
    enumeration carries both questions and stands separated from §2.

- **Item 3 (SC-3).**
  - **Deliverable** — `spec-structure-standards.md` §4 admits absence
    criteria as first-class success criteria whose instruments observe
    absence.
  - **RED** — §4's criterion description admits no absence-criteria class;
    instruments are not required to observe a forbidden state.
  - **GREEN** — add the absence-criteria admission to §4 with the
    absence-observing-instrument condition.
  - **Tier marks** — none authored; instrument class: fact check.
  - **Instrument** — fact check: read §4; confirm the admission and the
    instrument condition.

- **Item 4 (SC-4).**
  - **Deliverable** — `spec-structure-standards.md` §9's exemplary category
    set lists prohibited states and transitions.
  - **RED** — §9's category examples mention no prohibited states or
    transitions.
  - **GREEN** — add prohibited states and transitions to §9's exemplary
    category enumeration.
  - **Tier marks** — none authored; instrument class: fact check.
  - **Instrument** — fact check: read §9; confirm the categories appear.

- **Item 5 (SC-5 + SC-6).**
  - **Deliverable** — `validation-standards.md` gains its own §
    "Negative-space check (.opencode#2829)" carrying the promoted proactive
    per-dispatch check stating the three enumerated questions (implied
    must-not-happens appear as criteria; at-risk unchanged behaviors carry
    preservation criteria; negation claims have verified exhaustiveness);
    the gap-analysis family's absence clause and the fabricated-claims
    family's negation clause are reduced to single-ownership pointers at
    this section instead of restating the questions.
  - **RED** — the negative-space material lives only as sub-clauses inside
    the gap-analysis and fabricated-claims families, firing only when a
    reviewer happens to notice; no proactive per-dispatch check exists.
  - **GREEN** — add the section beside repo-boundary containment (the
    #2712 precedent's pattern), stating the three questions once; edit the
    two family clauses to point at the section.
  - **Tier marks** — none authored; instrument class: fact check.
  - **Instrument** — fact check: read the amended reference; confirm the
    three questions sit in the proactive set and the families point at
    (never restate) them.

- **Item 6 (SC-7 + SC-8).**
  - **Deliverable** — `validation-standards.md` additionally carries the
    extraction-completeness walk beside the omission check: enumerated
    inventory classes (requirements implied by each developer statement,
    root causes, affected consumers, edge categories, prohibitions,
    dependencies, verification instruments), the writer-application framing
    positioned at the spec card's existing pre-dispatch duty-of-care pass
    (spec card rule 7 applies this reference unchanged), plus the
    audit-side omission question as an enumerated check bounded by the
    invented-requirement class.
  - **RED** — no omission question and no completeness walk exist in the
    validation standards; nothing commands the writer to enumerate what the
    artifact should contain.
  - **GREEN** — add the walk and the omission check in the same reference,
    with the invented-requirement bound stated once.
  - **Tier marks** — none authored; instrument class: fact check.
  - **Instrument** — fact check: read the reference for the walk, its class
    enumeration, the writer framing, and the bounded omission question;
    read spec card rule 7 and confirm it applies this reference with no
    card edit.

- **Item 7 (SC-9).**
  - **Deliverable** — `plan-structure-standards.md` carries plan-boundary
    exclusions content (what the plan does not touch, stated as exclusions).
  - **RED** — the standard's section inventory has no exclusions element.
  - **GREEN** — add a boundary-exclusions element to the standard's
    structure, modeled on the spec side's scope-space Not Included.
  - **Tier marks** — none authored; instrument class: fact check.
  - **Instrument** — fact check: read the amended standard; confirm the
    exclusions content.

- **Item 8 (SC-10).**
  - **Deliverable** — the plan item field set names unchanged-behavior /
    regression-guard naming beside the item fields.
  - **RED** — §3's field inventory (Deliverable/RED/GREEN/Tier
    marks/Instrument) names no unchanged-behavior guard.
  - **GREEN** — extend the item-field rule so each item names the unchanged
    behavior its change risks and the guard preserving it.
  - **Tier marks** — none authored; instrument class: fact check.
  - **Instrument** — fact check: read the item field inventory.

- **Item 9 (SC-11).**
  - **Deliverable** — the plan verification-summary section closes over
    failure modes no instrument observes.
  - **RED** — §6's verification summary closes over what instruments
    observe only; unobserved failure modes are unaccounted.
  - **GREEN** — add the closure statement to §6, in the closed-set pattern
    its test accounting already states.
  - **Tier marks** — none authored; instrument class: fact check.
  - **Instrument** — fact check: read §6; confirm the closure statement.

- **Item 10 (SC-12).**
  - **Deliverable** — `plan-structure-standards.md` carries the deferral
    enumeration: decisions the plan does not make, each with its owning
    route.
  - **RED** — no element enumerates deferred decisions or their routes.
  - **GREEN** — add the deferral element to the standard's structure.
  - **Tier marks** — none authored; instrument class: fact check.
  - **Instrument** — fact check: read the amended standard.

- **Item 11 (SC-13).**
  - **Deliverable** — `plan-validation-standards.md` gains an
    analysis-families section carrying the plan-side negative-space family:
    exclusions reconciled against the items' actual reach, absence criteria
    receiving absence-observing instruments, and the omission question
    mirrored from the spec side (single-sourced: the mirror states the
    question's existence and points at the spec-side owner's wording, never
    restates the inventory).
  - **RED** — the reference has 16 defect classes and no analysis-families
    section; the plan side carries no negative-space audit at all.
  - **GREEN** — add the analysis-families section with the three family
    members.
  - **Tier marks** — none authored; instrument class: fact check.
  - **Instrument** — fact check: read the amended reference; confirm the
    section and its three members.

- **Item 12 (SC-14).**
  - **Deliverable** — `verify/SKILL.md` restates the diff-examination
    negative questions as own checks — the criteria-required change the
    diff leaves missing; the diff change no criterion accounts for — and
    carries the absence-instrument shape (existence cannot verify absence;
    the instrument must observe the forbidden state) as a rule 11 instance.
  - **RED** — rule 13's diff examination and rule 11's instrument-capability
    rule carry no absence-instance wording and no own-question negative
    checks.
  - **GREEN** — edit rule 13 to add the two diff-examination negative
    questions as own checks; rule 11 gains the absence-instrument instance
    judged in context.
  - **Tier marks** — none authored; instrument class: fact check.
  - **Instrument** — fact check: read the amended card.

- **Item 13 (SC-15).**
  - **Deliverable** — `remote-body-format.md`'s sectional lists stay
    consistent with the amended structures; each operative fact stated once.
  - **RED** — the spec-filing extension's sectional list predates the
    structure changes; the requirements section does not name the negation
    enumeration duty or the exclusions elements the amended standards now
    mandate.
  - **GREEN** — update the relevant sectional list entries so the remote
    body's required sections track the amended structures, without
    carrying second copies of the requirements.
  - **Tier marks** — none authored; instrument class: fact check.
  - **Instrument** — fact check: read the amended format reference;
    cross-check its section inventories against both amended structure
    standards.

- **Item 14 (SC-16).**
  - **Deliverable** — the boundary audit: the implementation diff is
    confirmed confined to the six enumerated paths, and every other tracked
    file — `floor.md` included — is byte-identical to trunk.
  - **RED** — asserted only after items 1–13; before them the diff is empty
    and the assertion is vacuous; the item runs at completion.
  - **GREEN** — produce the complete diff of the branch against its base
    and verify the path set and the byte-identity of all other tracked
    files.
  - **Tier marks** — none authored; instrument class: fact check (a
    byte-exact check — legitimate here, identity/preservation is the stated
    requirement).
  - **Instrument** — fact check: read `git diff main..HEAD --stat` (path
    set) and `git diff main..HEAD` (byte-identity of everything outside
    the six paths, floor.md visibly absent).

## 4. Dependency order

Item 1 first — the §3 vocabulary sentence is the anchor the Item 2
enumeration duty attaches to; Items 2–4 are independent of each other but
all touch the same file, so they execute in sequence to keep each diff
atomic and reviewable. Item 5 precedes Item 6: both edit
`validation-standards.md`, and the R-2 promotion establishes the
single-ownership target Item 6's omission check must not restate. Items
7–10 touch `plan-structure-standards.md` in file order; Item 11 (plan
validation side) follows them so its family members can reference the
just-created structure elements. Item 12 (verify card) is independent but
lands after the standards so the card's restatements point at existing
content. Item 13 last of the edits — it cross-checks the format reference
against the amended standards, so all amendments must exist. Item 14 is
terminal by definition: it audits the whole assembled diff at completion.

## 5. Traceability

| Item | SC(s) |
|------|-------|
| 1 | SC-2 |
| 2 | SC-1 |
| 3 | SC-3 |
| 4 | SC-4 |
| 5 | SC-5, SC-6 |
| 6 | SC-7, SC-8 |
| 7 | SC-9 |
| 8 | SC-10 |
| 9 | SC-11 |
| 10 | SC-12 |
| 11 | SC-13 |
| 12 | SC-14 |
| 13 | SC-15 |
| 14 | SC-16 |

Every SC (1–16) covered; every item traces — no orphans.

## 6. Verification summary

All 16 SCs verify through fact checks (read-backs of the amended artifacts
against each SC's instrument wording) — no authored tests exist; nothing
lands in test files, so no tier routing applies. Item 14 additionally
executes a byte-identity diff check at cycle time. The deck tool suite
(`uv run pytest` in the deck repo) runs once before PR creation as the
structural gate. The spec validation dispatches (spec — already looped to
PASS; plan — this plan's fresh-context dispatch) and the implementation
verify dispatch consume the executed evidence; their verdicts are recorded
in the issue's validation record. All evidence is PR-check-time consumable:
the verification record and the executed facts back the PR body.

## 7. Status boundary

No status fields, completion markers, or progress indicators in this body;
implementation state lives in the pipeline, and the issue's validation
record owns loop history.

## 8. Adoption posture

This plan is authored under the current plan structure standard. On any
substantive revision the whole plan converts.
