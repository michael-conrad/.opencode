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

## Cost Frame

Per-SC: acting on the verification costs a grep and a diff read (seconds); skipping it costs shipping deck prose that fails the directive's wording, discovered only at review — negligible-versus-far-greater, never a reduction target.

## Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | `skills/implement/SKILL.md` rule 10 carries the rule that work deferred without a follow-up spec is the same as discarded — lost. | structural (content) | `grep -c "deferred without a follow-up spec" .opencode/skills/implement/SKILL.md` on the branch returns ≥ 1 and the matched region reads as a normative rule (SHALL/MUST form) |
| SC-2 | `skills/plan/SKILL.md` carries the rule that plan items deferred without a follow-up spec are the same as discarded — lost. | structural (content) | `grep -c "deferred without a follow-up spec" .opencode/skills/plan/SKILL.md` on the branch returns ≥ 1 and the matched region reads as a normative rule |
| SC-3 | The branch's diff touches exactly `skills/implement/SKILL.md` and `skills/plan/SKILL.md`. | structural (absence/preservation) | `git diff --name-only <base>` lists only those two paths |
| SC-4 | No must-not-happen regression: the cards contain no new mechanical enforcement language, no script trigger, and no floor citation added by this change. | structural (absence) | `grep -inE "script|checklist|numeric threshold" on the two changed hunks via `git diff <base>` | shows none added |

> Full spec and plan artifacts: https://github.com/michael-conrad/.opencode/tree/issues-data/2845/
> Artifacts pointer (AI-facing, branch-relative): `2845/` on the `issues-data` branch.
