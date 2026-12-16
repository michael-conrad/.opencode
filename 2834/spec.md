## Summary

The deck's pre-implementation baseline gate has no deck-side statement of **when** it applies. A consuming repo's AGENTS.md copy re-scoped it to every pipeline stage — literally "**Before ANY work begins**", with an all-stages blocklist on a red suite — and the gate fired at the start of a read-only brainstorm/spec stage, blocking nothing of value and mandating a full-suite run the deck's own tier model says is never the default.

## Observed behavior

In a consuming repository (`hermes-ingest-pubmed`), the repo AGENTS.md carries a "**Pre-Implementation Regression Gate (MANDATORY) — Tier 1 (Safety-Critical)**" section worded (grep-verified on disk this session, AGENTS.md:259):

> **Before ANY work begins**, the full test suite MUST be run and pass 100%. … If any test fails: **BLOCK all pipeline progress immediately.** The following are ALL blocked: Analysis, Spec creation, Investigation, Debugging, Implementation, Any other agent work.

This session, the developer asked to **brainstorm a bug-fix spec** — a read-only explore/spec stage with no file modification and no implementation authorization. Reading the "before ANY work begins" wording literally, the agent launched the full `uv run pytest test/` suite **before beginning the requested analysis**; had any pre-existing test failed, the gate would have forced the brainstorm to halt entirely (diagnose / file `[SPEC-FIX]` / halt are the only permitted actions), although a read-only stage can never change a test outcome.

Two divergences from the deck's own rule of record, `skills/implement/references/implementation-workflow.md` (read live this session):

1. **Timing.** The deck scopes the pre-implementation table to "**Consult at implementation start and before every mid-cycle change**" — an implementation-boundary check. The consuming-repo copy re-scopes it to every stage, including read-only ones, and cross-blocks analysis/spec/investigation on a suite result.
2. **Tier scoping.** The deck's baseline row runs "the smoke tier (plus regression for the target area)", and the test-tiers table states "**The full suite is never the default**" (full tier: release boundaries, explicit developer request, or failure isolation). The consuming-repo copy mandates the **full** suite as the default baseline at every firing.

## Expected behavior

The baseline regression gate applies at implementation boundaries — implementation start, per mid-cycle change, and the PR/post-implementation boundary — never before read-only stages (brainstorm/explore, spec creation, investigation, artifact reading). During read-only stages a red baseline is diagnostic context recorded with the stage's artifacts, not a work block: the stage cannot affect the suite result, so blocking it only delays or kills work for a pre-existing failure it did not cause.

Deck-side ask: state the gate's timing explicitly in `implementation-workflow.md` (e.g. the pre-implementation baseline fires at implementation start / mid-cycle entry / the PR boundary, and read-only stages record a red baseline as observed state without blocking) so consuming-repo copies inflating it to "before ANY work begins" are remediable under deck governance against a normative deck statement — rather than each repo shipping independently divergent gate wording.

## Steps to reproduce

1. In a deck-consuming repo whose AGENTS.md contains the "Pre-Implementation Regression Gate (MANDATORY) — Before ANY work begins" section (pattern currently shipped in `hermes-ingest-pubmed`).
2. Ask the agent to brainstorm a spec or investigate existing behavior (no file modifications).
3. The agent reads "Before ANY work begins… Analysis, Spec creation, Investigation… blocked" and runs the full pytest suite before starting the requested read-only work.
4. With any pre-existing failing test present, the gate blocks the brainstorm/investigation entirely — the only permitted actions are diagnose / file `[SPEC-FIX]` / halt — although the read-only stage cannot alter any test outcome.
5. Compare against `skills/implement/references/implementation-workflow.md`: pre-implementation table consulted "at implementation start and before every mid-cycle change"; baseline row = smoke tier + target-area regression; test-tiers table: "The full suite is never the default".

## Component affected

`skills/implement/` — `references/implementation-workflow.md` (pre-implementation section: baseline-gate timing and tier scoping) — which owns the gate's semantics but carries no timing bound that constrains consuming-repo AGENTS.md gate copies; consumed repos re-scope the check to all pipeline stages without any upstream normative text being violated on its face.

Complementary to #2819 (which pressed for wider baseline *coverage* — structural gates — at implementation boundaries); this report is the opposite bound: the gate must not fire *before* the stages its deck definition never covered.

---


