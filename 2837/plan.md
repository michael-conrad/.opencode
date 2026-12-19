<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->

# Plan: .opencode#2837 — bounded dispatch charters

## Goal

Implement the spec's five requirements: every dispatch prompt states its
unit's stop condition (charter); the dispatching session states the bound
before the dispatch issues; the reviewer charter carries the bound; a
dispatch that passes its bound without delivering is aborted and recovered;
the change lands deck-content-only with the deck's instruments green.

## Execution surface

Deck content, four files, against the settled post-#2832 card:

- `skills/dispatch-allocation/SKILL.md` — R-1, R-2, R-4 (new prose beside the
  existing decision-record sentence and unit-sizing rule; nothing displaced)
- `skills/verify/SKILL.md` — R-3 (charter bound added in rule 1, beside the
  churn rule and verdict contract, which stand unchanged)
- `skills/spec/references/validation-standards.md` — R-3 (by-reference
  charter bound in the Loop or review-dispatch section; the loop-owned
  recovery clause stands unchanged)
- `skills/plan/references/plan-validation-standards.md` — R-3 (same
  by-reference clause)

No touch: `floor.md`, any plugin/script/tool/harness path (R-5, S-15, S-9).

## Dependency order

Items 1–2 (charter content) → item 3 (abort-and-recover composes on the
charter and bound-stating language) → item 4 (verify charter) → item 5
(by-reference in the two validation sources) → item 6–7 (preservation and
scope instruments at tip). The `grep` instruments run RED before each GREEN.

## Items

### Item 1 — dispatch prompt's charter content (S-1, S-2, S-16; R-1)

- Deliverable: `skills/dispatch-allocation/SKILL.md`, "Unit sizing" section
  (or a new "The charter" section directly after it): states that a dispatch
  prompt carries the unit's stop condition — deliverable shape, completion
  check list, and the budget, stated as the session's per-unit bound for
  this dispatch (`per-unit`/`per dispatch`/`for this dispatch`), expressly
  not a universal figure; and the disposition of a named check that cannot
  complete inside the budget — reported as a stated limitation beside the
  returned findings, never substituted with a weaker check, never continued
  past the budget.
- RED: `grep -n "stop condition" skills/dispatch-allocation/SKILL.md` and
  `grep -n "budget" skills/dispatch-allocation/SKILL.md` return no hits
  (instrument: grep anchor, S-1/S-2/S-16 terms).
- GREEN: add the charter paragraphs.
- Verify: re-run the grep anchors — `stop condition`, `deliverable`,
  `check list`, `limitation`, `budget`, and the per-unit/not-universal
  wording all hit, in prose that names the pre-dispatch unit's own
  completion condition.

### Item 2 — the session states the bound before the dispatch issues (S-3; R-2)

- Deliverable: same card, beside the existing decision-record sentence
  (rule 3 / "State the decision"): the session states the dispatched unit's
  bound — stop condition, deliverable shape, completion check list, budget —
  in its own reasoning before the governed dispatch issues.
- RED: `grep -n "before the .*dispatch issues\|states the bound" skills/dispatch-allocation/SKILL.md` — no hit.
- GREEN: add the bound-stating sentence composing with the existing
  decision-record discipline (extended, not restated).
- Verify: grep anchor hits and names the pre-dispatch moment and the
  session's own reasoning.

### Item 3 — abort-and-recover duty (S-4, S-12; R-4)

- Deliverable: same card, in or after the dispatch lifecycle prose: the
  session observes a dispatched unit against the bound it stated (foreground
  — in the session's own turn; background — by reading that unit's own
  session record in the transcript store); when the unit has passed the
  bound without delivering, the session abandons the dispatch as hung — the
  floor's slot-lifetime rule's own termination mode, which is what frees the
  slot — records the outcome (bound stated, what the unit returned, no
  deliverable), agents-owned with no developer token inside a deck-owned
  loop, and re-dispatches with a bounded charter; a bounded re-dispatch that
  also passes its bound is escalated with the recorded outcomes, not
  re-dispatched again.
- RED: `grep -n "abandons\|abandon" skills/dispatch-allocation/SKILL.md` — no hit.
- GREEN: add the abort-and-recover paragraphs, composing with (not
  restating) the floor's one-in-flight / no-batching / slot-lifetime rules;
  update "Bounds this card does not set" only if needed to keep the
  no-concurrency-rules pointer accurate.
- Verify: grep anchor for the abort clause; reviewer adjudication (rule 8's
  S-4 five elements + S-12 element list) at the verify dispatch.

### Item 4 — the reviewer charter carries the bound (S-5, S-6; R-3)

- Deliverable: `skills/verify/SKILL.md` rule 1: the reviewer charter states
  the review's scope, the checks the reviewer runs against the audited
  artifact, and the point at which the reviewer returns its verdict rather
  than continuing to verify; and that a check the reviewer cannot complete
  inside the charter's bound is reported as a stated limitation beside the
  verdict — never omitted silently, never pursued past the bound.
- RED: `grep -n "charter" skills/verify/SKILL.md` shows no bound statement
  (scope/checks/verdict-point) in rule 1.
- GREEN: add the bound sentences to the charter; churn rule, criteria
  invariance, verdict contract, and rule 1's surviving charter sentences
  stay byte-unchanged.
- Verify: grep anchors inside rule 1 hit; preservation instrument (item 6)
  confirms the untouched sentences.

### Item 5 — by-reference bound in the two validation-criteria sources (S-7; R-3)

- Deliverable: `skills/spec/references/validation-standards.md` and
  `skills/plan/references/plan-validation-standards.md`: each states, in or
  beside its review-dispatch/reviewer-charter guidance, that the validation
  dispatch's reviewer charter carries the bound by reference to the
  `verify` card's charter (single-sourcing; no restatement). The loop-owned
  recovery clause in each file stands byte-unchanged.
- RED: `grep -n "verify.*card.*charter\|validate card" skills/spec/references/validation-standards.md skills/plan/references/plan-validation-standards.md` — no charter-bound reference.
- GREEN: one reference sentence per file, placed beside each file's
  reviewer-charter/review-dispatch statement.
- Verify: grep anchor per file hits and points at the `verify` card's
  charter (not a restatement).

### Item 6 — preservation set byte-unchanged (S-9, S-10, S-11, S-13, S-14)

- Deliverable: none (absence).
- RED/GREEN combined instrument: per the spec's base-commit terms, `git
  diff` of `floor.md`, `skills/dispatch-allocation/SKILL.md`,
  `skills/verify/SKILL.md`, and both validation sources against the
  change's designated base commit, each with the spec-declared excluded
  clauses, showing the preserved clauses byte-unchanged. `floor.md` must be
  byte-identical at tip. Runs after items 1–5 settle; any hit in a
  preserved clause is a defect remediated in place.
- Verify: the five diffs, each clean on its preserved set.

### Item 7 — scope and instruments green (S-8, S-15; R-5)

- Deliverable: none beyond item 1–5 content.
- Instrument: `git diff --name-only <base>` shows exactly the four declared
  deck files, nothing under `plugins/`, `hooks/`, `scripts/`, `tools/`,
  `tests/`; `./.opencode/tools/reference-integrity` exits 0;
  `./.opencode/tools/skildeck lint` reports zero findings;
  `cd .opencode && uv run pytest` exits 0.
- Verify: the four executed outputs captured in the session record.
  S-8 (absence: no touched surface states an unstated-stop-condition charter
  adequate) rides the verify dispatch's reviewer read — not a per-item
  instrument.

## Traceability

| Plan item | Spec SCs / requirement |
|-----------|------------------------|
| Item 1 | S-1, S-2, S-16 (R-1) |
| Item 2 | S-3 (R-2) |
| Item 3 | S-4, S-12 (R-4) |
| Item 4 | S-5, S-6 (R-3) |
| Item 5 | S-7 (R-3) |
| Item 6 | S-9, S-10, S-11, S-13, S-14 (preservation) |
| Item 7 | S-8 (reviewer), S-15 (R-5) |

## Verification summary

Per-item grep-anchor RED/GREEN evidence + the item-6 diff instruments (all
in-session); S-8 and the reviewer-adjudication elements of S-1..S-7 ride the
fresh-context `verify` dispatch against the spec's criteria set
(`spec/references/validation-standards.md`); item 7's tool outputs are the
S-15 executed receipts. Heavy tiers: none — no tests authored; the pytest
run is the deck's own suite (regression tier, default run).
