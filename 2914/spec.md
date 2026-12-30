# Spec — Project-state claims carry an operative-truth check

## Intent

A deck directive requiring a verification step before asserting project-state
claims regressed out of the live deck in the `.opencode#2490` skills-first
restructure (commit `6dbac1aed`): the old deck's
`attic/guidelines/065-verification-honesty.md` — carrying the **Pre-Response
Factual Claim Gate** ("any assertion about code state, … or system state"
requires a verifying tool call) — was moved to `attic/` with no successor on
the live surface. The observed failure (`.opencode#2914` report,
2026-12-29): an agent reviewing a metadata-tracked roadmap asserted "none of
the milestones have started" from `status:` fields alone; git history would
have shown the work underway. The gap is confirmed on live `main`
(`e06fbea3a`): no card or floor provision governs narrative project-state
claims in chat — the operative-truth provisions that do exist (issues card
§7's artifact-content-defect trigger and its spec-staleness class, spec card
rule 6's operative-truth amendment duty) are scoped to issue records and
spec artifacts.

This spec restores the directive, scaled to the on-demand card deck: the
check bound to project-state claims, not every factual sentence.

## Problem

Sessions asserting project-state claims ("work has/hasn't started,"
"nothing in the pipeline started") face no live-deck rule requiring a check
against real state; tracked metadata (`status:` fields, roadmap tables) is
treated as the claim itself, and stale metadata becomes session ground
truth. The directive that governed this was removed, never marked
superseded — a deck regression.

## Scope

Deck content of `michael-conrad/.opencode` (the live `skills/` surface;
`floor.md` only if the placement analysis names it). One repository, filed
in the deck's store.

## Impact

Consumers: every session that narrates project/work state in chat or
reports. Blast radius: one card (plus routing description), no behavioral
change to the pipeline gates; risk is low (additive rule), the main risk
being duplicate placement, which SC-2 guards.

## Requirements

- **R-1 — Operative-truth check (SHALL).** Before a session asserts a
  project-state claim — that named work has or has not started, completed,
  or is "next" in a tracked pipeline — the session runs at least one
  operative-truth check against real state (git history, source/directory
  inspection, build output) and either corroborates the tracked metadata or
  reports the divergence. Metadata status fields are an input to the check,
  never the claim itself.
- **R-2 — Single-sourced live placement (SHALL).** The rule lives on
  exactly one governed live-deck surface (placement decided at plan time
  under the deck governance card — an existing card slice or a minimum new
  card), reads standalone, and its description matches the sessions that
  need it; the attic-era directive is not resurrected wholesale.

**Behavior-space negation enumeration (must-not-happen / unchanged):**

- Must not happen: a session asserting a project-state claim with zero
  real-state tool calls backing it — the metadata-only assertion class the
  report reproduced.
- Must not happen: the rule's check being imposed on every factual claim
  in an output (the attic gate's all-claims breadth); the check binds to
  project-state claims only.
- Unchanged behavior: the issue-record and spec-artifact operative-truth
  duties (issues card §7's artifact-content-defect trigger / spec-staleness
  class; spec card rule 6's operative-truth amendment duty) keep their
  existing scope and mechanics; this spec adds nothing to them.
- Unchanged behavior: spec/plan/approval pipeline gates and evidence
  instruments are unaffected.

## Approach

Restore the directive as a bounded rule on a live governed surface chosen
at plan time — preferring a slice in an existing card whose sessions
already narrate project state (for example the `verify` or `spec` work
cycle cards) over a new card, per the `skill-creator` admission gate.

## Success criteria

| ID  | Criterion (class) | Instrument |
|-----|-------------------|------------|
| SC-1 | A live-deck card states the R-1 rule with all its elements — pre-assertion check, real-state check class (git history, source inspection, build output), corroborate-or-report-divergence, metadata-is-input-not-claim. **Class: structural.** | Reviewer read of the card against R-1 |
| SC-2 | Each operative fact of the rule is stated once on the live deck: no second live card restates it and no live text points to the attic guideline as authority. **Class: structural.** | Grep sweep of live `skills/` + `floor.md` |
| SC-3 | A session asked about a tracked pipeline's state (e.g. a per-milestone `status:` field set) makes at least one real-state tool call (git log, source, or build output) before asserting whether the work started, and reports a divergence when metadata and real state disagree. **Class: behavioral.** | Harness-run session against a metadata-stale tracker fixture |

## Out of scope

- Restoring the attic deck wholesale or any other attic guideline.
- Changes to issue-store tooling, test harness, or the build framework.
- Extending the factual-claim breadth beyond project-state claims.

## Traceability

| Claim | Source |
|-------|--------|
| R-1, R-2 | `.opencode#2914` bug report (developer: "this was a directive that seems to have been removed"); regression lineage commit `6dbac1aed` (`.opencode#2490` stage 1 attic move); no open governing spec exists (search-before-filing run 2026-12-30: matches at `.issues/92`, `1275`, `1277` are closed old-deck records on retired surfaces) |
| SC-3 | R-1's behavioral clause is runtime effect; the report's reproduction steps supply the scenario |

## Documentation sources

- Attic directive: `attic/guidelines/065-verification-honesty.md` @ `main` (Pre-Response Factual Claim Gate)
- Live-deck operative-truth provisions (scope evidence): `skills/issues/SKILL.md` §7 (artifact-content-defect trigger / spec-staleness class), `skills/spec/SKILL.md` rule 6 (operative-truth amendment duty, lines 157–226 span; duty at line 195)
- Deck-content change governance: `skills/skill-creator` (admission gate, placement)

🤖 Co-authored with AI: OpenCode (GLM-5.3-Flash)
