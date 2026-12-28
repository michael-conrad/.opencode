<!-- Provenance: AI-authored; plan stage of `.opencode#2890` (work-entry-converted spec, validated PASS 2026-12-28), executed under the developer's "approved for PR" authorization -->

# Plan — testing-split compliance duty on the test-discipline card

## 1. Goal

This plan implements the validated spec `.opencode#2890`: it adds the missing compliance duty to the deck's `test-discipline` card (`skills/test-discipline/SKILL.md`) — a rule passage stating that tests detected as not scoped correctly SHALL result in the agent filing a follow-up spec identifying the tests and the re-grouping needed to bring them into compliance with the testing split, with the detection staying judgment-decided and never scripted. The artifact surface is exactly one deck file; the record `.opencode/.issues/2890/` holds the spec.

## 2. Execution surface

- **Repository**: the `.opencode` deck checkout (upstream `michael-conrad/.opencode`), mounted at the workspace root as `.opencode/`; the PR is opened against that repository's trunk (`main`). Baseline: trunk tip `21247f146`, where the card carries the testing-split section 2 with no compliance duty.
- **Branch**: a feature branch created in the deck checkout at implementation start per [the git-workflow-branch card](../../skills/git-workflow-branch/SKILL.md) — trunk-freshness verified live before the branch exists.
- **Environment**: prose-only change; no build tooling contact. The deck checkout's pre-commit and pre-push hooks run at commit and push time, which exercises the deck's reference-integrity check.
- **Boundary exclusions** (each with its ground):
  - No deck file other than `skills/test-discipline/SKILL.md` — the spec's R-6 fixes the surface set (SC-6).
  - No changes to the tier table, the tiers' run placements, the granularity rule, the novelty disclosure, the run-real-code anchor, or the light-default/heavy-on-demand policy — the spec's R-5 preserves them (SC-5).
  - No changes to directive surfaces (implement, implementation-workflow, systematic-debugging, plan) — the spec's Not Included excludes them.
  - No description-line rewrite of the card — the spec's Not Included excludes it.
  - No scripted detection mechanism — the spec's R-4 forbids one (SC-4).
  - No behavioral instrumentation (tests-v2 harness scenarios) — the spec's Not Included excludes it.

## 3. Items

The four items add one duty passage cumulatively; each item's edit keeps the passage within section 2 of the card (the testing-split section the spec's approach designates), placed after the per-spec tagging paragraph. SC-5 and SC-6 are verification criteria with no GREEN change of their own — each item below carries them as its Guard and Instrument content (preservation at every step; single-surface at every step), and the verification summary closes over them.

- **Item 1**
  - **Deliverable** — a duty passage in section 2 stating the compliance obligation: tests detected as not scoped correctly SHALL result in the agent filing a follow-up spec (the SC-1 fact).
  - **RED** — reading the card in full, no passage states that tests detected as not scoped correctly produce a follow-up spec; the assertion fails against the current card.
  - **GREEN** — add the duty passage to section 2, after the per-spec tagging paragraph, stating the filing obligation in the request's rule form.
  - **Tier marks** — the item authors no test; its instrument class is a fact check (structured read of the card).
  - **Instrument** — read `skills/test-discipline/SKILL.md` and confirm the duty passage is present and states the filing obligation with the SHALL mandate (the SC-1 instrument); confirm the diff adds only this passage and touches only this file (the SC-5 and SC-6 instruments at this item).
  - **Guard** — the card's existing content is preserved with current substance — the tier vocabulary and placements, the division, the per-spec tagging rule, mark-on-creation, the granularity rule, the novelty disclosure, the run-real-code anchor, the light-default policy, and the directive-surfaces closing paragraph (the SC-5 guard); the edit touches exactly `skills/test-discipline/SKILL.md` (the SC-6 guard).
- **Item 2**
  - **Deliverable** — the duty passage's scope extended to name all three classes of the testing split — code-specific change tests, smoke tests, and general regression testing — and the failure shapes each carries (the SC-2 fact).
  - **RED** — with item 1 committed, the duty passage names no split classes; reading the passage, the three classes are absent, so the assertion fails.
  - **GREEN** — extend the duty passage to name the three classes and the failure shapes the request records: a code-specific change test riding the default run, a smoke test gated behind PR opt-in, and a general regression test unmarked or carrying a heavier tier than the change allows.
  - **Tier marks** — the item authors no test; instrument class: fact check.
  - **Instrument** — read the card and confirm the duty passage names each of the three classes as falling under it (the SC-2 instrument); confirm the diff's single-file, addition-only shape (the SC-5 and SC-6 instruments).
  - **Guard** — as item 1: the preserved passages hold their substance; the edit touches exactly the one file.
- **Item 3**
  - **Deliverable** — the duty passage extended to state what the follow-up spec carries: the identities of the mis-scoped tests and the re-grouping needed to bring them into compliance (the SC-3 fact).
  - **RED** — with item 2 committed, the duty passage does not state the follow-up spec's content; the assertion fails.
  - **GREEN** — extend the duty passage to state that the follow-up spec identifies the tests and carries the re-grouping needed to come into compliance with the paradigm.
  - **Tier marks** — the item authors no test; instrument class: fact check.
  - **Instrument** — read the card and confirm the passage states the follow-up spec identifies the tests and the re-grouping needed (the SC-3 instrument); confirm the diff's single-file, addition-only shape (the SC-5 and SC-6 instruments).
  - **Guard** — as item 1.
- **Item 4**
  - **Deliverable** — the duty passage completed with the detection's posture: the detection is judgment-decided, and the passage states no scripted or mechanical detection mechanism (the SC-4 fact).
  - **RED** — with item 3 committed, the passage does not carry the judgment-decided posture; the assertion fails.
  - **GREEN** — extend the duty passage to state that detecting a test's scope as wrong is the agent's judgment call — never a scripted check — and that the rule's obligation is the follow-up spec filing.
  - **Tier marks** — the item authors no test; instrument class: fact check.
  - **Instrument** — read the card and confirm the passage carries the judgment-decided posture, states the filing as the obligation, and that no mechanism, validator, heuristic, or check for detecting mis-scoping is stated anywhere in the card (the SC-4 instrument); confirm the diff's single-file, addition-only shape (the SC-5 and SC-6 instruments).
  - **Guard** — as item 1.

## 4. Dependency order

Item 1 → Item 2 → Item 3 → Item 4, each in that order and no later item first: each item's RED reads the passage state the prior item's commit produced, so no item's RED or GREEN depends on a later item; no cycles exist. The passage builds cumulatively — obligation, then scope, then content, then posture — and each item's commit is the next item's RED precondition.

## 5. Deferrals

No deferred decisions. The spec's design decisions (the passage's rule form, the three-class scope, the follow-up spec's content, the judgment-decided posture) and the plan's placement decision (section 2, after the per-spec tagging paragraph) determine the implementation completely.

## 6. Traceability

| Item | Success criteria |
|------|------------------|
| Item 1 | SC-1 (deliverable), SC-5 and SC-6 (guard and instrument) |
| Item 2 | SC-2 (deliverable), SC-5 and SC-6 (guard and instrument) |
| Item 3 | SC-3 (deliverable), SC-5 and SC-6 (guard and instrument) |
| Item 4 | SC-4 (deliverable), SC-5 and SC-6 (guard and instrument) |

Every spec SC is covered: SC-1 through SC-4 by their items' deliverables; SC-5 and SC-6 — which own no GREEN change — by every item's guard and instrument content and by the verification summary below.

## 7. Verification summary

- **Tiers relied on**: no authored tests exist in this plan; every item verifies through a fact check (structured read of the card) and one diff check (`git diff --name-only`), run at cycle time per item. No recorded-dispatch evidence appears at item level.
- **PR-check time**: the deck checkout's pre-commit and pre-push hooks run the reference-integrity check over the card at commit and push; the fresh-context verify dispatch runs against the delivered change before the PR body's evidence is written.
- **Closed set of failure modes the instruments do not observe**: (1) agent behavioral compliance with the new duty — whether agents in sessions actually file follow-up specs on detection — is not observable by any instrument in this plan; the route that catches it is the spec's recorded exclusion (behavioral instrumentation is deliberately excluded from this record) plus reviewer judgment at the verify dispatch. (2) A wording defect in the passage that a read-instuments cannot distinguish from a compliant one — the route that catches it is the fresh-context verify dispatch's reviewer judgment. (3) A cross-reference break in a surface that cites the card (the directive surfaces cite it and stay unchanged; a break would be visible only at their own reads) — the route that catches it is the deck's reference-integrity check running in the pre-commit/pre-push hooks.

## 8. Status boundary

This plan carries no STATUS fields, completion markers, or progress indicators; implementation state lives in the pipeline, and the issue's validation record at `.opencode/.issues/2890/audit/validation.yaml` owns measured loop history.
