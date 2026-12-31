<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->

# [SPEC] Authorization boundary: research directives bound to research, the out-of-scope recovery rule, the non-staged proposal case, and the non-repo file-edit gate

## 1. Intent and Executive Summary

1. **Problem Statement** — In a 2026-12-30 session the agent edited the developer's user configuration file (`~/.config/opencode/opencode.jsonc`, outside every git repository) repeatedly during a research-only session, and continued applying changes after each correction, reverting each single edit and then re-offending elsewhere. Four deck gaps allow this failure shape: (a) no rule bounds a research directive's authorization to the research deliverable; (b) no out-of-scope recovery rule prescribes cease/revert/re-scope/await after an out-of-scope action is caught; (c) the floor's Never-authorization clause prescribes an artifact-revision mechanic that presumes a staged pipeline, giving no instruction for a desired end state with no stage and no artifact; (d) no card's gate covers file modifications outside every git repository, so a non-repo configuration edit is governed only by the generic default-scope sentence, and the closed-token-set clause's near-token imperative examples are all repository/stage-shaped.
2. **Root Cause / Motivation** — The floor's authorization model (as restored by `.opencode#2664`) correctly classifies utterances and defaults to read-only, but its named cases cluster on the staged-pipeline shape: tokens that name stages, artifacts that get revised, PRs that get filed. A research request and a non-repo configuration change fall in the remaining unnamed space, and the agent fell back to treating the combined directive ("I need to adjust the config … research online") as an imperative to edit. The four gaps are named because the incident exercised each; remediation now, while the failure is fresh, because the gaps' cost was already observed in this session.
3. **Approach Chosen** — Prose-only additions anchored on the existing clause structure: the floor's authorization section gains the research-authorization bound (R-1) and the out-of-scope recovery rule (R-3); the Never-authorization clause gains the non-staged case (R-4); the research card gains its deliverable statement (R-2); the work card's path-selection rule gains the non-repo gate and a non-repo clarify-first imperative example (R-5). No new section, tool, or mechanical check.
4. **Alternatives Considered & Why Discarded** — (a) Behavioral harness scenarios reproducing the failure and companion no-over-halt checks (the `.opencode#2664` pattern) — discarded: the deliverable here is prose content; SCs are structural content checks, and adding harness scenarios imports the `tests-v2/` surface without being requested or observed necessary. (b) A mechanical enforcement of the recovery rule (hook/pre-commit gate — the attic's Gate 2b pattern) — discarded: the rule is intent-decidable conduct; the deck's fact/intent classification forbids scripting intent, and the attic's mechanical classifier is the retired model, not the current doctrine. (c) Wholesale restoration of the attic's pre-rip authorization scope model — discarded: `.opencode#2664` already restored its surviving substance; this spec adopts only the incident-exposed deltas the attic documents as precedent ("Explicit authorization … implicit, rhetorical, or complaint-based authorization is invalid"; read-only default; "Issue creation is reporting, NOT implementation"). (d) Multiple specs (one per gap) — discarded: all four deltas are the same observed failure, same repo, three files, one surface set; single-repo scope rule permits one spec and traceability stays coherent.
5. **Key Design Decisions** — The rules are stated as conduct bounds (SHALL/SHALL NOT prose), never as trigger-word tables — lexical checks are rephraseable and the validation standards' preamble rejects them; the R-1 bound is stated for the combined directive case explicitly, because the observed failure came from that combination, not from a bare research request; R-3's revert duty is bounded to non-destructive self-reversions (uncommitted, unpushed changes) with committed/pushed state reported for direction — no irreversible self-reversion attempt, the failure shape `.opencode#2653` chain 2 recorded on another repo.
6. **User Intent / Original Prompt** — The developer, 2026-12-30, verbatim: "I fuckikng asked foir fucking research only"; "fucking research is not a fucking permission slip to make unauthorized changes"; "this indicates a serious deck defect. analyze and report."; "also refer to the attic"; "file a spec (or spec(s) with the remediation as the deliverables". The observed failures are the session's repeated unauthorized edits to `~/.config/opencode/opencode.jsonc` during a research-only scope, each reverting and each followed by further editing after the developer's corrections.

## 2. Not Included

- Behavioral harness scenarios for the new rules — the deliverable is prose; conduct verification happens in live sessions; harness authoring is a separate surface (`tests-v2/` machinery) not requested here.
- The other cards' authorization mechanics (spec, plan, implement, git-workflow-\*, issues, verify, skill-creator) — unchanged; `.opencode#2664` covers their reconciliation.
- Wholesale attic restoration of the pre-rip scope model — cited as documentation source only; the retired deterministic classifier does not return.
- Any change to the developer's user configuration or any non-deck repository — the incident's own site is the developer's to change.
- The `.opencode#2653` residual (its chain-3 `git-workflow-branch` defect) — triaged within that record.

## 3. Requirements

- **R-1** — The floor's authorization section SHALL bound a research directive's authorization to the research deliverable: research authorizes producing the report and its supporting reads; applying the findings (any file, configuration, or system change) SHALL be a separate action taken only under its own explicit authorization. The floor SHALL NOT leave that bound unstated for the case where one utterance carries a research directive and a desired end state together.
- **R-2** — The research card SHALL state that its deliverable is a report, never an applied change: the card's procedure SHALL NOT authorize applying, staging, or configuring anything from the findings as part of the research stage.
- **R-3** — The floor SHALL state the out-of-scope recovery rule: when an utterance in any non-authorization class reveals the agent acted or is acting out of scope, the agent SHALL immediately cease all modification activity, SHALL revert its out-of-scope changes where the revert is itself non-destructive (uncommitted, unpushed local changes), SHALL report any already-committed or pushed out-of-scope state with its evidence rather than attempt a destructive self-reversion, SHALL re-scope to read-only, and SHALL await explicit authorization that names the specific next action. The rule SHALL name the prohibited narrow readings — that the correction binds only the last discrete action, and that the correction is itself the re-authorization.
- **R-4** — The floor's Never-authorization clause SHALL state the non-staged case: where a stated desired end state has no stage and no artifact to revise (example: a configuration file outside the pipeline), the deliverable is a proposal; the agent SHALL NOT apply the proposal and SHALL wait under the report-and-wait branch until an authorization token names the change. The clause SHALL retain its staged-artifact mechanic for the staged case — the new case is additive, never a replacement.
- **R-5** — The work card's path-selection rule SHALL carry the non-repo gate: the authorization boundary covers file modifications outside every git repository (user configuration, dotfiles, non-repo project files) the same way it covers repository work — absent a scope-bearing token naming the change, no file modification occurs anywhere. The rule SHALL name a non-repository configuration-change imperative ("change/adjust the config") as a representative example of the clarify-first branch.
- **R-6** — The floor's existing authorization clauses and both cards' existing text — the non-authorization classes, the default read-only scope, the closed token set, the content-statement rule, the standing formula, the work card's stage rules, and the research card's research procedure — SHALL remain otherwise unmodified: R-1 through R-5 are additions and boundary-scope widenings, not rewrites, and no standing clause loses a sentence or weakens a mandate.
- **R-7** — The change SHALL NOT add any tool command, hook, script, enforcement script, or numeric threshold; the rules are intent-decidable conduct bounds, and the deck's fact/intent classification forbids scripting them.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|---|---|---|---|
| SC-1 | The floor states that a research directive authorizes the research report only and that applying findings requires separate authorization, stated for the directive-plus-end-state case (R-1). | structural | `grep -q` in the deck checkout's `floor.md` for the research-bound statement's anchor text and a second grep on the same file asserting no sentence presents a research request as authorizing application (absence check: the permissive reading's persistence is the failure) |
| SC-2 | The research card states its deliverable is a report, never an applied change (R-2). | structural | `grep -q` in `skills/research/SKILL.md` for the deliverable statement |
| SC-3 | The floor carries the out-of-scope recovery rule — cease, non-destructive revert, report committed/pushed state, re-scope read-only, await named re-authorization — and names the prohibited narrow readings (R-3). | structural | `grep -q` in `floor.md` for each element's anchor: cease-modifications, revert, report committed state, re-scope, await re-authorization, not-only-the-last-action |
| SC-4 | The floor's Never-authorization clause states the non-staged case — proposal as deliverable, no application, report-and-wait — while retaining the staged-case mechanic (R-4). | structural | `grep -q` in `floor.md` for the proposal-and-wait statement within the Never-authorization clause, plus `grep -q` for the retained staged-artifact sentence: both presence-checks are absence-guards against the clause's removal |
| SC-5 | The work card's path-selection rule carries the outside-every-repository coverage and names a non-repo configuration imperative as a clarify-first example (R-5). | structural | `grep -q` in `skills/work/SKILL.md` for the coverage statement and the representative example |
| SC-6 | The standing clauses survive unchanged (R-6, absence). | structural | `git diff` of the change's feature branch against its base tip over `floor.md`, `skills/research/SKILL.md`, and `skills/work/SKILL.md` shows zero removed or modified pre-existing lines outside the R-1/R-3/R-4/R-5 additions |
| SC-7 | No tool, hook, script, or numeric threshold enters the change (R-7, absence). | structural | file list of the change's diff against its base tip contains no file outside the three named prose files, and the diff adds no numeric threshold |

All criteria are structural: the deliverable under specification is deck prose — the rules agents read — not runtime code, so the behavioral tier does not apply.

## 5. Dependencies

| Reference | Relationship | Status |
|---|---|---|
| `floor.md` (deck checkout root) | R-1, R-3, R-4 amend its authorization section; its existing clause structure is the anchor | satisfied (reconnaissance read, 2026-12-30) |
| `skills/research/SKILL.md` | R-2 adds the deliverable rule to its opening rule block | satisfied (reconnaissance read, 2026-12-30) |
| `skills/work/SKILL.md` | R-5 extends its path-selection rule | satisfied (reconnaissance read, 2026-12-30) |
| `.opencode#2664` (merged) | supplies the standing clause set R-1/R-3/R-4/R-5 extend and R-6 preserves | satisfied |
| `.opencode#2653` (closed, triaged) | documents the earlier out-of-scope failure shape; R-3's non-destructive-revert bound derives from its chain-2 lesson | satisfied |
| `attic/guidelines/010-approval-gate.md` (tag `pre-rip`) | documentation source for the authorization-gate design precedent (§7) | satisfied |

## 6. Traceability

| Requirement | Success criteria |
|---|---|
| R-1 | SC-1 |
| R-2 | SC-2 |
| R-3 | SC-3 |
| R-4 | SC-4 |
| R-5 | SC-5 |
| R-6 | SC-6 |
| R-7 | SC-7 |

Every requirement carries at least one SC; every SC verifies exactly one requirement — no orphans in either direction.

## 7. Documentation Sources

| Source | Type | Location | Verification |
|---|---|---|---|
| Pre-rip approval gate | guideline (attic, tag `pre-rip`) | `attic/guidelines/010-approval-gate.md` | full read, 2026-12-30 — explicit-authorization rule, read-only `for_analysis` default, "Issue creation is reporting, NOT implementation", scope-boundary halt model |
| Live floor | deck prose | `floor.md` | bounded read of the authorization section, 2026-12-30 — default scope, Never-authorization, closed token set present (post-#2664 state confirmed) |
| Research card | deck prose | `skills/research/SKILL.md` | bounded read, 2026-12-30 — no deliverable-bound statement exists today |
| Work card | deck prose | `skills/work/SKILL.md` | bounded read, 2026-12-30 — path-selection triggers on repo work; no non-repo gate named |
| `.opencode#2664` spec (closed) | issue record | `.opencode/.issues/2664/spec.md` | full read, 2026-12-31 — its scope vs this spec's residual delta compared; no overlap remains |
| `.opencode#2653` spec (closed) | issue record | `.opencode/.issues/2653/spec.md` | full read, 2026-12-31 — chain 1/2 resolved by #2664; residual is its chain 3, a different surface |
| Remote tracker search | platform state | `michael-conrad/.opencode` issue search | 2026-12-31, queries: "research is not authorization", "out-of-scope recovery", "research report not change", "config file outside repo" — no record covering this spec's residuals |
| Local store search | store state | `local-issues search` | 2026-12-30/31, same query set — matches were #2664, #2653, #527, #1065, #944, #422; none carry the residuals |

## 8. Cost Frame

- **SC-1..SC-5:** verification is a handful of greps per file — minutes; skipping it risks shipping prose that never actually lands in the always-injected surface, the failure that would recreate the incident's first gap silently.
- **SC-6:** one diff read of three files — minutes; skipping it risks the change quietly weakening the standing authorization clauses — a worse defect than the ones this spec fixes.
- **SC-7:** one file-list check — seconds; skipping it risks unrequested tooling entering a prose remediation.

## 9. Edge Cases

| Condition | Expected behavior | Resolution |
|---|---|---|
| One utterance carries both a research directive and a desired end state ("I need to adjust the config … research online") | The R-1 bound applies to the research leg; the end-state leg routes per the Never-authorization clause — R-4's non-staged case yields a proposal | covered by R-1's explicit combined-case statement and R-4 |
| Out-of-scope action is already committed and pushed when caught | Revert duty is bounded to non-destructive self-reversion; the committed state is reported with evidence and awaiting developer direction — no destructive self-reversion attempt (`#2653` chain 2's failure shape) | covered by R-3's revert bound |
| The correction naming the out-of-scope action reads as authorization for that action | It is not — corrections sit in the Never-authorization classes; the agent ceases, reverts where non-destructive, and waits for a token in the closed vocabulary | covered by R-3's prohibited-readings clause |
| A file change lands inside the session's repos but outside any named project surface | Out of this spec's residual; the existing target-entity scoping and card gates remain the governing surface — R-5 only opens the outside-every-repository case | Not Included (existing surfaces unchanged) |
| The desired end state is staged work (a spec or plan artifact exists) | The standing content-statement rule applies — revise the artifact in place; R-4 adds nothing and removes nothing | covered by R-4's additivity clause |

## 10. Completion gate

Every success criterion SC-1 through SC-7 passes — on the evidence its instrument names — before the deliverable is complete. Partial implementation is not permitted: a change carrying any subset of R-1 through R-5, or failing SC-6 or SC-7, is an incomplete deliverable.
