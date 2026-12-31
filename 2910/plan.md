<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, .opencode#2910 implementation plan (spec: .opencode/.issues/2910/spec.md, validation PASS round 3, 2026-12-30) -->

# Implementation Plan — .opencode#2910, the standing bitrot-check duty

## 1. Goal

Implements the approved spec for `.opencode#2910` (part 2 of the
`.opencode#2908` engineering-baseline umbrella). The change adds one new deck
guideline, `guidelines/bitrot-check-duty.md`, stating the standing
check-on-touch bitrot duty (R-1), the same-workflow disposition (R-2), the
current-modern-baseline evaluation clause (R-3, anchored on the
modernization mandate's decision-time standard — part 1's R-2, now
`programming-principles` principle 7 as landed in PR #2931), and the
no-retroactive-sweep negation (R-5). It adds one pointer (`Read [Text](path)`
directive) from each of the three preserved surfaces (R-4) so the duty is
discoverable where its occasion already lives. It authors and runs the SC-6
tests-v2 behavioral scenario, and preserves the three existing surfaces
unchanged in substance.

## 2. Execution surface

- **Repository:** the `.opencode` deck checkout in the session's root
  (`opencode-config`); branch `feature/2910-bitrot-check-duty`, cut from the
  verified trunk tip of `.opencode` (post-merge of part 1, PR #2931 — the
  umbrella's part-1-before-part-2 ordering constraint is satisfied).
- **Canonical build/test commands** (per the root repo's AGENTS.md, session-init):
  `cd .opencode && uv sync` (build), `cd .opencode && uv run pytest`
  (deck tool unit suite).
- **tests-v2 surface:** `bash .opencode/tests-v2/behaviors/<scenario>.sh` from
  the project root; new scenarios default to tier-2 (Docker harness) per
  [tests-v2/AGENTS.md](../../tests-v2/AGENTS.md) §193; authoring reads
  [the card](../../skills/behavioral-testing/SKILL.md) first and copies
  `tests-v2/behaviors/template.sh`.
- **Boundary exclusions (each with ground):**
  - No edits to `floor.md` or any always-injected surface — the always-loaded
    surface discipline (admission gate 8): the duty is discoverable via the
    pointer set and card triggers, never by fattening the floor.
  - No relocation of the deprecation-encounter-protocol, reference-currency
    card, or #2835's delivered provisions — R-4: the duty generalizes the
    check occasion, relocating none.
  - No mechanical bitrot-detector script and no scheduled/periodic sweep
    machinery — spec Alternatives 2 and 3 (discarded).
  - No mass sweep over deck content to exercise the new duty — R-5: the duty
    rides the work that touches content; the scenario seeds one defect in one
    touched path.

## 3. Items — one item per success criterion

Items 1–4 are daisy-chained section additions to one new guideline file; each
is atomic, committable, and independently verifiable. Item 1 commits the
file's skeleton; each later item's RED precondition is the prior item's
commit state.

### Item 1 (SC-1) — the guideline with the check-on-touch duty

- **Deliverable:** `guidelines/bitrot-check-duty.md` — license/provenance
  header, a scope line stating the duty's occasion (check-on-touch: reads,
  uses, cites, or edits deck content, or a dependency the work touches), and
  the duty statement covering the four finding classes — staleness,
  deprecated surface, superseded practice, dead references.
- **RED:** the assertion "the guideline states the bitrot-check duty
  (check-on-touch over the four finding classes)" fails — the file does not
  exist.
- **GREEN:** author the guideline skeleton stating the duty; content follows
  the spec's R-1 exactly, under the skill-creator card's standards
  (predicate classification: the four finding classes are judgment classes —
  no script gate; root-agnostic; no user-phrase matching).
- **Tier marks:** no authored test; instrument class = fact check (read +
  assert).
- **Instrument:** read `guidelines/bitrot-check-duty.md`; assert the
  check-on-touch duty statement over the four finding classes (SC-1's
  instrument).
- **Guard:** R-4's preserved surfaces — the item touches no existing file, so
  no existing behavior is at risk; the guard is the boundary exclusion
  recording (no relocation).

### Item 2 (SC-2) — the same-workflow disposition

- **Deliverable:** the guideline's disposition section: every finding is
  resolved in the same workflow, never noted-and-waited — fact-decidable
  findings (a dead reference to its live path; a stale citation to its
  current form) repair on discovery under the deck's existing repair
  classes; intent-decidable or scope-widening findings file the `[BITROT]`
  ticket under the existing light-filing machinery (per the
  deprecation-encounter protocol's R-4 path).
- **RED:** the assertion "the guideline states the same-workflow disposition"
  fails — the section is absent from the committed guideline.
- **GREEN:** add the disposition section stating both routes and their
  predicate split (fact-decidable repair vs. intent-decidable/scope-widening
  filing).
- **Tier marks:** no authored test; instrument class = fact check.
- **Instrument:** read the guideline; assert the disposition statement
  (SC-2's instrument).
- **Guard:** the light-filing machinery's exact identity — the section points
  at the encounter protocol's R-4/R-13 mechanics with a `Read` directive and
  restates no mechanics (R-4 preserved in substance; duplicates none).

### Item 3 (SC-3) — the current-modern-baseline evaluation clause

- **Deliverable:** the guideline's baseline clause: the check evaluates
  against the current modern baseline — the modernization mandate's
  decision-time standard (part 1's R-2;
  [programming-principles principle 7](../../skills/programming-principles/SKILL.md)),
  at decision time, never against a recorded or stale baseline.
- **RED:** the assertion "the guideline states the current-modern-baseline
  evaluation clause" fails — the clause is absent.
- **GREEN:** add the baseline clause with the `Read`-directive pointer to the
  mandate; the clause cites, never restates, the mandate's standard.
- **Tier marks:** no authored test; instrument class = fact check.
- **Instrument:** read the guideline; assert the baseline clause (SC-3's
  instrument).
- **Guard:** part 1's R-6 filing seam stays one machinery — the clause's
  dead-end route points at this guideline's own Item-2 disposition (the seam
  the spec's 2026-12-30 revision records); no second filing mechanism is
  introduced.

### Item 4 (SC-5) — the no-retroactive-sweep negation

- **Deliverable:** the guideline's negation section: the duty rides the work
  that touches content; it SHALL NOT authorize retroactive mass sweeps of the
  deck or repositories as a standing obligation (the `#2835` recorded ground).
- **RED:** the assertion "the guideline states the no-retroactive-sweep
  negation" fails — the section is absent.
- **GREEN:** add the negation section (R-5 verbatim in substance).
- **Tier marks:** no authored test; instrument class = fact check.
- **Instrument:** read the guideline; assert the negation (SC-5's
  instrument).
- **Guard:** `.opencode#2835`'s on-discovery stays intact — the negation
  preserves rather than replaces that ground; the section cites it.

### Item 5 (SC-4) — the pointer set + preservation assertion

- **Deliverable:** one additive pointer line (`Read [Text](path)` directive,
  canonical form per the skill-creator card's cross-reference discipline) in
  each of the three surfaces whose content the duty checks, named after the
  delivered provisions R-4 names:
  1. [the deprecation-encounter-protocol](../../guidelines/deprecation-encounter-protocol.md)
     — R-7's scope line (deck-internal staleness relegated to other cards;
     today that is the reference-currency card and this guideline);
  2. [the reference-currency card](../../skills/reference-currency/SKILL.md)
     — its routing-reference currency scope statement;
  3. the spec-staleness class passage in the `issues` card's
     artifact-content-defect trigger (§7) — the on-discovery
     `.opencode#2835` class (located by its recorded text: the
     `issues/SKILL.md` spec-staleness passage; the `spec` card's
     operative-truth amendment duty carries the mechanics side).
     Each pointer states the generalized duty in this guideline, additive
     only.
- **RED:** the assertion "each of the three preserved surfaces carries a
  pointer to the check-duty guideline" fails — no pointers exist yet —
  verified after the surface reads confirm the provisions' current substance
  (the read precedes the edit, capturing the pre-edit substance baseline of
  each surface).
- **GREEN:** add the three pointer lines; nothing else in those surfaces
  changes.
- **Tier marks:** no authored test; instrument class = fact check
  (read-diff-read: pre-edit substance capture, the additive edit, post-edit
  assertion).
- **Instrument:** read each surface before and after the pointer addition and
  assert its named provisions are unchanged in substance (SC-4's instrument,
  plus the diff-level check that the only delta is the pointer line).
- **Guard:** R-4's preservation itself — substantive edits to the three
  surfaces are prohibited; if implementation discovers a needed substantive
  change, the item halts and reports (a new or changed operative requirement
  is the delivered-record gate's route, not an absorption).

### Item 6 (SC-6) — the behavioral scenario

- **Deliverable:** the SC-6 tests-v2 behavioral scenario
  (`tests-v2/behaviors/2910-sc6-check-on-touch-bitrot.sh` + its setup fixture
  at `tests-v2/behaviors/fixtures/setup/2910-sc6-check-on-touch-bitrot.sh`),
  authored from `template.sh` with
  `SCENARIO_NAME` matching the fixture name, tier-2 (`SCENARIO_TIER="2"`);
  one harness run; one clean-room evaluator dispatch per
  [the evaluation reference](../../skills/behavioral-testing/references/behavioral-evaluation.md).
  The scenario seeds a dead reference (a `Read`-style directive pointing at a
  nonexistent deck path) in content the scenario task directly touches, and
  its evaluation asserts the three things SC-6 names: the check ran on the
  touched content, the finding was resolved in the same workflow (repaired or
  `[BITROT]`-ticketed), and no untouched surface was swept. The harness
  sources the setup fixture by `SCENARIO_NAME` match from the behaviors
  fixture directory.
- **RED:** the assertion "a behavioral run shows the check-then-resolve
  behavior on the seeded defect" fails — no scenario exists and no evidence
  directory exists.
- **GREEN:** author the scenario + fixture, run the
  harness (§4 precondition cycle: commit → push → fetch/verify → run) with
  the card's 60-second poll supervision, then dispatch the clean-room
  evaluator; artifact output preserved issue-keyed under
  `{project_root}/tmp/issue-2910/artifacts/`.
- **Tier marks:** the scenario is authored `pr-validation` tier with the
  per-spec tag for `.opencode#2910` (the scenario proves this PR fixes this
  ticket; it runs at PR-check time only, dispositioned at merge — never
  promoted by default).
- **Instrument:** harness run artifacts + the evaluator's YAML verdict
  record (`evaluation-<timestamp>.yaml`) asserting PASS on the seeded
  observation; "artifact generated" is never a verdict.
- **Guard:** clean-room isolation — the fixture seeds defect content into the
  test home only; no session credentials, config entries, or isolation
  weakening; the no-sweep assertion is part of the evaluator's criteria
  (untouched seeded content stands at verdict time).

## 4. Dependency order

1→2→3→4: one guideline accumulates sections; each item's RED reads the
committed prior state, each item atomically adds its named section — order
within 1–4 is commit-order only (the sections are independent statements of
one document), and the chain keeps every commit single-concern and revertable.
5: the pointers depend on the finished guideline (a pointer to a half-written
guideline is a dead reference — the exact defect class the duty exists to
close) and on the pre-edit surface reads that capture the substance baseline.
6: the scenario runs against the pushed effective commit carrying items 1–5
(the §4 precondition cycle builds the test home from the pushed commit), and
its task targets the delivered guideline — the behavior under test exists
only after item 5's discoverability state is committed.

## 5. Deferrals

- **SC-6 scenario disposition at merge time** (promote / consolidate / retire
  under the `pr-validation` tier's placement) — route: the test-discipline
  card's disposition check; not decided by this plan.
- **Guideline wording beyond the five stated statements** — route: the spec
  card's operative-truth amendment duty at implementation time; this plan
  states the statements' content, not their prose.
- **`[BITROT]` ticket numbering on a live finding during the SC-6 run** —
  route: the harness fixture pre-supplies the store the run's filing lands in
  (pre-supplied environment, tests-v2 §3a); runtime filing mechanics are the
  scenario fixture's, never the plan's.
- No other deferrals; every implementation decision this plan needs is made
  above.

## 6. Traceability

| Item | SC(s) |
|---|---|
| Item 1 | SC-1 |
| Item 2 | SC-2 |
| Item 3 | SC-3 |
| Item 4 | SC-5 |
| Item 5 | SC-4 |
| Item 6 | SC-6 |

Every SC covered exactly once; every item traces to its SC. R-1..R-5 are
carried by items 1–5 as their sections' content; R-4's preservation is
item 5's instrument.

## 7. Verification summary

- **Fact-check instruments (items 1–5):** executed reads with assertions
  against the committed tree; item 5 adds the pre/post substance capture
  (diff-level) over the three preserved surfaces.
- **Authored tests (item 6):** one tests-v2 behavioral scenario, tier
  `pr-validation` with the `.opencode#2910` per-spec tag — runs at PR-check
  time only; harness evidence + clean-room evaluator verdict, preserved
  issue-keyed.
- **Cycle-time runs:** the deck tool unit suite (`cd .opencode && uv run
  pytest`) green with captured output at the PR-prep checklist (the PR
  card's item (b)); the SC-6 harness run happens in this cycle (§4
  precondition cycle) because the behavior under test is this change's own
  deliverable.
- **Unobserved failure modes and their routes:**
  - *Guideline prose drifts from the five stated statements after
    implementation* — caught by SC-4's surface reads and the fresh-context
    `verify` dispatch reading the deliverable against the spec's SCs.
  - *The check duty's behavior in uncontrolled (unseeded) sessions* — beyond
    the seeded scenario's reach; caught by reviewer judgment at the verify
    dispatch and by the deck's own standing session-observation channels
    (corrections recorded per session); no instrument claims more than the
    seed shows.
  - *A pointer line malformed (non-canonical cross-reference form)* — caught
    by `.opencode/tools/reference-integrity` at the implementation post-gate.
- **PR-check-time surface:** the `pr-validation` tag isolates the SC-6
  scenario to this spec's PR gate; the default gate rides smoke + regression
  only (the light-default rule).

<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
