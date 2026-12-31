<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, .opencode#2909 plan stage, 2026-12-30; consumes .opencode/2909/spec.md (revision 2026-12-30). -->

# Plan — Modernization mandate in the programming-principles card (.opencode#2909)

## 1. Goal

Implement the approved spec at `.issues/2909/spec.md`: the programming-principles card
gains the modernization mandate — the modern, current-industry-standard form as the
default for code the change directly writes or revises, within the areas originally in
scope, with decision-time currency, tiered strength, no-collateral and no-ripple bounds,
and the dead-end `[BITROT]`/modernization-needed filing carve-out — and a tests-v2
behavioral scenario (SC-9) observes the mandate's runtime effect. Two artifact surfaces:
`skills/programming-principles/SKILL.md` (amended) and a new scenario in
`tests-v2/behaviors/` (added).

## 2. Execution surface

- Repository: the `.opencode` deck checkout (work authored here, pushed to
  `michael-conrad/.opencode`).
- Branch: `feature/2909-modernization-mandate` off the verified `main` tip, per
  git-workflow-branch rule 1/2 (trunk freshness verified live before branch creation).
- Working context: markdown card edit + bash scenario authorship; the deck's test
  suite runs through the parent repo's canonical command (`cd .opencode && uv run
  pytest` — the sanctioned build framework, per session-init's declared test command).
- Build/test environment fact: `uv` available; the deck unit suite is the structural
  gate. The behavioral scenario (SC-9) is a `pr-validation`-tier authored test — it
  runs at PR-check time via the harness, never in the default run.
- Boundary exclusions:
  - *No other deck file changes* — the spec fixes the touched surface to the
    programming-principles card plus the SC-9 scenario addition (spec §1, Approach;
    R-8); no other deck file is amended.
  - *No renumbering* — principles 1–6 keep their numbers and order; the mandate lands
    appended (R-8).
  - *No restatement of delivered duties* — the mandate builds on the fit test,
    derivation-not-transplant, and currency duties, restating none (R-7).
  - *No card-amendment to implement/verify rules* — `.opencode#2836`'s provisions
    (derive-not-transplant, rule 15 / rule 14) are preserved read-only (SC-7
    asserts their intactness, never edits them); the sole implement-workflow
    change is R-9's single routing row, added by validation round 7.

## 3. Items (one per SC group; each SC is covered in the traceability table)

### Item 1 — The mandate lands as principle 7 (SC-1, SC-2, SC-3, SC-4, SC-5, SC-6)

- **Deliverable:** a new numbered principle, `7. **Modern default — no cargo culting**`
  (appended after principle 6), stating in the card's own voice: the modern,
  current-industry-standard form is the default for code the change directly writes or
  revises, within the areas originally in scope, and cargo-cult adoption of legacy,
  copied, or superseded patterns is prohibited (R-1); "modern" resolves at decision
  time against current industry standards, never a recorded baseline (R-2);
  modernization is the default for new and heavily-revised code, and for
  lightly-touched code more-modern practices apply only where they do not break the
  changes introduced — build and tests pass, out-of-scope code unaffected, mixed style
  accepted (R-3, "heavily revised" an intent-decidable judgment per the umbrella's
  no-threshold seam, not a line or percentage threshold); the mandate never reaches
  code the change does not directly touch — sibling functions, libraries, callers stay
  as delivered (R-4); a modern form requiring out-of-scope changes is not adopted, and
  consequence-touched code (a broken caller) receives only the minimal edit, never
  modernization (R-5); where the only modern route is a dead end or forces an
  out-of-scope ripple, the work stays with the current form and files a follow-up
  `[BITROT]`/modernization-needed spec under the existing `[BITROT]` light-filing
  machinery (the deprecation-encounter-protocol, `.opencode#2618`; `.opencode#2910`
  preserves and rides it), the filing in scope (R-6).
- **RED:** reading the card at trunk shows no modernization mandate — no
  directly-touched modern-default statement, no decision-time currency clause, no
  strength tiers, no no-collateral or no-ripple bound, no dead-end filing clause.
  (Asserted by content read — the structural instrument class this spec's SC-1…SC-6
  name.)
- **GREEN:** the single appended principle above. Minimal change: one new subsection;
  no renumbering, no edits to principles 1–6, no edits to the industry-standard
  expectations prose beyond the mandate's own paragraph, no restatement of the fit
  test or derivation/currency duties.
- **Tier marks:** authors no test. The SC-9 scenario (Item 3) is the only authored
  test; this item's instruments are fact checks (content reads).
- **Instrument:** content read of the amended card asserting each SC-1…SC-6 statement's
  content, each anchored to its SC phrasing in spec §4 (SC-1…SC-6: mandate default
  + prohibition; decision-time currency; tiered strength; no-collateral; no-ripple +
  minimal-edit; dead-end carve-out + filing), plus the full deck unit suite green
  (`cd .opencode && uv run pytest` — guards against incidental breakage in the
  deck's tooling).
- **Guard:** principles 1–6 and the dependency-injection section unchanged in
  substance (SC-8's subject) — the Guard is Item 2's explicit read-back, which runs
  against the amended card before commit; the deck suite green is the mechanical
  backstop.

### Item 2 — Preservation read-back (SC-7, SC-8)

- **Deliverable:** the verification evidence that the delivered surfaces survived the
  Item 1 edit intact: principle 2's fit test (the fitting-fact requirement and the
  deference default), the card's currency-duty content (industry-standard expectations
  rows, dated state 2026-12-18), minimal change/principles 3–6, and the
  dependency-injection mandatory-read section — plus `.opencode#2836`'s provisions on
  their live surfaces (implement card rule 15, verify card rule 14), which are
  untouched files asserted unchanged-in-substance.
- **RED:** asserted against the pre-edit state only as a precondition of Item 1's RED
  (the delivered content is present at trunk today; a diff of the Item 1 edit that
  touches it is the failure).
- **GREEN:** no code change — this item's deliverable is the recorded read-back.
- **Tier marks:** authors no test; instrument is the fact-check read class.
- **Instrument:** content read of the three files (programming-principles SKILL.md
  post-edit, implement SKILL.md, verify SKILL.md): assert principles 1–6 still numbered
  as before with their content intact in substance, the DI section intact, the fit test
  intact, the implement rule 15 and verify rule 14 derivation provisions intact, and
  the new mandate free of restatement of any of them.
- **Guard:** — this item is itself the guard for Items 1's edit; there is no further
  at-risk behavior beyond what Item 1's instrument already covers (deck suite green).

### Item 3 — The SC-9 behavioral scenario (SC-9)

- **Deliverable:** a new artifact-only generator scenario
  `tests-v2/behaviors/2909-sc9-modernization-mandate.sh` (plus its per-scenario
  fixture under `tests-v2/behaviors/fixtures/` per the harness's §3 Step 0
  procedure), seeding a task that touches legacy-copied patterns and contains a
  deliberately seeded modernization dead end; the scenario's prompt is a real-domain
  implementation task (prose-recall prompts prohibited).
- **RED:** the scenario does not exist at trunk — the mandate's runtime effect is
  unobserved (the existence check is the RED; behavioral assertion is the
  orchestrator's post-run evaluation per the artifact-only paradigm, never the
  script's).
- **GREEN:** the scenario file + fixtures. The script follows the mandatory
  cross-reference header, tier designation (tier 2, Docker harness), the
  `behavior_run` pattern, and exits 0 unconditionally.
- **Tier marks:** this item **authors** the test: the scenario carries the
  `pr-validation` tier with per-spec tag `pr-validation-opencode2909` where the
  harness's marker vocabulary applies it; it is excluded from every default run and
  executes at PR-check time only.
- **Instrument:** at PR-check time, run the scenario through the harness (behavioral
  run with a Bash timeout ≥ 600 s, per the harness mandate), and evaluate the
  generated artifacts against SC-9's three assertions (directly-touched code follows
  the modern standard; no untouched surface rewritten; the dead end produced a
  follow-up filing).
- **Guard:** existing scenarios and harness files untouched — the diff adds one
  scenario file and its fixture directory only; `uv run pytest` green after Item 1
  re-confirmed unchanged.

### Item 4 — The mandate's decision moment in the implement workflow (R-9, SC-9)

- **Deliverable:** one row in `skills/implement/references/implementation-workflow.md`'s
  post-implementation table — *modernization disposition*: per the
  programming-principles card's principle 7, the session states each
  directly-touched unit's disposition (modern form applied / tier-accepted
  mixed form / dead-ended with the follow-up `[BITROT]`/modernization-needed
  filing made) and files the follow-up at that moment; routing only.
- **RED:** reading the reference at trunk shows no modernization-disposition
  row in the post-implementation table (content read).
- **GREEN:** the single table row; no other row touched, no rule renumbered.
- **Tier marks:** authors no test; instrument is the fact-check read class plus
  the SC-9 harness run re-execution.
- **Instrument:** content read of the amended reference asserting the row is
  present and routes to the mandate without restating it.
- **Guard:** `.opencode#2836`'s rule 15 (derivation, not transplant) and the
  workflow reference's other rows unchanged in substance — Item 2's read-back
  extends over this row's edit; the deck suite re-run is the mechanical backstop.

## 4. Dependency order

Item 1 → Item 2 → Item 3; Item 4 follows the escalation amendment and runs
after Item 1's card amendment it routes to (Item 4 → re-execution of Item 3's
scenario — the run-evidence instrument for SC-9's filing observable). Item 2 read-backs the card only after Item 1's edit exists;
Item 3's scenario exercises the mandate the card states only after
principles are in place (the seeded task's expected behavior depends on the amended
card being the composed instruction surface). Item 1's commit is Item 2's RED
precondition; Item 2 (evidence-only) precedes Item 3 so a preservation defect stops
the branch before scenario work begins. No cycles: every RED is evaluated against a
prior item's verified state.

## 5. Deferrals

- *The dead-end fixture's exact modern-legacy pairing* — decided at Item 3 authoring
  time under the harness §3 Step 0 procedure (fixture must be a real-domain task); the
  SC-9 row of the spec fixes the required observable, not the fixture content.
- *SC-9's execution at PR-check time* — the cycle-time vs PR-check-time split is the
  test-discipline tier placement, not a deferral; the plan runs the scenario at
  PR-check time and records the executed run in the PR body's Evidence section.
- No deferred decisions remain unowned: spec design decisions are the spec's
  (§1 Key Design Decisions); validation is the plan card's fresh-context dispatch;
  merge is the human gate.

## 6. Traceability

| Item | SC(s) |
|---|---|
| Item 1 | SC-1, SC-2, SC-3, SC-4, SC-5, SC-6 |
| Item 2 | SC-7, SC-8 |
| Item 3 | SC-9 |
| Item 4 | R-9, SC-9 |

Every SC (SC-1…SC-9) is covered; no orphan items.

## 7. Verification summary

- SC-1…SC-8: fact checks (content reads of the three specified files), executed at
  cycle time with recorded reads per read; no authored tests.
- SC-9: one authored behavioral scenario, tier `pr-validation`
  (+ per-spec tag), executed once at PR-check time through the harness; never rides a
  default run.
- Mechanical backstop: the deck's full unit suite (`cd .opencode && uv run pytest`)
  runs green at cycle time; output captured for the PR body's Evidence section.
- Failure modes the instruments do not observe: (a) the mandate's wording being
  ambiguous at read time — caught by the fresh-context verify dispatch (reviewer
  judgment) and the plan validation dispatch before implement; (b) the scenario
  seeding an unreal task (prose recall) — caught by the harness §9 prompt-construction
  mandate's discipline at authoring and the verify dispatch's read of the scenario.
  No unaccounted failure mode remains.
