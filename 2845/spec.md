# [SPEC] Deck: work deferred without a follow-up spec is discarded work (implement + plan cards)

## Intent and Executive Summary

| Field | Content |
|-------|---------|
| **Problem Statement** | The deck's cards treat "deferred" as softer than "dropped": an agent may park work — a criterion, a plan item — with the word "deferred" and no follow-up artifact, and the work then never reappears in any spec, plan, or ticket. The deck never states the consequence, so the deferral decision is made without its real cost in view: deferred without a follow-up spec is indistinguishable from discarded, and discarded work is lost. |
| **Root Cause / Motivation** | `implement` rule 10 prohibits deferring a criterion to make it passable but does not state the deferral-without-follow-up consequence; `plan` card states no deferral semantics at all. The deferral vocabulary exists in both cards while the equivalence — deferred-without-a-follow-up-spec ≡ discarded ≡ lost — is stated nowhere the decision-maker loads. |
| **Approach Chosen** | Add the equivalence to the two cards where deferral decisions occur: a normative sentence in the `implement` SC-fidelity rule (10) and a deferral norm in the `plan` card. Each card states the rule once; bodies stay lean, details one level deep. |
| **Alternatives Considered & Why Discarded** | (a) Add also to `floor.md` — discarded: always-injected surface discipline; deferral decisions are card-scoped and each slip fattens every session (skill-creator gate item 8). (b) Add one shared reference file read from both cards — discarded: introduces a new always-on-disk artifact and a load directive for a single sentence; card-scoped wording keeps costs at zero for sessions that never load the cards. (c) Add to `spec` card too — discarded: the spec card governs requirement extraction and revision, not deferral decisions; no deferral vocabulary lives there. |
| **Key Design Decisions** | DEC-1: rule placement follows where the deferral decision happens (`implement` rule 10 already names deferring; `plan` governs item scoping), not where deferral consequences would surface later. DEC-2: one sentence per card, no cross-references between them — a cross-reference converts prose into a load directive and fattens both loads. DEC-3: the rule is intent-decidable (what "follow-up spec covers" is judgment); no script or mechanical trigger is stated for it. |
| **User Intent / Original Prompt** | Developer directive, 2026-12-16, verbatim: "create a spec. add to the deck in the appropriate skill cards that things 'deferred' without a follow-up spec are the same as 'discarded' and 'lost'"; authorization: "implement for PR". |

## Not Included

- `floor.md`: the always-injected surface rule — deferral decisions are card-scoped, and card-level directives never enter the floor (skill-creator admission gate 8).
- Any change to deferral mechanics, gates, or the `spec`/`work`/`git-workflow-*` cards: the directive names this rule in the appropriate skill cards; other cards' semantics are untouched.
- A mechanical enforcement trigger: the rule is intent-decidable; static checks on intent are the deck's founding defect (skill-creator admission gate 4).

## Requirements

- **R-1:** The `implement` card's SC-fidelity rule (10) SHALL state that work deferred without a follow-up spec is the same as discarded — lost. *Negation forms: the card MUST NOT present deferral as a reversible parked state when no follow-up spec exists.* *(derives from the directive's "discarded"/"lost" wording.)*
- **R-2:** The `plan` card SHALL state that plan items deferred without a follow-up spec are the same as discarded — lost. *(derives from the same directive wording, applied to the other card where deferral decisions occur.)*
- **R-3 (behavior preservation):** The change MUST NOT alter any deck surface other than `skills/implement/SKILL.md` and `skills/plan/SKILL.md` — no frontmatter, description, provenance-mechanics, or floor change. *Preservation criterion: all surrounding card text and metadata hold as written before the change.*

## Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | `skills/implement/SKILL.md` rule 10 carries the rule that work deferred without a follow-up spec is the same as discarded — lost. | structural (content) | `grep -c "deferred without a follow-up spec" .opencode/skills/implement/SKILL.md` on the branch returns ≥ 1 and the matched region reads as a normative rule (SHALL/MUST form) |
| SC-2 | `skills/plan/SKILL.md` carries the rule that plan items deferred without a follow-up spec are the same as discarded — lost. | structural (content) | `grep -c "deferred without a follow-up spec" .opencode/skills/plan/SKILL.md` on the branch returns ≥ 1 and the matched region reads as a normative rule |
| SC-3 | The branch's diff touches exactly `skills/implement/SKILL.md` and `skills/plan/SKILL.md`. | structural (absence/preservation) | `git diff --name-only <base>` lists only those two paths |
| SC-4 | No must-not-happen regression: the cards contain no new mechanical enforcement language, no script trigger, and no floor citation added by this change. | structural (absence) | `grep -inE "script|checklist|numeric threshold" on the two changed hunks via `git diff <base>` | shows none added |

## Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| `skills/implement/SKILL.md` (rule 10, SC fidelity) | Edit target of R-1 | satisfied (at-tip checkout) |
| `skills/plan/SKILL.md` (item/derivation section) | Edit target of R-2 | satisfied (at-tip checkout) |
| `skills/skill-creator/SKILL.md` (developer-instruction carve-out) | Governs the deck edit's admission | satisfied |

## Traceability

| Requirement | SCs |
|-------------|-----|
| R-1 | SC-1, SC-3, SC-4 |
| R-2 | SC-2, SC-3, SC-4 |
| R-3 | SC-3, SC-4 |

## Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| `skills/implement/SKILL.md` | deck card | rule 10, lines 118–128 | read, dated 2026-12-16 |
| `skills/plan/SKILL.md` | deck card | whole card | read, dated 2026-12-16 |
| `skills/skill-creator/SKILL.md` | deck card | developer-instruction carve-out | read, dated 2026-12-16 |
| Deck-wide `defer` survey | grep | `grep -rn "defer" skills/**/SKILL.md` | executed 2026-12-16 |
| Search-before-filing sweep | local store + tracker | `.issues/{N}/spec.md` sweep + `gh search issues repo:michael-conrad/.opencode "deferred"` | executed 2026-12-16; nearest match `.opencode#1879` covers SC-skip evasion at implementation time, a different behavior class |

## Cost Frame

Per-SC: acting on the verification costs a grep and a diff read (seconds); skipping it costs shipping deck prose that fails the directive's wording, discovered only at review — negligible-versus-far-greater, never a reduction target.

## Edge Cases

- **Condition:** wording drift — the sentence says "discarded" but not "lost". **Expected behavior**: the directive demands both words; SC-1/SC-2 grep anchors on "deferred without a follow-up spec" while review reads the full sentence for both terms. **Resolution**: draft carries both words explicitly.
- **Condition:** card-body leanness — a long paragraph added to either card. **Expected behavior**: bodies stay lean, one sentence per card; the standard's one-level-deep rule holds. **Resolution**: single-sentence placement inside the rule that already names deferral (`implement` rule 10) and inside `plan`'s derivation/dependancy region.

## Completion Gate

Every SC passes before the deliverable is complete — partial implementation is not permitted. If any SC fails, the whole change is incomplete and the deliverable does not proceed to the PR boundary.
