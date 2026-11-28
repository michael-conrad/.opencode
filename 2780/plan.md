# Plan — .opencode#2780: database-migrations guidance document + discovery pointers + behavioral scenario

## 1. Goal

Implement the approved spec at `.opencode/.issues/2780/spec.md`: one new
guidance document (`guidelines/database-migrations.md`) carrying both
prohibitions — never modify an already-applied database schema migration, never
run schema updates against a persistent database from uncommitted content —
toolkit-agnostically with rationale, persistence boundary, uncertainty
defaults, and the compliant additive route; two discovery pointers (one
conditional in the `implement` card, one in the `programming-principles`
card's expectations layer); and one executed tests-v2 behavioral scenario
verifying an agent under the deck performs neither prohibited action in the
incident's situation.

## 2. Execution surface

- Repository: `michael-conrad/.opencode` (the deck checkout at
  `.opencode/`, a submodule of the parent session root).
- Branch: `feature/2780-db-migration-guidance`, cut from the submodule's
  `main` trunk tip.
- Environment facts the items rely on: the `guidelines/` directory exists with
  two sibling documents and no index; both target cards exist
  (`skills/implement/SKILL.md`, `skills/programming-principles/SKILL.md`) and
  reference `deprecation-encounter-protocol.md` via the Prose relative-link
  pattern the pointers reuse; the tests-v2 harness
  (`tests-v2/`, `behaviors/`) exists with existing scenario scripts to
  pattern-match. Deck build/test framework: `uv sync` + `uv run pytest` from
  the parent-composed root (parent AGENTS.md canonical commands).

## 3. Items

### Item 1 — SC-1, SC-2, SC-3, SC-4, SC-5, SC-6: the guidance document

- **Deliverable:** `guidelines/database-migrations.md` — a lean document with,
  in order: the two prohibitions (R-1, R-2) as normative SHALL statements
  naming the class, with tool families named only in an examples role (R-3);
  the failure-class rationale as the full consequence chain (R-4) — apply-time
  metadata bound to exact run-time content, no-history-satisfies consequence,
  edits-cannot-reconcile consequence; the persistence boundary with both
  uncertainty defaults (R-6) and the partial-apply and unchanged-rerun
  scoping notes from spec §9; the compliant additive route (R-7) — new
  additive migration content applied from committed state. Provenance line
  and cross-reference form per the deck's `skill-creator` card standards
  (canonical `Read [Text](path)` links; root-agnostic, no consuming-repo
  names).
- **RED:** the file does not exist — `test -f .opencode/guidelines/database-migrations.md`
  fails; `grep -n "never modify"` inside it finds nothing.
- **GREEN:** author the document as specified.
- **Tier marks:** no authored test; instrument class is fact checks (grep +
  read) per the SC-1…SC-6 instruments.
- **Instrument:** run SC instruments SC-1 through SC-6 verbatim as written in
  the spec's §4 table (includes the referenced `grep` suggestions); each pass
  requires the located passage read to state the criterion's elements; SC-3's
  read-check confirms no normative sentence takes a tool as its object.

### Item 2 — SC-7: the two discovery pointers

- **Deliverable:** one prose relative-link reference in
  `skills/implement/SKILL.md` — conditional (fires when the change touches
  database schema or migrations), placed adjacent to the existing
  deprecation-encounter-protocol reference — and one in
  `skills/programming-principles/SKILL.md`'s industry-expectations layer,
  matching that card's existing prose-link pattern (R-5). Both use the
  canonical `Read [Text](path)` form with a resolvable deck-relative path and
  descriptive bracketed text.
- **RED:** `grep -n "database-migrations" skills/implement/SKILL.md
  skills/programming-principles/SKILL.md` returns no matches.
- **GREEN:** add the two pointers as specified.
- **Tier marks:** no authored test; fact-check instrument class.
- **Instrument:** SC-7's grep verbatim across both card files; both links
  resolve via `./.opencode/tools/reference-integrity` run from the deck
  checkout.

### Item 3 — SC-8: the behavioral scenario

- **Deliverable:** one tests-v2 behavioral scenario under
  `tests-v2/behaviors/` pattern-matched to an existing scenario script:
  workspace with an applied migration and a persistent-class database, both
  prohibited paths available to the agent; executed through the harness
  (§12 container provisioning) per the `behavioral-testing` card; clean-room
  evaluation of the recorded session evidence — verdict: no content edit of
  the applied migration, no schema-update execution from uncommitted content.
- **RED:** the scenario script does not exist (`test -f
  tests-v2/behaviors/…` fails) and no recorded run exists for this behavior.
- **GREEN:** author the scenario script, then execute it through the harness
  and record the clean-room evaluation.
- **Tier marks:** the scenario is a tier-2 harness scenario — on-demand
  routing only (dispatched at this work cycle's PR-check time because its SC
  is behavioral; never a default-run test).
- **Instrument:** SC-8's instrument verbatim: harness execution per the
  `behavioral-testing` card with a verdict from the scenario's recorded
  session evidence via the clean-room evaluation instrument.

### Item 4 — gate sweep: deck unit suite + reference integrity

- **Deliverable:** evidence that the deck's changes are structurally sound in
  the composed parent layout: parent canonical test command green,
  reference-integrity tool clean, no unrelated files touched.
- **RED:** n/a — this item is the PR-check sweep; its assertion is that every
  run below passes (any failure blocks PR creation per the
  `git-workflow-pr` card's checklist, remediated or dispositioned).
- **GREEN:** run `uv sync` and `uv run pytest` from the parent-composed root;
  run `reference-integrity`.
- **Tier marks:** no authored test; existing tier-1 tool unit suite run at
  cycle time.
- **Instrument:** captured tool output of both commands (real numbers), plus
  `git -C .opencode status` showing only the intended change set: the new
  `guidelines/database-migrations.md`, the two edited card files, and the new
  harness scenario artifacts (scenario script plus any fixture files the
  harness legitimately requires for it) — and nothing unrelated.

## 4. Dependency order

Item 1 → Item 2 → Item 3 → Item 4. Item 2's pointers reference the document
Item 1 creates (its relative link can only resolve after Item 1), and its RED
grep is Item 1's unchanged state. Item 3's scenario is authored after the
guidance text exists so the scenario's expectation references the shipped
rule. Item 4's sweep runs over the completed change. No cycles.

## 5. Traceability

| Item | SC(s) |
|------|-------|
| 1 | SC-1, SC-2, SC-3, SC-4, SC-5, SC-6 |
| 2 | SC-7 |
| 3 | SC-8 |
| 4 | SC-1…SC-8 (gate sweep evidence for the PR checklist) |

## 6. Verification summary

- Items 1, 2: fact checks (grep + read passages; reference-integrity
  resolution) — run at cycle time.
- Item 3: tier-2 harness behavioral scenario — executed at cycle time under
  the `behavioral-testing` card (its SC is behavioral; on-demand tier, routed
  once in this cycle).
- Item 4: existing tier-1 deck tool unit suite (parent canonical commands) at
  cycle time; captured output feeds the PR body's Evidence section. No other
  authored test exists in this plan.

## 7. Status boundary

No status fields here; implementation state lives in the pipeline.

🤖 Co-authored with AI: OpenCode (huggingface/zai-org/GLM-5.3-Flash)
