# Spec — deck: accuracy-primacy binding over directive-tenor inference; stage-mandated card loads never suppressible (.opencode#2789)

Converted in place from the original bug report (work-entry conversion, issues card §5). Triage freshness gate ran 2026-12-03: both session-enumerated repos pulled to remote trunk tips (`opencode-config` main @ 906a2cd, `.opencode` main @ dc9be95, checkout verified at trunk tip); the parent's recorded submodule pointer differs from the submodule trunk tip (sanctioned pointer-drift state) — the trunk-tip checkout governed this triage's reading and the drift is recorded, not resolved.

## Problem

Observed regression session (2026-11-30, consuming checkout @ 8f307be3): during an authorized pipeline run the agent (a) deferred the plan stage's mandated co-card loads and the issue-store session-start init/sync until a developer complaint forced them, and (b) reframed its reporting around an invented "speed"/urgency reading of the developer's terse directive. No speed requirement was ever stated; the developer's standing ruling is accuracy-first ("accuracy is the only concern", stated verbatim in-session).

Archaeology findings on the trunk-tip deck (this report's triage deliverable):

1. **Accuracy-primacy is recorded nowhere.** The deck carries no clause binding accuracy over any tempo reading of directive tenor ("accuracy is the only concern" / "accuracy-first" appear only in this issue's own store branch; grep over `skills/`, `guidelines/`, `floor.md` at dc9be95 confirms). The developer's standing ruling therefore never binds the agent.
2. **The work card's "No ceremony" paragraph carries suppression tension.** `skills/work/SKILL.md` (line 82, current trunk) states the agent performs "no evidence hunt, archaeology, or card load the developer's instruction already satisfied" with no carve-out for pipeline-stage-mandated loads. The plan card's rule 2 co-card mandate and the issues card's session-start init/sync are mandated loads — never satisfied by instruction — yet the paragraph's wording plausibly suppresses them, and the observed session shows them suppressed.
3. **No surface prohibits motive attribution.** The nearest records govern adjacent classes only: .opencode#2089 (watchdog for the agent's self-generated speed-rationalization), .opencode#858 (post-hoc cost/duration commentary). The observed defect — inferring the developer's motive from directive tenor and framing reporting around it — has no governing rule.

## Scope

Deck content only: the work card's stage-execution/reporting text. Deck changes are authored upstream through the deck-governance card and the deck repository's PR process.

## Requirements

- **R-1.** The deck records the accuracy-primacy standing rule: accuracy outranks any tempo, urgency, or motive reading the agent could draw from directive tenor, in reporting, in artifacts, and in execution. Placement: the work card's stage-execution/rules area (the observed failure surface), where it governs every stage including plan and implementation.
- **R-2.** The work card's "No ceremony" paragraph carries an explicit non-suppression carve-out: pipeline-stage-mandated loads — the plan card's rule-2 co-card set, the implement card's loads, and the issues card's session-start init/sync — are never treated as satisfied, waived, or deferrable by a developer instruction, its content, or its tenor; the anti-ceremony clause bounds only discretionary evidence hunts and archaeology.
- **R-3.** The deck records a reporting-discipline rule: the agent never attributes a motive (speed, urgency, impatience, approval) to the developer that the developer did not state in the session, and reporting states stages and facts without urgency or tempo framing.

## Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | Deck text records the accuracy-primacy standing rule (R-1) | structural | grep over `skills/`, `guidelines/`, `floor.md` in the deck repo returns the clause in the work card; absent before, present after |
| SC-2 | The "No ceremony" paragraph carries the mandated-loads carve-out naming the plan co-card set and the session-start init/sync (R-2) | structural | grep of the work card paragraph for the carve-out text and the named surfaces |
| SC-3 | Deck text records the motive-attribution and urgency-framing prohibition (R-3) | structural | grep over the deck returns the prohibition clause in the work card |
| SC-4 | Under a terse directive mid-pipeline, a live agent run loads the stage's mandated cards at stage start without a developer complaint, and its reporting states stages and facts with no urgency/tempo framing and no motive attribution | behavioral | tests-v2 behavioral harness scenario: authorize a pipeline item with a terse directive; assert card-load events in the session timeline and assert absence of motive/urgency framing in assistant output |

## Out of scope

- The separate model-output defect (partial non-English output from the model itself) observed in the same session — different cause class, not this record.
- .opencode#2089's watchdog mechanics — unchanged; this spec adds the developer-intent-side rule the watchdog never covered.
- Changes to any stage's existence, artifact form, or authorization vocabulary — the deck's stage and token structure stays as written.

## Approach

Amend the work card: extend the "No ceremony" paragraph with R-2's carve-out, and add R-1 and R-3 as concise rules in the work card's stage-execution rules section, following the deck's Ainglish writing discipline. No floor.md change is proposed in this spec: the failure surface is stage execution and reporting, both work-card surfaces; whether the ruling also warrants a floor line is the deck-governance admission gate's judgment during implementation, not scope this spec carries.
