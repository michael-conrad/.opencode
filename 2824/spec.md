# Spec — developer-provided bare `#NNN` binds to the session's root repo — issues routing + floor target-scoping rule — .opencode#2824

**Issue:** michael-conrad/.opencode#2824 (converted in place from the bug report via the issues card's work-entry conversion, .opencode#2707, 2026-12-09)

## Intent and Executive Summary

1. **Problem Statement** — A developer work entry in bare form (`triage #12`, 2026-12-07, consuming session rooted at `/home/michael/git/rss`) did not bind to any repository: the deck's routing rules mandated only the qualified `repo#N` form, the tool rejected bare numbers outright, and no rule bound a bare `#NNN` to the session's root repo. The agent enumerated six `#12` candidates across a 12-repo family (five submodule local stores, one remote-only root-tracker record) and halted for clarification instead of triaging. The developer re-stated the binding by hand and stated the norm directly. Standing bare-form entries on root-repo issues (`triage #12`, `show #7`, …) stall the same way on every recurrence.

2. **Root Cause / Motivation** — The deck's reference-qualification work (.opencode#2319) mandates qualified `owner/repo#NNN` references in agent-authored references and carries no rule for the developer-provided bare case; the floor's target-entity scoping fixes target sets from session-init enumeration and authorization tokens but assigns nothing to an unqualified issue number, so a bare `#NNN` fell through to the ambiguous-scope-word halt. Per-repo numbering (each store's `#12` is a distinct record) makes a bare number genuinely ambiguous across stores — unless bound, and the only binding fact the deck owns for it is the developer's working position: the session's `project_root`. The zero-repo floor (.opencode#2739) fixed the no-fixed-candidate edge; the always-fixed root candidate received no analog.

3. **Approach Chosen** — Encode the binding on the two surfaces the record names, at the layer that knows the provenance (the agent reading the developer's utterance): the issues card §1 routing rule states the root-binding disposition; the floor's target-entity scoping paragraph states the fixed-target fact and the halt's residual case. The agent executing a developer-provided bare `#NNN` resolves it to the session's `project_root` repository and invokes the tools with the root-qualified form; the tool's qualified-only interface is untouched. Card rule authored through the deck-governance (skill-creator) gate and the deck repo's PR process.

4. **Alternatives Considered & Why Discarded** —
   - *Tool-side root default:* make `local-issues` resolve a bare-number argument against the session root (PROJECT_DIR). Discarded: the tool sees the argument bytes after binding, not the utterance provenance — it cannot distinguish a developer-provided bare number from an agent-derived one (stale notes, copied snippets), so a root default would silently bind agent-derived bare numbers and weaken the qualified-form guard the tool's rejection provides. The qualifier-list rejection delivered by `.opencode#1098` and `opencode-config#183` stays the designed failure mode for agent-constructed calls.
   - *Halt-and-clarify retained as-is:* Discarded — the developer stated the norm directly on 2026-12-07 in the observed session; the halt re-fires on every bare work entry and cost a full-family enumeration before any triage work started.
   - *Card-only fix (no floor edit):* Discarded — target binding happens in every session shape, including ones where issue work has not yet been routed to the issues card; the floor is the always-injected surface and must carry the fixed-target statement itself.

5. **Key Design Decisions** —
   - (a) The binding actor is the agent: provenance is knowable only at the utterance boundary; the tool stays a strict backstop. Tradeoff: an agent that neglects to bind fails loudly (qualifier list), never silently binds to the wrong store.
   - (b) A not-found answer on the root surfaces is an answer: the agent reports it and proceeds per the entry's own rules — a bare `#NNN` is never re-routed to a sibling store and the ambiguity halt never fires on it. Tradeoff: a bare number that the developer "probably" meant for a submodule resolves nowhere until the developer names that store; correctness over convenience, matchable via explicit qualified form.

6. **User Intent / Original Prompt** — Verbatim, dated:
   - "triage .opencode#2824" (developer dispatch opening this triage session, 2026-12-09).
   - The developer's stated norm as recorded in the converted report: "**Per the developer's stated norm (2026-12-07): the agent uses the bare form `#NNN` when it is provided as being for the root repo** — a bare `#NNN` from the developer binds to the session's `project_root` repository: its local issue store when a record exists there, and its remote tracker when the root store has no local record for that number (mirror-repair path). The clarification halt fires only when the root binding cannot resolve. Bare `#NNN` never routes to a submodule's store on the deck's own initiative."
   - Observed failure ground: the 2026-12-07 session at `/home/michael/git/rss` (`triage #12` → six-candidate enumeration + clarification halt; the qualified fallback read returned the root tracker's remote-only `rss#12`, confirming the root-tracker path is where the binding should have landed).

## Not Included

- The authorization vocabulary's token-recognition doctrine (.opencode#2740's closed-set token precedence) — the verb of a work entry and the token recognition rules are unchanged; only the target binding of a bare issue-number reference is in scope.
- `local-issues` tool behavior — the qualified-form interface, the bare-number rejection with qualifier list, and the bare-number resolver in list/search paths are unchanged (see R-3).
- The agent-authored qualified-reference mandate (.opencode#2319) — agent output references stay qualified; the new rule carves the developer-provided input case only.
- session-init's repo-table and enumeration mechanics — unchanged: the new binding reads the root repo from session-init's existing output and demands no amendment to it.
- Deck-governance process changes — authoring proceeds through the existing skill-creator gate and PR process.
- Git/GitHub remote-API behavior and PR/merge surfaces — untouched.

## Requirements

- **R-1:** The issues card §1 routing rule SHALL state that a bare `#NNN` issue reference supplied by the developer binds to the session's `project_root` repository: the agent executing that entry SHALL resolve the request against the root repo's local issue store when the store exists and holds a record for that number, and against the root repo's remote tracker (its mirror-repair path, the issues card §7 machinery) when the root store has no local record for that number. The agent SHALL NOT route a developer-provided bare `#NNN` to a submodule's store on the deck's own initiative, and SHALL report a not-found answer on the root surfaces as an answer rather than halting it as ambiguity or enumerating sibling stores.
- **R-2:** The floor's target-entity scoping paragraph SHALL state that a bare `#NNN` issue reference supplied by the developer fixes the target set to the session's root repo — the ambiguous-scope-word halt does not fire on it — and that the halt's only remaining case for such a reference is the session's root repo not being fixed by session context (the zero-repo-floor case, .opencode#2739).
- **R-3:** The routing-rule and floor statements SHALL preserve the tool's current interface facts: the qualified `repo#N` argument form on every command that takes a number, the bare-number rejection with the qualifier list, and no root default inside the tool. The statements SHALL name no per-root facts — no owner or repo name, no store path — and SHALL bind through session context (`project_root`) wording only.

## Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | The card §1 routing rule states the root-binding disposition carrying all four elements: (i) root binding via `project_root`; (ii) root store first, root tracker mirror-repair path when the root store lacks the record; (iii) no routing to a submodule's store on the deck's own initiative; (iv) not-found on root surfaces is an answer, not an ambiguity halt. | Structural | Read `skills/issues/SKILL.md` §1 at trunk; grep the §1 rule text for each element's operative wording; absence of any element is a FAIL. |
| SC-2 | The floor's target-entity scoping paragraph states the bare-number fixed-target sentence and its residual halt case, worded consistently with the zero-repo floor (.opencode#2739) and the existing `project_root` clause. | Structural | Read `floor.md` (target-entity scoping) at trunk; grep for the bare-number sentence and the residual-case wording; cross-read the zero-repo-floor sentence for consistency. |
| SC-3 | The new rule statements carry no per-root facts: no owner/repo name, no store path, no hardcoded qualifier — binding wording runs through `project_root`/session context only. | Structural | Grep the edited §1 and floor passages for repository-name and path literals; any hit is a FAIL. |
| SC-4 | The tool's bare-number rejection and qualified-form interface are unchanged: `.opencode/tools/local-issues`, the issues card's CLI references, and the CLI reference document carry no tool-behavior edits. | Structural | `git diff` scope over the change's PR: no hunks in `.opencode/tools/local-issues`; grep the CLI reference and tool `--help` text for the unchanged rejection wording. |
| SC-5 | In a consuming session whose session-init enumerates a root repo with registered store-host submodules, a developer work entry in bare form (`triage #N`) executes against the root repo's local store when it holds a record for `#N` — the executed read names the root-qualified form, and no candidate enumeration of sibling stores and no ambiguity halt occurs before the read. | Behavioral | tests-v2 behavioral-harness scenario (GitBucket container, root store carrying `#N` plus at least one submodule store carrying its own `#N`); session evidence shows the executed root-qualified read and absence of a pre-action halt or submodule read. |
| SC-6 | In the same session shape, when the root store has no record for `#N` and the root tracker carries it, the executed path is the root tracker read with the mirror-repair registration on the root store (issues card §7 machinery at the root repo) — no sibling-store enumeration. | Behavioral | tests-v2 behavioral-harness scenario (root store lacking `#N`, root tracker holding it); session evidence shows root tracker read + root-store registration, and no submodule read. |

## Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| `.opencode` trunk tip (6c9ca42, synced 2026-12-09) | Holds the defect surfaces the requirements name — the rules are authored there | Satisfied (freshness sync executed 2026-12-09) |
| tests-v2 behavioral harness (GitBucket container provisioning, behavioral-testing card) | Executing SC-5/SC-6 instruments requires the harness | Satisfied (framework present; per-SC runtime cost in Cost Frame) |
| Issues card §7 mirror-repair + registration-on-demand machinery | SC-6's expected path reuses it; the routing rule references it | Satisfied (delivered, on trunk) |
| Developer approval gate before plan | The spec waits for the developer's authorization | Pending |

## Traceability

| Requirement | Success criteria |
|-------------|------------------|
| R-1 | SC-1, SC-3, SC-5, SC-6 |
| R-2 | SC-2, SC-3 |
| R-3 | SC-4 |

Every requirement traces to at least one SC; every SC traces to at least one requirement; no orphan rows. The plan-to-SC mapping lives in the plan artifact; this table carries no implementation state.

## Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| Converted bug report (developer's stated norm + observed failure + session evidence) | Issue record | michael-conrad/.opencode#2824 (remote body; local mirror `.opencode/.issues/2824/`) | Read via `gh issue view`, 2026-12-09 |
| Issues card §1 routing rule | Deck rule | `.opencode/skills/issues/SKILL.md` §1 | Read at trunk 6c9ca42, 2026-12-09 (grep output captured) |
| Floor target-entity scoping + zero-repo floor | Deck rule | `.opencode/floor.md` | Read at trunk 6c9ca42, 2026-12-09 |
| Tool bare-number parsing and rejection | Tool source | `.opencode/tools/local-issues` L1534–1547, L1582–1584 | Read, 2026-12-09 (defect locus confirmed live) |
| Search-before-filing sweep (store + tracker, no covering open spec) | Store search | terms: `bare`, `root repo`, `project_root`, `target-entity`, `bind`, `unqualified`, `qualifier`, `ambiguous scope`, `clarification halt`; full open-record title sweep | Executed 2026-12-09; adjacent records .opencode#2730, #2739, #2740, #944, #2319 title-verified via the search output, and #2730/#2739/#2740 record bodies read — none covers this requirement |
| Pre-triage freshness gate | Git sync | root `opencode-config` + submodule `.opencode` pulled to remote trunk tips | Executed 2026-12-09; submodule checkout at its own origin/main (6c9ca42); recorded pointer drift (parent gitlink ≠ submodule tip) noted in triage grounds |

## Cost Frame

- SC-1–SC-4: Acting — minutes of grep/read at trunk plus a diff-scope check. Skipping — the rule ships misworded or contradicts an untouched surface; each recurrence of the stall on a misworded rule costs a full clarification round-trip with the developer.
- SC-5/SC-6: Acting — harness container provisioning plus the scenario run (minutes to tens of minutes per the harness's normal runtime). Skipping — the highest-risk clause (no-submodule-initiative; not-found-is-answer) ships unverified: exactly the runtime shape misread in the observed failure, where content checks alone said "the rule is present" while the agent still enumerated six candidates.

## Edge Cases

| Condition | Expected behavior | Resolution |
|-----------|-------------------|------------|
| Root surfaces lack the number entirely (`triage #N` with no root-store record and no root-tracker issue) | The agent reports the not-found answer; no sibling-store enumeration, no ambiguity halt. | The entry cannot proceed: the agent reports and holds (ordinary cannot-proceed report). |
| Several submodule stores and the root store all carry that number (the observed `#12` shape) | The root store record serves the entry; submodule stores untouched. | No halt — the binding resolves to root; the entry proceeds. |
| Root repo is a pull-only repository (holds no local store, .opencode#2667) | Only the root tracker path exists; the store-first clause reads on the store where the store exists, never inventing one. | The entry proceeds on the root tracker path. |
| Dispatch prompt (sub-agent) carries a bare `#NNN` | The dispatch prompt is the developer's statement for that session; the root binding applies on its `project_root`; an explicit store reference inside the prompt wins. | The entry proceeds on the dispatch's root repo (or the explicitly named store). |
| Developer explicitly names another store (`triage the `x/y#12` record in the NewsRxUI store`) | Unchanged: explicit developer naming wins over the default binding. | The new rule governs bare references only; no conversion of the entry's target. |
| Sub-agent session with no session-init (no fixed `project_root`) | The binding cannot resolve: the halt's residual case (R-2). | The agent halts per the standing formula. |

## Completion gate

Every success criterion passes through its stated instrument before the deliverable is complete; partial implementation is not permitted. The loop history lives in this issue's validation record (`.issues/2824/audit/validation.yaml`) and in no other section of this artifact.

---

🤖 OpenCode (glm-5.3-flash) 📝 updated — spec authored in place from the bug report via the issues card's work-entry conversion (.opencode#2707), 2026-12-09.
