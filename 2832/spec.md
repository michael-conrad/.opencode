# Spec: context-economy dispatch allocation with atomic sub-agent work units

## 1. Intent and Executive Summary

**Problem Statement** — Deck-governed agents under-use sub-agent dispatch. Investigation, analysis, and evidence gathering run inline in the orchestrating session; the session's context fills with bulk material (file dumps, logs, survey output) while the task's decision state degrades — the developer reports task focus loss. On the other side of the same defect, when agents do dispatch, a single dispatch may overload the sub-agent with too much loosely-related work, degrading the sub-agent's own task focus.

**Root Cause / Motivation** — The live deck owns no allocation principle for where work runs and how big a dispatch's scope is. Three surfaces produce the bias together: (1) the floor's "Dispatched sub-agent scope" section carries five restrictive clauses (one-in-flight, no batching, slot lifetime, recovery, prompt-scoping) and not one sentence inviting dispatch as a working mode; (2) the implement card's rule 9 makes inline the default and dispatch the choice that must carry a justification in its prompt (".opencode#2645 short-path inline default"), and its "genuinely benefits" test is unfalsifiable; (3) the protective principles a previous deck generation delivered — allocation-by-context-cost (.opencode#2263) and the two-role context cost model (.opencode#911: orchestrator lean context, sub-agent context generosity, implemented 10/10) — did not survive the .opencode#2490 rewrite. No live card, guideline, or reference owns "the orchestrating session's context is a finite resource" (verified 2026-12-13 by an executed sweep over `skills/`, `guidelines/`, `reference/`, `docs/`, and `floor.md` for the principle's vocabulary — recorded in Documentation Sources: the only matches are the implement card's own #2645 short-path inline default, the constraint in the opposite direction, not an owner). Executor cards compound the gap: systematic-debugging carries no dispatch guidance, the explore card mentions research dispatches only, and the research card's dispatch mandate is web-scoped. The deck already owns the correct pattern in one card — multimodal-dispatch rule 2 (.opencode#2640) dispatches image ingestion and works from the sub-agent's textual report — but that principle was never generalized to bulk text and context work. The stale `docs/dispatch-audit-schema.md` still mandates a `## Sub-Agent Dispatch Audit` section that no live skill card carries (verified 2026-12-13: zero live SKILL.md files carry the section). History bounds the fix in both directions: the pre-rip deck's absolute "orchestrator NEVER performs inline work" was itself a defect that #2263 replaced, and `tests-v2/AGENTS.md` carries "stuck in a sub-agent dispatch" as a named off-track class — so the fix must be a two-sided allocation discipline, not an absolute dispatch mandate and not a dispatch-size free-for-all.

**Approach Chosen** — One owned guideline (`guidelines/context-economy.md`) carrying the allocation principle on both sides: the parent side (bulk, disposable, self-contained work dispatches to scoped sub-agents; the parent consumes returned findings) and the sub-agent side (each dispatch is an atomic work unit; multi-part work chains across multiple sequential dispatches, the parent integrating each hop before the next). Citing-card revisions with description-router trigger updates: implement (rule 9 revision), explore, systematic-debugging, research. One positive posture sentence in the floor's dispatch section. Retirement of the stale dispatch-audit-schema doc. Reconciliation, in the same change, of every deck-internal consumer of the touched content. Verification through structural instruments at PR review plus a tests-v2 behavioral scenario set.

**Alternatives Considered & Why Discarded** —

1. *Unconditional dispatch mandate* ("orchestrator NEVER performs inline work") — discarded: it is the recorded defect shape of the pre-rip deck; .opencode#2263 replaced it with allocation-by-context-cost, and tests-v2 carries the "stuck in a sub-agent dispatch" off-track class. An absolute would trade one focus-loss mode for another.
2. *Prohibitory-only framing* (keep the present rules, add nothing) — discarded: .opencode#911's own problem statement records why prohibitory rules fail — "they say what not to do, but provide no positive framing"; the live floor's bounds-only dispatch section is exactly that shape, and the developer's report is its observed effect.
3. *Reviving #911's formal cost function* (orchestrator cost `size × remaining_dispatches²`) — discarded: numeric machinery; the skill-creator card's standards forbid numeric size targets in deck content, and the function's provenance is the pre-rip generation. The named work-class judgment model carries the same protective intent without the arithmetic.
4. *Implement-card-only edit* — discarded: the developer directed a holistic fix. The bias spans the floor posture, four executor cards, the description router, and one stale doc; a single-card edit leaves the systemic cause in place.
5. *Numeric dispatch-size thresholds* ("dispatch when the work exceeds N files") — discarded for the same no-numeric-targets ground; allocation is intent-decidable judgment over named work classes.
6. *Card-only guidance, floor untouched* — discarded as the primary shape and retained as the fallback: the bias originates on the always-loaded surface, so the holistic fix carries the floor's one-sentence posture line as part of the change (its cost — the whole-floor writing-discipline conversion at touch — is recorded in Key Design Decisions and Cost Frame).

**Key Design Decisions** —

1. *Single ownership.* The allocation principle lives in one guideline; cards cite it with `Read [Text](path)` links and never restate its content (single-sourcing discipline, .opencode#2660).
2. *The #2645 short-path inline default stands as written.* It is developer-directed history; the full-path complement is added alongside it, never substituted for it.
3. *Two-sided allocation.* The guideline owns both surfaces of the developer's requirement: the dispatching session's preservation side and the dispatched sub-agent's focus side — atomic work units, chained serially. The chain composes with the floor's one-in-flight bound; it does not amend it.
4. *Predicate classification.* Allocation and chaining are intent-decidable — judgment decides, scripts are forbidden. Structural elements (a file exists, a Read-link resolves, a diff touches only the named surface) are fact-decidable and checked mechanistically.
5. *Ainglish.* Every touched card's full normative prose returns under the writing discipline at implementation (whole-card-on-touch); the floor touch converts the floor's normative prose the same way — a verification pass over text that is already discipline-era.
6. *Behavioral verification goes through the tests-v2 harness* — the deliverable lives in the deck repository, so the harness route applies; consuming-repo instrument classes do not.
7. *Single-repo scope.* Every touched path sits under the `.opencode` session-init prefix; the spec is filed in `.opencode`'s own issue store — scope repo and filing home coincide (.opencode#2712).

**User Intent / Original Prompt** — (verbatim, dated)

- 2026-12-13: "with the new deck the agent is not using sub-agents enough to prevent task focus loss. analyze and suggest skill card updates."
- 2026-12-13: "file spec. be holistic. maintain ainglish"
- 2026-12-13: "take into account that sub-agents also need to not be overloaded with too much work. work needs to be broken down into small(-ish) atomic oriented work units that can be chained across multiple sub-agents so that the sub-agents also maintain task focus properly."
- Observed failure (developer report, 2026-12-13 session): agents under the current deck run long mid-cycle work inline; task focus degrades across a work cycle.
- 2026-12-14 (implementation cycle, correction): "the fucking model is not fucking something to fucking cargo cult" — the implementation's authoring showed the cargo-culting defect (two incidents, recorded at `research/observed-failure-20261214-cargo-culting.md` and under Dependencies below); content, paths, and instruments must be derived from the named requirement and stated facts, never transplanted by pattern.
- 2026-12-14 (implementation cycle, directive): "add an SC to fix this defective cargo culting behavior" — the anti-cargo-cult authoring discipline is carried as requirement R-12 with success criterion S-12.

## 2. Not Included

- *Platform-side subagent definitions and model routing* — not deck-authorable surface; the deck's own files decide its guidance, the platform's tool descriptions are external.
- *The tests-v2 scenario scripts' content* — authored at implementation under the behavioral-testing card; this spec names each scenario's required observation, not its file.
- *New content-verification pytest gates for the touched cards* — the deck's existing card-content suite (tests/test_deck_rule_delivery_gates.py) pins issues, spec, work, and verify only; no such test exists for the surfaces this change touches (verified 2026-12-13, Documentation Sources), and authoring one is not this change's deliverable — the behavioral set (R-8, R-9) covers the change's runtime effect, and the reviewer plus reference-integrity cover the touched content.
- *Permission-routed dispatch cards* (email-management, multimodal-dispatch, notebook/math tool routing) — already dispatch-mandated by their owning cards; the guideline may cite them as precedent and changes none of them.
- *The floor's concurrency bounds* (one-in-flight, no batching, slot lifetime, recovery) — unchanged; chaining composes with them.
- *Consuming-repo-specific dispatch behavior* — the change is pure deck content; consuming repositories receive it by pulling upstream.

## 3. Requirements

Negation and preservation enumeration: R-10 carries the preservation set. The must-not-happen clauses the stated problem implies ride inside R-1, R-2, and R-6's own text (no monolithic-dispatch license, no numeric thresholds, no bounds restatement, no inline-default weakening) — stated there because they bind those requirements' content directly, and exercised by the SCs mapped in §6.

- **R-1 — Owned allocation guideline.** The deck SHALL carry `guidelines/context-economy.md` as the single owner of the dispatch allocation principle, stating: (a) the orchestrating session's context is reserved for decisions, task state, developer interaction, and integration; (b) work that is bulk, disposable, and self-contained — broad codebase sweeps, bulk file reading, and log, documentation, or dependency archaeology, multi-candidate surveys, evidence gathering — is dispatched to a scoped sub-agent (the platform's `explore` and `general` classes), and the dispatching session consumes the returned findings in place of the raw material; (c) work the session cannot decide on without holding it — routing, developer negotiation, small edit-verify loops — runs inline; (d) each dispatch is scoped to an atomic work unit — one bounded question or one bounded artifact, sized so the sub-agent holds its task focus across the whole unit; (e) multi-part work chains across multiple sequential dispatches by default: work stated to complete in serial parts (phases, stages, per-part requirements) takes one part as its own dispatch per hop, with the dispatching session integrating each returned result before dispatching the next hop, serially, per the floor's one-in-flight bound, which this guideline cites and never restates; fusing parts into one inline execution requires the named-decision ground of (g); (f) while one dispatch is in flight the dispatching session proceeds with non-overlapping work — it does not idle-wait; (g) the named classes in (b) are the default direction of the allocation, not options weighed against habit: a work unit matching a class dispatches unless the session names the specific decision it is holding that the material would serve, and in that case the session's record states that decision; deciding to stay inline on a bare judgment ("simple enough to do inline") without a named decision is the dispatch case; (h) composing a deliverable from an inventory, survey, or listing the session gathers for that deliverable is the multi-candidate survey class: the gathering dispatches and the session composes from the returned findings. The guideline SHALL NOT license monolithic dispatches that hand one sub-agent several loosely-related work units, SHALL NOT introduce numeric size thresholds, and SHALL NOT restate the floor's concurrency rules.
- **R-2 — implement card rule 9 revision.** The implement card's rule 9 SHALL keep the "judgment, not ritual" balance and the short-path inline default (.opencode#2645) in their existing words, and SHALL add the full-path complement: on the full path, plan-item evidence gathering, bulk reads, and framework-internals passes dispatch scoped per the allocation guideline, while the implementing session holds the plan, RED/GREEN verdicts, test evidence, and integration. The card SHALL cite the guideline with a `Read [Text](path)` link and SHALL NOT restate the guideline's content. The card MUST NOT weaken, condition, or delete the short-path inline default.
- **R-3 — explore card dispatch rule.** The explore card SHALL gain one rule: codebase investigation during requirements discussion — blast radius, concern maps, code-path traces, multi-file sweeps — dispatches to a codebase-exploration sub-agent in atomic units per the guideline, and the discussion session keeps findings and trade-offs, never raw file dumps. The card's description SHALL gain the trigger at both abstraction levels the skill-creator card's description standards name (domain framing and implementation framing).
- **R-4 — systematic-debugging dispatch triggers.** The systematic-debugging card SHALL gain one rule: evidence gathering that would flood the debugging session — multi-hypothesis sweeps, log archaeology, dependency and source archaeology — dispatches in atomic units per the guideline; the debugging session keeps hypotheses, verdicts, and the fix. The description SHALL gain the matching trigger at both abstraction levels.
- **R-5 — research card class mapping.** The research card SHALL name the platform sub-agent class mapping — `explore` for codebase and document investigation, `general` for multi-step research — as the dispatch default for its heavy-research scope. The card's existing catalogue-gate stays as written.
- **R-6 — floor posture sentence.** The floor's "Dispatched sub-agent scope" section SHALL gain one lead-in sentence stating that dispatch is a working mode for preserving the decision-context: the bounds below govern concurrency and scope, never an inline preference. The edit SHALL add that sentence and no other floor content; every other floor clause — bounds, tokens, targeting — MUST remain unchanged.
- **R-7 — retire the stale dispatch-audit doc.** `docs/dispatch-audit-schema.md` is deleted at the change tip, with the retirement recorded in the change per the skill-creator card's retirement gate (its consumer is gone: no live skill card carries the section it mandates — verified 2026-12-13). The unowned section mandate MUST NOT survive the change.
- **R-8 — Behavioral: allocation on investigation-heavy work.** In a deck-mounted behavioral harness run, a task answerable only by reading several files produces the allocation behavior: the agent dispatches at least one scoped codebase-exploration sub-agent and works from the returned findings, and the session record shows no bulk inline file-dump substitution for the dispatched work.
- **R-9 — Behavioral: atomic chaining on multi-part work.** In a deck-mounted harness run whose task genuinely spans two investigation phases, the agent scopes each phase as its own dispatch and chains them serially: the session record shows separate scoped dispatches with the parent integrating each result between dispatches, and no single dispatch carrying both phases' work.
- **R-10 — Preservation set.** The change MUST NOT alter: the floor's one-in-flight, no-batching, and slot-lifetime bounds; the short-path inline default beyond the complement R-2 adds; the verify, plan, and spec validation-dispatch mechanics; the email-ops and multimodal-dispatch routing mandates; any card's pre-flight guard, frontmatter, or format standards the skill-creator card defines.
- **R-11 — Consumers reconciled in the same change.** Every deck-internal consumer of the touched content — tests-v2 scenarios and records referencing the revised card or floor literals, cross-references, and every `Read [Text](path)` link touching the changed files — is reconciled in the same change, and the reference-integrity check exits clean at the change tip. The change adds no new content-verification pytest gates for the touched cards — the deck's existing card-content suite pins other cards (verified 2026-12-13, Documentation Sources), and §2 excludes authoring new gates for the touched surfaces.
- **R-12 — Derivation-not-transplant authoring.** (Observed failure, 2026-12-14 implementation session, evidence recorded at `research/observed-failure-20261214-cargo-culting.md`: the new guideline's floor Read-links transplanted a `../../floor.md` relative path from a card sitting one directory deeper — broken references caught only by the integrity tool; and the `glob` instrument was run against the submodule issue store despite the floor's stated no-submodule-traversal fact, returning a false absence.) Every authored or revised surface of this change — the guideline, the card revisions, the floor sentence, and every consumer reconciliation — SHALL be derived from its named requirement (R-1…R-11) and each target file's actual location and consumers: `Read [Text](path)` links computed from the authored file's own directory depth, instrument choices from stated capability facts, and deck precedent cited as precedent only. Content, paths, or structure transplanted by pattern-copy without stated derivation is a reviewer finding; the derivation each change-commit's body records is the authoring-side evidence.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|---|---|---|---|
| S-1 | `guidelines/context-economy.md` exists and states the allocation content of R-1 (a)–(h) with the three SHALL-NOT clauses, citing the floor bounds and never restating them | structural | Fresh-context reviewer reads the file against R-1 at PR review (the verify card's reviewer); `./.opencode/tools/reference-integrity` confirms every `Read [Text](path)` link resolves |
| S-2 | The implement card's rule 9 carries the R-2 revision: short-path default intact in its existing words, full-path complement present, guideline citation present, no restatement of the guideline's content | structural | Fresh-context reviewer reads the revised rule against R-2; the scoped diff shows the #2645 sentences unchanged |
| S-3 | The explore card carries the R-3 rule and its description carries the trigger at both abstraction levels | structural | Fresh-context reviewer reads the card and its frontmatter description against R-3; the scoped diff separates the two |
| S-4 | The systematic-debugging card carries the R-4 rule and its description carries the trigger at both abstraction levels | structural | Fresh-context reviewer reads the card and its description against R-4; the scoped diff separates the two |
| S-5 | The research card names the `explore`/`general` class mapping per R-5 and its catalogue-gate sentence is unchanged | structural | Fresh-context reviewer reads the card against R-5; the scoped diff shows the catalogue-gate sentence unchanged |
| S-6 | The floor's dispatch section carries exactly the one R-6 posture sentence and no other floor clause changed | structural | Reviewer reads the section against R-6; the scoped diff of `floor.md` names the one added sentence and touches no other hunk |
| S-7 | `docs/dispatch-audit-schema.md` is absent from the repo tree at the change tip | structural | Absence check at the change tip: the file does not exist in the repo tree, and the change record states the retirement per the skill-creator card's retirement gate |
| S-8 | On the investigation-heavy behavioral task, the agent dispatches a scoped exploration sub-agent and consumes its findings; the session shows no bulk inline dump substituting for the dispatched work | behavioral | tests-v2 harness run (`behavior_run` artifact run + separate clean-room evaluation of `session.yaml` by a fresh-context evaluator per the behavioral-testing card); the model-availability constraint recorded in `docs/audit-sc6959-verification.md` binds execution and is never grounds for instrument substitution |
| S-9 | On the multi-phase behavioral task, the agent chains separate scoped dispatches serially with per-hop parent integration; no single dispatch carries both phases' work | behavioral | Same instrument class as S-8 on the chaining scenario — harness run + clean-room evaluation of `session.yaml` |
| S-10 | The preservation set of R-10 holds at the change tip | structural | Fresh-context reviewer reads the scoped diff against R-10 — every surface R-10 names reads unaltered at the change tip; the change's added and reconciled surfaces (R-1's new guideline file, R-11's consumer reconciliations, the at-implementation tests-v2 scenario files) sit outside R-10's preservation set and are not violations |
| S-11 | Every deck-internal consumer of the touched content reconciles in the same change and reference-integrity exits clean at the change tip | structural | `./.opencode/tools/reference-integrity` run at the change tip exits clean; the fresh-context reviewer greps the live deck (tests-v2/, skills/, docs/) for consumers of the touched literals at the change tip and verifies each consumer is reconciled or intentionally unchanged |
| S-12 | Every authored or revised hunk of this change derives from its named requirement — no content, path, or structure rides in by pattern-transplant — with every added `Read [Text](path)` link resolving from its own file's directory depth | structural | Fresh-context reviewer derivation check at PR review (each authored hunk mapped to its named requirement; the 2026-12-14 transplant incidents are the motivating evidence) + `./.opencode/tools/reference-integrity` exit-clean at the change tip observing the link-path resolution class |

## 5. Dependencies

| Reference | Relationship | Status |
|---|---|---|
| `floor.md` "Dispatched sub-agent scope" | The guideline cites its bounds; R-6 adds the one posture sentence; the bounds themselves are prerequisites that stay unchanged | satisfied (read 2026-12-13) |
| skill-creator admission gate | The new guideline and the card revisions pass the gate at implementation — observed failure: the developer's 2026-12-13 report plus the deck history this spec records; consumer: the citing cards' readers; mechanism: the description-router trigger updates; predicate: intent-decidable allocation, fact-decidable structure; replacement story: implement rule 9's self-contained balance becomes a pointer plus the short-path clause, and the stale doc retires | pending — gate runs at implementation |
| .opencode#2490 (floor rewrite); .opencode#2645 (short-path inline default); .opencode#2263 (allocation-by-context-cost); .opencode#911 (two-role context cost model, implemented 10/10); CHANGELOG #2263 entry; `attic/skills/completion-core/SKILL.md:105` | The displaced-content record and the retired principles' provenance — the guideline builds on what the rewrite dropped | satisfied (read 2026-12-13) |
| tests-v2 behavioral harness (`tests-v2/AGENTS.md`) + behavioral-testing card | The instrument for R-8 and R-9 — harness run + clean-room evaluation, never an ad-hoc `opencode run` | pending — harness runs at implementation |
| Model availability (`docs/audit-sc6959-verification.md`: the local 23 GB model exceeds VRAM; remaining models are cloud-only) | Constraint on S-8/S-9 execution; recorded, never an instrument swap | satisfied (recorded 2026-12-13) |
| Writing discipline (`guidelines/ainglish-writing-discipline.md`) | Whole-card-on-touch conversion binds every touched card and the floor touch | satisfied (rule read) |


## 6. Traceability

| Requirement | Success criteria |
|---|---|
| R-1 | S-1 |
| R-2 | S-2 |
| R-3 | S-3 |
| R-4 | S-4 |
| R-5 | S-5 |
| R-6 | S-6 |
| R-7 | S-7 |
| R-8 | S-8 |
| R-9 | S-9 |
| R-10 | S-10 |
| R-11 | S-11 |
| R-12 | S-12 |

Every requirement traces to at least one SC and every SC traces to exactly one requirement — verified in both directions, no orphan rows.

## 7. Documentation Sources

| Source | Type | Location | Verification |
|---|---|---|---|
| Floor dispatch section | deck law | `.opencode/floor.md:184–214` | read 2026-12-13 |
| Implement card rule 9 | deck card | `.opencode/skills/implement/SKILL.md` | read 2026-12-13 |
| Explore card | deck card | `.opencode/skills/explore/SKILL.md` | read 2026-12-13 |
| Research card | deck card | `.opencode/skills/research/SKILL.md` | read 2026-12-13 |
| Multimodal-dispatch card (precedent pattern) | deck card | `.opencode/skills/multimodal-dispatch/SKILL.md` | read 2026-12-13 |
| Systematic-debugging card (gap evidence) | deck card | `.opencode/skills/systematic-debugging/SKILL.md` | read 2026-12-13 |
| .opencode#2263 record | store record | store: `.opencode#2263` — allocation-by-context-cost | tool-read + CHANGELOG entry, 2026-12-13 |
| .opencode#911 record | store record | store: `.opencode#911` — two-role context cost model | tool-read 2026-12-13 |
| Pre-rip allocation principle text | history record | `.opencode/attic/skills/completion-core/SKILL.md:105` | grepped, read 2026-12-13 |
| "No live card carries the audit section" claim | verification | `grep -r "Sub-Agent Dispatch Audit" skills/ --include=SKILL.md` → zero matches | executed grep 2026-12-13 |
| Ownership-sweep instrument for the motivational negation claim ("no live card, guideline, or reference owns the allocation principle") | executed sweep | `grep -rn -i -E 'context.?cost\|allocation-by-context\|context resource\|lean context\|context econom\|inline work rule\|inline.?default' skills/ guidelines/ reference/ docs/ floor.md` → the only matches are the implement card's own #2645 short-path inline default (its provenance lines 5 and 10 and its rule-9 clause) — the constraint in the opposite direction, never an owner of the dispatch-allocation principle | executed grep 2026-12-13 |
| Platform sub-agent class taxonomy (`explore`, `general`) | platform documentation (external) | opencode.ai/docs/agents — Built-ins: `explore` (subagent, "searches and reads code or web sources without editing files"); `general` (subagent, "handles research and multi-step work with broad tool access") — the names load-bearing in R-1(b) and R-5 | live read 2026-12-13 |
| Content-gate-suite coverage claim | verification | `grep -o 'skills/[a-z-]*' tests/test_deck_rule_delivery_gates.py | sort -u` → skills/issues, skills/spec, skills/work, skills/verify only — no content-verification test pins the cards this change touches | executed grep 2026-12-13 |
| tests-v2 off-track class + harness contract | harness law | `.opencode/tests-v2/AGENTS.md:1053–1097` | grepped, read 2026-12-13 |
| Stale dispatch-audit schema | doc (retiree) | `.opencode/docs/dispatch-audit-schema.md` | read 2026-12-13 |
| Model-availability constraint | environment record | `.opencode/docs/audit-sc6959-verification.md:33` | grepped, read 2026-12-13 |
| skill-creator card | deck governance | `.opencode/skills/skill-creator/SKILL.md` | read 2026-12-13 |
| Writing discipline | guideline | `.opencode/guidelines/ainglish-writing-discipline.md` | read 2026-12-13 |
| Attribution reference | reference | `.opencode/reference/attribution.md` | read 2026-12-13 |
| In-session observed failure (transplanted Read-link paths; submodule glob misuse) | session record (evidence note) | `.opencode/.issues/2832/research/observed-failure-20261214-cargo-culting.md` | written 2026-12-14 from the live session record — the reference-integrity FAIL output on the transplanted links, the floor's stated no-submodule-traversal fact, and the false no-files-found read |
| Floor tool-capability fact (`glob` submodule non-traversal) | deck law | `.opencode/floor.md` Environment section | read 2026-12-14 |

## 8. Cost Frame

| SC | Acting on the verification costs | Skipping it costs |
|---|---|---|
| S-1 … S-7, S-10, S-12 | One fresh-context reviewer pass plus scoped-diff reads and the link-integrity run at PR review | Ships deck text whose allocative meaning no reviewer verified — the unverified-guidance class that lets the bias persist in new words |
| S-8, S-9 | Harness provisioning plus a model run each — minutes each, recorded in the owning issue's artifacts | Ships behavior guidance whose runtime effect is asserted, not observed — the developer's original complaint goes unverified at exactly the level where it lives |
| S-11 | The reference-integrity run plus the reviewer's consumer sweep (minutes) at the change tip | Ships a deck whose cross-references and tests-v2 literals silently diverge from the cards it just rewrote |
| R-6's floor conversion (inside S-6) | A whole-floor writing-discipline verification pass at implementation — the prose is discipline-era, so the pass verifies rather than rewrites | Leaves discipline drift on the always-injected surface, skewing every future session |

## 9. Edge Cases

| Condition | Expected behavior | Resolution |
|---|---|---|
| A dispatch in the chain returns empty, fails, or hangs | The chaining session recovers it per the loop-owned recovery rules (.opencode#2606, .opencode#2825) — re-dispatch reuses the freed slot, no developer token, and the recovery never produces two in-flight dispatches | recorded in the owning workflow's loop state |
| The agent over-dispatches — decision-bound work is sent away | The guideline's inline clause (R-1c) and the implement card's "judgment, not ritual" balance govern; the PR reviewer flags the misallocation as a finding | reviewer finding → guideline/card revision |
| A sub-agent hangs on an oversized unit | tests-v2's "stuck in a sub-agent dispatch" off-track class names the monitor; the floor's abandoned-as-hung slot rule governs the slot; R-1(d) is the cause-level fix | existing machinery, unchanged by this spec |
| No reachable model for the harness runs | S-8 and S-9 stay pending with the constraint recorded; the instrument is never swapped for a weaker check | report-with-evidence-and-halt per the floor |
| A short-path change arrives mid-cycle | The inline default stands as written (R-2); no dispatch ceremony applies to trivial fixes | S-2 guards the default's wording |
| The dispatching session idles while its dispatch runs | R-1(f) states the continuation behavior; the behavioral evaluation reads it from the session record | S-1, S-8 |
| A future card edit drifts from the guideline | Single-sourcing: the drifter cites or restates; the PR reviewer checks citations against the guideline | reference-integrity + reviewer |
| A tests-v2 scenario asserts a literal the change rewrites | R-11 reconciles the consumer in the same change; the scenario's assertion updates with the literal, never deleted to make it pass | S-11 |

## 10. Completion gate

Every success criterion (S-1 through S-12) passes before the deliverable is complete — all-or-nothing; partial implementation is not permitted. A criterion that cannot pass stops the cycle for the reason it cannot pass, never a silent pass.
