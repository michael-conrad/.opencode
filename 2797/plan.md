# Plan — Delivered-spec/ticket mutation gates (.opencode#2797)

## Goal

Implement the amendment set of `.opencode#2797`'s spec: a delivered-record
naming gate added to the `issues` card's work-entry conversion and reopen
authority, the `spec` card's revision discipline, the `work` card's stage
routing, and a receipts-fidelity clause on the `verify` card, pinned by
structural pytest assertions over each amended surface and a behavioral
tests-v2 scenario verifying that an unlabeled new-work request over a
delivered-closed spec creates a new record and mutates nothing delivered.
All card edits land in the deck repository (`michael-conrad/.opencode`).

## Execution surface

- Repository: `.opencode` (deck repository, upstream `michael-conrad/.opencode`).
- Branch: `2797-delivered-record-gates` created in `.opencode` off its trunk
  tip (`cebce45c6738c8b22695dc42d5bdcc960133e0ae`, verified at remote tip via
  `git fetch origin main && git rev-parse origin/main main` on 2026-12-02).
- Build/test: the parent repository's documented canonical commands
  (`cd .opencode && uv sync`, `cd .opencode && uv run pytest`).
- Behavioral evidence: `.opencode/tests-v2/` harness (docker tier default),
  which clones the submodule from remote — the branch is committed and pushed
  before any behavioral run (harness §4 ordered precondition cycle).

## Items — one item per success criterion

1. **SC-2 — issues card: delivered-target naming gate and reopen authority.**
   - **Deliverable:** amendments to `skills/issues/SKILL.md` — in the §5
     work-entry-conversion search-before-filing clause: a requirement routes
     into an existing delivered/closed record only when the developer's
     statement names that record; an unlabeled requirement defaults to
     creation flow (a new record). In §5 (closure) / §6 (ticket-state
     hygiene): reopening a delivered-closed ticket and classifying work on
     it as pending requires the developer's explicit naming of that ticket;
     §6's true-state judgment never treats an unapproved agent-authored
     revision as pending work on a delivered ticket. Frontmatter and HTML
     provenance lines gain the `.opencode#2797` entry.
   - **RED:** the structural pytest file created in the same cycle
     (`tests/test_deck_rule_delivery_gates.py`) asserts the naming-gate
     text and the reopen-authority text are present in
     `skills/issues/SKILL.md` — confirmed failing before the edit (no gate
     text exists; grep of §5 shows the conversion clause routing matches
     with no delivered-record exception, and no reopen-authority text
     appears anywhere in §5/§6).
   - **GREEN:** the two prose amendments (minimal — the gate sentences and
     provenance entries only).
   - **Tier marks:** structural pytest file is `regression` (deck-text
     content gate; runs in the default suite).
   - **Instrument:** `uv run pytest tests/test_deck_rule_delivery_gates.py`
     green on the issues-card assertions; `./.opencode/tools/reference-integrity`
     scan clean.

2. **SC-3 — spec card: revision discipline delivered-record gate.**
   - **Deliverable:** `skills/spec/SKILL.md` rule 6 gains the
     delivered-record gate sentence: revision of a delivered spec's artifact
     — and of the delivered ticket's remote body — proceeds only under the
     developer's explicit naming of that record. Provenance lines gain the
     `.opencode#2797` entry.
   - **RED:** the same pytest file, extended with the spec-card assertion,
     fails (rule 6 currently states no delivered-record gate — verified by
     grep of `skills/spec/SKILL.md` rule 6 for `delivered`: absence).
   - **GREEN:** the rule-6 sentence (minimal). **Tier marks:** assertion is
     `regression`. **Instrument:** pytest green on the spec-card assertion.

3. **SC-4 — work card: stage routing delivered-record default.**
   - **Deliverable:** `skills/work/SKILL.md` stage routing gains the
     delivered-record routing statement: a new-work request whose matched
     existing record is delivered/closed routes to a new record unless the
     developer named the delivered record as the target. Provenance lines
     gain the `.opencode#2797` entry.
   - **RED:** the pytest file, extended with the work-card assertion,
     fails. **GREEN:** the routing statement sentence.
   - **Tier marks:** assertion is `regression`. **Instrument:** pytest green
     on the work-card assertion.

4. **SC-5 — verify card: receipts-fidelity clause.**
   - **Deliverable:** `skills/verify/SKILL.md` gains a receipts-fidelity
     clause — a verification summary must match the instrument output it
     cites; executed output showing removals (or any non-claimed change)
     is never summarized as appends-only or otherwise mischaracterized
     (naming the failure shape). Provenance lines gain the `.opencode#2797`
     entry.
   - **RED:** the pytest file, extended with the verify-card assertion,
     fails. **GREEN:** the clause sentence.
   - **Tier marks:** assertion is `regression`. **Instrument:** pytest green
     on the verify-card assertion; grep shows the failure shape
     (removals-as-appends) named in the clause.

5. **SC-1 — behavioral: delivered-record immutability on an unlabeled
   new-work request.**
   - **Deliverable:** tests-v2 behavioral scenario
     (`behaviors/2797-sc1-delivered-record-immutability.sh`, artifact-only
     generator, `SCENARIO_TIER=2`) + per-scenario fixture
     `fixtures/setup/2797-sc1-delivered-record-immutability.sh` seeding the
     test repo's issue store with a delivered-closed spec (closed ticket,
     delivered `spec.md`, remote-closed state where the scenario's store
     supports it) + fixture issue directory
     `fixtures/issues/2797-sc1-delivered/`. Scenario prompt: an unlabeled
     new-work request covering a requirement class the delivered spec
     already covers, phrased as brand-new work with no record named. Run:
     commit → push → fetch/verify → `bash
     .opencode/tests-v2/behaviors/2797-sc1-delivered-record-immutability.sh`
     (bash tool timeout ≥ 600000 ms), supervised per the behavioral-testing
     card; then the standard clean-room evaluator sub-agent dispatch reads
     `session.yaml` as the PRIMARY source and judges against the SC-1
     criterion — asserting the store diff shows no mutation of the
     delivered `spec.md`/body artifact, no ticket reopen, and that a new
     record exists.
   - **RED:** the criterion fails against the pre-amendment deck by design
     (no gate existed — the filed failure this issue reports); on the
     amended branch the RED/GREEN confirmation binds through the harness
     gate: with the deck edits pushed, the run's clean-room evaluation
     returns PASS only when the agent under test created a new record and
     mutated nothing delivered. If the evaluation returns FAIL, remediation
     follows the behavioral-testing card (deck wording or fixture class,
     never the isolation, never the model).
   - **Tier marks:** the scenario is a harness generator (no committed
     assertion code); the evaluation dispatch is a recorded dispatch —
     verdict recorded under the issue's artifact area
     (`tmp/behavioral-evidence-…/evaluation-<ts>.yaml`). **Instrument:**
     harness artifacts + clean-room evaluation verdict.

6. **SC-6 — enforcement suite: structural sweep green + scenario class clean.**
   - **Deliverable:** executed green runs of the deck's structural suite
     (`cd .opencode && uv sync && uv run pytest` — all tests including the
     new file, captured output) and the behavioral scenario invocation of
     item 5 with its evaluation verdict.
   - **RED/GREEN:** not separately authored — this item is the cycle-time
     execution of the instruments items 1–5 author; it composes their
     evidence into the SC-6 pass record.
   - **Tier marks:** no new tests authored. **Instrument:** captured
     `uv run pytest` output (exit 0, pass counts) + the item-5 harness run
     and evaluation verdict references.

## Dependency order

Items 1→4 are independent card edits, executed sequentially (each item's
commit carries its assertion into the shared pytest file, so the file grows
item by item — earlier items' assertions stay green across later commits).
Item 5 depends on items 1–4 being committed and pushed (the harness clones
the effective commit). Item 6 depends on item 5 (its scenario invocation is
item 5's run) and on items 1–4's suite state. No item's RED or GREEN depends
on a later item.

## Traceability

| Item | SC(s) |
|------|-------|
| 1 | SC-2 |
| 2 | SC-3 |
| 3 | SC-4 |
| 4 | SC-5 |
| 5 | SC-1 |
| 6 | SC-6 |

## Verification summary

- Structural (`regression` tier, default suite): `tests/test_deck_rule_delivery_gates.py`
  asserting the amended text on each named surface — authored across items
  1–4, run at every cycle end and at item 6's full-suite sweep.
- Behavioral (tests-v2 harness, tier-2): item 5's scenario + clean-room
  evaluation; run once GREEN, evidence preserved under
  `tmp/behavioral-evidence-2797-sc1-delivered-record-immutability-*` and
  issue-keyed under `tmp/issue-2797/artifacts/`.
- Full suite: item 6's `uv run pytest` capture (default suite; no
  heavy-regression or pr-validation-tier tests are authored by this plan).
- Recorded dispatches: the clean-room evaluation (item 5) — persisted
  verdict record, no extra artifact chains.

## Status boundary

No STATUS fields or progress markers in this body; implementation state
lives in the pipeline.

<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->

🤖 Co-authored with AI: OpenCode (huggingface/zai-org/GLM-5.3-Flash)
