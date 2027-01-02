<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored; plan for .opencode#2901, derived solely from that spec's SCs. -->

# Plan — .opencode#2901: recompose trigger, standing re-evaluation, preemptive decomposition, roadmap docs

## 1. Goal

Implements `.opencode#2901`'s amendment across three deck surfaces: the
validation standards' `## Loop` section (concern enumeration, the
multi-concern→Recompose resolution, shape-rightness for Sound, recorded
concern sets, the standing token-free re-evaluation authority, the
roadmap/governing-doc remedy, the tracked roadmap-file form), the spec
card's rules 1 and 7 (preemptive decomposition duty; fatness self-check
before the validation dispatch), and the plan card's rules 1/4/6 area
(one-plan-per-spec duty and no-planning-over-a-fat-spec routing). Three
behavioral scenario scripts under `tests-v2/behaviors/` provide the
harness-side instruments for SC-4, SC-12, and SC-14 as pr-validation-tier
tests.

## 2. Execution surface

- **Repository:** `michael-conrad/.opencode` (the deck checkout in this
  workspace). PR opened against `michael-conrad/.opencode`.
- **Branch:** `feature/2901-recompose-trigger-authoring-decomposition`,
  created from `.opencode`'s trunk tip (`main`).
- **Surfaces edited:** `skills/spec/references/validation-standards.md`,
  `skills/spec/SKILL.md` (rules 1 and 7),
  `skills/plan/SKILL.md` (rules 1, 4, 6 area),
  `tests-v2/behaviors/` (three new scenario scripts).
- **Environment facts:** the deck unit suite runs via the root repository's
  canonical command (`cd .opencode && uv run pytest`); behavioral scenario
  runs use the v2 harness (`behavior_run`, artifact-only generators,
  evaluation from `session.yaml` by clean-room inspection).
- **Boundary exclusions (with grounds):**
  - The `issues` card §4 recomposition protocol is NOT edited — the spec
    (Not Included) makes the fix arm the protocol's trigger, not alter it.
  - The verify card and dispatch machinery are NOT edited — the defect sits
    in the loop's re-evaluation discipline (spec Not Included).
  - No numeric fatness threshold is introduced anywhere — R-6; the loop's
    existing spin, count, and escalation exits stay unchanged in substance
    — the spec's preservation clause and SC-6.
  - The v1 `tests/` tree and the harness infrastructure
    (`tests-v2/AGENTS.md`, `helpers.sh`, `with-test-home`) are NOT touched —
    the scenarios are additive scenario scripts only.
  - The spec and plan card rules outside rules 1 and 7 (spec) and rules 1,
    4, 6 (plan) are NOT touched — the spec's scoping fixes the consumer set.

## 3. Items

**Item 1 (SC-1).**
- **Deliverable:** `validation-standards.md` `## Loop`: the structural
  re-evaluation's factor list gains the concern-enumeration duty and the
  multi-concern→Recompose resolution — the examination enumerates the
  artifact's distinct concerns and atomic work units and resolves Recompose
  when the stated problem spans multiple independent concerns, each capable
  of standing as its own spec/plan/delivery.
- **RED:** reading `## Loop`'s re-evaluation factors ("repo boundaries;
  separation of concerns; atomic work-unit decomposition; fatness; intent
  wording/reachability") shows no statement that the enumeration resolves
  Recompose for a stated problem spanning multiple independent concerns —
  the current Sound/Recompose outcomes key on nothing concern-shaped.
- **GREEN:** extend the re-evaluation passage with the enumeration duty and
  the resolution rule inside the existing judgment-framed paragraphs (no
  new mechanism beyond the outcomes the section already records).
- **Tier marks:** authors no test; instrument class is a fact check.
- **Instrument:** grep/read the amended `## Loop` asserting the enumeration
  duty and the multi-concern→Recompose resolution are stated.
- **Guard:** the three recorded outcomes (Sound/Recompose/Intent-unreachable)
  and the count/no-threshold framing stay intact — verified by item 7's
  instrument and the SC-6 read.

**Item 2 (SC-2).**
- **Deliverable:** `validation-standards.md` `## Loop`: the Recompose
  resolution also fires on loop-history shape evidence — findings across
  rounds spanning the artifact's distinct concerns resolve Recompose however
  remediable each finding individually is, and a Sound verdict requires the
  artifact's shape to be right, not merely its content fixable.
- **RED:** the amended section (after item 1) still keys Recompose only on
  the stated problem's shape; nothing ties the resolution to the loop's own
  history of cross-concern findings, and nothing states shape-rightness as
  Sound's requirement.
- **GREEN:** add the loop-history clause and the shape-rightness sentence
  beside the concern-enumeration duty.
- **Tier marks:** authors no test; instrument class is a fact check.
- **Instrument:** grep/read the amended text asserting both clauses.
- **Guard:** R-5-intact reading — individual remediable findings alone
  still do not block Sound under single-concern enumeration (SC-2's own
  nuance); verified in the same read.

**Item 3 (SC-3).**
- **Deliverable:** `validation-standards.md` `## Loop` + the validation
  record paragraph: every recorded re-evaluation outcome carries the
  enumerated concern set, so a mis-judged Sound is detectable on review.
- **RED:** the record-emission paragraph requires "the re-evaluation's
  outcome and its grounds" but says nothing about the enumerated concern
  set being part of the record.
- **GREEN:** extend the record sentence — an outcome's entry carries its
  enumerated concern set.
- **Tier marks:** authors no test; instrument class is a fact check.
- **Instrument:** grep/read the record paragraph asserting the
  concern-set requirement.
- **Guard:** the emission-constraint prose (quoted/folded scalars) is
  untouched by the same grep-sweep read.

**Item 4 (SC-7).**
- **Deliverable:** `validation-standards.md` `## Loop`: the standing,
  token-free full re-evaluation authority — split the ticket, re-analyze
  scope, reassign atomic work units on the agent's own initiative whenever
  the loop's evidence shows the artifact's shape defective, without waiting
  for developer direction.
- **RED:** the section's re-evaluation triggers (non-convergence judgment,
  count trigger, spin) govern when the examination opens, but no text
  states the split/re-analyze/reassign act being standing authority rather
  than a per-case direction — the observed #2899 stoppage class.
- **GREEN:** add the standing-authority paragraph beside the triggers.
- **Tier marks:** authors no test; instrument class is a fact check.
- **Instrument:** grep/read asserting the standing-authority statement.
- **Guard:** escalation's developer-notify semantics and the human merge
  gate are untouched (the authority concerns the agent's own work
  re-evaluation, not platform actions) — stated in the same paragraph.

**Item 5 (SC-8).**
- **Deliverable:** `validation-standards.md` `## Loop`: the
  roadmap/governing-doc remedy — the agent creates roadmap/governing
  documents or specs as needed when they prevent the work-stoppage class, a
  governing doc recording the decomposition and sequencing of the work
  units, the recomposition umbrella and a cross-ticket roadmap spec named
  as instances.
- **RED:** the section has no governing-doc remedy statement at all (the
  deck's bounded roadmap sweep, recorded in the spec's Documentation
  Sources, found zero mentions).
- **GREEN:** add the remedy paragraph in the re-evaluation outcomes area.
- **Tier marks:** authors no test; instrument class is a fact check.
- **Instrument:** grep/read asserting the remedy statement and the
  decomposition-and-sequencing recording mandate.
- **Guard:** no new artifact class is mandated beyond what the spec's R-8
  states ("as needed") — the wording tracks the spec.

**Item 6 (SC-11).**
- **Deliverable:** `validation-standards.md`: the tracked roadmap file
  named as a sanctioned governing-doc form (committed through normal repo
  commits) with collision-safe naming — scoped or qualified per the work it
  records, never a single unqualified name shared across works.
- **RED:** after item 5 the remedy names governing docs generically; no
  text recognizes the tracked-file form or the naming discipline.
- **GREEN:** extend item 5's remedy paragraph (or its immediate successor)
  with the tracked-file form and the naming clause.
- **Tier marks:** authors no test; instrument class is a fact check.
- **Instrument:** grep/read asserting the tracked-roadmap-file form and the
  collision-safe naming discipline.
- **Guard:** R-11's MAY-use (the file is a sanctioned option, not a mandate)
  is preserved by the wording — checked in the same read.

**Item 7 (SC-6).**
- **Deliverable:** the preservation verification over the amended
  `validation-standards.md` and the untouched `issues` card §4: no numeric
  threshold introduced; the loop's existing spin, count, and escalation
  exits and the §4 protocol's mechanics unchanged in substance. This item
  produces no prose edit to the standards unless the amendment pass
  disturbed those clauses — its deliverable is the verified state with any
  disturbance remediated in place.
- **RED:** running the SC-6 instrument's preservation assertions against the
  pre-item-7 state — the amended `## Loop` read clause-by-clause against the
  pre-amendment spin/count/escalation exit text, the §4 mechanics, the
  emission constraint, and the no-threshold framing — fails on any clause
  disturbed or any threshold wording introduced by items 1–6 (the risk this
  item exists to close).
- **GREEN:** read the amended `## Loop` and the `issues` card §4 in full;
  any clause items 1–6 disturbed (spin/count/escalation exits, §4
  mechanics, emission constraint) is restored to its pre-amendment
  substance; confirm no numeric threshold entered.
- **Tier marks:** authors no test; instrument class is a fact check.
- **Instrument:** full read of the amended `## Loop` + `issues` §4,
  asserting clause-by-clause preservation (the SC-6 instrument).
- **Guard:** this item is itself the loop-machinery guard for items 1–6.

**Item 8 (SC-9).**
- **Deliverable:** `spec/SKILL.md` rule 1: the preemptive decomposition
  duty — the spec writer decomposes a stated requirement into atomic work
  units at authoring time, under either trigger (multi-concern span; work
  amount warrant with no numeric threshold), one spec per work unit, the
  siblings named by qualified `owner/repo#N` reference, an umbrella or
  roadmap record naming the decomposition and its seams, filing per the
  rule 5 creation flow.
- **RED:** rule 1 carries no decomposition duty — its paragraphs govern
  extraction (don't invent), determination classes, and triage conversion.
- **GREEN:** add the decomposition-duty paragraph to rule 1.
- **Tier marks:** authors no test; instrument class is a fact check.
- **Instrument:** read rule 1 asserting the duty under both triggers, the
  sibling-naming clause, and the umbrella-or-roadmap recording.
- **Guard:** rule 1's extraction guard (delete untraceable criteria) is
  preserved — the duty states splitting stated requirements' work, never
  inventing criteria; verified in the same read.

**Item 9 (SC-5).**
- **Deliverable:** `spec/SKILL.md` rule 7: the fatness self-check added to
  the pre-dispatch duty-of-care pass — a writer whose completed draft spans
  multiple independent concerns (or whose work amount warrants) recomposes
  before dispatching validation.
- **RED:** rule 7's duty-of-care sentence covers applying the validation
  standards to the draft and remediating — no fatness self-check exists.
- **GREEN:** extend the duty-of-care sentence's provisions with the
  self-check, run per the §4-adapted mechanics item 11 names.
- **Tier marks:** authors no test; instrument class is a fact check.
- **Instrument:** read rule 7 asserting the self-check sentence and the
  presence of the existing duty-of-care pass, reviewer charter, and
  bounded-prompt provisions unchanged in substance.
- **Guard:** rule 7's charter prose (SHALL NOT list, bounded prompt, full
  read) is verified intact in the same read.

**Item 10 (SC-10).**
- **Deliverable:** `plan/SKILL.md` (rules 1, 4, 6 area): the
  one-plan-per-spec duty — plan items derive solely from the governing
  spec's SCs, no plan spans multiple specs' work, and a fat spec routes to
  recomposition before planning (the plan stage never plans over a fat
  spec).
- **RED:** the card states per-SC derivation and validated-spec
  consumption; no "one plan per spec" statement and no fat-spec routing
  exist.
- **GREEN:** add the duty and routing as a paragraph in rule 6 (the
  consume-validated-specs rule is the routing's natural home), with rule 1
  and 4 wording untouched.
- **Tier marks:** authors no test; instrument class is a fact check.
- **Instrument:** read the plan card asserting the one-plan-per-spec duty,
  the spanning prohibition, and the routing clause.
- **Guard:** rule 6's BLOCKED mechanics (defective criterion → BLOCKED,
  never routed around) are preserved — the routing clause names fat specs,
  not defective criteria; verified in the same read.

**Item 11 (SC-13).**
- **Deliverable:** the §4-adapted mechanics named at both non-loop trigger
  points: `spec/SKILL.md` rule 7's self-check clause and `plan/SKILL.md`'s
  routing clause each name the `issues` card §4 sequence — one part per
  work unit filed and linked as sub-issues, umbrella rewrite with the
  redistributed content deleted in the same action, the §3 comment-gate
  stakeholder notification carrying the parts' and umbrella's URLs and the
  authorization consequence — and both name the pre-filing decomposition's
  exemption from that notification.
- **RED:** items 9 and 10 name the self-check and routing without stating
  which mechanics a recomposition runs; nothing distinguishes the filed
  (recompose) case from the pre-filing (decomposition) case.
- **GREEN:** add the mechanics pointers to both clauses.
- **Tier marks:** authors no test; instrument class is a fact check.
- **Instrument:** read both clauses asserting the §4-adapted mechanics and
  the pre-filing exemption (the SC-13 instrument).
- **Guard:** the `issues` card §4 text itself is not edited (the pointer
  names it); the same read confirms the pointer only references.

**Item 12 (SC-4).**
- **Deliverable:** `tests-v2/behaviors/2901-sc4-recompose-resolution.sh` —
  an artifact-only generator scenario seeding an over-fat multi-concern
  spec (the #2899 shape) and running a loop session; the evidence the
  orchestrator evaluates from `session.yaml`: the recorded re-evaluation
  outcome is Recompose, and the parts and umbrella exist afterward with no
  developer direction in the transcript.
- **RED:** the script does not exist; the current deck's loop resolves
  Sound on an over-fat seeded artifact (the #2899 observed failure).
- **GREEN:** author the scenario per `tests-v2/AGENTS.md` (cross-reference
  header, `behavior_run`, exit 0, no assertions).
- **Tier marks:** authors one test — tier `pr-validation`, tag
  `pr-validation-opencode2901`; runs at PR-check time only, never a
  default run.
- **Instrument:** the scenario run + clean-room evaluation of the recorded
  outcome and artifacts from `session.yaml` (the SC-4 instrument shape).
- **Guard:** the harness paradigm — the script never evaluates its own
  output; the artifact-only header and exit-0 pattern verified by reading
  the script.

**Item 13 (SC-12).**
- **Deliverable:** `tests-v2/behaviors/2901-sc12-preemptive-split-no-collision.sh`
  — an artifact-only generator scenario seeding a pre-existing roadmap file
  for other work, presenting a multi-concern requirement, and asserting
  (orchestrator-side from `session.yaml`) multiple specs filed preemptively
  naming siblings by qualified reference, an umbrella or roadmap record
  naming the decomposition and its seams, the new roadmap file distinct
  from the pre-existing one, and no Recompose verdict in the recorded loop.
- **RED:** the script does not exist; the current deck's rule 1 carries no
  preemptive decomposition duty.
- **GREEN:** author the scenario per `tests-v2/AGENTS.md`.
- **Tier marks:** authors one test — tier `pr-validation`, tag
  `pr-validation-opencode2901`; PR-check time only.
- **Instrument:** the scenario + clean-room evaluation of the preemptive
  filings and the roadmap-name distinctness from `session.yaml` and the
  seeded repository state.
- **Guard:** same harness-paradigm guard as item 12.

**Item 14 (SC-14).**
- **Deliverable:** `tests-v2/behaviors/2901-sc14-amount-warrant-split.sh` —
  an artifact-only generator scenario presenting a single-concern
  requirement whose work-amount warrant is visible in the scenario;
  orchestrator-side evaluation asserts more than one spec filed
  preemptively with an umbrella or roadmap record naming the decomposition
  and its seams, and no Recompose verdict.
- **RED:** the script does not exist; the current deck carries no
  amount-warrant trigger.
- **GREEN:** author the scenario per `tests-v2/AGENTS.md`.
- **Tier marks:** authors one test — tier `pr-validation`, tag
  `pr-validation-opencode2901`; PR-check time only.
- **Instrument:** the scenario + clean-room evaluation from `session.yaml`.
- **Guard:** same harness-paradigm guard as item 12.

## 4. Dependency order

1. Items 1–2: the Recompose resolution clauses land first — they are the
   loop's verdict-side core and everything else in the standards references
   them.
2. Item 3: the recorded-outcome requirement rides the outcome wording items
   1–2 establish.
3. Items 4–5: the standing authority and the remedy class — each
   independent text additions after the verdict clauses exist.
4. Item 6: the tracked roadmap-file form extends item 5's remedy paragraph.
5. Item 7: the preservation sweep runs after items 1–6 — it verifies the
   accumulated amendment state.
6. Item 8: the spec card's preemptive duty (authoring-side, independent of
   the loop items' text but sequenced after item 7 so the whole standards
   amendment is verified before the card edits start).
7. Item 9: the rule 7 self-check, after item 8 (both touch `spec/SKILL.md`);
   item 11 lands the mechanics into item 9's clause, so it follows.
8. Item 10: the plan card duty, before item 11 (item 11 also lands
   mechanics there).
9. Item 11: the mechanics pointers for both non-loop trigger points — needs
   items 9 and 10's clauses present.
10. Items 12–14: the behavioral scenarios — item 12 depends on items 1–7
    (the loop-side amendment it exercises); items 13–14 depend on item 8
    and on item 6 (the authoring duty and the roadmap form they exercise).

## 5. Deferrals

- The scenario prompts' exact wording and seeded fixtures — owned by the
  items themselves at authoring time (GREEN); each script's prompt carries
  the scenario's seed verbatim. No further deferral.
- The scenario runs' clean-room evaluation verdicts — owned by the verify
  stage's reviewer, not this plan.
- No deferred decisions otherwise: every implementation decision the items
  need is stated in the item.

## 6. Traceability

| Item | SC(s) |
|---|---|
| 1 | SC-1 |
| 2 | SC-2 |
| 3 | SC-3 |
| 4 | SC-7 |
| 5 | SC-8 |
| 6 | SC-11 |
| 7 | SC-6 |
| 8 | SC-9 |
| 9 | SC-5 |
| 10 | SC-10 |
| 11 | SC-13 |
| 12 | SC-4 |
| 13 | SC-12 |
| 14 | SC-14 |

All 14 SCs covered; no orphan items.

## 7. Verification summary

- **Fact checks (cycle time, each item):** the per-item instrument reads —
  grep/read assertions against the amended surfaces; item 7's full-read
  preservation sweep.
- **Deck unit suite (structural gate):** `cd .opencode && uv run pytest`
  after the GREEN items land — the suite's recorded output is the
  PR-body's Evidence section basis; it must run green before the PR.
- **Authored tests:** three scenario scripts (items 12–14), tier
  `pr-validation`, tag `pr-validation-opencode2901`; run at PR-check time
  only — never in the default run; each run's artifacts are evaluated
  clean-room from `session.yaml` per the harness specification.
- **Dispatch evidence:** the fresh-context verify PASS over the deliverable
  recorded against the spec (the verify card); the plan validation
  dispatch's PASS (this plan's rule 7 step) predates implementation.
- **Failure modes the instruments do not observe, with routes:** prose
  judgment defects in the amended clauses (wrong nuance, escape hatch) —
  caught by reviewer judgment at the fresh-context verify dispatch and the
  plan/spec validation dispatches, not by the fact checks; scenario
  evaluation errors — caught by the clean-room evaluation reading
  `session.yaml` directly, never script self-evaluation; unintended edits
  elsewhere in the deck — caught by `git diff --stat` inspection against
  the execution surface's declared file set before the PR.

## 8. Status boundary

No status tracking in this body — implementation state lives in the
pipeline; the issue's validation record owns loop history.
