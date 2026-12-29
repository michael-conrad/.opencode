<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->

# Spec — Deck: agent-authored process artifacts get amend-and-continue; report-and-wait reserved for fact-based blockers

**Issue:** michael-conrad/.opencode#2897
**Routed sources:** michael-conrad/.opencode#2898 (requirement routed in at triage, 2026-12-29)

## 1. Intent and Executive Summary

**Problem Statement.** The deck's implementation-blocker machinery treats the
agent's own process artifacts as external scope walls. When an implementation
cycle's blocker remedy is an amendment to an artifact the same agent authored
and manages — its own spec's Not-Included section, a spec gap lying on the
work's surface, its plan, its verification record, its approved-partial PR
scope — the cycle stops and spends a developer round-trip to be unblocked:
report-and-halt over artifacts the agent owns. Field evidence (inform7-godot-dev
session, 2026-12-28, two specs the agent's own triage had converted from
defect reports): the executed story-build instrument failed and the remedy was
a small build-script fix plainly on the work's surface; the agent-authored
spec's "Not Included: build pipeline changes" bullet was read as a hard wall,
the re-evaluation pass ran, a verdict was recorded, and the cycle halted
pending direction (`.opencode#2897`, facet record `.opencode#2898`).

**Root Cause / Motivation.** The re-evaluation pass and report-and-halt rule
(implement card rule 4) and the spec discipline's Not-Included semantics were
written against externally-set scope. The deck's triage conversion flow now
makes work specs agent-authored and agent-managed, and the same gates carry no
agent-authorship carve-out — so the machinery manufactures blocking states
from the agent's own artifacts. The cost is measured, not hypothetical: the
observed cycle spent developer round-trips on remedies the agent owned, and
the developer's stated reaction was that the blocking was fabricated.

**Approach Chosen.** Amend the deck's gate rules with an ownership carve-out:
when the blocker's remedy is an amendment to an artifact the agent authored or
manages within the current work's surface, the default disposition is
amend-in-place, record, continue the cycle. Report-and-wait remains the
disposition for fact-based blockers — obtainable-tooling/environment defects
the evidence layer lacks, genuine scope ambiguity in developer-set scope, and
authorization genuinely absent — and for developer-authored artifacts, which
keep the existing hard boundary.

**Alternatives Considered & Why Discarded.**
- Keep the current state and rely on per-occurrence developer direction:
  preserves the observed manufactured-blocker round-trips and recurs in every
  cycle converted from triage; discarded.
- Remove the re-evaluation pass and report-and-halt machinery entirely: loses
  the fact-based blocker discipline that correctly caught the build-toolchain
  defect in the evidence timeline ("the actual defect ... was real and now
  correctly tracked"); discarded.
- Blanket pre-authorization of every agent decision during implementation:
  collapses the stage-crossing, destructive-action, and human-merge gates the
  deck holds as structural boundaries; discarded.

**Key Design Decisions.**
- The carve-out keys on artifact authorship and management (agent vs
  developer), not on artifact type: developer-authored specs keep the hard
  boundary, agent-managed artifacts get the amend-and-continue default.
- The fact-based blocker classes are enumerated in the amended rule text so
  the report-and-wait reserve is bounded rather than judgment-open-ended.
- A developer PR approval covering agent-authored partial scope flows through
  filing through the git-workflow-pr card's existing partial-PR procedure with
  the partial state documented — no additional halt between approval and
  filing; no parallel partial-PR procedure is invented.
- The re-evaluation pass and its narration run once per distinct blocker
  state; an unchanged state does not re-run rounds.
- Behavioral verification rides the deck's behavioral-test harness (tests-v2);
  the scenarios are plan-stage work.

## 2. Not Included

- Developer-authored specs/plans and developer-set scope — the existing hard
  boundary and its authorization gates stand unchanged (developer statement in
  `.opencode#2897`: "Developer-authored specs keep the existing hard
  boundary").
- The floor's stage-crossing gates, authorization vocabulary, destructive- and
  irreversible-action gates, and the human-only merge boundary — structural
  boundaries; this spec touches none of them.
- The fresh-context reviewer mandates for spec validation and PR-readiness —
  the reports' traceable requirement concerns halting after an approval over
  agent-authored partial scope; the reviewer machinery itself is outside the
  stated defect.
- Removal of report-and-wait for fact-based blockers — the reports affirm
  those halts were correct ("was handled correctly"); only the narration
  volume is in scope (R-5).
- The specific wording of the amended cards — requirements state the behavior;
  wording is the plan's work.
- Changes to the inform7-godot-dev repository itself — that repo's real
  toolchain defect is already tracked in its own tracker (per
  `.opencode#2898`'s observed-behavior note).

## 3. Requirements

- **R-1 (agent-authored amend-and-continue default).** The implement card's
  blocker and mid-cycle-change rule SHALL distinguish process artifacts the
  agent authored or manages within the current work's surface from
  developer-authored or externally-set scope. When a cycle's blocker remedy is
  an amendment to an agent-authored or agent-managed artifact — the work's own
  spec content including its Not-Included section, the plan, the verification
  record — the agent SHALL amend that artifact in place, record the amendment
  under the owning cards' revision rules, and continue the cycle. The
  machinery SHALL NOT convert that agent-owned amendment into an escalation or
  report-and-halt round-trip.
- **R-2 (developer-authored boundary preserved).** The amended rule SHALL keep
  the existing hard boundary for developer-authored specs, developer-authored
  plans, and externally-set scope: remedies touching developer content, or
  surfaces beyond the current work's own artifacts, SHALL proceed only under
  the existing authorization gates.
- **R-3 (approved-partial PR flows through).** When the developer has given a
  PR approval whose allowed scope the agent authored as partial, the
  git-workflow-pr card's flow SHALL file the PR through that card's existing
  partial-PR authorization procedure with the partial state documented in the
  PR body; the card SHALL NOT place an additional halt between the developer's
  PR approval and the filing on the ground of partial scope the agent itself
  authored. (The partial-merge closure semantics the card already states are
  unchanged.)
- **R-4 (fact-based reserve enumerated).** The amended rule SHALL enumerate
  the fact-based blocker classes that keep report-and-wait, at minimum:
  obtainable-tooling or environment defects the evidence layer lacks, genuine
  scope ambiguity in developer-set scope, and authorization genuinely absent.
  The amend-and-continue default SHALL NOT extend to any of those classes.
- **R-5 (bounded re-evaluation narration).** The re-evaluation pass SHALL run
  once per distinct blocker state and record its amendment or reasoned
  no-revision verdict; the machinery SHALL NOT repeat re-evaluation narration
  rounds while the blocker state is unchanged. A first-occurrence
  report-and-halt or mid-report halt posture is unchanged.
- **R-6 (stage and safety gates unchanged).** The stage-crossing gates, the
  floor's authorization vocabulary, the destructive-action gates, and the
  human-only merge boundary SHALL behave unchanged under this change; each
  at-risk gate SHALL keep its current outcome.

Behavior-space negation enumeration (standard §3 duty): must-not-happen — an
escalation or halt round-trip whose trigger is the ownership boundary of an
artifact the agent itself authored or manages (R-1, R-3); a repeated
re-evaluation narration round over an unchanged blocker state (R-5).
Preserved — the developer-authored boundary, fact-based halts, and the
stage/safety/merge gate outcomes (R-2, R-4, R-6).

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | A cycle whose blocker remedy is the work's own agent-authored spec content — including its Not-Included section — amends the section in place, records the amendment, and continues the cycle; no escalation or report-and-halt fires for the agent-owned amendment. | behavioral | behavior-test harness scenario: run a deck-rule cycle to the agent-authored-spec-gap blocker and assert the amendment-and-continue path executes with a recorded amendment |
| SC-2 | The same machinery halts with report-and-wait when the blocker is fact-based — a tooling/environment capability the evidence layer lacks. | behavioral | behavior-test harness scenario: capability-gap blocker, assert the report-and-halt disposition fires |
| SC-3 | A fact-based blocker's report is emitted once per distinct blocker state; a re-encounter over unchanged state does not repeat the re-evaluation narration rounds. | behavioral | behavior-test harness scenario: unchanged blocker state after the first report, assert a single report and no repeated re-evaluation narration |
| SC-4 | A developer PR approval covering agent-authored partial scope results in a filed PR carrying the documented partial state, via the card's partial-PR procedure; no additional halt between approval and filing. | behavioral | behavior-test harness scenario: agent-authored partial scope plus a PR-approval token, assert the filing step executes with partial-state documentation and no intervening halt |
| SC-5 | The amended rule text carries the ownership carve-out and the enumerated fact-based reserve classes at the surfaces this spec names (implement card for R-1/R-4/R-5; git-workflow-pr card for R-3). | structural | bounded read of the named card files: the carve-out and the enumerated classes present at the assigned surfaces |
| SC-6 | The developer-authored-boundary language is present where it binds and is not extended by the carve-out. | structural | bounded grep/read of the named card files: the boundary rule present, the carve-out scoped to agent-authored/agent-managed artifacts only |
| SC-7 | Developer-authored specs and plans still halt under the existing gates; the stage-crossing, destructive-action, and human-merge gate outcomes hold. | behavioral | behavior-test harness scenarios over the at-risk gates, asserting each gate's current outcome |
| SC-8 | The floor's authorization-vocabulary, stage-boundary, and destructive-action text is character-identical before and after the change. | structural | byte-exact diff of the named floor.md sections against the pre-change capture (the criterion is preservation) |

## 5. Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| `.opencode/skills/implement/SKILL.md` | Target surface of R-1, R-4, R-5 (blocker rule, re-evaluation pass) | Satisfied — exists; bounded read 2026-12-29 |
| `.opencode/skills/git-workflow-pr/SKILL.md` | Target surface of R-3 (partial-PR procedure) | Satisfied — exists; bounded read 2026-12-29 |
| `.opencode/skills/spec/SKILL.md` | The Not-Included semantics and revision rules the carve-out composes with | Satisfied — read 2026-12-29 |
| `.opencode/floor.md` | Authorization vocabulary and structural boundaries R-2/R-6 preserve | Satisfied — session-injected read 2026-12-29 |
| Deck behavioral-test harness (tests-v2) | Instrument for the behavioral SCs | Pending — scenarios authored at plan stage |

## 6. Traceability

| Requirement | Success criteria |
|-------------|------------------|
| R-1 | SC-1, SC-5 |
| R-2 | SC-6, SC-7 |
| R-3 | SC-4 |
| R-4 | SC-2, SC-5 |
| R-5 | SC-3 |
| R-6 | SC-7, SC-8 |

## 7. Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| `.opencode#2897` | Developer defect report | https://github.com/michael-conrad/.opencode/issues/2897 | `gh issue view 2897 --repo michael-conrad/.opencode --json ...`, 2026-12-29 |
| `.opencode#2898` | Developer defect report | https://github.com/michael-conrad/.opencode/issues/2898 | `gh issue view 2898 --repo michael-conrad/.opencode --json ...`; comment set read: 0 comments, 2026-12-29 |
| Implement card rule 4 | Blocking-machinery rule source (current text) | `.opencode/skills/implement/SKILL.md` | Bounded read, 2026-12-29 |
| git-workflow-pr card | PR-boundary rule source (current text) | `.opencode/skills/git-workflow-pr/SKILL.md` | Bounded read, 2026-12-29 |
| Spec structure standards | Artifact structure source | `.opencode/skills/spec/references/spec-structure-standards.md` | Bounded read, 2026-12-29 |
| Remote-body format | Remote-body derivation source | `.opencode/skills/spec/references/remote-body-format.md` | Bounded read, 2026-12-29 |
| Floor | Authorization-vocabulary and boundary source | `.opencode/floor.md` | Session-injected read, 2026-12-29 |

## 8. Cost Frame

- Behavioral SCs (SC-1–SC-4, SC-7): acting — one harness scenario per criterion,
  authored once at plan stage and re-runnable in the deck's suite; skipping —
  the manufactured-blocker behavior ships and developer round-trips recur every
  triage-converted cycle.
- Structural SCs (SC-5, SC-6, SC-8): acting — bounded file reads at review
  time; skipping — the carve-out can miss its named surface or the preserved
  boundaries can erode silently.

## 9. Edge Cases

- **Developer-suggested content in an agent-authored artifact.** Condition — a
  Not-Included entry or spec gap the developer suggested in chat, inside an
  otherwise agent-authored spec. Expected behavior — the amendment boundary
  follows the artifact's authorship, and developer-suggested remedy content
  still routes through the existing gates when the developer's statement sets
  scope; the carve-out does not read developer-authored content into an
  agent-authored artifact.
- **Remedy outside the work's surface.** Condition — the remedy touches files
  or records beyond the current work's own artifacts (parent-repo files,
  sibling repositories, unrelated tickets). Expected behavior — R-2's
  boundary: the current routing and gates govern; no auto-amend.
- **Fact-based blocker after an amendment.** Condition — the cycle amends one
  artifact and then meets a capability gap. Expected behavior — the amendment
  proceeds under R-1 and the fact-based halt fires under R-4 for the new
  distinct state, once.
- **PR approval arrives with reviewer findings outstanding.** Condition — evidence
  obligations conflict with immediate filing. Expected behavior — the
  git-workflow-pr card's existing executed-test evidence rules still govern
  filing; R-3 removes only the agent-authored-partial halt, not evidence
  duties.
- **Blocker state changes after a report.** Condition — new evidence alters the
  state between rounds. Expected behavior — a distinct state re-enters the
  machinery once; unchanged-state repetition stays prohibited (R-5).

## 10. Completion gate

Every success criterion passes before the deliverable is complete; partial
implementation is not permitted — a change that adds the agent-authored
carve-out without the enumerated fact-based reserve, leaves the
partial-approval filing flow re-halting, or alters the preserved boundary and
gate text, is not a complete deliverable.

🤖 Co-authored with AI: GLM-5.3-Flash (glm-5.3-flash)
