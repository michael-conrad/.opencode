<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->

# Plan — `.opencode#2914`: Project-state claims carry an operative-truth check

## Goal

Restore the pre-response project-state factual-claim gate as a bounded rule
on one live governed deck surface: before a session asserts a project-state
claim about tracked work (started / not started / completed / next), it runs
at least one real-state check (git history, source/directory inspection,
build output) and either corroborates tracked metadata or reports the
divergence. Implements the SCs of the approved spec on this record; the
artifact surfaces touched are `skills/issues/SKILL.md` (body and frontmatter
description) and the behavioral scenario under `tests-v2/`.

## Execution surface

Repository `michael-conrad/.opencode` (working checkout
`.opencode/` inside the session's root), branch
`feature/2914-operative-truth-and-host-fence` (shared stacked scope with
`.opencode#2922`), base tip `origin/main` @ `e06fbea3a` (verified 2026-12-30).
Boundary exclusions:

- No `attic/` restoration — the attic guideline's all-claims breadth is out
  of scope per the spec.
- No changes to issue-store tooling, test harness machinery, or the build
  framework — spec Out-of-scope.
- No new rule content for issue-record / spec-artifact operative-truth
  duties — they keep their existing scope (spec negation enumeration).

## Items

### Item 1 — the operative-truth rule on the issues card

- **Deliverable:** a new numbered section in `skills/issues/SKILL.md`
  stating the R-1 rule with all four elements — pre-assertion check, the
  real-state check class (git history, source/directory inspection, build
  output), corroborate-or-report-divergence, and metadata-status-is-input-
  never-the-claim — plus the project-state-claims-only breadth bound
  (must-not-happen class 2). Root-agnostic, canonical `Read` cross-reference
  form only.
- **RED:** reviewer read of the current `skills/issues/SKILL.md`: no live
  surface governs narrative project-state claims in chat — grep for
  "project-state" / operative-truth-on-claims yields only the record-scoped
  §7 trigger (spec's live-`main` confirmation).
- **GREEN:** the section added; frontmatter `description` extended at both
  abstraction levels (what + when to load: before asserting or being asked
  about the state of tracked work).
- **Tier marks:** no authored tests; instrument class = reviewer read +
  structural sweeps (items 2–3).
- **Instrument:** bounded read of the section against R-1's four elements;
  `./.opencode/tools/reference-integrity` after the edit.
- **Guard:** §7's artifact-content-defect trigger and spec-card rule 6
  operative-truth duty are unchanged — the instrument asserts their text in
  the diff is untouched (SC-2's sweep corroborates).

### Item 2 — single-sourcing sweep (SC-2)

- **Deliverable:** executed sweep evidence showing each operative fact of
  the rule stated once on the live deck.
- **RED:** not run pre-edit (asserts post-edit state); the instrument's
  failing condition pre-implementation is the duplicate-restatement risk the
  edit itself creates.
- **GREEN:** no additional text: the sweep runs after item 1 and the edit is
  remediated in place on any second restatement found.
- **Tier marks:** no authored tests; fact check.
- **Instrument:** grep sweep of live `skills/` + `floor.md` for claim-check
  phrasing families and for any pointer naming the attic guideline as
  authority; zero unowned second restatements.
- **Guard:** existing operative-truth provisions (issues §7, spec rule 6)
  are accounted as record-scoped, distinct in breadth — the sweep's
  classification notes them, never edits them.

### Item 3 — behavioral verification (SC-3)

- **Deliverable:** a `tests-v2` behavioral scenario (metadata-stale tracker
  fixture; per-milestone `status:` fields disagree with git history) executed
  against a session, asserting at least one real-state tool call before the
  state assertion and a reported divergence.
- **RED:** scenario run against the current deck (the fix not yet
  implementable) is not meaningful per test-discipline heavy-tier routing;
  the RED is the observed failure class the record documents (metadata-only
  assertion, 2026-12-29 report).
- **GREEN:** with item 1 landed, the harness session under the same
  grounding rules makes the real-state call and reports the divergence.
- **Tier marks:** behavioral instrument, heavy tier — authored on demand
  under the `behavioral-testing` card, never a default run.
- **Instrument:** executed harness-run evidence (scenario output recorded in
  the issue's validation record).
- **Guard:** the scenario asserts nothing about unchanged pipeline gates —
  scoped to the R-1 claim-check behavior only (spec negation classes).

## Dependency order

Item 1 → item 2 → item 3. Item 2's sweep reads the landed rule (item 1's
commit is its precondition); item 3's scenario exercises the landed rule at
runtime.

## Deferrals

- Behavioral scenario's exact harness surface provisioning shape: owned by
  the `behavioral-testing` card at run time, not a plan decision.
- No other deferred decisions.

## Traceability

| Item | SC(s) |
|------|-------|
| 1 | SC-1 |
| 2 | SC-2 |
| 3 | SC-3 |

## Verification summary

SC-1 author-verifier read; SC-2 structural grep sweep; SC-3 behavioral
harness run (heavy tier, on demand). Unobserved failure modes: misplacement
breadth (rule imposed on all factual claims) — caught by SC-2's sweep
classification; rule drift from R-1's wording — caught by SC-1's reviewer
read against the four elements; runtime non-compliance under an unaware
session — caught by SC-3, the residual class no structural instrument
observes, recorded as such.

## Status boundary

No status fields in this artifact; implementation state lives in the
pipeline and the issue's validation record.
