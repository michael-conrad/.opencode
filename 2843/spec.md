# Deck: restore the artifact-creation in-chat report — executive summary, review link, status byline at feature-branch/PR/spec/plan creation

## Intent and Executive Summary

**Problem Statement.** When the agent creates a review-bound artifact — a feature branch, a PR, a spec, or a plan — the chat message that announces the creation to the developer carries no creation report: no executive summary, no review link, no status byline. All four artifact classes are review-bound surfaces; the reviewing developer either asks or hunts for what was produced. The observed instance (2026-12-16, this workspace): branch `2835-spec-operative-truth`, spec `.opencode/.issues/2835/spec.md`, and PR `michael-conrad/.opencode#2842` were created across one session whose completion report was a table — none of the three creation messages carried the pairing.

**Root Cause / Motivation.** A deck regression, dated. The pre-replacement deck ran a shared completion contract: 19 task files carried "Report executive summary in chat (always runs)" with a fixed format — `**Summary:**` (1–2 sentences, impact and stakeholder value) → `**Outcome:**` → URL **always last** → AI byline **as last element** — and mandatory verification steps (attic `skills/completion-core/completion-core.md` §4; e.g. attic `skills/git-workflow-pr/tasks/post-implementation.md` Steps 4/4.5; 19 task files at `5d5fd3a70`). The #2490 replacement deleted every occurrence in `6dbac1aed` (2026-10-04, stage 1: attic move + `prompts/default.txt` −222 lines) and installed the replacement cards without equivalents (`28b0c2385`, stage 2a); `git log -S "executive summary"` over the tracked tree confirms no post-rip commit re-added the format. The only restoration is a fragment: `reference/attribution.md` (#2805, `c6ce1af5f`) re-imported the status/icon table, yet no card operationalizes it — zero current `skills/` hits for a status-byline reporting duty. The report-time pairing died 2026-10-04 and the fragment was never wired.

**Approach Chosen.** Two-surface mechanism, single-sourced: (1) a new deck reference owns the report format — executive summary (1–2 sentences of what was created and its impact) → the review link where one exists → the status byline as the message's last element, in the attribution reference's byline form with its existing status/icon table; (2) the four owning skill cards each carry the bind — their own creation-moment trigger plus a canonical `Read [Text](path)` directive to the owner reference, no format restated. The report duty is chat-only.

**Alternatives Considered & Why Discarded.** (a) A floor.md clause binding the duty always-injected — discarded: the developer directed "repeat per skill card … and to not fatten up floor.md"; floor growth is the deck's admission concern and every creation moment loads its owning card anyway. (b) Restoring the full pre-rip always-runs completion contract (19-file "Report executive summary" across every workflow) — discarded: grounds for only the four named creation moments exist; restoring the broader class re-creates the duplication shape whose loss produced this regression, and the observed failure enumerates four surfaces exactly. (c) Binding the byline/status onto artifact surfaces (comments, issue bodies, PR footers) — discarded: the developer bounded the duty to chat ("strictly for ai agent chat … not for comments, issue bodies, narrative text"); artifact-side contracts survived the rip and stay untouched. (d) Scripted chat-report verification (the old deck's mandatory format checkpoints with auto-fix) — discarded: report presence and quality are judgment, the developer's standing ruling on script gates (.opencode#2670) governs; detection is a reading duty, never machinery. (e) Extending `reference/attribution.md` itself with the section — discarded: that file's charter is the single statement of byline and attribution convention; the report contract is broader than bylines and grows the file past its charter — a sibling reference pointing into the byline owner keeps both clean.

**Key Design Decisions.** (1) New reference `reference/artifact-creation-report.md` owns the format once; the four cards carry triggers + pointers only — the anti-loss lesson from the pre-rip 19-file duplication: format in one place, triggers traveling with the owners. (2) The byline is the message's *last* element and the review link precedes it — the old deck's ordering ("Executive summary present as first element … AI byline present as LAST element"), kept because the byline closing the message is what reads as a report signature. (3) Link-when-exists: a PR carries its URL; a branch carries its repo branch URL; spec and plan creations carry the `issues-data` store-record link (`local-issues url --artifacts` form) — the developer's "needed for review" framing decides which. (4) One chat message may announce several artifacts in a multi-creation cycle: each carries its summary and link, the byline closes the message once. (5) No enforcement machinery: the report's verification is a reader's check against the session's own chat record; card language states the bind, not a gate.

**User Intent / Original Prompt.**

- 2026-12-16, the directive that opened the item: "long standing regression, research attic and git history. the agent is supposed to provide a proper exec summary with link (when appropriate) and status byline when creating feature branches (needed for review), PRs (needed for review), Specs (needed for review), Plans (direct link to issues-data tracking which is needed for review). brainstorm a fix spec."
- 2026-12-16, the surface boundary: "this is strictly for ai agent chat and is not for comments, issue bodies, narrative text, etc. only for when communicating to the user via chat."
- 2026-12-16, the placement directive: "until you research the attic and git history, all questions are defective in premise." (questions deferred until the research return — recorded to date the design's evidence base)
- 2026-12-16, the placement directive: "ideally, it would be better to repeat per skill card via cf or otherwise and to not fatten up floor.md"
- 2026-12-16, the filing directive: "file spec based on your analysis to restore this in-chat behavior."

## Not Included

- No restoration of the pre-rip always-runs completion contract over every workflow class (implementation items, validation rounds, research, debugging) — only the four named creation moments are grounded in the directive.
- No byline/status restoration on remote comments, issue bodies, PR bodies, or validation records — chat surface only; artifact-side formats are other cards' property (the remote-body format's byline conformance `.opencode#2803` stands unchanged).
- No `floor.md` edit — the placement directive excludes it; the floor's existing Identity sentence stays the byline plumbing.
- No change to the attribution reference's byline contract, status/icon table (including no `🔄` entry), stamp rules, or the deck-tree no-stamps rule.
- No `work` card amendment — its reporting discipline (`.opencode#2789`) stands; the four card binds do not touch it.
- No script, gate, validator, or tool change — the chat report is judgment-verified, not machinery-verified.

## Requirements

- R-1. A new deck reference, `reference/artifact-creation-report.md`, SHALL own the artifact-creation chat-report format: at each artifact-creation moment the agent's chat message to the developer carries, in order, (a) an executive summary — 1–2 sentences naming what was created and its impact; (b) the review link where one exists — PR URL, repo branch URL for a branch, the `issues-data` store-record URL for a spec or plan; (c) the status byline as the message's last element, in the byline contract's form, its status resolved through the existing status/icon table. The section SHALL state the chat-only boundary: it governs chat messages to the developer only and adds no content duty on any artifact surface.
- R-2. The report duty SHALL bind at exactly four creation moments: feature-branch creation, PR creation, spec creation (the `issues` card's work-entry conversion is a spec-creation moment), and plan creation. Each moment's report is the chat announcement at the artifact's creation in that workflow.
- R-3. The duty SHALL be bound by the four owning cards, each carrying its creation-moment trigger plus a canonical `Read [Text](path)` directive to the R-1 reference — `skills/git-workflow-branch/SKILL.md` (feature-branch creation), `skills/git-workflow-pr/SKILL.md` (PR creation), `skills/spec/SKILL.md` (spec creation, including the work-entry conversion), `skills/plan/SKILL.md` (plan creation) — with no card restating the format.
- R-4 (behavior-space negation). The change SHALL NOT add a content requirement to any artifact surface: comments, issue bodies, PR bodies, artifact prose, and validation records keep their existing contracts — the forbidden state is any changed passage imposing artifact-side content under the report duty.
- R-5 (behavior-space negation / preservation). The change SHALL NOT edit `floor.md` (the forbidden state: the floor's Identity section or any clause modified), the attribution reference's byline contract/status table/stamp rules, or any tool surface (no script, validator, or gate enforces the report); the four cards' existing mechanisms and every unchanged clause stand.

## Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | `reference/artifact-creation-report.md` carries the report format: the three elements in order (executive summary; review link where one exists, with the four artifact classes' link forms named; status byline last, byline-contract form, existing status table unresolved-to-new-entries) and the chat-only boundary | structural | Read the new reference on the deliverable tree; the section states each element and the boundary |
| SC-2 | Each of the four owning cards carries its bind: the card's own creation-moment trigger plus a `Read [Text](path)` directive resolving to `reference/artifact-creation-report.md`, restating no format | structural | Read the four card passages; each directive resolves (reference-integrity PASS) and names its trigger |
| SC-3 | The binding set is exactly the four moments: the deliverable's changed-file enumeration lists exactly `reference/artifact-creation-report.md` plus the four `SKILL.md` files — no fifth card touched, no other file appears | structural | On the deliverable tree, `git diff --name-only` against the base lists exactly those five paths |
| SC-4 | No changed passage adds a content requirement to any artifact surface: comments, issue bodies, PR bodies, artifact prose, validation records are untouched by the diff | structural | Read the diff; every hunk is additive prose in the five paths and no artifact-contract passage is modified |
| SC-5 | `floor.md` does not appear in the changed-file enumeration, and the attribution reference's byline contract, status table, and stamp rules stand unchanged at their anchors | structural | `git diff --name-only` excludes `floor.md` and `reference/attribution.md`; any attribution-adjacent read confirms the contract's anchor lines unchanged |
| SC-6 | No script, gate, validator, or tool change enforces the report: the enumeration in SC-3 contains no tool path and the changed passages name no mechanism | structural | Read the changed passages; absence observed by the SC-3 enumeration directly |

SC-3, SC-5, and SC-6's notes on capability: absence criteria — the changed-file enumeration observes the forbidden surface's absence directly (a file appearing, or a tool path appearing, is the failure the instrument sees); the same enumeration serves three criteria because the forbidden states are distinct (binding set exact; floor/byline plumbing untouched; no machinery).

## Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| `reference/attribution.md` | The status byline resolves through its byline contract and table — the new reference points into it, never restates | satisfied — read 2026-12-16 (current-generation text at `.opencode` repo) |
| The four owning cards' current text | The insertion surfaces for R-3's binds | satisfied — read 2026-12-16 (placement decided at implementation per the bind's nearest creation-moment passage) |
| Research dispatch (2026-12-16, `explore` sub-agent) | Supplies the regression's evidence: attic quotes, loss timeline SHAs, current-coverage table | satisfied — returned 2026-12-16, findings integrated in the intent preamble |
| The observed instance | The failure shape the requirements aim at: branch + spec + PR created in one session, no creation report | satisfied — PR `michael-conrad/.opencode#2842`, branch `2835-spec-operative-truth`, the session's own chat record |
| skill-creator card | The new reference and card binds are deck content entering through its gate — this spec supplies admission prongs (observed failure §1; consumers §2; mechanism §3) | satisfied for spec authoring; implementation remains developer-gated |

## Traceability

Each requirement derives from the developer directives in User Intent: R-1 and R-2 restate the first directive's exec-summary-with-link-and-status-byline requirement over the four named surfaces; R-3 restates the per-card placement directive; R-4 restate the chat-only boundary directive; R-5 restates the do-not-fatten-floor directive and the standing rulings the research showed already bind (script gates).

| Requirement | Success criteria |
|-------------|------------------|
| R-1 | SC-1 |
| R-2 | SC-2 |
| R-3 | SC-2, SC-3 |
| R-4 | SC-4 |
| R-5 | SC-3, SC-5, SC-6 |

Every success criterion traces to at least one requirement (SC-1→R-1, SC-2→R-2 and R-3, SC-3→R-3 and R-5, SC-4→R-4, SC-5→R-5, SC-6→R-5) and every requirement to at least one criterion — no orphan in either direction.

## Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| Attic completion contract §4 (the report format) | pre-rip deck text | `attic/skills/completion-core/completion-core.md` lines 58–72 + idempotency row | read 2026-12-16 (research dispatch, verbatim quotes) |
| Attic post-implementation report step (branch/PR instance) | pre-rip deck text | `attic/skills/git-workflow-pr/tasks/post-implementation.md` Steps 4/4.5; `tasks/completion.md` lines 45–76 | read 2026-12-16 (research dispatch) |
| The 19-file always-runs contract | pre-rip deck text | `git grep -l "Report executive summary" 5d5fd3a70 -- skills/` | executed 2026-12-16 (research dispatch) |
| The loss commit (regression date) | deck git history | `6dbac1aed` (stage 1, 2026-10-04; attic move + `prompts/default.txt` −222 lines) and `28b0c2385` (stage 2a, no equivalent installed) | executed 2026-12-16 (research dispatch history sweep) |
| The fragment restoration | deck git history | `c6ce1af5f` (#2805, 2026-12-03) → `reference/attribution.md` | read 2026-12-16 |
| `reference/attribution.md` current text (byline contract, status table) | deck reference | `.opencode/reference/attribution.md` | read 2026-12-16 |
| The observed instance | session/chat record + remote PR | branch `2835-spec-operative-truth`, PR `michael-conrad/.opencode#2842`, spec `.opencode/.issues/2835/spec.md` | read 2026-12-16 (this workspace's own record) |
| Nearest non-matching records (search-before-filing) | store + tracker survey | `.opencode#2805` (convention-only), `.opencode#2678` (supervision-loop updates, different concern); store sweep 2072 records + remote search | executed 2026-12-16 |

## Cost Frame

Verification cost: each SC reads one file passage or one enumeration — minutes-class per criterion; SC-1/SC-2/SC-4 each name one passage set, SC-3/SC-5/SC-6 share one `diff --name-only`. Skip cost: the regression the developer named recurs at every artifact creation in every session — the four review-bound creation moments keep reporting with no exec summary, no link, no byline, and the reviewing developer keeps hunting for what was produced.

## Edge Cases

| Condition | Expected behavior | Resolution |
|-----------|-------------------|------------|
| Several artifacts created in one cycle (e.g. branch + spec, or spec + plan + PR) | The chat message carries each artifact's summary and link; the byline closes the message once | R-1's message-level statement (the byline is the message's last element, not each artifact's) |
| An artifact with no natural URL (a spec created in a remoteless store; a local-only branch ref) | The review link resolves to the closest existing anchor — the `issues-data` record URL per `local-issues url`, or the repo branch URL; "where one exists" is the operative clause | R-1's link-when-exists forms name the four classes |
| A spec created through the `issues` card's work-entry conversion | The conversion is the spec-creation moment — the chat report fires there, with the store-record link | R-2 names the conversion as a spec-creation moment; the `spec` card's bind names it |
| A session updating an existing PR or revising an existing spec | The creation report binds at creation; updates are chat prose under the cards' existing update-postures — a later creation (a new PR for the same issue, a conversion) fires the report again | Creation-moment binding is the R-2 predicate; update reporting stays out of this spec's scope |
| A report whose content is poor quality (vague summary) | The bind states the elements; quality is judgment at emission — the reader catches the defect against the chat record; no script | R-5's no-machinery clause; the writing-discipline pointer governs prose quality |

## Completion gate

Every success criterion passes before the deliverable is complete; partial implementation is not permitted.

---

🤖 OpenCode (huggingface/zai-org/GLM-5.3-Flash)
