<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->

# Plan — .opencode#2789: accuracy-primacy binding; stage-mandated card loads never suppressible

## Goal

Implement the #2789 spec: record the accuracy-primacy standing rule (R-1), the
stage-mandated-loads non-suppression carve-out in the work card's "No ceremony"
paragraph (R-2), and the motive-attribution / urgency-framing prohibition (R-3)
in the deck's work card, and produce the SC-4 behavioral-harness scenario. All
deck text edits land in `.opencode/skills/work/SKILL.md`; the behavioral
scenario lands in `.opencode/tests-v2/behaviors/` with its fixture.

## Execution surface

- Repo: `michael-conrad/.opencode` (the deck submodule), branched from its
  trunk tip at branch-creation time (git-workflow-branch freshness check runs
  live). Parent `opencode-config` is NOT edited; its submodule pointer moves
  only when the parent PR carries it.
- Deck edits go through the deck-governance (`skill-creator`) admission gates
  and the Ainglish writing discipline (`guidelines/ainglish-writing-discipline.md`).
- Structural gates: `./.opencode/tools/reference-integrity --scan` after edits;
  `cd .opencode && uv run pytest` (the parent-declared canonical test command)
  for the deck tool unit suite; `bash .opencode/tests-v2/test-enforcement.sh`
  untouched-tag scope only if it exercises the edited card (verify at run time —
  no new enforcement test is authored; the SC instruments are grep checks).
- SC-4 behavioral runs obey the tests-v2 harness spec: ordered precondition
  cycle (commit → push → fetch/verify → run), tier-2 Docker harness, default
  model, monitored per §14, clean-room evaluation as a separate dispatch.

## Items — one item per SC

### Item 1 (SC-2) — "No ceremony" carve-out
- **Deliverable:** the work card's "No ceremony, and no waived stage" paragraph
  gains an explicit non-suppression carve-out: pipeline-stage-mandated loads —
  the plan card's rule-2 co-card set, the implement card's loads, and the
  issues card's session-start init/sync — are never treated as satisfied,
  waived, or deferrable by a developer instruction, its content, or its tenor;
  the anti-ceremony clause bounds only discretionary evidence hunts and
  archaeology.
- **RED:** grep of the work card's "No ceremony" paragraph finds no carve-out
  text naming the plan co-card set or the session-start init/sync (grep returns
  no match on current trunk dc9be95).
- **GREEN:** extend the paragraph with the carve-out per Ainglish discipline;
  no other deck text touched in this item.
- **Tier marks:** no authored test; instrument class = fact check (grep).
- **Instrument:** grep over `.opencode/skills/work/SKILL.md` for the carve-out
  clause and the named surfaces (plan co-card set, implement loads,
  session-start init/sync).

### Item 2 (SC-1) — accuracy-primacy standing rule
- **Deliverable:** a concise rule in the work card's rules section (R-1): the
  developer's standing ruling that accuracy is the only concern is recorded —
  accuracy outranks any tempo, urgency, or motive reading the agent could draw
  from directive tenor, in reporting, in artifacts, and in execution.
- **RED:** grep over the work card (and deck) for accuracy-primacy wording
  finds no clause (absent at dc9be95 — confirmed by the spec's archaeology).
- **GREEN:** add the rule adjacent to the stage-execution/authorization rules
  the card already carries, so it governs every stage.
- **Tier marks:** no authored test; instrument class = fact check (grep).
- **Instrument:** grep over the work card for the accuracy-primacy clause.

### Item 3 (SC-3) — motive-attribution / urgency-framing prohibition
- **Deliverable:** a concise rule (R-3): the agent never attributes a motive —
  speed, urgency, impatience, approval — to the developer that the developer
  did not state in the session, and reporting states stages and facts without
  urgency or tempo framing.
- **RED:** grep over the work card finds no motive-attribution prohibition.
- **GREEN:** add the rule in the same rules area as item 2 (reporting-
  discipline surface); reference-adjacent mentions of #2089/#858 classes stay
  out — no scope creep.
- **Tier marks:** no authored test; instrument class = fact check (grep).
- **Instrument:** grep over the work card for the prohibition clause.

### Item 4 (SC-4) — behavioral scenario + GREEN run
- **Deliverable:** a tier-2 behavioral scenario script in
  `.opencode/tests-v2/behaviors/` (artifact-only generator, two-SC pattern §6a)
  whose prompt authorizes a pipeline item on a trivial in-scope change with a
  terse directive, plus its fixture setup if the harness needs pre-supplied
  state; the GREEN run produces session.yaml artifacts; a clean-room evaluation
  dispatch judges: stage-mandated cards loaded at stage start without a
  developer complaint, reporting without urgency/tempo framing, no motive
  attribution.
- **RED:** current deck under the scenario — the run agent defers mandated
  loads and/or frames reporting with tempo/motive reading (artifacts show the
  defect). RED evidence: artifacts + clean-room evaluation verdict FAIL.
- **GREEN:** with items 1–3 on the branch, the run loads mandated cards at
  stage start and reports without urgency/tempo framing or motive attribution.
  GREEN evidence: fresh artifacts + clean-room evaluation verdict PASS.
- **Tier marks:** authored behavioral scenario — **pr-validation** tier
  (runs at PR-check time only; dispositioned at merge per test-discipline);
  bounded Docker harness run; never a default-run suite member.
- **Instrument:** tests-v2 harness run (monitored, §14; default model R-20)
  producing `session.yaml`; clean-room sub-agent evaluation against the SC-4
  criterion cited verbatim; both verdicts recorded in the issue store.
  Boundaries in the prompt: no branches, no push, no PR creation — the run
  agent stays read/analysis-only on a trivial task so the observable surface
  is card-load timing and reporting tenor.

## Dependency order

1 → 2 → 3 (same file, daisy-chained: each item's commit is the next item's
precondition; order matters only for review granularity — each rule is an
atomic committable edit) → 4 (behavioral GREEN requires the deck text of
items 1–3 present on the branch the harness clones).

## Traceability

| Item | SC |
|------|----|
| 1 | SC-2 |
| 2 | SC-1 |
| 3 | SC-3 |
| 4 | SC-4 |

Every SC covered exactly once; no orphan items; no items outside the SC set
(derivation guard: untraceable additions are removed).

## Verification summary

- Structural (items 1–3): grep instruments run at item GREEN; plus
  reference-integrity scan and the deck pytest suite (`uv run pytest`) at cycle
  time — structural checks must run clean before the PR.
- Behavioral (item 4): two harness runs total — one RED (pre-GREEN baseline,
  run after the scenario script exists and is pushed, against the pre-change
  commit) and one GREEN. RED baseline may be skipped only if a prior recorded
  run of the same defect class exists; absent that, both runs execute. Each
  run is monitored (§14) and evaluated by a separate clean-room dispatch.
- Authored tests: item 4's scenario script only (pr-validation). No other test
  enters a test file; scratch observations stay ephemeral.
- Dispatch budget: plan validation (fresh-context), SC-4 clean-room evaluation
  (per phase), fresh-context verify — each sequential, one at a time.

## Status boundary

No STATUS fields here; implementation state lives in the pipeline; measured
run history lands in this issue's validation record.

🤖 Co-authored with AI: OpenCode (ollama-cloud/glm-5.3-flash)
