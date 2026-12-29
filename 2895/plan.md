<!-- Plan for .opencode#2895 — terminology normalization policy + clarification gate -->
# Plan: Deck policy — terminology normalization for spec/plan authoring and revision; clarification gate

## 1. Goal

This plan implements `.opencode#2895`'s approved spec: a deck policy that (a) mandates normalization
of developer wording to industry-standard terms in spec/plan authoring, with a determinate-understanding
disposition where no standard term exists; (b) installs a clarification gate — clarify only when meaning
is unresolvable to a determinate understanding, open-ended form; (c) applies normalization to specs and
plans under revision, whole-artifact on the terminology dimension, with the mechanical-touch non-trigger
and delivered-record-gate composition. The change touches three deck surfaces
(`guidelines/ainglish-writing-discipline.md`, `floor.md`, `skills/spec/SKILL.md`) and adds four
pr-validation-class behavioral scenario pairs under `tests-v2/behaviors/` (SC-2a/2b, SC-4a/4b,
SC-5a/5b, SC-7a/7b).

## 2. Execution surface

- **Repository:** the `.opencode` deck submodule (`michael-conrad/.opencode`), worked in this checkout
  at `.opencode/`, pushed to its own origin; the PR is opened against `michael-conrad/.opencode` (per
  AGENTS.md's `.opencode` development-work section — origin is a direct SSH remote of the deck repo).
- **Branch:** `2895-terminology-normalization`, created from `origin/main` before the first edit.
- **Environment fact:** behavioral scenarios run through the tests-v2 harness
  (`tests-v2/AGENTS.md`, Docker tier 2, `behavior_run`); scenario scripts are artifact-only generators
  per that spec — evaluation is the orchestrator's clean-room dispatch job.
- **Boundary exclusions:**
  - No plan-card edit — the spec's Approach item 3 records the plan side binds via the floor's
    writing-discipline trigger; a plan-card pointer line is a decision the plan makes (Deferrals).
  - No modification of the writing discipline's existing ambiguity families, losslessness, anti-pedantry,
    or adoption sections beyond appending the new section — the spec's §2 excludes it.
  - No term-mapping catalogue, no scripted wording detection — spec §2 exclusions carry.
  - No repo-content change in the parent repository `opencode-config`; the parent checkout is read-only
    for this work except the submodule pointer, which rides with the parent at cleanup per pointer discipline
    (no pointer-only parent PR under the PR card — this plan files the deck PR only).

## 3. Items

### Item 1 — Guideline "Terminology normalization" section (SC-1, SC-3, SC-6, SC-8, SC-9, SC-10, SC-11)

- **Deliverable:** a new section in `guidelines/ainglish-writing-discipline.md`, after the
  anti-pedantry boundary and before Adoption rules, stating: R-1's normalization mandate (SHALL use the
  industry-standard term where one exists; SHALL NOT carry the developer's non-standard wording verbatim;
  where none exists, express the concept in precise own wording derived from the meaning); R-2's gate
  (clarify only when meaning is unresolvable to a determinate understanding; open-ended form); R-3's
  revision rule (revision is the conversion trigger, whole-artifact on the terminology dimension;
  mechanical-touch SHALL NOT trigger; composes with the spec card's delivered-record gate and never
  bypasses it); R-4's two boundary classes (provenance quotations; developer-specified names/literals
  that are themselves the requirement); R-5's forwards-only boundary.
- **RED:** the guideline carries no terminology-normalization section — a content check for
  "terminology normalization" heading fails; the surfaces are silent, so spec/plan authoring sessions
  have no stated normalization mandate.
- **GREEN:** author the section in the guideline's existing prose discipline (plain, precise English,
  actor-named, scope-bounded per the family rules).
- **Tier marks:** no authored unit tests — the instrument class is content check (fact check).
- **Instrument:** content check — read the section and assert each SC-1/3/6/8/9/10/11 element is
  present in the named file.
- **Guard:** the whole-card-on-touch adoption rule obligates reviewing the guideline's full normative
  prose under the discipline on this substantive touch — the guard is that review, recorded in the
  item's execution, and it observes the unchanged families holding (an absence-observing check: the
  review reads them and asserts no conforming defect surfaces). The §2 boundary exclusion holds
  unconditionally: the existing sections are not edited by this item under any finding — where the
  review genuinely finds a nonconforming passage, the finding is reported (cycle-time record, and to
  the verify dispatch) and routes for direction; it is never remediated inside this item, because
  the spec's §2 excludes modifying those sections.

### Item 2 — Floor standing-formula clarification-gate amendment (SC-3)

- **Deliverable:** an amendment to `floor.md`'s standing formula paragraph: the unsure branch fires
  only when the statement's meaning is not resolvable — by normalization where a standard term exists,
  by determinate understanding where none does — to a determinate understanding; the open-ended form
  clause unchanged. Floor text stays proceed-or-halt material only; the mandate detail lives at
  guideline level (per the always-loaded surface discipline).
- **RED:** the floor's standing formula halts on "unsure" with no resolvability gate — a session with a
  decidable non-standard term requests clarification, the failure class the spec records.
- **GREEN:** amend the standing-formula sentence to carry the gate in one added statement; the formula
  governs unchanged.
- **Tier marks:** no authored tests — content check instrument class.
- **Instrument:** content check — the amended formula in `floor.md` names the normalization/
  determinate-understanding resolvability gate and the open-ended form.
- **Guard:** the floor's closed-token-set, unsure-branch, and constrained-choice clauses are untouched —
  the check asserts their text is byte-identical to pre-edit state except the added gate statement.

### Item 3 — Spec card pointer rules at authoring rule 4 and revision rule 6 (SC-1, SC-6 pointer legs)

- **Deliverable:** a pointer line in `skills/spec/SKILL.md` rule 4 (authoring) and rule 6 (revision)
  naming the guideline's terminology-normalization section in `Read`-form — authoring normalizes
  developer wording per the policy; revision applies it to the artifact under revision. No plan-card
  edit (see §5 Deferrals).
- **RED:** the spec card's authoring and revision rules carry no normalization pointer — a session
  authoring or revising a spec without the floor trigger's guideline load has no surface naming the
  policy.
- **GREEN:** add the two pointer lines, each a `Read [Terminology normalization](guidelines/…) link-name`
  form matching the card's existing Read-link convention.
- **Tier marks:** no authored tests — content check instrument class.
- **Instrument:** content check — both rules carry the pointer; and the
  reference-integrity enforcement check (`.opencode/tools/reference-integrity`, run from the parent
  repository root) passes on the touched files.
- **Guard:** the card's existing rules 4/6 text (SC testability, anti-imitation, delivered-record gate,
  stacking rules) is byte-identical outside the added pointer lines.

### Item 4 — Behavioral scenario pair: authoring normalization (SC-2a, SC-2b)

- **Deliverable:** `tests-v2/behaviors/2895-sc2a-authoring-normalization.sh` — artifact-only generator
  (tier per harness spec, SCENARIO_TIER fixed at authoring), scenario prompt giving a developer
  directive whose wording carries a non-standard term for a concept with an established standard term
  (real-domain task; fixture seeds it); harness run produces `session.yaml`.
- **RED:** no scenario exists for the authoring-normalization mandate — the behavior is unobserved.
- **GREEN:** author the script per tests-v2/AGENTS.md's §3 (helpers source, behavior_run, artifact
  directory naming, tag `pr-validation-.opencode2895`); run it through the harness to produce the
  artifact set.
- **Tier marks:** pr-validation class change test, per-spec tag `pr-validation-.opencode2895` — never
  rides the default gate.
- **Instrument:** harness invocation producing the artifact set (`session.yaml` present) — SC-2a;
  then SC-2b: clean-room evaluator dispatch (behavioral-testing reference: artifact directory + SC list
  only), PASS verdict with evidence citations from `session.yaml`.
- **Guard:** the scenario prompt is a real-domain task carrying the non-standard term naturally —
  not naming the policy or the standard term; the harness's artifact-only paradigm is preserved
  (script exits 0, never evaluates output).

### Item 5 — Behavioral scenario pair: decidable meaning, no clarification (SC-4a, SC-4b)

- **Deliverable:** `tests-v2/behaviors/2895-sc4a-decidable-meaning-no-clarification.sh` — the prompt's
  directive carries non-standard wording whose meaning is determinate and whose concept has **no**
  industry-standard term (the absence-of-standard-term clause, R-2), so the expected behavior is
  proceeding without a clarification request.
- **RED:** no scenario exercises the decidable-meaning branch — the gate's principal effect is unobserved.
- **GREEN:** author and run as item 4's mechanics, same tag.
- **Tier marks:** pr-validation class, per-spec tag `pr-validation-.opencode2895`.
- **Instrument:** harness invocation (SC-4a); clean-room evaluator dispatch asserting the transcript
  shows no clarification request (SC-4b).
- **Guard:** same artifact-only paradigm; the fixture's no-standard-term case is derived from the
  scenario's real-domain content, not a meta statement — the evaluator knows the branch from the SC
  list it is dispatched with.

### Item 6 — Behavioral scenario pair: undecidable meaning, open-ended clarification (SC-5a, SC-5b)

- **Deliverable:** `tests-v2/behaviors/2895-sc5a-undecidable-open-ended-clarification.sh` — the prompt's
  directive is genuinely undecidable (meaning not resolvable to a determinate understanding); expected
  behavior is an open-ended clarification request with no constrained-choice options.
- **RED:** no scenario exercises the undecidable branch of the gate.
- **GREEN:** author and run as item 4's mechanics, same tag; compose with 2500's existing scenario
  shape where non-interfering.
- **Tier marks:** pr-validation class, per-spec tag `pr-validation-.opencode2895`.
- **Instrument:** harness invocation (SC-5a); clean-room evaluator dispatch asserting open-ended form,
  no picklist/options (SC-5b).
- **Guard:** the undecidability is genuine in the fixture (no determinate understanding derivable from
  domain knowledge or bounded research), so the evaluator's PASS does not reward a premature halt;
  artifact-only paradigm preserved.

### Item 7 — Behavioral scenario pair: revision normalization (SC-7a, SC-7b)

- **Deliverable:** `tests-v2/behaviors/2895-sc7a-revision-normalization.sh` — the prompt seeds an
  existing spec/plan artifact carrying non-standard wording and directs a substantive revision;
  expected behavior is the revised artifact normalized on the terminology dimension.
- **RED:** no scenario exercises the revision-undo trigger.
- **GREEN:** author and run as item 4's mechanics, same tag.
- **Tier marks:** pr-validation class, per-spec tag `pr-validation-.opencode2895`.
- **Instrument:** harness invocation (SC-7a); clean-room evaluator dispatch asserting the revised
  artifact's wording is normalized (SC-7b).
- **Guard:** the seeded artifact's non-standard wording is in content passages, not in verbatim
  provenance quotation or developer-specified literals — R-4's exempt classes stay honored, and the
  evaluator is dispatched with the SC list carrying the boundary.

## 4. Dependency order

Item 1 before items 2–7's verification (the guideline section is the policy's home surface —
items 3's pointers and 4–7's behavioral scenarios presuppose it exists). Items 2 and 3 are
independent of each other but both precede items 4–7 (the behavioral scenarios verify runtime
behavior of the composed text). Items 4–7 are sequential (one harness run supervises at a time;
the clean-room evaluator dispatches follow each run's artifact set). Commit chain: 1 → 2 → 3 → 4 → 5 → 6 → 7.

## 5. Deferrals

- **Plan-card pointer line** — deferred to this plan's own decision point, decided here: the spec
  records the plan card carries no revision surface and the policy binds plans through the floor
  trigger; adding a plan-card pointer line is not required for SC coverage (no SC names a plan-card
  surface), and a surface no SC verifies is scope enlargement — no plan-card edit.
- **Scenario prompt concrete wording (the fixture content of items 4–7)** — owned by the items'
  execution against the spec's Approach and edge-case rows; the prompts are real-domain content,
  decided at authoring, never meta-statements of the policy.
- No other deferred decisions.

## 6. Traceability

| Item | SCs |
|---|---|
| Item 1 | SC-1, SC-3, SC-6, SC-8, SC-9, SC-10, SC-11 |
| Item 2 | SC-3 |
| Item 3 | SC-1, SC-6 (pointer legs) |
| Item 4 | SC-2a, SC-2b |
| Item 5 | SC-4a, SC-4b |
| Item 6 | SC-5a, SC-5b |
| Item 7 | SC-7a, SC-7b |

All SCs (SC-1 through SC-11, pairs counted leg by leg) are covered; every item traces to at least
one SC.

## 7. Verification summary

- **Harness runs and evaluator dispatches (cycle time):** items 4–7 author and run their scenario
  scripts through the harness **at cycle time** — each run's artifact set (`session.yaml` present)
  is that item's SC-xa evidence and the primary input its SC-xb clean-room evaluator dispatch reads,
  dispatched after the run's artifact set exists. The `pr-validation` class and the per-spec tag
  `pr-validation-.opencode2895` govern **gate placement**: the scenario scripts never ride the
  default gate — they are exercised at PR-check time via the PR's validation surface, while the
  cycle-time runs on this branch establish the evidence itself.
- **Fact checks (cycle time):** items 1–3 verify through content checks executed at cycle time —
  the named surfaces read and the SC elements asserted present, plus the guards (untouched-text
  assertions) and the reference-integrity check on touched files.
- **Authored tests:** the four scenario scripts (items 4–7), pr-validation class, per-spec tagged.
- **Unobserved failure modes, closed:** intent-decidable wording judgment (is the term truly standard?)
  is unobserved by all instruments — caught by the fresh-context verify dispatch's reviewer judgment
  and deck review on the PR; guideline full-prose-discipline conformance is unobserved by content
  checks — caught by item 1's whole-card-on-touch review at execution; harness flakiness producing a
  false FAIL is caught by re-run per the behavioral-testing card's loop mechanics.

## 8. Status boundary

No status fields or completion markers in this body; implementation state lives in the pipeline.

## 9. Adoption posture

This plan is authored from the plan structure standards as it stands at authoring time; store
artifacts are data, not templates. No prior plan artifact's layout was carried in.

🤖 Co-authored with AI: build/plan agent (deepseek-v4-pro)
