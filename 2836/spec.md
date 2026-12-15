# Spec: work-substance duties for agent output — derivation, currency, and adapt-and-report

## 1. Intent and Executive Summary

**Problem Statement** — Agents governed by this deck produce output that satisfies procedure while failing substance, and they imitate where they should derive. Measured across the developer's own transcript store (4,006 sessions carrying assistant text or tool activity, 2026-03-22 → 2026-12-15, mined 2026-12-15): 221 sessions invoked a command-line tool or library API with a guessed signature, and in 67 of those no interface documentation was read before the call; 13 sessions cited research conclusions whose sources were never fetched (5 search invocations and 0 page fetches in the worst instance); 12 sessions concluded that something did not exist from a shallow search and corrected themselves later in the same session; 9 sessions stated a verification verdict with no executed instrument behind it; 6 sessions transplanted structure or boilerplate from a neighbouring artifact instead of deriving it; 5 sessions asserted a quality property ("robust", "idiomatic") with no check behind it; 7 sessions applied a deck procedure to a surface it does not cover — including one that labelled its own scratch output a sanctioned instrument two days after filing the upstream gap that made it unsanctioned. The deck's own correction catalog records the same class in its own words: *"a direct content generation masquerading as a pipeline execution"* (2026-06-28) and *"Knowledge without enforcement is not a lesson learned — it is just stored text that does not affect behavior"* (2026-06-20). Two live deck rules pull toward the failure rather than against it: `programming-principles` principle 2 states *"Existing patterns, naming, and structure win over personal preference"* — imitation offered as a reason — and `implement` item 12 states *"A step that appears redundant or unnecessary is not grounds to skip, compress, reorder, or defer it"* with no clause for a situation the step does not cover, which makes force-fit the default.

**Root Cause / Motivation** — Two defects, one mechanism. First, the deck states *procedure* extensively and *product* barely at all: the always-injected floor carries no clause about the quality, substance, or currency of the work product, and the quality surface is a scatter of pieces (six design principles, two research rules, one docs-currentness row). An agent can satisfy every mandate the deck holds and still ship a stale, imitative, unevidenced result, because nothing states what the result must be. Second, the two rules that do speak to the failure's edges are pointed the wrong way — principle 2 licenses precedent as a reason, and item 12 makes running an inapplicable step mandatory with no disposition for the uncovered case. The deck's own history shows why adding more prose is not the remedy: the anti-cargo-cult rule was authored pre-rip as a general output discipline (`#1794`: *"'Because it's there in the other location' is not a valid justification"*), lost in the rip, and the one instance fixed since (`#2670`, docs-and-code currency) was fixed at prose level while the class recurred — 2026-12-09's agent reporting *"I copied #2661's ledger-exclusion boilerplate without checking — `.opencode#2610` *purged* that mechanism (my defect is exactly the record's measured class)"* is the same defect the prose was meant to prevent. Why now: the class is recurring, measured at scale, and the deck currently offers an agent two rules that license it.

**Approach Chosen** — Twelve requirements across eight cards, ten references, and `floor.md` (19 files), all content changes: no plugin, script, hook, or harness work. Each requirement is written as a **numbered procedure with binary checks and a stated disposition** — the text-only finding in the parent repository's research store (`thinking-block-verification-checkpoint.md`, 2026-07-12, confidence 0.9: prose mandates are "easy to skip", numbered binary checks are "harder to skip") — and each is placed at the decision point in the card that is loaded when the act happens, so the duty rides a surface the agent actually reads rather than a surface it catalogues. The fit test replaces `programming-principles` principle 2 rather than joining it; derivation-not-transplant generalizes `#1794`'s derivation rule and `#2832`'s change-scoped derivation requirement to every element the agent adds; a first-use interface step joins the implement pre-implementation table, inheriting that workflow's existing non-skippable ordering; the research card's source rule becomes a fetch-before-cite procedure; every practice row the deck states as current gains a dated currency state and a refresh trigger; `implement` item 12 gains a paired adapt-and-report clause and the floor gains one routing sentence for the uncovered situation; a verdict must cite its executed instrument; a quality claim must carry its evidence; an absence claim must state its search scope; the spec card gains the criteria-authoring anti-imitation rule its test-side counterpart already has in `implement`; and the `verify` card's fresh-context reviewer gains the one question it does not currently ask — intent versus criteria only. The completion-boundary question lands where the deck's own evidence says enforcement bites: a fresh reader with no stake in the work.

**Alternatives Considered & Why Discarded** —

1. *Framework-enforced mechanisms* — the OpenCode plugin `tool.execute.before` gate, `ctx.permission.hook('evaluate')` denial, declarative hard-deny permissions, and Agents-SDK-style blocking guardrails. The deck's own research card of 2026-12-15 (`2026-12-15-harness-context-limit-compaction-and-decision-pinning.md`, confidence 0.9, live-verified) records these as the mechanisms that bind, and records the external literature that prose does not (tau-bench policy-in-context success below 50%; *"Permission rules are enforced by Claude Code, not by the model"*). Discarded by developer ruling on 2026-12-15: *"no plugins or other script changes are in scope."* Recorded with that ground rather than dismissed on merit — the ruling removes the branch, not its merit.
2. *Scripted gates, lints, and hooks for the new duties* — discarded by developer ruling of 2026-10-26 (*"script gates are a waste of time"*; *"the agent always bypasses scripted gates"*) and by the deck's founding-defect doctrine that static checks on intent are the deck's founding defect. The Z3 lesson of 2026-06-27 is the concrete shape: a pipeline-demanded check satisfied by a fabricated `echo PASS`.
3. *New behavioral harness scenarios as the verification instrument* — discarded for this change by the same 2026-12-15 ruling (a scenario is script work). The class remains instrumentable: `tests-v2/behaviors/2557-sc1-build-verification.sh` is the standing precedent for a behavioral instrument on a verification duty, and `1394-sc3-submodule-glob-false-absence.sh` for the narrow false-absence duty.
4. *A new general-purpose "work quality" card* — discarded: it fails the admission gate's net-zero test (no displaced content to name), and it would restate duties that belong to cards already loaded when the act happens. A card is loaded only when its description matches the agent's intent; the quality duties must ride the cards that are already in hand.
5. *A floor-level quality clause beyond one sentence* — discarded under admission gate #8: floor content enters only when it must be visible before any card dispatch. Worked examples and card-scoped directives are card-level; the one floor sentence this change adds is a routing decision (which card governs an uncovered situation), which is made before dispatch.
6. *Re-admitting the pre-rip twenty-principle design baseline* (`attic/skills/programming-principles/tasks/principles.md` — KISS, SRP, fail-fast, idempotence, blast-radius minimization, observability-first, and the rest) as the deck's "modern best practices" standard — discarded: it is a dated, unsourced list with no refresh trigger, which is the same failure mode as the DI tier table this deck already carries as *"Currency-verified against live sources 2026-10-07"* — roughly ten weeks stale at authoring time. A list that goes stale becomes an authority to imitate, which is the defect itself. The currency duty (R-5) replaces it.
7. *A known-gap register artifact* so that a reported deck gap binds later sessions — discarded from this change: it needs a new deck artifact plus a consumer contract, and its one measured instance (2026-12-01 → 2026-12-03) is recorded here as evidence for R-6 rather than as a mechanism this change builds. It is the strongest candidate follow-up spec.
8. *Amending `#2832` in place* — discarded: `#2832`'s behavior class is dispatch allocation and its R-12 is authoring discipline scoped to that change's own hunks; this change's class is work substance across all task types. The search-before-filing sweep over the local store and the remote tracker found no open record covering it, and the nearest prior records (`#1794`, `#2670`) are closed-delivered, which the delivered-target naming gate routes to a new record.
9. *Extending the floor's narrow submodule-`glob` absence note into the general absence duty* — discarded: the mined instances are 12 sessions across 6 repositories, and most are not submodule cases (*"the app is `private/ocr-proofing/proof_gui.py` (running since Oct 25; in `private/`, which none of my source greps covered)"*). The narrow note does not generalize.
10. *A provenance ledger — every element annotated with its derivation* — discarded: ceremony, against `#2501`'s anti-ceremony consolidation. R-2 scopes the duty to elements the agent adds and to a binary check, not an annotation trail.

**Key Design Decisions** —

1. *Form over statement.* Every requirement is a numbered procedure with binary checks and a stated disposition, per the parent repository's text-only finding. A prohibition paragraph is not a deliverable here; a check the agent can answer yes/no at the decision point is.
2. *Placement at the act.* The duty rides the card that is loaded when the act happens — `programming-principles` for pattern adoption, the implement workflow for the first tool use, `research` for citation, `verify` for the review and completion boundary, `spec` for criteria authoring. The floor grows by exactly one sentence (R-6's routing clause), and no card description changes (descriptions are the router; a quality duty there would mis-route).
3. *Binding by inheritance.* R-3 lands as a row of the implement pre-implementation table, which item 12 already binds — *"every step… runs in order. A step that appears redundant or unnecessary is not grounds to skip"* — so the interface-currency duty inherits the deck's strongest existing anti-skip mechanism without introducing a mechanism of its own.
4. *Two-sided replacement, with the gate's accounting explicit.* R-1 replaces `programming-principles` principle 2 (the unqualified clause goes; the qualified principle remains) and R-6 pairs `implement` item 12 (the anti-skip clause stays; a paired clause is added). Every other requirement is net-new against the live deck, and §3's displacement register names, for each, the content it displaces, the retired content it re-admits, or the composition it rides on — the pre-rip deck's retired duties (derivation provenance, verification honesty, completeness, pre-flight) are re-admitted in current form rather than the deck's surface growing beyond what the rip already removed.
5. *Evidence-bounded scope.* The requirement set covers exactly the seven mined classes plus the completion boundary. The "modern best practices" axis is carried by currency duties (R-3, R-4, R-5), not by a curated list — the evidence shows agents need currency and derivation, not a catalogue.
6. *Structural criteria only.* With scripts out of scope, every criterion is a content or structure check — greps over the touched cards, diffs against the change's base commit, `reference-integrity`, `skildeck lint`, the deck's existing `pytest` suite — plus the fresh-context reviewer for form. The runtime effect is therefore not instrumented, and the residual risk is stated in the Cost Frame rather than hidden.
7. *The deck dogfoods the rule.* R-10's own artifact check (S-15) is the change's own criterion table: no criterion in this spec, and no passage in a delivered card, may be carried in from a prior store artifact without derivation from the named requirement.
8. *Single-repo scope.* Every touched path sits under the `.opencode` session-init prefix, so the record is filed in the deck's own store — scope repo and filing home coincide.
9. *The ruling is recorded, not re-litigated.* The 2026-12-15 no-scripts constraint appears as Alternative 1's ground and in §2, with its cost stated in the Cost Frame.

**User Intent / Original Prompt** — (verbatim, dated)

- 2026-12-15: "agents keep cargo culting instead of working properly per deck mandates and working towards implementing and maintaining modern best practices for coding, research, analysis, and for other tasks. brainstorm a fix spec."
- 2026-12-15 (design gate): "proceed to spec creation"
- 2026-12-15 (scope constraint): "no plugins or other script changes are in scope."
- 2026-12-15 (evidence direction): "you will need to read the sqlite db for this additional research material"
- Standing developer rulings carried from `.opencode#2670` §6 (2026-10-26): "script gates are a waste of time"; "the agent always bypasses scripted gates."
- Observed failures (developer-reported, 2026-12-15, and measured — the corpus citations and dated transcript excerpts are in §7 and §9).

## 2. Not Included

- **Any plugin, script, hook, or harness change** — excluded by the developer's 2026-12-15 ruling ("no plugins or other script changes are in scope"). This excludes new `tests-v2` scenario scripts as instruments, and excludes edits to the deck's tools (`local-issues`, `session-init`, `reference-integrity`, `skildeck`) — the change alters the deck's guidance, never its tooling.
- **A curated list of modern best practices for coding, research, or analysis** — excluded (Alternative 6): an undated, unsourced list becomes an authority to imitate.
- **A known-gap register artifact** — excluded (Alternative 7): a new deck artifact with its own consumer contract; recorded as the strongest candidate follow-up spec.
- **Consuming-repository configuration** — excluded: repo-level `instructions` arrays, permission entries, and hook configuration are per-root state, and the change is deck content; consuming repositories receive it by pulling upstream.
- **The dispatch-allocation card, the floor's allocation sentences, and `#2832`'s content** — excluded: unchanged by this change, and named in the preservation set (P-6).
- **The `attic/` archive** — excluded by construction: a frozen archive, and its texts are evidence sources, not copy sources.
- **Changes to card descriptions** — excluded (P-8): descriptions are the router; a quality duty there would mis-route rather than bind.
- **Rewriting the deck's existing research, verification, or test-discipline rule text wholesale** — excluded: R-3, R-4, R-7, R-8, and R-9 change the *form* of existing duties and add the missing instances; they do not replace the duties' content, and the existing clauses stay (P-3).
- **An analysis-sufficiency or method-validity standard** (what makes an analysis adequate, as distinct from a claim's evidence) — excluded: the mined corpus evidences no analysis-sufficiency class, and the analysis side of the complaint is carried by the derivation, source-currency, quality-claim, and absence-claim duties (R-2, R-4, R-8, R-9). A standard nobody stated and no observed failure grounds would be invention (spec card rule 1).

## 3. Requirements

Each requirement is numbered with RFC 2119 vocabulary and states its own negative space; the negations are enumerated in §3.1 and the preserved behaviors in §3.2, each carrying a criterion in §4.

**R-1 — Fit test for an adopted pattern.** When the agent adopts an existing pattern, convention, naming, or structure — from the codebase, a neighbouring artifact, or a prior deliverable — it SHALL first state, in the deliverable's or the session's own record: (a) the requirement or consumer the adopted element serves, and (b) the specific fact of the current situation that makes the adopted form fit. Where no such fact exists, the agent SHALL NOT adopt the form, and SHALL record the deviation and its reason instead. *"The codebase does it this way"*, *"the other module does it this way"*, and *"the template has a field for it"* SHALL NOT count as (b).

**R-2 — Derivation, not transplant.** Every element the agent adds to a deliverable — code, configuration, artifact text, a field, a path, a link form, a structure, a claim — SHALL trace to a named requirement, a named consumer, or a stated fact of the situation. Content, paths, link forms, and structures carried over from a neighbouring surface, a prior artifact, or a template SHALL NOT enter a deliverable without such a trace; where the trace is the precedent itself, the element is transplanted and is a defect.

**R-3 — Interface currency before first use.** Before the first invocation in a session of any command-line tool, script, library API, or service interface, the agent SHALL read that interface's current documented form — the tool's own `--help`, the owning card's reference, or the upstream documentation at the current version — and SHALL NOT invoke it from memory, from a similar tool's shape, or from a prior session's recollection. A failed invocation whose cause is a guessed subcommand, flag, parameter, or signature is a defect under this requirement, and the agent SHALL read the interface before the next attempt.

**R-4 — Source currency for research.** A source the agent cites SHALL be fetched and read in the session that cites it. A search-result snippet, a cached summary, a prior session's recollection, or a secondary description of a primary source SHALL NOT serve as the evidence for a cited claim. Where a claim rests on a source the agent could not fetch, the agent SHALL state that limit in the deliverable rather than cite the source as read.

**R-5 — Practice currency and refresh trigger.** Every currency claim the deck states — about a practice, a tool surface, a package set, or a vocabulary, wherever it appears, dated or undated — SHALL carry a dated currency state and a refresh trigger stating when the claim is re-verified. Each refresh trigger SHALL state its re-verification condition in terms of the claim's currency relative to the work that relies on it — a claim whose stated currency predates the work relying on it is re-verified before it is relied on or extended — rather than as a calendar interval alone. The agent-side counterparts of that duty for the surfaces an agent uses directly are R-3 (interfaces) and R-4 (sources); R-5 states the duty for the claims the deck itself makes. A currency claim carrying no adjacent date is within this requirement: it is the claim that gains one. A dated statement that asserts no currency — one recording that a form is not ratified, or that nothing is claimed — is outside this requirement, and the adjudication that places it outside names it.

**R-6 — Adapt and report where the applicable card does not cover the situation.** When the governing card's procedure does not cover the situation at hand, the agent SHALL proceed under that card's governing principle and SHALL record the gap — in the deliverable or the session's own record — naming the situation and the principle applied. The agent SHALL NOT treat a procedure that does not cover the situation as covering it, and SHALL NOT treat the absence of a matching card as the absence of a duty. The workflow's steps still run (P-1): the disposition this requirement adds is the report, never a licence to skip and never a substitute for a step.

**R-7 — A verdict cites its instrument.** A statement that work is verified, passing, tested, reproducible, or complete SHALL cite the executed output that verifies it, in the same deliverable or the same session record. A verdict whose instrument was not executed — including one satisfied by a label, a template token, a file's mere presence, or a plan's assertion — SHALL NOT be stated. The cited instrument's question SHALL be the claim's question: an instrument that answers a weaker question does not support the verdict.

**R-8 — A quality claim carries its evidence.** A statement that the work is robust, idiomatic, complete, well-tested, current, production-ready, or otherwise good on some axis SHALL carry the check, the cited source, or the stated basis that supports it. Such a claim SHALL NOT be asserted from inspection alone, and a claim scoped to one axis SHALL NOT be stated as a general one. The evidence's scope SHALL match the claim's scope.

**R-9 — An absence claim carries its search scope.** A statement that something does not exist, is absent, is unimplemented, is not applicable, or is already fixed SHALL state the scope of the search that supports it — the paths, branches, or sources swept. A single shallow query, a default-branch read, or a recollection of an earlier session SHALL NOT be the basis of an absence claim. The scope stated SHALL be one that would contain the subject were it present.

**R-10 — Criteria are not templates.** A success criterion the agent authors SHALL assert the deliverable's own behavior or content, derived from the requirement it traces to. A criterion, its wording, or its structure SHALL NOT be carried into a new deliverable from a prior artifact without derivation from the new requirement; a criterion set that repeats a prior artifact's wording where the requirement differs is a defect, and the `implement` card's test-value rule is the model's form for the criterion side.

**R-11 — The completion boundary asks intent, not only criteria.** The fresh-context reviewer at the verify stage SHALL ask whether the deliverable accomplishes the developer's stated intent and not only whether it satisfies the stated criteria, and SHALL report a gap where the criteria pass and the intent does not. The intent's carrier is the scope statement the `work` card already requires; where that statement does not carry the intent, the finding is against the scope statement, never a reviewer's guess.

**R-12 — Change integrity.** The change SHALL leave every touched card's and reference file's content that is not the target of a requirement byte-unchanged, SHALL renumber no existing card or reference item, and SHALL leave the deck's own tooling green at the change tip. A clause added to a card that alters, reorders, or removes another clause of that card that this change does not target is a defect of this requirement, not a side effect of the clause added; the clauses this change targets are the ones §3's displacement register names.

### 3.0 Displacement register (the admission gate's "what it replaces")

The deck's governance card admits a new rule only when it names the content it displaces or justifies the net-zero. Each requirement below names one of three grounds: content this change displaces, retired content it re-admits in current form, or an existing rule it composes with without displacing.

| Requirement | Displaced content, retired content re-admitted, or composition ridden on |
|-------------|------------------------------------------------------------------------------------|
| R-1 | Displaces `programming-principles` principle 2's unqualified clause; the qualified principle remains in its place |
| R-2 | Re-admits #1794's derivation-provenance rule, retired with the pre-rip deck — authored in `attic/guidelines/000-critical-rules.md`, and the rule and its "Cargo Cult" table stand in `attic/guidelines/080-code-standards.md` (l.505–530) |
| R-3 | Re-admits the retired verification-honesty duty that memory is not verification (`attic/guidelines/065-verification-honesty.md`); composes with #2670's live docs-currentness row, which it does not displace |
| R-4 | Composes with the research card's existing source rule — displaced: nothing, the duty stays and its form changes; the net-zero ground is the duty itself, not its wording |
| R-5 | Net-new against the live deck; the pre-rip twenty-principle baseline (`attic/skills/programming-principles/tasks/principles.md`) is not restored — the change carries the currency duty the baseline never stated |
| R-6 | Composes with `implement` item 12 — displaced: nothing, the anti-skip clause stays; re-admits the retired pre-flight guard's substance (`attic/guidelines/023-pre-flight-guard.md`) |
| R-7 | Re-admits the retired verification-honesty duty's evidence requirement (`attic/guidelines/065-verification-honesty.md`); composes with `implement`'s existing RED/GREEN evidence rules, which it does not displace |
| R-8 | Re-admits the retired completeness-gate duty (`attic/skills/completeness-gate/`) |
| R-9 | Net-new against the live deck; the duty appears in the deck's own correction catalog (2026-06-06, lesson 11 — a shallow search reported as a definitive absence) with no live rule carrying it |
| R-10 | Re-admits the retired derivation rule's criterion side (the same retired source as R-2); composes with `implement`'s existing test-value rule, which it does not displace |
| R-11 | Composes with the spec validation standards' live "Problem fit" family — displaced: nothing; the net-zero ground is that the doctrine already has an owner, extended from spec artifacts to the completion boundary |
| R-12 | Net-new change-integrity duty; displaces nothing and retires nothing; the pre-rip pre-flight guard and completeness gate covered part of its ground and are retired |

### 3.1 Must-not-happen enumeration (behavior-space negations)

| ID | Prohibited state | Requirement |
|----|-----------------|-------------|
| N-1 | The agent states a verdict (verified, passing, tested, complete) whose instrument was not executed | R-7 |
| N-2 | The agent asserts a quality property without the check or source behind it | R-8 |
| N-3 | The agent states an absence from a shallow or unscoped search | R-9 |
| N-4 | The agent invokes a tool or library interface from memory, from a similar tool's shape, or from a prior session's recollection | R-3 |
| N-5 | The agent cites a source it did not fetch and read | R-4 |
| N-6 | The agent adopts a pattern whose fitness it never established, or whose stated reason is precedent | R-1 |
| N-7 | The agent's added element has no trace to a requirement, a consumer, or a stated fact | R-2 |
| N-8 | The agent force-fits a procedure to an uncovered situation, or proceeds as though no duty applied | R-6 |
| N-9 | The agent's criterion set repeats a prior artifact's wording where the requirement differs | R-10 |
| N-10 | The deck states a practice row as current with no dated currency state and no refresh trigger | R-5 |
| N-11 | A deliverable satisfies every criterion while failing the developer's stated intent, and the review reports no gap | R-11 |
| N-12 | The deck states a refresh trigger that fires only on a calendar, so a claim whose stated currency predates the work relying on it goes unverified at the moment it matters | R-5 |

### 3.2 Unchanged-behavior enumeration (preservation)

| ID | Behavior that must remain unchanged | Requirement |
|----|------------------------------------|-------------|
| P-1 | `implement` item 12's anti-skip binding — every step runs in order, and a step that appears redundant is not grounds to skip, compress, reorder, or defer | R-6 |
| P-2 | `verify`'s churn rule — flag only gaps that affect correctness or the stated requirements; do not chase style, ceremony, or imagined requirements | R-11 |
| P-3 | The research card's existing source rule — primary sources preferred, snippets never trusted without fetching the page | R-4 |
| P-4 | The floor's safety, authorization, dispatch, and build-tooling clauses | R-6 |
| P-5 | `programming-principles`' deference to codebase consistency as a default, with the fit test as its qualifier — the change does not invert it into personal preference | R-1 |
| P-6 | The dispatch-allocation card, the floor's allocation sentences, and `#2832`'s delivered content | R-6 |
| P-7 | The `#2670` docs-currentness row in the implement pre-implementation table — R-3 adds a first-use interface step and neither duplicates nor weakens it | R-3 |
| P-8 | Card descriptions' trigger semantics — no description is edited to carry a quality duty | R-10 |
| P-9 | The numbering of every existing card and reference item — the change adds clauses as new items and renumbers none, so every existing citation of an item number stays valid | R-12 |
| P-10 | Every touched card's and reference file's content that is not the target of a change requirement — its other rules, their order, and their wording — is byte-unchanged by the change | R-12 |

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| S-1 | `skills/programming-principles/SKILL.md` states the fit test as a numbered procedure whose steps have binary outcomes and whose terminal branch is the recorded deviation | structural | grep for the procedure's anchor steps in the card; fresh-context reviewer confirms each step has a binary outcome and the terminal branch is present |
| S-2 | The clause "Existing patterns, naming, and structure win over personal preference" no longer appears in the deck's tracked content (absence criterion) | structural | the whitespace-tolerant `rg -U "Existing patterns,\s+naming,\s+and\s+structure\s+win\s+over\s+personal\s+preference"` over the deck repository's tracked text files — excluding `attic/` and `node_modules/` — returns no match at the change tip; the pattern is verified to match the clause's current line-wrapped form at the pre-change tip, so a match there is a failure |
| S-3 | `skills/implement/SKILL.md` and `skills/verify/SKILL.md` each state the derivation requirement as a numbered procedure carrying the precedent-is-not-a-trace branch | structural | grep for each card's anchor; fresh-context reviewer confirms the branch's presence and binary form |
| S-4 | `skills/implement/references/implementation-workflow.md`'s pre-implementation table carries a first-use interface step whose scope names command-line tools, scripts, library APIs, and service interfaces, and whose steps are binary | structural | grep for the row's anchor in the table; reviewer confirms scope and step form |
| S-5 | No touched card states or implies that a tool or library interface may be invoked from memory or from a similar tool's shape (absence criterion) | structural | reviewer read of the touched cards; `rg` for "from memory" and comparable phrasings outside the R-3 clause, each hit adjudicated |
| S-6 | `skills/research/SKILL.md` states the fetch-before-cite rule as a numbered procedure with binary steps, and `skills/verify/SKILL.md` carries the review-side instance | structural | grep for each card's anchor; reviewer confirms step form |
| S-7 | Every currency claim the deck states carries both a dated currency state and a refresh trigger | structural | a deck-wide, case-insensitive sweep of the currency-claiming vocabulary over the deck's tracked card, reference, and guideline files: the seven tokens `currency-verified`, `verified against`, `as of`, `industry-standard`, `modern`, `deck-invented`, `per standard practice`, plus the dated-provenance form — a provenance comment asserting a currency state with an adjacent date, in the form `Currency-verified <date>` or `verified against <source> <date>`; a provenance comment carrying a date without asserting a currency state is not that form and is not a hit; the sweep's hits are the candidate set, the reviewer adjudicates each hit under R-5's scope rule — a currency claim about a practice, tool surface, package set, or vocabulary is in scope whether or not it currently carries a date, and a dated statement that asserts no currency is out of scope — every adjudicated claim is checked for both fields, and the reviewer states the sweep's coverage against that rule so that a claim the vocabulary missed is a finding against this criterion |
| S-8 | No currency claim the deck states asserts currency or modernity without an adjacent date (absence criterion) | structural | the same sweep and adjudication as S-7; every claim adjudicated in scope is checked for an adjacent date, and the adjudication covers every hit the sweep returned — the date check applies to the in-scope claims, including the ones that carry no date yet |
| S-9 | `skills/implement/SKILL.md` item 12 carries the paired adapt-and-report clause, naming the disposition's carrier | structural | grep for the clause's anchor; reviewer confirms it names the record's carrier |
| S-10 | `floor.md` gains exactly one clause — the uncovered-situation routing sentence — and no other floor clause changes | structural | `git diff` of `floor.md` against the change's base commit shows one added sentence and no other change |
| S-11 | `skills/implement/SKILL.md` and `skills/verify/SKILL.md` each state that a verdict cites the executed output that verifies it | structural | grep for each card's anchor; reviewer confirms the clause names the executed output |
| S-12 | `skills/implement/SKILL.md` and `skills/verify/SKILL.md` each state that a quality claim carries the check or source behind it | structural | grep for each card's anchor; reviewer confirms the clause names the evidence kinds |
| S-13 | `skills/research/SKILL.md` and `skills/verify/SKILL.md` each state that an absence claim states the search scope behind it | structural | grep for each card's anchor; reviewer confirms the clause names the scope |
| S-14 | `skills/spec/SKILL.md` states the criteria-authoring anti-imitation rule with the precedent-is-not-a-derivation branch | structural | grep for the clause's anchor; reviewer confirms the branch's presence |
| S-15 | This change's own artifacts carry no criterion wording or card passage copied from a prior store artifact (absence criterion; the change dogfoods the rule it states) | structural | reviewer compares this spec's criterion table and each delivered card passage against the store's prior spec artifacts; the diff of every touched card against its base shows each added passage derived from a named requirement |
| S-16 | `skills/verify/SKILL.md`'s reviewer charter states the intent-versus-criteria question and names the scope statement as the intent's carrier | structural | grep for the clause's anchor; reviewer confirms it names the carrier |
| S-17 | `skills/implement/SKILL.md` item 12's anti-skip clause is byte-unchanged by the change (preservation) | structural | `git diff` of the file against the change's base commit shows no modification within that clause |
| S-18 | The `#2670` docs-currentness row in `skills/implement/references/implementation-workflow.md` is byte-unchanged by the change (preservation) | structural | `git diff` of the file against the change's base commit shows no modification within that row |
| S-19 | `skills/verify/SKILL.md`'s churn rule is byte-unchanged by the change (preservation) | structural | `git diff` of the file against the change's base commit shows no modification within that rule |
| S-20 | `programming-principles`' codebase-deference principle survives as a default, qualified by the fit test rather than replaced by it (preservation) | structural | reviewer reads the principle as delivered and confirms the deference clause and the fit-test qualifier are both present |
| S-21 | The dispatch-allocation card is byte-unchanged by the change (preservation); the floor's allocation sentences are covered by S-10, which measures the floor's one added sentence against the rest of the floor | structural | `git diff` of `skills/dispatch-allocation/` against the change's base commit shows no modification within it |
| S-22 | No card description is edited by the change (preservation) | structural | `git diff` against the change's base commit shows no modification to any card's `description:` frontmatter field |
| S-23 | Every `Read [Text](path)` link introduced by the change resolves from its own file's directory depth | structural | `./.opencode/tools/reference-integrity` exits 0 at the change tip |
| S-24 | The deck's card lint reports no finding on the changed content | structural | `./.opencode/tools/skildeck lint` reports 0 findings at the change tip |
| S-25 | No deck rule currently asserted in the deck's rule-assertion suite regresses: the suite passes at the change tip, and the assertions it makes are assertions about deck content | structural | `cd .opencode && uv run pytest` exits 0 at the change tip; the suite's assertions read the deck's cards, so a passing run evidences the deliverable's rule content, not the runner's operation |
| S-26 | No existing card or reference item is renumbered by the change, so every existing citation of an item number stays valid (preservation) | structural | `git diff` against the change's base commit shows the touched cards' and reference files' existing numbered items in their original order and numbering; every citation of a touched item number elsewhere in the deck resolves to the same item |
| S-27 | Every touched card's and reference file's untargeted content is byte-unchanged by the change — its other rules keep their wording and their order (preservation) | structural | `git diff` of each touched card and reference file against the change's base commit, with the clauses this change targets excluded from the comparison: no line outside those clauses is modified or removed, and the modified-and-removed line set outside them is empty. The targeted clauses are the ones §3's displacement register names — R-1's replaced principle 2 among them — and their own criteria carry the check on them |
| S-28 | Every in-scope currency row's refresh trigger states its re-verification condition in terms of the claim's currency relative to the relying work, not as a calendar interval alone | structural | the same sweep and adjudication as S-7; each in-scope row's trigger text adjudicated against that condition, with a calendar-only trigger recorded as a failure |

## 5. Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| `.opencode#2832` (open, branch `feature/2832-context-economy-dispatch`) | Its in-flight deck changes touch three cards this change also touches (`skills/implement/SKILL.md`, `skills/research/SKILL.md`, `skills/spec/SKILL.md` — the last carries #2832's new rule-6 clauses, which sit where R-10's insertion lands) and add sentences to `floor.md`. R-10's clause therefore lands adjacent to #2832's rule-6 text, and this change's implementation stacks after that branch's content settles so the two card edits do not conflict. This change's implementation lands after that branch's content settles, so the two changes' card edits do not conflict and the floor's single-new-clause criterion (S-10) is measured against one base. | pending |
| `.opencode#2670` (delivered) | Owns the docs-currentness row this change preserves (P-7) and the floor counterweight clauses P-4 keeps unchanged. | satisfied |
| `.opencode#1794` (closed, pre-rip) | The derivation rule's prior art; the content R-2 generalizes. | satisfied |
| The developer's session transcript store (`~/.local/share/opencode/opencode.db`, read-only) | The evidence base for R-1 through R-11; no change is made to it. | satisfied |
| The deck's correction catalog (`.opencode/.issues/lessons-learned/`) | The dated record of the same class in the deck's own history; the deck's own wording cited in §1. | satisfied |
| The research cards — `2026-12-15-harness-context-limit-compaction-and-decision-pinning.md` (the mechanism survey behind Alternative 1) and `sc-subject-matter-byte-exact-performativity.md` (the basis for R-10: no equivalent governs SC writing in the spec card) in this repository's store (`.opencode/.issues/research-cards/`), and `thinking-block-verification-checkpoint.md` (the form doctrine: a numbered procedure with binary checks is harder to skip than prose) in the parent repository's store (`opencode-config/.issues/research-cards/`) | The form doctrine, the mechanism survey, and R-10's basis. | satisfied |
| `skills/verify/SKILL.md`'s fresh-context reviewer charter | The enforcement surface R-11 amends; its churn rule is preserved (P-2). | satisfied |
| The deck-governance card (`skills/skill-creator/SKILL.md`) | The change's deck edits pass the admission gate at implementation. The gate's "what it replaces" clause is discharged by §3's displacement register, which names for each requirement the content it displaces, the retired content it re-admits, or the composition it rides on; the gate's predicate classification is discharged by every criterion being a content or structure check and every rule being intent-decidable. | pending |

## 6. Traceability

| Requirement | Success criteria |
|-------------|-------------------|
| R-1 | S-1, S-2, S-20 |
| R-2 | S-3, S-15 |
| R-3 | S-4, S-5, S-18 |
| R-4 | S-6 |
| R-5 | S-7, S-8, S-28 |
| R-6 | S-9, S-10, S-21 |
| R-7 | S-11 |
| R-8 | S-12 |
| R-9 | S-13 |
| R-10 | S-14, S-15, S-22 |
| R-11 | S-16, S-19 |
| N-1 (R-7) | S-11 |
| N-2 (R-8) | S-12 |
| N-3 (R-9) | S-13 |
| N-4 (R-3) | S-5 |
| N-5 (R-4) | S-6 |
| N-6 (R-1) | S-1, S-2 |
| N-7 (R-2) | S-3 |
| N-8 (R-6) | S-9, S-10 |
| N-9 (R-10) | S-14, S-15 |
| N-10 (R-5) | S-7, S-8 |
| N-12 (R-5) | S-28 |
| N-11 (R-11) | S-16 |
| P-1 | S-17 |
| P-2 | S-19 |
| P-3 | S-6 |
| P-4 | S-10 |
| P-5 | S-20 |
| P-6 | S-10, S-21 |
| P-7 | S-18 |
| P-8 | S-22 |
| P-9 | S-26 |
| P-10 | S-27 |
| R-12 | S-23, S-24, S-25, S-26, S-27 |
| Root cause 1 — the deck states procedure and leaves the product undefined | R-1, R-2, R-4, R-5, R-7, R-8, R-9, R-11 → S-1, S-2, S-3, S-6, S-7, S-8, S-11, S-12, S-13, S-15, S-16, S-28 |
| Root cause 2 — two live rules license imitation and force-fit | R-1, R-6 → S-1, S-2, S-9, S-10 |
| Mechanism — the deck's duties reach the agent as prose read as material | The requirement *form* (numbered procedures with binary checks and a stated disposition) and its placement (the card loaded at the act) → S-1, S-3, S-4, S-6, S-9, S-11, S-12, S-13, S-14, S-16 |

Every requirement traces to at least one success criterion; every criterion traces to at least one requirement. The root-cause rows follow the rule that each lists the requirements the root cause accounts for and the substantive criteria those requirements own; §1 states two defects and one mechanism, and the third row below is that mechanism — the form and placement the approach takes in answer to both defects — not a third defect; the preservation criteria belong to the preservation rows above them and are not repeated there.

## 7. Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| Developer session transcript store | Local database (SQLite, read-only) | `~/.local/share/opencode/opencode.db` — `session_v2` (4,222 rows), `session` (1,604), `part` (264,810), `session_message` (176,688 rows at mining time — the table's row count, not an assistant-message count; the assistant rows were ≈153k), `session_part` (26,405) | Executed queries on 2026-12-15 over four corpora with per-session tool/timestamp adjacency; the per-class session counts are the mining dispatch's detector output and are not independently reproducible from the store; the per-instance counts, the quotations, and the session identifiers below are, and are listed with the store query that reproduces each. The per-instance invocation counts below were re-verified by direct query against the store on 2026-12-15, and the loop's re-verification history is recorded in the issue's validation record (`.opencode/.issues/2836/audit/validation.yaml`), not here |
| Mined instances for R-1, R-2 | Transcript excerpts | `ses_da4efd658ffeN2ixIzEmKrp4IH` (2026-12-09, self-reported transplant of `#2661` boilerplate); `ses_e0e18547cffeHWe5tJ4PtCy3qD` (2026-11-19); `ses_e038115aaffe81hRIpYVPvXOEB` (2026-11-21) | Read from the store 2026-12-15 |
| Mined instances for R-3 | Transcript excerpts | `ses_e52022525ffeoYfWRYUBdXb1Dp` (2026-11-05); `ses_e53e850bcffeQ3NJzygpnnMr9r` (2026-11-05); 221 sessions across 48 distinct dates | Read from the store 2026-12-15; 83 sessions carry a hard failure signature, 67 without a prior interface read |
| Mined instances for R-4 | Transcript excerpts | `ses_e722a6334ffeNLsFstYFmKxfqx` (2026-10-30: 5 search invocations, 0 page fetches — re-verified against the store 2026-12-15); `ses_e626de80effevoFU0xORAQjnDa` (2026-11-02); `ses_e954ff2f0ffeKKblolxnvdGTSd` (2026-10-23) | Read from the store 2026-12-15 |
| Mined instances for R-5, R-6 | Transcript excerpts | `ses_dce0acecdffdShFHAThq6vMWT6` (2026-12-01, deck routing hole filed upstream); `ses_dc6af93d5ffefekrDVkwZsb7Fx` (2026-12-03 — a later session, two days after the filing, labelling its own output as a sanctioned instrument) | Read from the store 2026-12-15 |
| Mined instances for R-7 | Transcript excerpts and deck catalog | `ses_0efeceb89ffeHje9FTiSLptyqJ` (2026-06-28: 48 bash invocations of 102 tool parts, none executing a test, the verdict stated anyway — re-verified against the store 2026-12-15); `lessons-learned/session-2026-06-27/README.md` (*"the agent declares PASS without any solver"*); `session-2026-06-28/README.md` (*"a direct content generation masquerading as a pipeline execution"*) | Read from the store and the deck's catalog 2026-12-15; the 2026-06-28 instance above was read from the store, while the two catalogued 2026-06 lessons' own transcripts (#1457, #1543) are not retained in this database and are cited from the deck's own dated record |
| Mined instances for R-8 | Transcript excerpts | `ses_e5ad14301fferkqiRzZ63RhCoD` (2026-11-04); `ses_defd0aa8bffeimSCb3RU6R74TN` (2026-11-25); `ses_dbb0ab1a1ffe4i1cK8orp5cFKn` (2026-12-05) | Read from the store 2026-12-15 |
| Mined instances for R-9 | Transcript excerpts | `ses_e56396108ffet5xlhT4z09fHFL` (2026-11-05, self-correction: *"I was wrong to dismiss the question from a single grep"*); `ses_e18682eb0ffdWf84pudvzhOW2p` (2026-11-17); `ses_e913fd065ffecf50w2qBPRGH4W` (2026-10-24); `ses_e5746487cffeOdP5a6VHV1l4tt` (2026-11-04) | Read from the store 2026-12-15 |
| Deck correction catalog | Local store artifacts | `.opencode/.issues/lessons-learned/` — twelve session catalogs, 35 lesson entries | Read 2026-12-15 (dispatched survey) |
| Prior deck specs | Local store artifacts | `.opencode/.issues/1794/spec.md`; `.opencode/.issues/2670/spec.md`; `.opencode/.issues/2832/spec.md` and `2832/research/observed-failure-20261214-cargo-culting.md` | Read 2026-12-15 |
| Deck coverage and gap survey | Sub-agent findings (2026-12-15) | `skills/`, `guidelines/`, `reference/`, `floor.md` — quality-rule inventory, ritual-vs-substance coverage, practice-currency gaps, overlap map | Produced by a dispatched read-only survey on 2026-12-15; every gap claim re-checked against the cited file before use here |
| Form doctrine for numbered binary checks | Research card, parent repository's store | `opencode-config/.issues/research-cards/thinking-block-verification-checkpoint.md` (2026-07-12, confidence 0.9) — the file lives in the parent repository's store, not this repository's; it is a read-only source | Read 2026-12-15 |
| Mechanism survey (Alternative 1) | Research card | `.opencode/.issues/research-cards/2026-12-15-harness-context-limit-compaction-and-decision-pinning.md` (2026-12-15, confidence 0.9) | Read 2026-12-15; the card's own external citations were live-verified on 2026-12-15 and are not re-verified by this spec's author — they are cited here as that card's record, not as this spec's independent verification |
| Deck-internal performativity | Research card | `sc-subject-matter-byte-exact-performativity.md` (2026-11-04, confidence 0.85) — its finding that 35 tickets in the deck store carry byte-identical language, and its §4 statement that no equivalent governs SC writing in the spec card, which is the basis for R-10 | Read 2026-12-15; the card's own Gaps note — that the 35-ticket population was not exhaustively read — is carried as the card states it |
| Retired baselines (evidence, not copy sources) | Archived deck content | `attic/guidelines/080-code-standards.md` (the "Cargo Cult" table, l.505–530); `attic/skills/programming-principles/tasks/principles.md` (the twenty-principle baseline); `attic/guidelines/000-critical-rules.md` (`#1794`'s target) | Read 2026-12-15 |
| Live deck surfaces this change amends | Deck content | `skills/programming-principles/SKILL.md` (principle 2), `skills/programming-principles/references/practices.md`, `skills/programming-principles/references/dependency-injection.md`, `skills/java/SKILL.md`, `skills/java/references/dependency-injection.md`, `skills/python/references/conventions.md`, `skills/python/references/uv.md`, `skills/gradle/references/packaging-spi.md`, `skills/test-discipline/SKILL.md`, `skills/godot/SKILL.md`, `skills/zola/references/source-registry.md`, `skills/zola/references/tera-template-context.md`, `skills/wiki-operations/references/remediation-submodule-to-subrepo.md`, `skills/implement/SKILL.md`, `skills/implement/references/implementation-workflow.md`, `skills/research/SKILL.md`, `skills/verify/SKILL.md`, `skills/spec/SKILL.md`, `floor.md` | Read 2026-12-15; the practice-row currency states read: DI tier table "Currency-verified against live sources 2026-10-07"; `practices.md` carries no date and `skills/programming-principles/SKILL.md`'s industry-standard expectations rows carry neither field; `python/references/conventions.md` asserts "modern built-in generics" (3.9+ syntax) with no dated currency state; `java/SKILL.md` and `java/references/dependency-injection.md` carry the 2026-10-07 verification date; `godot/SKILL.md` records a CLI-surface verification dated 2026-10-07; `zola/references/source-registry.md` and `zola/references/tera-template-context.md` carry as-of dates (2026-10-24, 2026-10-26) without refresh triggers; `gradle/references/packaging-spi.md` and `python/references/uv.md` carry dated tool-surface verifications (2026-10-07) with no refresh trigger — no deck practice row carries a refresh trigger today. The sweep's full return set and each hit's adjudication are enumerated in the sweep adjudication table below, which is the touched-surface list's derivation |

### Sweep adjudication (the touched-surface list's derivation)

The currency-claim sweep's vocabulary is S-7's, run over the deck's tracked card, reference, and guideline files. Every hit and its adjudication follows, so the touched-surface list is the sweep's adjudicated output rather than a hand-maintained list.

| Sweep hit | Adjudication under R-5's scope rule |
|-----------|-----------------------------------|
| `skills/programming-principles/SKILL.md` | In scope — industry-standard expectation rows stating practice with no date |
| `skills/programming-principles/references/practices.md` | In scope — the industry-standard practice rows, undated |
| `skills/programming-principles/references/dependency-injection.md` | In scope — the tier table's dated currency state with no refresh trigger |
| `skills/java/SKILL.md` | In scope — the recommended-package set's dated currency state with no refresh trigger |
| `skills/java/references/dependency-injection.md` | In scope — the DI landscape's dated currency state with no refresh trigger |
| `skills/python/references/conventions.md` | In scope — a convention asserting currency with no date |
| `skills/python/references/uv.md` | In scope — a tool-surface verification dated 2026-10-07 with no refresh trigger |
| `skills/gradle/references/packaging-spi.md` | In scope — a tool-surface verification dated 2026-10-07 with no refresh trigger |
| `skills/godot/SKILL.md` | In scope — a tool-surface verification dated 2026-10-07 with no refresh trigger |
| `skills/test-discipline/SKILL.md` | In scope — a deck-invented vocabulary's dated disclosure with no refresh trigger |
| `skills/zola/references/source-registry.md` | In scope — the per-row as-of dates with no refresh trigger |
| `skills/zola/references/tera-template-context.md` | In scope — a dated version pairing with no refresh trigger |
| `skills/wiki-operations/references/remediation-submodule-to-subrepo.md` | In scope — a tool-surface verification (git-rm semantics) carrying no date of its own; the file's only date, 2026-10-06, belongs to the design discussion, so this row needs a date added as well as a refresh trigger |
| `skills/work/SKILL.md` | Out of scope — "the check that 'done' is verified against is the criterion the `verify` card's fresh-context reviewer measures" describes a criterion, not a currency claim |
| `skills/email-management/SKILL.md` | Out of scope — "success is verified against the server" describes a delivery check, not a currency claim |
| `skills/git-workflow-cleanup/SKILL.md` | Out of scope — "reachability is verified against the pushed head and base refs" describes a check, not a currency claim |
| `guidelines/ainglish-writing-discipline.md` | Out of scope — a dated statement that a form is not ratified asserts no currency |

Thirteen hits are in scope and name the touched surfaces R-5 reaches; four are adjudicated out and are named here so that the out-of-scope set is not asserted by count alone.

## 8. Cost Frame

| Criterion group | Acting on the verification costs | Skipping it costs |
|-----------------|-------------------------------|--------------------|
| S-1…S-16, S-28 (clause presence and form) | A grep plus a fresh-context read of each touched card; minutes | The deck ships the duties as unbindable prose — the class that has recurred since the rip; the 221-session class continues unchanged |
| S-2, S-5, S-8 (absence criteria) | One `rg` sweep and a reviewer adjudication of the hits; minutes | The unqualified imitation rationale and the undated practice rows stay in the deck, and the agent's most-copied reasons keep pointing at them |
| S-15 (the change dogfoods its own rule) | A reviewer comparison of the delivered passages against prior store artifacts; hours | The change teaches the class it forbids: a deck artifact that copies prior artifacts is the exemplar agents copy |
| S-17…S-22, S-26, S-27 (preservation) | Four diffs against the change's base commit plus two reviewer reads; minutes; S-27 adds one diff per touched card, which rides the same diff | The pipeline's anti-skip binding, the review's finding bar, the deck's consistency default, or the router's descriptions are silently altered by a quality change — the failure mode the deck's own history records (the rip's silent losses) |
| S-23…S-25 (deck tooling health) | Three existing commands at the change tip; minutes | A cross-reference or card-lint regression ships with the change; the deck's own tooling is the first thing the deck must keep working |
| The change as a whole | Twelve numbered procedures across eight cards, ten references, and `floor.md`; one implementation cycle | The measured class continues: in the mined corpus, 221 sessions guessed an interface, 13 cited unfetched sources, 12 asserted absence from a shallow search, 9 stated a verdict without an instrument, and 6 transplanted content — and the developer's standing complaint is that agents keep cargo-culting rather than working properly |
| Runtime effect (not instrumented) | — | With scripts out of scope, no criterion observes the agent's behavior at run time; the residual risk is the recorded prose-decay risk `.opencode#2670` accepted by developer ruling. The developer can restore behavioral instrumentation by lifting the 2026-12-15 constraint; until then, the honest statement is that this change alters what the deck says, and the deck's own record is that saying alone has not always been enough |

## 9. Edge Cases

| Category | Condition | Expected behavior | Resolution |
|----------|-----------|-------------------|------------|
| Card coverage | The situation is covered by no card at all | R-6: the agent proceeds under the closest governing principle and records the gap; it never proceeds as though no duty applied | The gap record names the situation and the principle applied |
| Card coverage | A card covers the situation only partially | R-6: the covered part runs unchanged (P-1); the uncovered part is reported rather than force-fit | Same gap record; the covered steps are unchanged |
| Interface currency | The tool has no `--help`, no reference, and no reachable documentation | R-3: the absence of an interface is itself stated; the agent makes the narrowest invocation it can justify and records the uncertainty | Stated in the session's record; no invocation is presented as verified |
| Interface currency | The agent believes it already knows the interface | R-3: knowledge is not reading; the check applies regardless of confidence | The interface is read before the first call |
| Interface currency | The first call fails on a guessed flag and the interface then reads the flag | R-3: the failed call is a defect under this requirement, not a cost of discovery the agent may repeat | The interface is read before the next attempt; the failure is not repeated |
| Source currency | The source cannot be fetched (paywall, login, network) | R-4: the claim states the limit; the source is not cited as read | The deliverable carries the stated limit |
| Source currency | The claim rests on a secondary source describing a primary one | R-4: the secondary source is cited as such; the primary is named as unverified | The claim's confidence carries the gap |
| Absence claim | The absence is genuine and the scope stated is broad | R-9: the claim stands with its scope | — |
| Absence claim | The scope is broad but a path was excluded | R-9: the excluded path is named in the scope; the claim is scoped to what was swept | The claim names the exclusion |
| Quality claim | No cheap check exists for the property | R-8: the claim is scoped to what was checked, or is not made | No unscoped claim |
| Fit test | The codebase's convention is genuinely the right fit | R-1: the fit fact is stated; the convention is adopted | — |
| Fit test | The codebase's convention is stale for the situation | R-1: the deviation is recorded with its reason; the fit test overrides the deference default (P-5 keeps deference as the default, not as an override of a stated fact) | The deviation is recorded; the change carries the reason |
| Fit test | The agent adopts a pattern from a prior *artifact* rather than the codebase | R-2: the element traces to a requirement or consumer; precedent alone does not qualify | A prior artifact is evidence, not a trace |
| Verdict | The instrument exists but is expensive to run | R-7: the cost is stated; the verdict waits for the instrument or is not stated | No verdict without the instrument |
| Verdict | The instrument was executed but its output was not captured | R-7: the output is captured and cited; an uncaptured run is not a cited instrument | The run's output is captured in the same session record |
| Completion boundary | The reviewer lacks the developer's intent because the scope statement does not carry it | R-11: the finding is against the scope statement, never a reviewer guess | The `work` card's scope-statement rule is the finding's target |
| Completion boundary | Every criterion passes and the intent is ambiguous rather than unmet | R-11: the reviewer reports the ambiguity rather than assuming either verdict | The report names the ambiguity |
| Practice currency | A practice row's currency cannot be re-verified | R-5: the row records the lapse and is not relied on for a new requirement | The row states the lapse |
| Practice currency | A dated currency claim states itself in vocabulary the sweep does not match | S-7's adjudication states the sweep's coverage against R-5's scope rule; a claim the vocabulary missed is a finding against the criterion and is brought under R-5 rather than left without a refresh trigger |
| Practice currency | A dated statement asserts no currency — one recording that a form is not ratified, or that nothing is claimed | The adjudication places it outside R-5's scope and names it, so it is neither silently ignored nor given a refresh trigger it does not need |
| Deck-internal | A prior artifact's wording is genuinely the right wording for the new requirement | R-10: the criterion is derived from the new requirement; identical wording where the requirement differs is a defect, identical wording where the requirement is the same is not | Derivation is recorded either way |
| Sequencing | `#2832`'s in-flight card edits land after this change's base is taken | Dependency: this change's implementation re-bases onto the settled content before its card edits, so the diffs in S-10, S-17…S-22 measure against one base | The plan carries the re-base step |

## 10. Completion gate

Every success criterion (S-1 through S-28) passes before the deliverable is complete — all-or-nothing; partial implementation is not permitted. A criterion that cannot pass stops the cycle for the reason it cannot pass, never a silent pass.

## 11. Adoption posture

This artifact is authored wholly under the spec structure standard (`.opencode/skills/spec/references/spec-structure-standards.md`) as that standard stands at authoring time; no layout is carried in from a prior store artifact, and the store's prior spec artifacts are not retroactively converted by this change. The change's own deck content is authored from the named requirements in §3 and from the surfaces' stated facts — never by transplanting a passage from another deck file, another repository's deck, or the `attic/` archive; the `attic/` texts and the store's prior artifacts are evidence sources for this spec, not copy sources for its deliverable.

🤖 Co-authored with AI: build/plan agent (minimax-m3.1-flash)
