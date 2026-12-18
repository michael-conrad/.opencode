# Plan — .opencode#2855, Part 4: instrument shape, cost frame, Documentation Sources verification duty

## Goal

Implement spec `.issues/2855/spec.md`: amend three sections of the deck's
spec-structure standard (`skills/spec/references/spec-structure-standards.md`)
so (R-1) each SC instrument names the check's shape from the Class column's own
vocabulary and the subject it observes, with no instrument that executes the
deliverable under specification; (R-2) the cost frame never prices
deliverable-execution; (R-3) each Documentation Sources row states how its
claim was verified — a bounded read or bounded dispatch that read it, dated —
with no write-time search beyond the spec's own named sources and an
unverified-record disposition. The single artifact surface is that one reference
file; the binding posture binds specs authored after the change (§11 adoption
posture, already in place, untouched).

## Execution surface

Repository: the deck repository (`michael-conrad/.opencode`), worked in the
submodule checkout of the holding repo at its post-merge trunk tip. Branch:
`2855-instrument-shape-cost-frame` (created at implementation entry, based on
`main` after a live freshness check). Environment: no runtime dependencies —
the change is prose; the deck tool unit suite (`cd .opencode && uv run pytest`,
the holding repo's canonical test command) runs as regression guard.

**Boundary exclusions:**
- `skills/spec/SKILL.md` — Part 1's surface, already delivered (#2856); rule 4
  keeps its own wording — the change amends only the structure standard's
  statement.
- The standard's §1–3, §5, §6, §9, §10, §11 — the change amends §4, §7, §8
  only; the section inventory is untouched (spec's Not Included).
- Prior specs' artifacts (e.g. `.issues/2848/spec.md`) — the standard's §11
  adoption posture binds new authoring; no retro-conversion (R-1).

## Items

**Item 1 → SC-1 (instrument requirement, §4).**

- **Deliverable:** rewrite the instrument sentence in §4 so it requires each
  instrument to name the check's shape — `behavioral` for a runtime effect,
  `structural` for a fact-decidable or content check, the Class column's own
  vocabulary — and the subject it observes, and bars an instrument that
  executes the deliverable under specification; retain the existing
  "never prose recall" prohibition unchanged.
- **RED:** read §4 at the branch tip: the instrument requirement states only
  runnability and the observed failure — no shape naming, no subject naming,
  no deliverable-execution bar; reading confirms the requirement fails today.
- **GREEN:** amend the one §4 paragraph; no other sentence in §4 moves.
- **Tier marks:** no authored test; the item relies on a fact check (read of
  the changed section) — prose change, no test surface.
- **Instrument:** read `skills/spec/references/spec-structure-standards.md`
  §4 at the branch tip; assert the shape-vocabulary requirement, the subject
  requirement, the deliverable-execution bar, and the retained "never prose
  recall" wording all appear, and that no other §4 sentence changed (diff).
- **Guard:** §4's absence-criteria paragraph and the class-vocabulary sentence
  are changed neither in content nor position — the item edits the instrument
  sentence only; the instrument's diff assertion is the guard, and a full-file
  diff bounds the edit to the one paragraph.

**Item 2 → SC-2 (cost frame, §8).**

- **Deliverable:** extend §8's cost-frame paragraph with the statement that
  the economics a criterion's instrument carries never price the execution of
  the deliverable under specification.
- **RED:** read §8 at the previous item's tip: the section states the
  anchor/reduction-target rule and nothing about pricing deliverable-execution
  in the cost frame.
- **GREEN:** add the pricing bar to §8's existing paragraph; no new heading,
  no new structure.
- **Tier marks:** no authored test; fact check via read of the changed section.
- **Instrument:** read §8 at the branch tip; assert the pricing bar statement
  appears and the anchor/reduction-target wording is retained (diff).
- **Guard:** §8 keeps its heading and its existing sentences — the addition
  rides inside the existing paragraph; the item's diff assertion guards.

**Item 3 → SC-3 (Documentation Sources duty, §7).**

- **Deliverable:** rewrite §7's Verification-column wording so each row states
  how the claim was verified — a bounded read of the source the row names, or
  a bounded dispatch that read it, dated — states that a claim the writer
  could not verify within that bound is recorded as unverified rather than
  asserted, and states no requirement for a write-time search beyond the
  sources the spec's own requirements and Dependencies name.
- **RED:** read §7 at the previous item's tip: the wording names "read, grep,
  live call, dated" and makes an unverifiable write-time claim "a finding
  regardless of its truth" — both license the write-time sweep the spec
  stage's cap (Part 1) forbids, and the unverified-claim disposition is
  absent.
- **GREEN:** replace §7's Verification wording and the finding sentence per
  R-3; the row schema (Source / Type / Location / Verification) is unchanged.
- **Tier marks:** no authored test; fact check via read of the changed section.
- **Instrument:** read §7 at the branch tip; assert the bounded-verification
  naming, the unverified-record disposition, and the no-write-time-search
  bound all appear, and that the row schema names survive (diff).
- **Guard:** §7's lead sentence (every external source a load-bearing claim
  cites carries a row) is retained — the instrument's diff assertion guards.

## Dependency order

Items 1 → 2 → 3, one per SC, in the reference file's own section order (§4,
then §8, then §7). Each item's commit is the next item's RED precondition;
the order is file-local and the items share no subject matter, so no
cross-section dependency constrains the sequence beyond the chain. All three
land in one PR as three chained commits.

## Deferrals

No deferred decisions — the spec's DEC-1 through DEC-6 fix every content
choice; adoption posture is the standard's own §11 (already present).

## Traceability

| Item | SC |
|------|----|
| 1 | SC-1 |
| 2 | SC-2 |
| 3 | SC-3 |

## Verification summary

All three items verify through fact checks — a read of the changed section
against the SC's assertion, plus a full-file diff bounding each edit to its
section — executed at cycle time on the branch tip. No authored test exists
in any tier: prose-only change to a deck reference, no runtime surface; the
deck tool unit suite (`cd .opencode && uv run pytest`) runs once after item 3
as the branch's regression guard (toolchain obligations only). Unobserved
failure modes: a wording drift that alters a neighboring section's meaning —
caught by the reviewer judgment at the `verify` card's fresh-context
dispatch; a binding-posture ambiguity (which specs the amended standard
governs) — caught by the §11 adoption posture, whose read is the PR body's
stated evidence.

## Status boundary

Implementation state lives in the pipeline, not here.
