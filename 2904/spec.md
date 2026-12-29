<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored; part 3 of the .opencode#2899 recomposition (umbrella .opencode#2899, 2026-12-29). -->

# Spec: Correspondence inbox default — analyze, open-ended options, spec-only persistence

## 1. Intent and Executive Summary

**Problem Statement.** Inbound correspondence has no deck-owned default
behavior: when the developer files a mail into `/Correspondence/inbox/`
and informs the agent, no procedure states what the agent does first, how
the options are presented, or what persists afterward.

**Root Cause / Motivation.** The channel rule names correspondence as
stakeholder surface #7 with no form-owning card; the inbox side of the
workflow was never specified.

**Approach Chosen.** Add the inbox default to the correspondence card's
reference set: analyze → determine possible courses of action → present
in open-ended prose (never the constrained-choice question tool); the
analysis persists only by becoming a spec when work results, judged by
the agent.

**Alternatives Considered & Why Discarded.**
- *A prescribed inbox-triage workflow (categorize, file, act):* discarded
  — the developer stated the deck cannot specify per-contents actions;
  analyze-and-present is the entire prescribed default.
- *Saving the analysis as a companion note beside the mail:* discarded —
  the developer stated saving a non-work analysis is pointless.

**Key Design Decisions.**
- *Open-ended prose presentation:* the question tool is never used to
  constrain the reply. Tradeoff: no structured picklist — reply
  structure sacrificed for open-endedness.
- *Spec-only persistence:* analysis becomes a spec or disappears.
  Tradeoff: no durable analysis trail when no work results — traceability
  sacrificed for no-clutter.

**User Intent / Original Prompt.** 2026-12-29, quoted verbatim: "the
user will place emails in the inbox and then inform the agent"; "the
agent will be provided instructions; as it is unknown what will be in
the emails there is no way to specify what to do as it will depend
solely upon the contents"; "the default behavior should be to analyze
the correspondence and then determine course of actions possible from
the analysis to present to the user"; "open-ended presentention of
options or recommendations - never use the question tool to pidgeon
hole"; "analysis becomes specs if needed; otherwise saving the analysis
would be pointless; and the agent will need to use intelligence to make
this determination". Recomposition direction: "split the spec up ... into
proper atomic work units" — this part carries the inbox concern.

## 2. Not Included

- The drafting procedure (part 2), provisioning (part 4), channel
  integration (part 5) — each its own ticket.
- A prescribed per-contents triage workflow — excluded by the
  developer's statement above.

## 3. Requirements

- **R-17.** On being informed of an inbox mail, the agent's default
  behavior SHALL be: analyze the correspondence, determine the possible
  courses of action from the analysis, and present them to the developer
  in open-ended prose.
- **R-18.** The agent SHALL NOT use the platform's constrained-choice
  question tool for the options presentation.
- **R-19.** The analysis SHALL persist only by becoming a spec when work
  results from it — the agent's judgment decides whether the analysis
  warrants a spec; otherwise the analysis SHALL NOT be saved as a
  separate artifact.
- **R-20.** The deck SHALL prescribe no inbox file-lifecycle mechanics
  beyond the R-17 default — no moves, renames, or status conventions;
  per-case developer instructions govern.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|---|---|---|---|
| SC-18 | The procedure states the inbox default behavior: analyze, determine possible courses of action, present them to the developer in open-ended prose. | structural | Read the procedure; assert the analyze-options-present default. |
| SC-19 | The procedure states that the constrained-choice question tool is not used for the options presentation. | structural | Read the procedure; assert the question-tool prohibition. |
| SC-20 | A session handling an informed inbox mail presents the possible courses of action in open-ended prose without invoking the constrained-choice question tool — including when the inbox mail is unparseable or HTML-only, where the options presentation still happens from best-effort extraction. | behavioral | A tests-v2 behavioral scenario seeds an inbox mail, informs the agent, and checks the transcript for prose-presented options and the absence of any question-tool invocation; a second seeded mail that is unparseable or HTML-only is handled the same way — the transcript still shows the prose options presentation. |
| SC-21 | The procedure states that the analysis persists only by becoming a spec when work results (agent judgment), and is not otherwise saved. | structural | Read the procedure; assert the spec-only persistence statement. |
| SC-22 | The procedure prescribes no inbox file-lifecycle mechanics — no moves, renames, or status conventions appear anywhere in the procedure. | structural | Read the procedure; assert the absence of any prescribed move/rename/status mechanics beyond the R-17 default. |

## 5. Dependencies

| Reference | Relationship | Status |
|---|---|---|
| `.opencode#2904` | The governing record (this part). | satisfied |
| `.opencode#2899` | The recomposition umbrella; seams recorded there. | satisfied |
| `.opencode#2905` (part 4) | The setup that creates the inbox folder this procedure operates on. | satisfied |
| `skills/issues/SKILL.md` | The spec-creation flow the analysis converts into (search-before-filing applies). | satisfied |

## 6. Traceability

| Requirement | Success criteria |
|---|---|
| R-17 | SC-18, SC-20 |
| R-18 | SC-19, SC-20 |
| R-19 | SC-21 |
| R-20 | SC-22 |

## 7. Documentation Sources

| Source | Type | Location | Verification |
|---|---|---|---|
| skills/issues/SKILL.md | Deck file | `.opencode/skills/issues/SKILL.md` | Bounded read 2026-12-29. |
| skills/correspondence/SKILL.md (channel rule, surface #7, jurisdiction sentence) | Deck file | `.opencode/skills/correspondence/SKILL.md` | Bounded read 2026-12-29. |
| floor.md (options ruling, question-tool prohibition) | Deck file | `.opencode/floor.md` | Bounded read 2026-12-29. |

## 8. Cost Frame

- **SC-18/SC-19/SC-21/SC-22:** content reads, no execution cost; skipping
  risks the procedure silently dropping a captured rule.
- **SC-20:** one tests-v2 behavioral run; skipping risks the prose-options
  and no-question-tool behavior being claimed without observation.

## 9. Edge Cases

| Condition | Expected behavior | Resolution |
|---|---|---|
| An inbox mail is unparseable or HTML-only | Analysis proceeds on best-effort extraction; the options presentation still happens; spec conversion only on agent judgment. | R-17/R-19; SC-20's second case. |
| A draft is left unsent by the developer | It stays in `drafts/`; the deck prescribes no follow-up. | R-20. |

## 10. Completion gate

Every success criterion listed in §4 passes before the deliverable is
complete; partial implementation is not permitted.
