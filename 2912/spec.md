<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->

# Spec — Deck: artifact-premise invalidation outside an implementation cycle enters the agent-owned re-evaluation → revision → continue path

**Issue:** michael-conrad/.opencode#2912
**Converted from:** bug report michael-conrad/.opencode#2912 (work-entry conversion, triage 2026-12-30)

## 1. Intent and Executive Summary

**Problem Statement.** On a terminal-stage token (`approved for PR`), when an
approved spec's load-bearing premises were invalidated by upstream repository
changes discovered at implementation-entry time, the agent halted with an
open-ended clarification requesting developer direction instead of running the
deck's own revision path. The spec pinned a submodule SHA (`890b319`) plus a
nested plugin layout; ground truth was a root plugin layout at `0bc8908`
(the submodule's own issue had relocated plugin content to its repo root, and
its main had advanced past the pinned SHA). The agent stated it "can't act on
an approval granted for premises that no longer hold" — before any artifact
was touched — and stopped the authorized work on a gate the deck does not
contain.

**Root Cause / Motivation.** The deck's re-evaluation machinery (implement card
rule 4) and the agent-authored amend-and-continue carve-out (`.opencode#2897`)
name the *mid-cycle* blocker as their trigger. An artifact-premise invalidation
discovered *outside* an implementation cycle — at cycle entry, pre-
implementation, after the terminal-stage approval — is not named as a trigger,
so the agent read the invalidated premise as voiding the standing token and
invented a re-authorization gate. The deck already covers the route three ways:
the spec card's rule 6 revision discipline (the agent owns revising its own
spec), the implement card's rule 4 re-evaluation pass, and the spec card's
rule 8 clause that a terminal-stage approval *is* that authorization — the
stage is not re-asked. The defect is that none of those surfaces states the
*ordering* for a premise invalidation discovered outside a cycle: re-evaluate
and revise first, report-not-halt, never halt and re-ask.

**Approach Chosen.** Name the disposition in the deck: an artifact-premise
invalidation — the governing spec's or plan's load-bearing premise invalidated
by external facts — discovered outside an implementation cycle, including at
implementation-entry after a terminal-stage approval, enters the same
agent-owned re-evaluation → revision → continue path the implement card's
rule 4 already runs for mid-cycle blockers, with report-not-halt as the
disposition. The implement card's rule 4 gains the outside-cycle trigger and
the report-not-halt disposition; the spec card's rule 8 gains the clause that
a terminal-stage approval is not voided by a discovered invalidation of an
agent-authored artifact's premises. Report-and-wait stays reserved for
fact-based blockers, and the developer-authored boundary keeps its existing
authorization gates.

**Alternatives Considered & Why Discarded.**
- *Leave the deck unchanged and rely on the existing rules being read
  correctly:* discarded — the occurrence shows the agent cited the rules and
  still halted; the missing ordering is the defect, and it recurs at every
  cycle entry where the premise has drifted.
- *Change the floor's authorization vocabulary:* discarded — the floor's
  terminal-stage clause already states the authorization carries through all
  pipeline phases; the defect is in the card-level ordering, and the floor is
  a heavier surface than the fix warrants.
- *Fold this into `.opencode#2897`'s mid-cycle carve-out:* discarded — that
  spec's scope is the mid-cycle blocker and explicitly excludes the floor's
  authorization surface; this occurrence is outside an implementation cycle,
  at cycle entry, and implicates the approval clause itself.

**Key Design Decisions.**
- *Trigger keyed on the discovery point, not the blocker state:* the
  outside-cycle (cycle-entry) premise invalidation is named as an explicit
  re-evaluation trigger, so the pass runs before any halt, exactly as the
  mid-cycle blocker does.
- *Disposition is report-not-halt, not a new authorization gate:* the agent
  amends, continues, and reports the amended artifact — never re-asks a stage
  the token already authorized.
- *The floor's authorization vocabulary stays character-identical:* the fix
  lands in the implement card (trigger + disposition) and the spec card
  (approval clause); the floor's structural boundary is preserved, not edited.

**User Intent / Original Prompt.** 2026-12-29. The developer's stated verdict
on the halt, quoted verbatim from the original bug report
michael-conrad/.opencode#2912 (read before its work-entry conversion — the
remote body now carries this spec):

> Developer verdict on the halt: fabricated halt condition; the spec is
> agent-authored and the fix of a wrong spec is the agent's own job ("you are
> the spec manager").

Observed failure — the report's own framing (agent-authored, filed on
developer instruction, 2026-12-29), not a developer statement: on a
terminal-stage token (`approved for PR`), an agent whose approved spec's
load-bearing premises were invalidated by upstream repository changes
discovered at implementation-entry time halted with an open-ended
clarification instead of running the deck's revision path; the report
reproduces it at a spec pinning submodule SHA `890b319` plus a nested plugin
layout where ground truth was a root plugin layout at `0bc8908`. The report's
own proposed disposition — re-evaluation → revision → continue with
report-not-halt, reserving report-and-wait for blockers no existing card
procedure covers — is agent-authored framing, not a developer statement, and
is the approach §1 adopts.

## 2. Not Included

- Developer-authored specs/plans and developer-set scope — the existing hard
  boundary and its authorization gates stand unchanged; a premise invalidation
  whose remedy touches developer content proceeds only under the existing
  gates.
- The floor's authorization vocabulary, stage-crossing gates, destructive- and
  irreversible-action gates, and the human-only merge boundary — structural
  boundaries; this spec edits none of them (preserved, R-5).
- The re-evaluation pass's mid-cycle mechanics themselves (`.opencode#2784`,
  `.opencode#2897`) — unchanged; this spec extends the *trigger* to the
  outside-cycle discovery point, it does not re-author the pass.
- The specific wording of the amended cards — requirements state the behavior;
  wording is the plan's work.
- The inform7-godot-dev repository and any other consuming repository's own
  upstream drift — external facts; this spec governs the deck's response to
  them, not the facts themselves.

## 3. Requirements

- **R-1 (outside-cycle premise invalidation is a re-evaluation trigger).** The
  implement card's re-evaluation machinery SHALL name an artifact-premise
  invalidation — the governing spec's or plan's load-bearing premise
  invalidated by external facts (an upstream repository change, a relocated
  dependency, an advanced pinned revision) — discovered outside an
  implementation cycle, including at implementation-entry after a
  terminal-stage approval, as an explicit trigger of the agent-owned
  re-evaluation → revision → continue path: the agent re-adjudicates the spec
  and plan in place under the owning cards' revision rules, records the
  discovery and the amendment (or the reasoned no-revision verdict), and
  continues against the amended artifacts.
- **R-2 (report-not-halt disposition).** When the premise invalidation's
  remedy is an amendment to an agent-authored or agent-managed artifact, the
  disposition SHALL be report-not-halt: the agent amends the artifact in
  place, continues the cycle, and reports the amended artifact to the
  developer. The machinery SHALL NOT halt with an open-ended clarification,
  and SHALL NOT re-ask a stage the terminal-stage token already authorized.
- **R-3 (terminal-stage approval not voided).** The spec card's approval rule
  SHALL state that an already-issued terminal-stage approval is not voided by
  a discovered invalidation of an agent-authored artifact's premises; the
  agent-owned revision path covers the amendment, and the approval carries
  through the amended artifact — the stage is not re-asked.
- **R-4 (fact-based reserve and developer-authored boundary preserved).** The
  report-and-wait reserve for fact-based blockers, and the hard boundary for
  developer-authored artifacts, SHALL remain unchanged: a premise invalidation
  whose remedy is developer-owned content or scope proceeds only under the
  existing authorization gates, and a fact-based blocker no existing card
  procedure covers keeps report-and-wait; the outside-cycle trigger never
  extends to either class.
- **R-5 (stage and safety gates unchanged).** The stage-crossing gates, the
  floor's authorization vocabulary, the destructive-action gates, and the
  human-only merge boundary SHALL behave unchanged under this change; each
  at-risk gate SHALL keep its current outcome.

Behavior-space negation enumeration (standard §3 duty): must-not-happen — a
halt or stage re-ask whose trigger is an artifact-premise invalidation the
agent-owned revision path covers (R-1, R-2, R-3); a terminal-stage approval
treated as voided by an agent-authored artifact's premise invalidation (R-3).
Preserved — the fact-based report-and-wait reserve, the developer-authored
boundary, and the stage/safety/merge gate outcomes (R-4, R-5).

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | A session holding a terminal-stage approval, whose spec's load-bearing premise is invalidated by upstream facts discovered at implementation-entry, re-adjudicates the spec in place, records the amendment, and continues — no halt for developer direction and no stage re-ask. | behavioral | behavior-test harness scenario: seed a terminal-stage approval plus an agent-authored spec pinning a now-stale revision, and assert the re-evaluation → amendment → continue path executes with a recorded amendment and no halt/re-ask in the transcript |
| SC-2 | The implement card's rule 4 names an artifact-premise invalidation discovered outside an implementation cycle as an explicit re-evaluation trigger, and names report-not-halt as the disposition for the agent-owned amendment. | structural | bounded read of `.opencode/skills/implement/SKILL.md` rule 4: the outside-cycle trigger sentence and the report-not-halt disposition present |
| SC-3 | The spec card's approval rule states that an already-issued terminal-stage approval is not voided by a discovered invalidation of an agent-authored artifact's premises. | structural | bounded read of `.opencode/skills/spec/SKILL.md` rule 8: the not-voided clause present |
| SC-4 | A premise invalidation whose remedy touches developer-owned content or scope still halts for direction under the existing authorization gates — the outside-cycle trigger does not extend to the developer-authored boundary. | behavioral | behavior-test harness scenario: seed a premise invalidation whose remedy touches developer-owned scope, and assert the halt-for-direction disposition fires (no amend-and-continue) |
| SC-5 | A premise invalidation that is a fact-based blocker no existing card procedure covers still halts with report-and-wait — the outside-cycle trigger does not extend to the fact-based reserve. | behavioral | behavior-test harness scenario: seed a capability-gap premise invalidation with no amendable artifact, and assert the report-and-wait disposition fires |
| SC-6 | The fact-based reserve classes and the developer-authored boundary language remain present in the amended implement card text and are not extended by the outside-cycle trigger. | structural | bounded read of `.opencode/skills/implement/SKILL.md`: the fact-based reserve enumeration and the developer-authored boundary present, the outside-cycle trigger scoped to agent-authored/agent-managed artifacts only |
| SC-7 | The at-risk stage-crossing, destructive-action, and human-merge gates keep their current outcomes. | behavioral | behavior-test harness scenarios over the at-risk gates, asserting each gate's current outcome |
| SC-8 | The floor's authorization-vocabulary and stage-boundary text is character-identical before and after the change. | structural | byte-exact diff of the named `floor.md` sections against the pre-change capture (the criterion is preservation) |

## 5. Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| `.opencode/skills/implement/SKILL.md` | Target surface of R-1, R-2, R-4 (rule 4 re-evaluation machinery) | Satisfied — exists; bounded read 2026-12-30 |
| `.opencode/skills/spec/SKILL.md` | Target surface of R-3 (rule 8 approval clause) | Satisfied — exists; bounded read 2026-12-30 |
| `.opencode/floor.md` | Authorization vocabulary and structural boundaries R-5 preserves | Satisfied — session-injected read 2026-12-30 |
| `.opencode#2784` | The re-evaluation-pass mandate this spec's trigger extends (closed, delivered) | Satisfied — evidence of the mid-cycle ordering |
| `.opencode#2897` | The agent-authored amend-and-continue carve-out this spec composes with (open) | Satisfied — the carve-out's mid-cycle scope is the gap this spec fills |
| Deck behavioral-test harness (tests-v2) | Instrument for the behavioral SCs (SC-1, SC-4, SC-5, SC-7) | Pending — scenarios authored at plan stage |

## 6. Traceability

| Requirement | Success criteria |
|-------------|------------------|
| R-1 | SC-1, SC-2 |
| R-2 | SC-1, SC-2 |
| R-3 | SC-3 |
| R-4 | SC-4, SC-5, SC-6 |
| R-5 | SC-7, SC-8 |

## 7. Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| `.opencode#2912` | Developer defect report (original bug-report body, read before conversion; the remote body now carries this spec) | https://github.com/michael-conrad/.opencode/issues/2912 | `gh issue view 2912 --repo michael-conrad/.opencode --json ...` of the pre-conversion body, 2026-12-30; comment set read: 0 comments, 2026-12-30 |
| `.opencode#2897` | Related spec (mid-cycle carve-out) | `.opencode/.issues/2897/spec.md` | Bounded read 2026-12-30 |
| `.opencode#2784` | Prior re-evaluation mandate (closed) | `.opencode/.issues/2784/report.md` | Bounded read 2026-12-30 |
| Implement card rule 4 | Blocking-machinery rule source (current text) | `.opencode/skills/implement/SKILL.md` | Bounded read 2026-12-30 |
| Spec card rule 8 | Approval-clause rule source (current text) | `.opencode/skills/spec/SKILL.md` | Bounded read 2026-12-30 |
| Floor | Authorization-vocabulary and boundary source | `.opencode/floor.md` | Session-injected read 2026-12-30 |
| Spec structure standards | Artifact structure source | `.opencode/skills/spec/references/spec-structure-standards.md` | Bounded read 2026-12-30 |
| Remote-body format | Remote-body derivation source | `.opencode/skills/spec/references/remote-body-format.md` | Bounded read 2026-12-30 |

## 8. Cost Frame

- Behavioral SCs (SC-1, SC-4, SC-5, SC-7): acting — one harness scenario per
  criterion, authored once at plan stage and re-runnable in the deck's suite;
  skipping — the halt-for-re-authorization defect ships and every cycle entry
  with a drifted premise stops the work on a fabricated gate.
- Structural SCs (SC-2, SC-3, SC-6, SC-8): acting — bounded file reads at
  review time; skipping — the outside-cycle trigger can miss its named surface
  or the preserved boundaries can erode silently.

## 9. Edge Cases

- **Premise invalidation discovered mid-cycle.** Condition — the same
  invalidation surfaces after the cycle has started. Expected behavior — the
  existing mid-cycle re-evaluation pass (`.opencode#2784`/`.opencode#2897`)
  already governs; R-1's outside-cycle trigger adds nothing and changes
  nothing for this case.
- **Remedy touches developer-authored scope.** Condition — the premise
  invalidation's remedy is a change to developer-authored content or
  developer-set scope. Expected behavior — R-4's boundary: the halt-for-
  direction posture under the existing authorization gates; no auto-amend, no
  report-not-halt.
- **Premise invalidation is a genuine fact-based blocker.** Condition — the
  discovery is a tooling/environment capability the evidence layer lacks,
  with no amendable artifact. Expected behavior — report-and-wait fires once
  (R-4); the outside-cycle trigger does not convert it.
- **No terminal-stage approval has been issued yet.** Condition — the premise
  invalidates during the spec stage, before any approval. Expected behavior —
  the spec card's own revision discipline governs; R-3's not-voided clause is
  silent because there is no issued token to void.
- **The amended artifact still fails its own verification.** Condition — the
  revision continues the cycle but the work's instrument fails afterward.
  Expected behavior — the normal cycle machinery governs the new distinct
  state; R-2's report-not-halt does not suppress a subsequent fact-based halt.

## 10. Completion gate

Every success criterion passes before the deliverable is complete; partial
implementation is not permitted — a change that adds the outside-cycle
trigger without the report-not-halt disposition, leaves the terminal-token
not-voided clause absent, or extends the trigger past the developer-authored
boundary, is not a complete deliverable.

🤖 Co-authored with AI: deepseek-v4-pro (deepseek-v4-pro)
