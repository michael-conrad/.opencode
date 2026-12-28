<!-- Provenance: AI-authored, .opencode#2891; authored under the plan card from the record's spec (work-entry conversion 2026-12-28) -->

# Plan — Testing split paradigm on the test-discipline card (`.opencode#2891`)

## 1. Goal

Deliver the developer's `.opencode#2891` request: the deck's `test-discipline` card states the testing split as a division of test classes — smoke / code-specific change tests / general regression — with per-class run placements, the per-spec tagging rule for code-specific tests (`pr-validation` marker + `pr-validation-<repo><N>` spec-specific tag), and the mark-on-creation duty extended to the division, mapped onto the existing tier vocabulary without altering it. All artifact surfaces: one file, `skills/test-discipline/SKILL.md`; store artifacts live on `.opencode/.issues/2891/`.

## 2. Execution surface

- **Repository:** the `.opencode` deck repository (authored in the submodule checkout at the workspace root; PR opened against `michael-conrad/.opencode`).
- **Branch:** `2891-testing-split-paradigm` (created fresh off the verified trunk tip `790c695`, the branch-before-files rule).
- **Environment facts:** the card is a prose SKILL.md file; instruments are bounded file reads and one `git diff --name-only` — no toolchain, fixture, or clean clone dependency. Trunk freshness verified in-session at plan time (local `main` = `origin/main` = `790c695`, clean tree).
- **Boundary exclusions:** directive surfaces (`implement`, `implementation-workflow`, `systematic-debugging`, `plan`) — excluded, R-6 / spec Not-Included; `attic/`, the deck's `floor.md`, frontmatter description — excluded, not in the SC set; `.opencode#2890`'s record — excluded, dependent only; the existing tiers' run placements and the listed preserved passages — excluded from modification, R-5; any consuming-repo or tests-v2 artifact — excluded, the deliverable is deck content only.

## 3. Items — one per success criterion

- **Item 1 — SC-1 + SC-2 (division statement, class definitions, run placements).**
  - **Deliverable:** a new "Testing split" section in the card body, after the tier table's granularity/novelty material, stating the three classes (smoke tests, code-specific change tests, general regression testing) each with a distinguishing definition, and each class's run placement: smoke runs by default in the default test gate (seconds-scale); code-specific change tests do **not** run by default — they run at PR-check time only, for the PRs of the specs they belong to; general regression's placement stated (changed-area regression tier rides the default gate with smoke; the heavy tier runs on-demand or scheduled only, never in the default run).
  - **RED:** a bounded read of the unedited card finds no division of test classes anywhere — the tier table names run placements per tier but never states the three classes as a division, and the card never states the division's classes' placements as such: the nearest existing statements are tier rows, not class statements — the `heavy-regression` row states a not-run-by-default exclusion and the `pr-validation` row states runs at PR-check time only, but neither presents itself as a class of the testing split, and the smoke/default and regression/gate placements appear only as tier properties, never as a stated class division.
  - **GREEN:** the section above, added once in one place; the class statements reuse the tiers' existing placement substance rather than contradicting it.
  - **Tier marks:** no authored test; instrument class is the fact check (bounded card read).
  - **Instrument:** Read `skills/test-discipline/SKILL.md`: the three classes are stated as a division, each with a distinguishing definition; each placement statement present, including the explicit not-run-by-default exclusion for code-specific tests.
  - **Guard:** the existing tier table's run-placement column and the directive-surfaces closing paragraph — this item's insertion goes after that content and adds no conflicting placement statement; the guard is the SC-5 instrument's re-read of those passages.
- **Item 2 — SC-3 (per-spec tagging rule).**
  - **Deliverable:** inside the same new section, the tagging rule paragraph: code-specific change tests carry the shared `pr-validation` marker plus a spec-specific tag in the `pr-validation-<repo><N>` form, with the normalization note (repo/spec identity normalized where it carries characters a marker name cannot carry, so the tag stays a stable, filterable marker name); the isolation sentence — a ticket running a PR test for its own work MUST NOT run PR tests for code that has not undergone changes; the tag lifecycle at disposition — promotion into the suite drops the spec-specific tag, retirement or consolidation removes the tag with the test.
  - **RED:** a read of the Item-1 state finds the code-specific class stated but carrying no per-spec tagging rule — no spec-matching tag, no isolation sentence, no tag lifecycle.
  - **GREEN:** the tagging paragraph, added inside the Item-1 section.
  - **Tier marks:** no authored test; instrument class is the fact check.
  - **Instrument:** Read the card: the tagging rule states the shared marker, the per-spec tag form with its normalization note, the unchanged-code isolation sentence, and the disposition lifecycle.
  - **Guard:** the existing `pr-validation` tier row's own substance (PR-check time, promotion/consolidate/retire at merge) — the tagging paragraph extends the `pr-validation` marker's use, it never redefines the tier; the guard is the SC-5 instrument's re-read of the tier table.
- **Item 3 — SC-4 (mark-on-creation duty extended).**
  - **Deliverable:** the "Mark on creation" section's intro paragraph extended with the division: every test is marked at write time with its class of the division (the class rides on the existing tier marker — no second marking taxonomy), and a code-specific test's per-spec tag is assigned at creation. The "Nothing enters a test file unmarked" stance preserved.
  - **RED:** a read of the Item-2 state finds the mark-on-creation paragraph classifying tests only by tier — the division's classes appear nowhere in that section.
  - **GREEN:** the extension sentence(s), added to the existing paragraph's substance.
  - **Tier marks:** no authored test; instrument class is the fact check.
  - **Instrument:** Read the card: the mark-on-creation statement covers the division's classes, the code-specific class's mark step includes assigning the per-spec tag at write time, and the duty still marks every test with its tier marker.
  - **Guard:** the mark-on-creation paragraph's existing substance (tier marker at write time, unmarked-never-enters) — the guard is the SC-5 instrument's re-read of that paragraph.
- **Item 4 — SC-5 (tier→class mapping stated; preservation re-verified).**
  - **Deliverable:** one mapping sentence in the new section tying the division onto the existing tiers (smoke class ↔ `smoke` tier; code-specific class ↔ `pr-validation` tier + per-spec tag; general regression ↔ `regression` and `heavy-regression` tiers), followed by the preservation re-verify: the instrument re-reads the tier rows and the preserved passages and confirms their current substance survived Items 1–3.
  - **RED:** after Items 1–3, a read finds the classes stated but no explicit statement mapping them onto the existing tier vocabulary.
  - **GREEN:** the mapping sentence, added to the new section.
  - **Tier marks:** no authored test; instrument class is the fact check (plus the preservation re-read this item runs over Items 1–3's edits).
  - **Instrument:** Read the card: the mapping is stated; each existing tier still states its current run placement as listed in SC-5; the H1, intro paragraph, tier table definition column, directive-surfaces closing paragraph (including "this card owns the tier definitions"), granularity rule, novelty disclosure with refresh trigger, run-real-code anchor, and light-default/heavy-on-demand policy remain present with their current substance.
  - **Guard:** this item **is** the preservation guard for Items 1–3; it puts nothing further at risk.
- **Item 5 — SC-6 (single-surface delivery check).**
  - **Deliverable:** the delivered change's file list verified — `git diff --name-only` over the branch's delta against the trunk tip names exactly `skills/test-discipline/SKILL.md`.
  - **RED:** the check is stated against the post-Item-4 working diff; it fails (as a finding) if any second deck file appears.
  - **GREEN:** none needed when the diff is already single-surface; a second surface is a defect remediated by reverting the stray file, never by expanding scope.
  - **Tier marks:** no authored test; instrument class is the file-list fact check.
  - **Instrument:** `git diff --name-only <trunk-tip>...HEAD` (working tree) names exactly `skills/test-discipline/SKILL.md`.
  - **Guard:** the deck's other files — the guard is this diff check run at delivery time.

## 4. Dependency order

Item 1 → Item 2 → Item 3 → Item 4 → Item 5. Items 1–3 each add a distinct block of the new prose to the same file, so each prior item's committed state is the next item's RED baseline (their REDs read the card as the prior item left it); Item 4's mapping sentence and preservation re-read consume the accumulated state of Items 1–3; Item 5's diff check is only meaningful once all content edits are complete. No cycles.

## 5. Deferrals

- The exact prose wording of the new section — owned by the spec card's authoring discipline applied at implementation time, judged at verification by the SC reads; no developer route needed.
- The branch slug/commit-message convention at delivery — owned by the `git-workflow-commit` and `git-workflow-pr` cards; not a plan decision.
- The validation dispatch verdict on this plan — owned by the plan card's fresh-context reviewer dispatch (this plan's own gate); enumerated here because the plan's consumption waits on it.

No other deferred decisions.

## 6. Traceability

| Item | SC(s) |
|------|-------|
| Item 1 | SC-1, SC-2 |
| Item 2 | SC-3 |
| Item 3 | SC-4 |
| Item 4 | SC-5 |
| Item 5 | SC-6 |

Every SC (SC-1 … SC-6) covered; every item traces to at least one SC.

## 7. Verification summary

- **Authored tests:** none. The change is card prose; the spec's instruments are all fact checks (bounded card reads) plus one file-list check.
- **Verified at cycle time:** Items 1–5's instruments (card reads, SC-5 preservation re-read, `git diff --name-only`) run at each item's verification.
- **Verified at PR-check time:** nothing PR-scoped is authored; the PR body carries the executed instrument outputs per the PR contract.
- **Unobserved failure modes closed:** a mis-statement of a class or placement that still reads as present is caught by reviewer judgment — the fresh-context plan validation dispatch, the verify card's reviewer, and the human PR review; an unintentional second-file edit is caught by Item 5's diff check; a run-placement contradiction with the tier table would be a preservation finding caught by Item 4's SC-5 re-read. No failure mode the change risks is left unaccounted.

## 8. Status boundary

No STATUS fields or completion markers in this body; implementation state lives in the pipeline and the issue's validation record.
