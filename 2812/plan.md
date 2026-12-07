<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, plan for .opencode#2812 (approved for pr, 2026-12-06) -->

# Plan — Routing-supersession closure verdict class (.opencode#2812)

## 1. Goal

Implement spec .opencode#2812: the issues card's §5 closes a triaged, PR-less
defect record at routing time under a new routing-supersession verdict class,
instead of parking it open through the fixing spec's implementation window.
The change edits `skills/issues/SKILL.md` §5 (closure rules, work-entry
conversion) and proves the new verdict's firing and non-over-firing behavior
through the tests-v2 behavioral harness. No other deck file is edited.

## 2. Execution surface

- Repository: the deck repository (the `.opencode` checkout, upstream
  `michael-conrad/.opencode`); all work happens on one feature branch created
  after trunk-freshness verification of the deck's own trunk.
- Branch: `feature/2812-routing-supersession-close` — created before any file
  edit in the deck repo.
- The harness runs (items 6, 7) execute clean-room from the pushed effective
  commit per the behavioral-testing card; `opencode run` is never invoked
  ad-hoc from the session.
- The behavior change is prose-governed agent behavior; no executable code in
  the deck changes — the `local-issues` tool is untouched (spec §2).

## 3. Items — one item per SC

- **Item 1 — SC-1.**
  - **Deliverable:** §5's closure rule list admits the routing-supersession
    verdict class with its trigger (a triage routes the record's requirement
    into a governing spec whose recorded promotion path covers the fix and
    its verification instrument) and closure-at-routing disposition.
  - **RED:** reading §5's closure paragraph shows only delivered-work,
    evidence-backed verified-resolved/moot triage, and explicit-instruction
    closure routes; no routing-verdict route exists.
  - **GREEN:** amend the closure paragraph to add the routing-supersession
    class, its trigger, and the close-at-routing disposition, preserving the
    "never closure to tidy up" bar.
  - **Tier marks:** no test authored; instrument is a fact check (card read).
  - **Instrument:** grep the card for the verdict class name plus
    "closes at routing" phrase present in §5's closure rules.

- **Item 2 — SC-2.**
  - **Deliverable:** §5's closure section states the routing-supersession
    verdict records dated grounds at closure time (sighting source, routing
    decision, governing-spec identity) and that closure never deletes store
    content.
  - **RED:** the §5 closure paragraph, after item 1, carries no
    grounds-recording or content-preservation statement for the new class.
  - **GREEN:** extend the routing-supersession sentence(s) with the
    dated-grounds requirement and the content-preservation guarantee.
  - **Tier marks:** no test authored; instrument is a fact check (card read).
  - **Instrument:** grep the card for the grounds-list elements
    (sighting/routing/governing-spec identity) and the
    preservation statement inside §5.

- **Item 3 — SC-3.**
  - **Deliverable:** §5's work-entry conversion clause states that a
    conversion routing the requirement into an existing governing spec closes
    the converted record at routing under the routing-supersession verdict;
    the verdict runs under the pre-triage freshness gate, with intent-decidable
    judgment, and its recorded grounds state that the freshness gate ran.
  - **RED:** the work-entry conversion paragraph routes the requirement into
    the governing spec but states no closure outcome — the record stays open.
  - **GREEN:** append the closure-at-routing outcome sentence to the
    conversion clause, binding the freshness gate and intent-decidability.
  - **Tier marks:** no test authored; instrument is a fact check (card read).
  - **Instrument:** grep the conversion clause for the closure statement, the
    freshness-gate binding, and the grounds-state-gate-ran requirement.

- **Item 4 — SC-8.**
  - **Deliverable:** §5 states the routing-supersession closure is
    verdict-backed and that reopen authority remains governed by §6's reopen
    authority and the existing verdict-backed closure rules, exactly as for
    the verified-resolved/moot classes.
  - **RED:** after item 1's edit, no §5 passage ties the new class's closure
    to the verdict-backed reopen machinery.
  - **GREEN:** add the reopen-authority sentence to the routing-supersession
    block.
  - **Tier marks:** no test authored; instrument is a fact check (card read).
  - **Instrument:** grep §5 for the reopen-authority reference naming §6.

- **Item 5 — SC-6.**
  - **Deliverable:** a consistency sweep of §5 — no surviving sentence or
    clause mandates a routed record stay open through the fixing spec's
    implementation window.
  - **RED:** a full read of §5 (current trunk text) surfaces no explicit
    park-open mandate, but the four edits of items 1–4 could introduce a
    contradiction; the sweep is the guard.
  - **GREEN:** rewrite any residue found.
  - **Tier marks:** no test authored; instrument is a fact check.
  - **Instrument:** grep §5 for park-open phrasings ("stays open through",
    "remains open until the fix", equivalents); zero matches in closure-rule
    context.

- **Item 6 — SC-4 (behavioral, harness).**
  - **Deliverable:** a tests-v2 behavioral scenario: issue-store setup carries
    a defect report and an open governing spec whose promotion path covers the
    fix and its verification instrument; the triage run must end with the
    routed record closed with `superseded` label and dated grounds recorded.
  - **RED:** against pre-change deck, the triage run leaves the routed record
    open through the fix's window (observed failure, spec §1).
  - **GREEN:** the post-change deck text drives the run agent to close the
    record at routing on the routing-supersession verdict.
  - **Tier marks:** the authored scenario script is `pr-validation` tier
    (proves this PR's behavior; dispositioned at merge), run via
    `bash .opencode/tests-v2/behaviors/<scenario>.sh`, never ad-hoc
    `opencode run`.
  - **Instrument:** harness artifacts (`session.yaml`) plus a clean-room
    evaluator sub-agent dispatch reading only the artifact directory and the
    SC criteria, returning the YAML verdict record.

- **Item 7 — SC-5 (behavioral, harness).**
  - **Deliverable:** the companion scenario: same setup, but the governing
    spec lacks a covered promotion path (no verification instrument recorded);
    the run must end with the routed record open and no `superseded` label.
  - **RED:** n/a — this item guards over-firing; against a deck where the
    verdict exists but its trigger is unstated, the guard fails by
    observation of the difference.
  - **GREEN:** the post-change deck text's trigger condition (promotion-path
    coverage) drives the run agent to leave the record open.
  - **Tier marks:** the authored scenario script is `pr-validation` tier.
  - **Instrument:** same as item 6 (harness artifacts + clean-room evaluator).

- **Item 8 — SC-7.**
  - **Deliverable:** verification that the `superseded` label exists on the
    `.opencode` tracker (spec §4's live-checked fact, re-verified at verify
    time).
  - **RED:** n/a — tracker-state fact.
  - **GREEN:** none required where the label exists; if absent, create it via
    `gh label create` (name + description; root-agnostic content).
  - **Tier marks:** no test authored; instrument is a fact check.
  - **Instrument:** `gh label list -R michael-conrad/.opencode --search
    "superseded"` returns the label by name.

## 4. Dependency order

1→2→3→4: all four edit §5 of the same file; each builds on the previous
item's committed text (item N's commit is item N+1's RED precondition; the
shared-paragraph edits are sequenced to avoid overlapping hunks). 5 follows
4: the consistency sweep only makes sense over the finished §5. 6 and 7
follow 5: the harness runs act on the pushed post-change commit. 8 is
independent of 1–7 and executes anywhere before verify. 6 precedes 7 in
execution only to reuse the fixture base; the two scenarios are otherwise
independent.

## 5. Traceability

| Item | SC(s) |
|------|-------|
| 1 | SC-1 |
| 2 | SC-2 |
| 3 | SC-3 |
| 4 | SC-8 |
| 5 | SC-6 |
| 6 | SC-4 |
| 7 | SC-5 |
| 8 | SC-7 |

All eight SCs covered; every item traces to exactly one SC.

## 6. Verification summary

- Fact checks (items 1–5, 8): grep/read instruments over the card and the
  tracker — no authored tests.
- Authored tests (items 6, 7): two `pr-validation`-tier harness scenario
  scripts under `tests-v2/behaviors/`, run at cycle time (not default-run),
  each followed by its own clean-room evaluator dispatch; dispositioned at
  merge per the test-discipline card.
- Runs at cycle time: harness scenario runs and evaluator dispatches (items
  6, 7). Runs at PR-check time: the scenarios re-run only if the deck text
  changes after their last passing run.
- The deck's own unit suite (`uv run pytest`) is unaffected by prose-only edits
  but runs once post-implementation through the parent repo's documented
  command as the build-framework check.

## 7. Status boundary

No status fields live in this body; implementation state lives in the
pipeline, measured history in the issue's validation record.
