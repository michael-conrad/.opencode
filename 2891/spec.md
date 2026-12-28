<!-- Provenance: AI-authored; work-entry conversion of the developer's feature request `.opencode#2891` (filed 2026-12-28, michael-newsrx) under the issues card's conversion mechanics — triage verdict: actionable work, converted in place into the governing spec -->

# [SPEC] Testing split paradigm: smoke / code-specific / general regression division (test-discipline card)

## 1. Intent and Executive Summary

**Problem Statement** — The deck's `test-discipline` card carries a tier vocabulary (`ephemeral`, `pr-validation`, `smoke`, `regression`, `heavy-regression`) with per-tier run placements, but it does not state the testing split the workflow actually requires as a division of test classes. The required division — smoke tests (default), code-specific change tests (PR-only, per-spec), and general regression testing — exists nowhere in the deck as a stated paradigm, and no per-spec tagging rule for PR-scoped tests exists anywhere. The observed consequence (2026-12-28, consuming-repo session): the developer had to direct the division in sequence — "make sure the specs specify smoke tests vs code change tests…" and "the pr specific tests need to be tagged to match the spec for the PR…" — and, as the request records, six fix-specs were authored in the consuming repo that restate the division and the tagging rule in their own requirement sets. The paradigm lives in consuming-repo artifacts because the deck does not state it as a division; every ticket re-derives it.

**Root Cause / Motivation** — The card's tier table states run placements per tier but carries no division of test classes tying the tiers together, and no per-spec tagging rule for PR-scoped tests. Two gaps follow: a consuming-repo session cannot point at a deck surface that states smoke-vs-code-specific-vs-general-regression as the split, so the division is re-derived per ticket; and PR-scoped tests carry no spec-matching tag, so a ticket running a PR test for its own work has no deck-stated isolation from PR tests of code that has not undergone changes. The request is the primary addition: the follow-up request `.opencode#2890` (mis-scoped tests produce a re-grouping spec) presumes this division and, per the developer, is useless without it.

**Approach Chosen** — Amend `skills/test-discipline/SKILL.md` in place: add the testing split as a stated division of test classes (smoke tests, code-specific change tests, general regression testing) with each class's definition and run placement; state the per-spec tagging rule for code-specific tests (shared `pr-validation` marker plus a spec-specific tag); extend the card's existing mark-on-creation duty to the division (class marked at write time, per-spec tag assigned at creation); map the division onto the existing tier vocabulary without altering the existing tiers' run placements. One file, one card.

**Alternatives Considered & Why Discarded** — (a) State the division on the directive surfaces (`implement`, `implementation-workflow`) instead of the card: discarded — the card owns tier definitions and run placements by its own mandate, and the request names the card as the governance surface; restating on directive surfaces duplicates what the card owns. (b) Replace the existing tier vocabulary with the three classes: discarded — the existing tiers carry run placements and delivered history (`.opencode#2541`, `.opencode#2724`, `.opencode#2725`); the division maps onto them, and rewriting them breaks the preservation requirement. (c) Fold the division into `.opencode#2890`'s follow-up only: discarded — the developer states `.opencode#2890` presumes this division and is useless without it; the division must land first, or with it.

**Key Design Decisions** — (1) The division maps onto the existing tier vocabulary: `smoke` tier carries the smoke class; `pr-validation` tier plus the per-spec tag carries the code-specific class; `regression` and `heavy-regression` tiers carry the general-regression class. Tradeoff: the classes reuse the tiers' delivered run placements and history without duplicating taxonomy, but they surface through the tier rows rather than as standalone labels — a reader must follow the mapping. (2) The per-spec tag form follows the request's own form — shared `pr-validation` marker plus a spec-specific tag such as `pr-validation-<repo><N>` — with the repo-slug normalization noted in the card (the tag must stay a stable, filterable marker name). Tradeoff: a stable filterable marker constrains the tag to marker-name characters, at the cost of requiring the normalization step. (3) The mark-on-creation duty is extended, not replaced: the existing tier marker remains, and the division's class rides on it. Tradeoff: riding the existing marker avoids a second marking taxonomy, at the cost of the class never appearing as an independent mark.

**User Intent / Original Prompt** — The developer's request, `.opencode#2891` body (2026-12-28), verbatim: "the deck should state the testing split paradigm itself"; "Add to the deck's test governance surface (the test-discipline card, which owns tier definitions and run placements) the test division stated above: the three classes, their run placements (smoke default; code-specific PR-only, tagged per spec; general regression with its stated placement), the per-spec tagging rule for code-specific tests, and the mark-on-creation duty applied to the division." The developer's directions quoted in the request, verbatim: "make sure the specs specify smoke tests vs code change tests where the code change tests which are only needed for the PRs for the added specs are *NOT* run by default but the quick smoke tests do run by default." and "the pr specific tests need to be tagged to match the spec for the PR so that any ticket running a PR test for its own work does not run PR tests for code that has not undergone changes." The request states the per-spec tag's form: "a shared `pr-validation` marker plus a spec-specific tag such as `pr-validation-<repo><N>`". The request's relationship statement: "This request is the primary addition. #2890 … presumes this division and is useless without it. Both should land together." The request's observed-instance record, verbatim: "Six fix-specs were then authored that restate the division and the per-spec tagging rule in their own requirement sets — the paradigm exists in the consuming repo's artifacts because the deck does not state it as a division. That restatement is the evidence the deck's indication is incomplete: the consuming repo must re-derive the paradigm per ticket." Conversion provenance (triage run 2026-12-28): the pre-triage freshness gate ran — root repo and the `.opencode` submodule pulled to their remote trunk tips, `git submodule status` checked (recorded pointer drift `+790c695` on `.opencode`; the submodule checkout sits at its own remote trunk tip, the drift recorded, not resolved by the gate); the record's remote comment set was read (zero comments); the search-before-filing sweep of the deck store's specs and the remote tracker found no open spec covering the division — delivered `.opencode#2541`, `.opencode#2724`, `.opencode#2725` carry the tier vocabulary and run placements only.

## 2. Not Included

- `.opencode#2890`'s own spec work (the mis-scoping re-grouping follow-up) — excluded from this record; its record stays a request pending its own conversion, and this spec names it as a dependent.
- Directive-surface edits (`implement`, `implementation-workflow`, `systematic-debugging`, `plan`) — excluded; they cite the card and stay unchanged.
- Any change to the tests-v2 harness or any consuming-repo artifact — excluded; the deliverable is deck content only.
- Any change to the existing tiers' run placements or the card's other content — excluded (preserved, R-5).
- A description-line rewrite advertising the division — excluded; the request does not ask for it.

## 3. Requirements

- **R-1.** The `test-discipline` card SHALL state the testing split as a division of test classes — smoke tests, code-specific change tests, and general regression testing — with each class defined.
- **R-2.** The card SHALL state each class's run placement: smoke tests run by default in the default test gate (seconds-scale); code-specific change tests SHALL NOT run by default — they run at PR-check time only, for the PRs of the specs they belong to; general regression testing's placement SHALL be stated alongside the other two (the changed-area regression tier riding the default gate with smoke; the heavy tier on-demand or scheduled only, never in the default run).
- **R-3.** The card SHALL state the per-spec tagging rule for code-specific change tests: such tests carry the shared `pr-validation` marker plus a spec-specific tag matching the spec the test belongs to — the `pr-validation-<repo><N>` form, with the repo/spec identity normalized where it carries characters a marker name cannot carry — so that a ticket running a PR test for its own work MUST NOT run PR tests for code that has not undergone changes. The rule SHALL state the tag's lifecycle with the test's disposition: promotion into the suite drops the spec-specific tag (the test stops being PR-scoped), and retirement or consolidation removes the tag with the test.
- **R-4.** The card's mark-on-creation duty SHALL apply to the division: every test is marked at write time with its class of the division (its tier marker carries the class), and a code-specific test's per-spec tag is assigned at creation.
- **R-5.** The division SHALL map onto the deck's existing tier vocabulary without altering it: the existing tiers' run placements are preserved unchanged — `smoke` default always-run; `regression` default gate with smoke; `heavy-regression` opt-in only; `ephemeral` never committed; `pr-validation` PR-check time with disposition at merge — and the card's other content is preserved — the H1 title, the intro paragraph, the tier table's definition column, the directive-surfaces closing paragraph (including its "this card owns the tier definitions" mandate), the granularity rule, the novelty disclosure and its refresh trigger, the run-real-code anchor, and the light-default/heavy-on-demand policy.
- **R-6.** The delivered change SHALL touch exactly one deck surface — `skills/test-discipline/SKILL.md`; no other deck file SHALL be modified.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | The card states the three classes (smoke tests, code-specific change tests, general regression testing) as a division, with each class defined | structural | Read `skills/test-discipline/SKILL.md`: the three classes are stated as a division, each carrying a definition distinguishing it from the other two |
| SC-2 | The card states each class's run placement: smoke default in the default gate (seconds-scale); code-specific NOT run by default (PR-check time only, for the PRs of the specs they belong to); general regression's placement stated (changed-area regression default gate with smoke; heavy tier on-demand/scheduled only) | structural | Read the card: each of the three classes' run-placement statements is present, including the explicit not-run-by-default exclusion for code-specific tests |
| SC-3 | The card states the per-spec tagging rule: shared `pr-validation` marker plus a spec-specific tag in the `pr-validation-<repo><N>` form with the marker-name normalization note, the unchanged-code isolation sentence (a ticket running a PR test for its own work does not run PR tests for code that has not undergone changes), and the tag's lifecycle at disposition (dropped on promotion into the suite; removed on retirement/consolidation) | structural | Read the card: the tagging rule states the shared marker, the per-spec tag form with its normalization note, the unchanged-code isolation sentence, and the tag's lifecycle at disposition |
| SC-4 | The card's mark-on-creation duty names the division's classes, the per-spec tag is assigned at creation for code-specific tests, and the existing tier marker remains the marking vehicle — the division's class rides on the tier marker — with the duty's unmarked-never-enters stance preserved | structural | Read the card: the mark-on-creation statement covers the division's classes, the code-specific class's mark step includes assigning the per-spec tag at write time, and the duty still marks every test with its tier marker (nothing enters a test file unmarked) |
| SC-5 | The tier→class mapping is stated, and the existing tiers' run placements survive the edit with their current substance: `smoke` default always-run; `regression` default gate with smoke; `heavy-regression` opt-in only; `ephemeral` never committed; `pr-validation` PR-check time, dispositioned at merge; plus the H1 title, the intro paragraph, the tier table's definition column, the directive-surfaces closing paragraph (including its "this card owns the tier definitions" mandate), the granularity rule, the novelty disclosure with its refresh trigger, the run-real-code anchor, and the light-default/heavy-on-demand policy | structural | Read the card: each existing tier still states its current run placement as listed, and the named passages and content blocks remain present with their current substance |
| SC-6 | The delivered change touches exactly one deck surface — `skills/test-discipline/SKILL.md` — and no other deck file | structural | `git diff --name-only` of the delivered change names exactly `skills/test-discipline/SKILL.md` |

## 5. Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| `.opencode#2724` | Delivered the `test-discipline` card — the surface this spec extends | satisfied |
| `.opencode#2725` | Delivered the `pr-validation` and `heavy-regression` tier rows and their run placements, which the division maps onto | satisfied |
| `.opencode#2541` | Delivered the smoke + regression default policy the division's run placements preserve | satisfied |
| `skills/test-discipline/SKILL.md` (deck, trunk) | The file the requirements touch; its current content is the baseline the division extends | satisfied |
| `.opencode#2890` | Dependent, not a prerequisite: the follow-up request presumes this division ("is useless without it"); the developer states both should land together — this spec's delivery is the premise `.opencode#2890`'s own spec builds on; `.opencode#2890`'s record remains outside this record's scope | pending |

## 6. Traceability

| Requirement | Success criteria |
|-------------|------------------|
| R-1 | SC-1 |
| R-2 | SC-2 |
| R-3 | SC-3 |
| R-4 | SC-4 |
| R-5 | SC-5 |
| R-6 | SC-6 |

## 7. Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| Developer's feature request `.opencode#2891` | issue | https://github.com/michael-conrad/.opencode/issues/2891 | REST read via `gh api` 2026-12-28 (comment set: zero comments) |
| `test-discipline` card, current content | deck card | `.opencode/skills/test-discipline/SKILL.md` | Full read 2026-12-28 |
| `.opencode/.issues/2725/spec.md`, `2541/spec.md`, `2724/spec.md` | store specs | `.opencode/.issues/{2725,2541,2724}/` | Bounded grep read during the search-before-filing sweep, 2026-12-28 |

## 8. Cost Frame

- SC-1 through SC-5: acting costs one bounded read of the card (~70 lines) at verification time. Skipping leaves the division unstated or mis-stated, so consuming-repo sessions re-derive the paradigm per ticket (the observed failure) and PR test runs lack the deck-stated isolation between tickets.
- SC-6: acting costs one `git diff --name-only` at delivery. Skipping risks the change wandering into the directive surfaces that quote the tier vocabulary, breaking the single-surface scope the request states.

## 9. Edge Cases

| Condition | Expected behavior | Resolution |
|-----------|-------------------|------------|
| The repo/spec identity used in a per-spec tag carries characters a marker name cannot carry | The tag remains a stable, filterable marker | Stated in the card's tagging rule (R-3): the `pr-validation-<repo><N>` form normalizes the repo/spec identity, so the tag always yields a valid marker name |
| A spec's work spans stacked PRs | Each PR runs only the tests tagged for its own spec; other specs' code-specific tests stay unrun in that PR's gate | The tagging rule's isolation sentence covers stacked work — the per-spec tag filters by the ticket's own spec |
| A ticket has no code-specific tests | Nothing carries a per-spec tag; the default gate and PR gate run smoke/regression as today | The mark-on-creation duty applies vacuously — nothing to tag |
| A code-specific test is dispositioned at merge (promote / consolidate / retire) | The spec-specific tag's fate is stated | Stated in the card's tagging rule (R-3): promotion into the suite drops the spec-specific tag (the test stops being PR-scoped), and retirement/consolidation removes the tag with the test |
| A later change relies on or extends the deck-invented `pr-validation` vocabulary after the card's novelty disclosure date (2026-11-06) | The existing refresh trigger fires unchanged | Preserved by R-5 — the division's extension of the vocabulary does not weaken the card's own re-verification duty |

## 10. Completion gate

Every success criterion SC-1 through SC-6 passes before this deliverable is complete; partial implementation is not permitted. The issue's validation record owns the loop history; this artifact carries none.
