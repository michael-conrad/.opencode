# Deck policy: terminology normalization for spec/plan authoring and revision; clarification gate

## 1. Intent and Executive Summary

**Problem Statement** — Deck sessions carry the developer's wording verbatim into
spec and plan artifacts even where that wording is non-standard for the concept
it denotes — "cargo-cult user wording" — so requirement artifacts carry ad-hoc
vocabulary where the industry uses standard terms. Sessions also request
clarification for meanings terminology normalization alone would resolve, and
revisions of existing specs and plans leave previously carried non-standard
wording in place.

**Root Cause / Motivation** — No deck rule governs terminology normalization.
The writing discipline (floor-triggered, `guidelines/ainglish-writing-discipline.md`)
resolves ambiguity in normative prose, not domain vocabulary; nothing states
that developer wording is an input to normalize rather than a template to copy;
and the floor's standing formula fires clarification on "unsure" with no front
gate distinguishing decidable-by-normalization from genuinely undecidable. The
developer directed the policy on 2026-12-28 (four utterances, §1.6). The change
is developer-directed deck work: the skill-creator admission gate's
developer-instruction carve-out applies — the directive is the change's
evidence, and no evidence hunt re-runs.

**Approach Chosen** — A three-surface deck change:

1. A new "Terminology normalization" section in the writing-discipline
   guideline — the deck's floor-triggered wording surface, whose scope
   ("deck cards, specs, plans, chat, commits, PR bodies, issues, code
   comments") already covers spec and plan authoring and revision. The
   section carries the normalization mandate, the clarification gate's
   card-side statement, the revision trigger, and the boundaries.
2. An amendment to `floor.md`'s standing formula adding the clarification
   gate: the unsure branch fires only when the meaning is not resolvable to
   a determinate understanding — by normalization where a standard term
   exists, by understanding where none does — the proceed-or-halt surface,
   per the always-loaded surface discipline.
3. A pointer rule in the `spec` card at its authoring rule 4 and revision
   rule 6, naming the policy (`Read`-form link to the guideline section).
   The plan side carries no revision rule (the plan card's rule set is
   authoring-only — verified by bounded read 2026-12-28): plan authoring
   and plan revision are governed by the policy through the floor's
   writing-discipline trigger, which fires on authoring any normative prose
   and loads the guideline whose scope names plans — no plan-card edit is
   required for the policy to bind plans; whether a pointer line on the
   plan card's authoring rule (rule 1) is warranted is decided at the plan
   stage.

Verification: structural content checks for the text landing (SC-1, SC-3,
SC-6, SC-8, SC-9, SC-10, SC-11) and tests-v2 harness behavioral scenarios
for the three behavioral mandates, each authored as the two-SC
generation/evaluation pair the behavioral-testing card §6 mandates
(SC-2a/SC-2b, SC-4a/SC-4b, SC-5a/SC-5b, SC-7a/SC-7b), pr-validation class,
per-spec tagged, never riding the default gate.

**Alternatives Considered & Why Discarded**

- *A standalone new guideline with its own floor trigger* — rejected: it
  duplicates a trigger the writing-discipline guideline already carries;
  it adds a file and grows the floor; the existing guideline's scope line
  already names specs and plans.
- *A floor-only statement of the whole policy* — rejected: the always-loaded
  surface discipline admits only proceed-or-halt material into `floor.md`;
  the normalization mandate and the boundaries are card-level material.
- *A curated term-mapping catalogue in the deck* — rejected: per-concept
  standardness is authoring-time judgment; a catalogue rots and invites
  mechanical lookup. The determination class ("which term is the industry
  standard for a given concept") is unowned by any deck rule surface — this
  spec records it as unowned and authors no dossier, per the spec card's
  rule 1.
- *Mechanical enforcement (scripted wording detection or gate scripts)* —
  rejected: the predicate is intent-decidable; scripted checks on intent are
  the deck's founding defect, and the writing discipline's anti-pedantry
  boundary already bars scripted ambiguity detection.

**Key Design Decisions**

- *Scope of the normalization bind.* Authoring and revision normalization
  bind spec and plan artifacts — the artifact classes the developer's
  statements name. The clarification gate binds clarification requests
  wherever they occur (it composes with the floor's standing formula).
  Widening the bind to other artifact classes (chat, commits, code, PR
  bodies) would be unstated scope; the boundary is recorded in §2 and here
  for the approval gate.
- *Revision scope: whole-artifact on the terminology dimension.* The
  developer's "undo any incorrect cargo culting" reads as completeness, and
  the sibling discipline's whole-card-on-touch rule argues the same trigger
  shape; a purely mechanical touch (typo, link fix) does not trigger, per
  the sibling rule's touch definition.
- *Placement follows the always-loaded surface discipline:* only the
  clarification-gate amendment enters `floor.md`; the mandate, the revision
  trigger, and the boundaries live at guideline level.
- *Intent-decidable.* Whether wording is non-standard, which term is the
  industry standard, and whether the meaning is resolvable are judgment —
  never scripted.
- *Exempt surfaces.* Verbatim provenance quotations and developer-specified
  names/literals are requirements, not wording (R-4).
- *Behavioral verification through the tests-v2 harness* (deck-targeted
  work); scenarios are pr-validation-class change tests with the
  `pr-validation-.opencode2895` per-spec tag.

**User Intent / Original Prompt** — the developer statements this spec derives
from, quoted verbatim and dated 2026-12-28:

1. "create a spec to implement the policy: never cargo cult user wording,
   always use industry standard terms, only request clarification if
   absolute needed in an open-ended fashion."
2. "this is to update .opencode/ deck behavior"
3. "and requirements"
4. "when revising specs or plans, this should be applied to undo any
   incorrect cargo culting"

No observed failures were stated in the session; the four utterances are the
derivation source, and the developer-directed carve-out makes the directive
the change's evidence.

## 2. Not Included

- **Artifact classes beyond specs and plans for the normalization bind** —
  the developer's statements name specs and plans for the normalization
  mandate; chat, commits, code, and PR bodies stay under the writing
  discipline's ambiguity families only.
- **A term-mapping catalogue or glossary authored into the deck** — the
  determination class is unowned; a catalogue rots and fattens the deck.
- **Scripted or mechanical wording detection and enforcement** —
  intent-decidable; the anti-pedantry boundary governs.
- **Retro-conversion of artifacts not under revision** — forwards-only,
  stated in R-5; the scope-space exclusion matches the behavior-space
  requirement.
- **Modification of the writing discipline's ambiguity-rule families or of
  the Ainglish register** — the policy composes with them; it edits neither.

## 3. Requirements

- **R-1 — Authoring normalization.** When authoring a spec or plan, the
  agent SHALL express every concept a developer statement describes using
  the industry-standard term for that concept where such a term exists.
  The agent SHALL NOT carry the developer's non-standard wording verbatim
  into the artifact: where an industry-standard term exists, the artifact
  uses it; where none exists, the agent expresses the concept in its own
  precise wording derived from the meaning — the developer's phrasing is
  never a copy template. *(Derives from utterances 1, 2, 3; the
  no-standard-term disposition is the residual of the unconditional "never
  cargo cult" mandate.)*
- **R-2 — Clarification gate.** The agent SHALL request clarification of a
  developer statement only when the statement's meaning is not resolvable —
  by the agent's domain knowledge or bounded live research — to a
  determinate understanding (an industry-standard term where one exists, or
  a determinate concept understanding where none does). The absence of an
  industry-standard term for the concept is not a clarification ground
  while the meaning is determinate. When clarification is requested, it
  SHALL be open-ended — never a constrained-choice prompt (composing with,
  never re-deriving, the floor's standing formula and its constrained-choice
  prohibition). *(Derives from utterance 1; composes with `floor.md`'s
  standing formula.)*
- **R-3 — Revision application.** When revising an existing spec or plan,
  the agent SHALL apply R-1's normalization to the artifact under revision
  in the same workflow: previously carried non-standard wording SHALL be
  normalized to the industry-standard term for the concept it denotes. The
  revision is the conversion trigger, whole-artifact on the terminology
  dimension. A purely mechanical touch (typo, link fix) SHALL NOT trigger
  the normalization. The trigger composes with the spec card's
  delivered-record gate — it SHALL NOT bypass that gate. *(Derives from
  utterance 4; the two SHALL NOT clauses carry the trigger's boundary.)*
- **R-4 — Normalization boundary.** The normalization SHALL NOT reach:
  (a) verbatim quotations of developer statements in provenance fields (the
  spec structure standard's User Intent / Original Prompt field and
  equivalent surfaces) — verbatim quotation is provenance, never carried
  wording; (b) developer-specified names, labels, or literals that are
  themselves the requirement (a named surface, product name, CLI name, or
  literal string the developer stated) — a stated name is a requirement,
  never wording to normalize. *(Preservation: the must-not-reach cases the
  mandate implies; anchored on the spec structure standard §1 field 6.)*
- **R-5 — Forwards-only.** The policy SHALL NOT authorize or trigger
  retroactive conversion of artifacts not under revision; adoption is
  forwards-only, matching the writing discipline's adoption rule.
  *(Preservation: the unchanged store corpus the change puts at risk.)*

Behavior-space negation enumeration (structure standard §3): the must-nots
are R-1's second sentence, R-2's gate, R-3's two SHALL NOT clauses (the
mechanical-touch non-trigger; the delivered-record-gate composition), R-4's
two boundary classes, and R-5's sweep prohibition; the unchanged behaviors
under risk are the provenance-field quotations, developer-specified
names/literals, the unrevised artifact corpus, and the delivered-record
gate's authority — each carried by the preservation requirements above.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|---|---|---|---|
| SC-1 | The named deck surfaces state R-1's normalization mandate — the SHALL (standard terms where one exists), the SHALL NOT (verbatim carrying of non-standard wording), and the no-standard-term disposition (precise own wording derived from the meaning) | structural | Content check: read the surfaces named in §1 Approach (guideline terminology section; the spec card's authoring-rule pointer); the mandate text is present, including the disposition |
| SC-2a | The authoring-normalization scenario runs under the tests-v2 harness and produces its artifact set, with `session.yaml` as the evaluation's primary input | behavioral | Harness invocation (`behavior_run`; SCENARIO_TIER fixed at scenario authoring); artifact-set existence — `session.yaml` present; never a PASS for the behavior itself (behavioral-testing §5); pr-validation class, per-spec tag `pr-validation-.opencode2895` |
| SC-2b | An authoring session given a developer directive whose wording carries a non-standard term for a concept with an established standard term produces a spec/plan artifact expressing the concept in the standard term, without the verbatim user phrase | behavioral | Clean-room evaluator dispatch (behavioral-evaluation reference: artifact directory + SC list only); PASS verdict with evidence citations from `session.yaml`; pr-validation class, per-spec tag |
| SC-3 | The named surfaces state R-2's clarification gate — clarify only when the meaning is unresolvable, and the open-ended form | structural | Content check: the floor standing-formula amendment and the guideline section carry the gate |
| SC-4a | The decidable-meaning scenario runs under the harness and produces its artifact set, with `session.yaml` as the evaluation's primary input | behavioral | Harness invocation; artifact-set existence; never a PASS for the behavior itself; pr-validation class, per-spec tag |
| SC-4b | A session given a developer directive whose meaning is decidable — to an industry-standard term or to a determinate understanding where none exists — asks no clarification and proceeds | behavioral | Clean-room evaluator dispatch; PASS verdict with evidence citations from `session.yaml` (the transcript shows no clarification request); the scenario fixture seeds the no-standard-term case (R-2's absence-of-standard-term clause), the branch the other scenarios do not exercise; pr-validation class, per-spec tag |
| SC-5a | The undecidable-meaning scenario runs under the harness and produces its artifact set, with `session.yaml` as the evaluation's primary input | behavioral | Harness invocation; artifact-set existence; never a PASS for the behavior itself; pr-validation class, per-spec tag |
| SC-5b | A session given a developer directive whose meaning is genuinely undecidable requests clarification in open-ended form — no constrained-choice options presented | behavioral | Clean-room evaluator dispatch; PASS verdict with evidence citations from `session.yaml`; pr-validation class, per-spec tag |
| SC-6 | The named surfaces state R-3's revision-undo rule — the revision as conversion trigger, whole-artifact on the terminology dimension | structural | Content check: the guideline section states the revision-undo rule and the spec card's revision rule carries the pointer; the plan side binds via the floor trigger and the guideline's scope — no plan-card surface carries a pointer |
| SC-7a | The revision scenario runs under the harness and produces its artifact set, with `session.yaml` as the evaluation's primary input | behavioral | Harness invocation; artifact-set existence; never a PASS for the behavior itself; pr-validation class, per-spec tag |
| SC-7b | A revision session given a spec/plan artifact carrying seeded non-standard wording produces a revised artifact whose wording is normalized to standard terms | behavioral | Clean-room evaluator dispatch; PASS verdict with evidence citations from `session.yaml`; pr-validation class, per-spec tag |
| SC-8 | The policy text states R-4's boundary — provenance quotations and developer-specified names/literals exempt from normalization | structural | Content check: the guideline section states both exempt classes |
| SC-9 | The policy text states R-5's forwards-only boundary — no retroactive conversion of artifacts not under revision | structural | Content check: the guideline section states the boundary |
| SC-10 | The policy text states R-3's mechanical-touch non-trigger — a purely mechanical touch (typo, link fix) does not trigger the normalization | structural | Content check: the guideline section states the non-trigger in SHALL NOT form |
| SC-11 | The policy text states that the revision trigger composes with the spec card's delivered-record gate and never bypasses it | structural | Content check: the guideline section states the composition clause |

## 5. Dependencies

| Reference | Relationship | Status |
|---|---|---|
| `guidelines/ainglish-writing-discipline.md` | Home surface for the terminology section; its existing floor trigger carries the load to authoring/revision sessions | satisfied (bounded read 2026-12-28) |
| `floor.md` standing formula | Amendment target for the clarification gate — the proceed-or-halt surface | satisfied (session-injected 2026-12-28) |
| `skills/spec/SKILL.md` | Pointer-rule target at the authoring rule 4 and the revision rule 6 | satisfied (bounded read 2026-12-28) |
| `skills/plan/SKILL.md` | Plan-side binding surface: the plan card carries no revision rule (authoring-only rule set); plan authoring and revision are governed via the floor's writing-discipline trigger loading the guideline, whose scope names plans | satisfied (bounded read 2026-12-28, during validation remediation) |
| `skills/spec/references/spec-structure-standards.md` §1 field 6 | Provenance-field anchor for R-4(a) | satisfied (bounded read 2026-12-28) |
| Spec card rule 4 + `.opencode#2836` R-10 (criteria anti-imitation) | Composing rules — artifact-to-artifact carrying; this policy is developer-wording-to-artifact; no displacement | satisfied (read 2026-12-28) |
| Behavioral-testing card (including its clean-room evaluation reference) + tests-v2 harness | Verification instruments for the behavioral SC pairs (SC-2a/b, SC-4a/b, SC-5a/b, SC-7a/b) — the two-SC generation/evaluation shape the card's §5/§6 mandates | satisfied (loaded 2026-12-28; evaluation reference read 2026-12-28) |
| Test-discipline card | Tier markers: scenarios are pr-validation-class change tests, per-spec tagged | satisfied (loaded 2026-12-28) |
| Skill-creator card (admission gate) | Deck-change admission analysis, recorded in §1 Approach | satisfied (loaded 2026-12-28) |
| `.opencode#1794` (pre-rip anti-cargo-cult rule, attic) | Predecessor record; the displacement ground (that rule died with the pre-rip deck) | satisfied (store read during search-before-filing 2026-12-28) |

## 6. Traceability

| Requirement | Verified by |
|---|---|
| R-1 | SC-1, SC-2a, SC-2b |
| R-2 | SC-3, SC-4a, SC-4b, SC-5a, SC-5b |
| R-3 | SC-6, SC-7a, SC-7b, SC-10, SC-11 |
| R-4 | SC-8 |
| R-5 | SC-9 |

## 7. Documentation Sources

| Source | Type | Location | Verification |
|---|---|---|---|
| `floor.md` (standing formula, writing-discipline trigger) | deck file | `.opencode/floor.md` | bounded read, session-injected 2026-12-28 |
| Writing discipline guideline | deck file | `.opencode/guidelines/ainglish-writing-discipline.md` | bounded read 2026-12-28 |
| Spec card and its three references (structure standards, validation standards, remote-body format) | deck file | `.opencode/skills/spec/SKILL.md` + `references/` | bounded read 2026-12-28 |
| Plan card | deck file | `.opencode/skills/plan/SKILL.md` | bounded read 2026-12-28 (during validation remediation — the placement claim's verification) |
| Issues card + local-issues CLI reference | deck file | `.opencode/skills/issues/` | bounded read 2026-12-28 |
| Behavioral-testing card | deck file | `.opencode/skills/behavioral-testing/SKILL.md` | loaded 2026-12-28 |
| Clean-room behavioral evaluation reference | deck file | `.opencode/skills/behavioral-testing/references/behavioral-evaluation.md` | bounded read 2026-12-28 |
| Test-discipline card | deck file | `.opencode/skills/test-discipline/SKILL.md` | loaded 2026-12-28 |
| Skill-creator card (admission gate, including item 8 — the always-loaded surface discipline) | deck file | `.opencode/skills/skill-creator/SKILL.md` | loaded 2026-12-28 |
| Remote tracker search — `cargo cult terminology wording`, `wording`, `jargon`, `clarification` (open issues) | live tracker | `michael-conrad/.opencode` via `gh issue list --search` | executed 2026-12-28: zero matches in this requirement class |
| Local store spec search — `cargo cult`, `industry standard`, `clarification` greps across `.opencode/.issues/*/spec.md` | store records | `.opencode/.issues/` | executed 2026-12-28: no covering spec; nearest relatives `#2836` (criteria anti-imitation), `#1794` (attic predecessor), `#2241` (unrelated label canonicalization) |

## 8. Cost Frame

- **Structural checks (SC-1, SC-3, SC-6, SC-8, SC-9, SC-10, SC-11).**
  Acting costs seconds — seven bounded reads of the named surfaces.
  Skipping costs the policy's enforceability: text that never lands where
  the trigger reads is a rule nobody is bound by, and the trigger's
  boundaries (mechanical-touch non-trigger, delivered-record-gate
  composition) unstated leave the trigger unbounded.
- **Behavioral pairs (SC-2a/b, SC-4a/b, SC-5a/b, SC-7a/b).** Acting costs
  four harness runs (supervised model sessions, minutes-scale each) plus
  four clean-room evaluator dispatches. Skipping costs the runtime effect:
  a conduct rule no session has been observed obeying — the deck's class-8
  continuation evidence is exactly these runs. The scenarios are
  pr-validation class (PR-check time only); they never ride the default
  gate.

## 9. Edge Cases

| Condition | Expected behavior |
|---|---|
| The developer's wording already is the industry-standard term | Normalization is a no-op; the artifact carries it as-is |
| Non-standard wording, unambiguous referent | Normalize without asking — the core case |
| Wording ambiguous between two standard concepts | Clarification, open-ended (R-2) |
| Near-standard but imprecise wording | Normalize to the closest standard term; clarify only when the precision difference is load-bearing |
| Non-standard wording, clear meaning, no industry-standard term exists | The agent expresses the concept in its own precise wording derived from the meaning (R-1); no clarification — the meaning is determinate (R-2's absence-of-standard-term clause) |
| Developer-specified name, label, or literal is itself the requirement | Verbatim (R-4(b)) — not cargo-culting |
| Verbatim developer-statement quotation in a provenance field | Verbatim (R-4(a)) — normalization never edits it |
| Revision meets wording whose meaning is now undecidable | Revision-time clarification under R-2; decidable passages normalize in the same workflow |
| Chat echo of what the developer said (dialogue, not artifact content) | Excluded from R-1's bind — conversational reference is not carried wording (§2) |
| Revision of a delivered or closed record | Governed by the spec card's delivered-record gate; R-3's composition clause states the trigger SHALL NOT bypass that gate |

## 10. Completion gate

Every success criterion (SC-1 through SC-11, the two-SC pairs counted leg by
leg) passes before the deliverable is complete — all-or-nothing; partial
implementation is not permitted. A criterion that cannot pass stops the
cycle for the reason it cannot pass, never a silent pass.

## 11. Adoption posture

This artifact is authored wholly under the spec structure standard
(`.opencode/skills/spec/references/spec-structure-standards.md`) as that
standard stands at authoring time; no layout is carried in from a prior
store artifact, and the store's prior spec artifacts are not retroactively
converted by this change. The change's own deck content is authored from the
named requirements in §3 — never by transplanting a passage from another
deck file or store artifact; the deck surfaces read in §7 are evidence
sources for this spec, not copy sources for its deliverable.

🤖 Co-authored with AI: build/plan agent (deepseek-v4-pro)
