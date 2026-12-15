<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->

# Spec: bounded dispatch charters — every sub-agent dispatch states its stop condition, and a dispatch that passes it is aborted and recovered

## 1. Intent and Executive Summary

**Problem Statement.** A dispatched sub-agent given an open-ended charter can deliberate without end and return no deliverable, because no deck surface states what a dispatch prompt must bound or what the dispatching session must do when a dispatch stops delivering.

The measured instance is a fresh-context validation reviewer dispatched to judge one spec, read from the developer's own transcript store (`~/.local/share/opencode/opencode.db`, read-only) on 2026-12-15:

- **Unbounded charter** — `ses_d84768acaffeYZKk3t5o1zBD83`, "Validate spec 2836 round 7": **125 tool calls, 74 reasoning parts, 24 text parts, 48.9 minutes** elapsed, and the dispatch ended **interrupted with no verdict**.
- **Bounded charter** — `ses_d8447188cffef3pK0tAQoYfHys`, "Validate spec 2836 round 7": the same reviewer class, the same artifact, the same criteria source, with one variable changed (the charter carried an explicit budget, a priority order, and a stop instruction): **63 tool calls, 26 reasoning parts, 12.2 minutes**, and the dispatch **succeeded**, returning a FAIL with four named findings.

The two sessions differ in one respect that is measurable and load-bearing: the unbounded charter asked the reviewer to verify *"every surface it names," "every quoted clause and every quoted transcript passage,"* and *"every cited session identifier"* with no statement of when to stop, and the reviewer extended the work list as it went — 114 shell commands, **all byte-distinct**, so this was not a repetition loop but an open-ended enumeration. The bounded charter named the checks, bounded the effort, and said what to do when a check could not be completed inside the budget.

**Root Cause / Motivation.** The deck owns this failure shape in a sibling surface and does not carry it to the dispatch surface. `tests-v2/AGENTS.md` §14 states the doctrine for behavioral runs: *"A behavioral run that goes off-track — looping on identical tool input, spinning in reasoning without goal-relevant tool calls, or stuck in a sub-agent dispatch — burns its full 600-900s timeout with no diagnosis and no partial evidence collected at the moment of failure."* It then names four hard-abort signals — identical tool input at least three times, a stuck sub-agent dispatch, a reasoning runaway, and a semantic off-track judgment — plus an evidence-sufficiency early exit, and it requires that the diagnosis be recorded rather than the timeout merely waited out.

Two gaps separate that doctrine from the general dispatch path. First, the charter: nothing states that a dispatch prompt must carry the unit's stop condition, its deliverable shape, its completion check list, or what the unit does with a check it cannot complete inside its stated budget — so a dispatch prompt's contents are governed only by what a given card happens to dictate, and the reviewer charter is the one the deck dictates most expansively (the `verify` card's rule 1 asks a reviewer to read "the primary artifacts directly," and rule 2 tells it to include a churn rule verbatim; neither bounds the reading). Second, the dispatching session: the `dispatch-allocation` card states that a dispatched unit's own reading must fit in one context and that the dispatching session proceeds with non-overlapping work while a dispatch is in flight — but it never states that the session observes the dispatched unit against a bound and aborts one that has passed it, so the only observed recourse was to let the dispatch run to its natural end and then cancel it by hand.

Why now: the developer directed this fix on 2026-12-15 — *"file a follow-up fix spec to address the endless deliberation issue and its cause and the need to always provide sub-agents with bounded task instructions."* The cause and the fix are one thing: the bound is stated in the charter the dispatching session composes, and the session that wrote the unbounded charter had nothing to state.

**Approach Chosen.** Four requirements, deck content only, each a **numbered procedure with binary checks and a stated disposition**, placed in the card loaded when the act happens, so the duty rides a surface the agent reads rather than catalogues. R-1 and R-2 land in `skills/dispatch-allocation/SKILL.md` — the card that already owns *"how large a dispatch's unit is"* — and state the charter's stop condition and the session's duty to state the bound before issuing the dispatch. R-3 lands in `skills/verify/SKILL.md` and, by reference to it, in the two validation criteria sources (`skills/spec/references/validation-standards.md`, `skills/plan/references/plan-validation-standards.md`), so the reviewer charter that the measured instance lacked is the charter the deck now states. R-4 lands beside R-1 and R-2 and states the abort-and-recover duty for a dispatch that passed its bound without a deliverable. Enforcement is charter, placement, and the fresh-context review; the framework-enforced branch — a runtime monitor watching a dispatched unit's progress — is closed by the developer's standing ruling and is recorded with that ground rather than dismissed on merit.

**Alternatives Considered & Why Discarded.** (a) A runtime monitor that watches a dispatched unit's tool calls and aborts it on a stall — discarded: it is a script, the developer's standing ruling (`.opencode#2670` §6, 2026-10-26) is that *"script gates are a waste of time"* and *"the agent always bypasses scripted gates,"* and the same ruling governs the framework-enforced branch here. (b) A universal numeric ceiling — a tool-call count or a wall-clock limit applied to every dispatch — discarded: the `dispatch-allocation` card's own unit-sizing rule distinguishes work classes whose readings differ by an order of magnitude, so one number mis-fits every class but one; the bound is stated per unit, by the session that knows the unit. (c) Amending `tests-v2/AGENTS.md` §14's monitoring mandate instead of the dispatch cards — discarded: that surface governs behavioral runs of the harness, not the deck's own dispatches, and its doctrine is sound as written. (d) Requiring only that the *dispatching* session watch for a stall, with the charter unchanged — discarded: the measured instance's charter is what produced the open-ended enumeration; a watcher over an unbounded charter still watches an unbounded work list. (e) A cap on the number of dispatches a session may issue — discarded: the one-in-flight bound already governs concurrency and the change composes with it; nothing in the measured instance was a dispatch-count problem.

**Key Design Decisions.** (1) *The bound is charter-borne, not monitor-borne.* The fix lands in the prompt the dispatching session composes, because that session is the only actor that can state a bound appropriate to the unit it is about to dispatch — and because a charter-borne bound is what the deck can express in prose without the script the ruling excludes. (2) *The bound is a state, not a number.* The charter states the unit's stop condition, its deliverable shape, its completion check list, and its budget; the session states the bound in its own reasoning before the dispatch issues, reusing the decision-record discipline the same card already requires for the dispatch-or-inline call. (3) *The reviewer charter is stated, not summarized.* R-3 writes the bound into the `verify` card's charter and carries it into the two validation criteria sources by reference, so the three review dispatches the deck owns share one charter rather than three. (4) *Abort-and-recover is agent-owned.* R-4 states the abort as the session's own judgment with no developer token, composing with the deck's existing loop-owned recovery clause; the developer's authorization vocabulary keeps its meaning for recovery outside a deck-owned loop. (5) *The deck's existing bounds stand.* The floor's one-in-flight bound, no-batching rule, and slot-lifetime rule are untouched; this change composes with them rather than restating them, and the preservation set pins them. (6) *Single-repo scope.* Every touched path sits under the `.opencode` session-init prefix, so the record is filed in the deck's own store — scope repo and filing home coincide.

**User Intent / Original Prompt** — (verbatim, dated)

- The developer's directive, 2026-12-15: *"file a follow-up fix spec to address the endless deliberation issue and its cause and the need to always provide sub-agents with bounded task instructions. (use sub-agents where possible)."*
- The developer's standing ruling, carried from `.opencode#2670` §6, 2026-10-26: *"script gates are a waste of time"* and *"the agent always bypasses scripted gates."*
- The developer's standing ruling, 2026-12-15 (recorded on the sibling record `.opencode#2836`): *"no plugins or other script changes are in scope."*

**Observed failures** (the store, read-only, 2026-12-15; every per-instance figure below carries the query that reproduces it in §7)

- `ses_d84768acaffeYZKk3t5o1zBD83` — the unbounded-charter validation reviewer: 125 tool calls, 74 reasoning parts, 24 text parts, 48.9 minutes, **interrupted**, no verdict.
- `ses_d8447188cffef3pK0tAQoYfHys` — the bounded-charter re-dispatch of the same review: 63 tool calls, 26 reasoning parts, 12.2 minutes, **succeeded**, verdict returned.
- The 114 shell commands of the unbounded dispatch were byte-distinct (114 distinct full command strings, 109 distinct trailing-40 forms), so the failure is an open-ended work list, not a repetition loop.
- Across the store's whole sub-agent population (3,618 sub-agent sessions at 2026-12-15, `session_v2.parent_id IS NOT NULL`; a live store, so a later run of the same query returns 3,619), **four** dispatches were interrupted and **43** failed — of the four, two had made tool calls and two were zero-tool shells; of the 43 failures, every one was a zero-tool shell that never ran. The unbounded-charter instance is one of the two interrupted dispatches that had actually worked, and no sub-agent session in the population reached fifty tool calls without emitting any text part at all. The class is rare but its cost is total: a review dispatch that returns no verdict blocks its loop.

## 2. Not Included

- Any plugin, script, hook, or harness change — including a runtime monitor watching a dispatched unit's progress, and any edit to the deck's tools. The bound is charter-borne; the developer's standing ruling governs.
- A universal numeric ceiling — a fixed tool-call count or wall-clock limit applied to every dispatch. The bound is stated per unit.
- `tests-v2/AGENTS.md` §14's behavioral-run monitoring mandate and its four hard-abort signals — that surface's doctrine stands unchanged; this change states the general-dispatch form of the same failure shape without editing the harness surface.
- The floor's "Dispatched sub-agent scope" section — its one-in-flight bound, no-batching rule, slot-lifetime rule, and recovery clause stand unchanged; this change composes with them.
- The `dispatch-allocation` card's existing allocation decision-record discipline and unit-sizing rule — they stand; R-2 and R-3 extend them rather than restate them.
- The `verify` card's churn rule and its criteria-invariance clause — they stand; R-3 adds the bound beside them.
- `skills/research/SKILL.md`'s dispatch rule — its "one clear question per dispatch," primary-sources, and gap-reporting clauses stand; the general bound composes with them.
- A change to the developer's authorization vocabulary — the `re-dispatch and continue` token keeps its meaning for recovery outside a deck-owned loop; R-4's abort-and-recover is agent-owned inside one.
- Any change to the spec card's, plan card's, or verify card's validation loop structure — the loop, its criteria source, its verdict contract, and its exit conditions stand; only the reviewer charter's bound is added.

## 3. Requirements

- **R-1 — The dispatch prompt states the unit's stop condition.** Every dispatch prompt the deck's cards govern SHALL state, in the prompt itself: (a) the deliverable's shape — what the dispatched unit returns; (b) the completion check list — the checks whose completion is the unit's stopping condition, named as the unit can execute them; (c) the budget the unit works within, stated as the session's bound for this unit and not as a universal number; and (d) the disposition of a check that cannot be completed inside that budget — the unit reports it as a stated limitation and returns its findings, never silently substituting a weaker check for the named one and never continuing past the budget to complete it. The charter SHALL state the bound as the unit's own completion condition, so that the unit's stopping point is legible from the prompt without reference to the dispatching session.
- **R-2 — The dispatching session states the bound before the dispatch issues.** The `dispatch-allocation` card SHALL state that the dispatching session states the dispatched unit's bound — the stop condition, the deliverable shape, the completion check list, and the budget — in the session's own reasoning before the governed dispatch issues, alongside the dispatch-or-inline decision the card already requires the session to state. The card's existing rule that a dispatched unit's own reading must fit in one context SHALL stand unchanged and SHALL compose with this bound: the reading that fits the context and the budget the session states are the same bound seen from the unit's side and the session's side.
- **R-3 — The reviewer charter carries the bound.** The `verify` card's reviewer charter SHALL state the review's scope, the checks the reviewer runs against the audited artifact, and the point at which the reviewer returns its verdict rather than continuing to verify — and SHALL state that a check the reviewer cannot complete inside the charter's bound is reported as a stated limitation beside the verdict, never omitted silently and never pursued past the bound. The spec-side and plan-side validation dispatches SHALL carry the same bound: `skills/spec/references/validation-standards.md` and `skills/plan/references/plan-validation-standards.md` SHALL each state it by reference to the `verify` card's charter, so that the three review dispatches the deck owns share one charter. The `verify` card's churn rule, its criteria-invariance clause, and the verdict contract SHALL stand unchanged.
- **R-4 — A dispatch that has passed its bound is aborted and recovered.** The `dispatch-allocation` card SHALL state that the dispatching session observes a dispatched unit against the bound it stated, and that when the unit has passed that bound without delivering, the session aborts the dispatch, records the outcome — the bound stated, what the unit had returned, and that no deliverable came back — and recovers the work by re-dispatching with a bounded charter. The abort and the recovery SHALL be the session's own judgment, requiring no developer token, and SHALL compose with the deck's existing loop-owned dispatch-recovery clause unchanged: a recovery inside a deck-owned loop follows that loop's rule, and a recovery outside one follows the authorization vocabulary's token. The card's existing one-in-flight bound, no-batching rule, and slot-lifetime rule SHALL stand unchanged; this requirement adds what the session does *within* the slot's lifetime.

### 3.0 Displacement register (the admission gate's "what it replaces")

The deck's governance card admits a new rule only when it names the content it displaces or justifies the net-zero. Each requirement below names one of three grounds: content this change displaces, retired content it re-admits in current form, or an existing rule it composes with without displacing.

| Requirement | Displaced content, retired content re-admitted, or composition ridden on |
|-------------|------------------------------------------------------------------------------------|
| R-1 | Net-new against the live deck — no live surface states a dispatch prompt's stop condition. Composes with the `dispatch-allocation` card's unit-sizing rule ("the dispatched unit's own reading must fit in the model's context") and with the `research` card's gap-reporting clause ("Gaps are stated, not papered over"), which is the disposition R-1's clause (d) states in general form; neither is displaced |
| R-2 | Composes with the `dispatch-allocation` card's existing decision-record discipline (the session states the work class and the dispatch-or-inline call in its own reasoning before the governed work starts) — displaced: nothing, the discipline is extended to the bound, and the card's rule that the reading must fit in one context is the bound's unit-side form |
| R-3 | Composes with the `verify` card's rule 1 (the reviewer reads the primary artifacts directly) and rule 2 (the churn rule, included verbatim in the reviewer prompt) — displaced: nothing; the bound is added beside them. The two validation criteria sources carry the bound by reference to this charter rather than restating it, per the single-sourcing discipline (`.opencode#2660`) |
| R-4 | Composes with the floor's "Dispatched sub-agent scope" recovery bullet (a deck-owned validation loop's failed or empty-result dispatch is recovered per its loop rule) and with the validation standards' loop section's own recovery clause (`.opencode#2825`) — displaced: nothing; the abort-and-recover duty is added on the session side of the same recovery, and the floor's one-in-flight, no-batching, and slot-lifetime rules stand unchanged |

### 3.1 Must-not-happen enumeration (behavior-space negations)

Every must-not-happen the stated problem implies, each carrying a criterion in §4.

| ID | Prohibited state | Requirement |
|----|------------------|-------------|
| N-1 | A dispatch prompt is issued that states no stop condition, so the dispatched unit cannot tell when it is done | R-1 |
| N-2 | A dispatched unit continues past the budget its charter stated, extending its own work list as it goes | R-1, R-4 |
| N-3 | A named check the unit could not complete inside the budget is silently dropped, replaced by a weaker check, or reported as done | R-1, R-3 |
| N-4 | A dispatch that has passed its bound without delivering is allowed to run to its natural end, or its abort waits on a developer token | R-4 |
| N-5 | A reviewer dispatch's charter bounds the reviewer by prose that names no check, so the reviewer cannot decide whether it is done | R-3 |

### 3.2 Unchanged-behavior enumeration (preservation)

Every unchanged behavior this change puts at risk, each carrying a criterion in §4.

| ID | Preserved behavior | Requirement |
|----|---------------------|-------------|
| P-1 | The floor's one-in-flight dispatch bound — at most one sub-agent invocation active at any time, absolute with zero carve-outs | R-4 |
| P-2 | The floor's no-batching rule — multiple dispatches are never batched into one parallel tool-call block | R-4 |
| P-3 | The floor's slot-lifetime rule — a dispatch holds the slot until it terminates, and its result is reported | R-4 |
| P-4 | The `dispatch-allocation` card's allocation decision-record discipline — the session states the work class and the dispatch-or-inline call in its own reasoning before the governed work starts | R-2 |
| P-5 | The `verify` card's churn rule and criteria-invariance clause — the reviewer flags only gaps affecting correctness or the stated requirements, against the criteria set its producing card owns | R-3 |
| P-6 | The `dispatch-allocation` card's unit-sizing rule — the dispatched unit's own reading must fit in the model's context, and a sweep needing more than one context's worth of reading is several units | R-2 |

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| S-1 | `skills/dispatch-allocation/SKILL.md` states that a dispatch prompt carries the dispatched unit's stop condition, its deliverable shape, and its completion check list | structural | grep anchor for the clause's distinctive terms (`stop condition`, `deliverable`, `check list`), plus reviewer confirmation that all three are present and are stated as the unit's own completion condition |
| S-2 | `skills/dispatch-allocation/SKILL.md` states what a dispatched unit does with a named check it cannot complete inside the stated budget — reports it as a limitation and returns, never substituting a weaker check and never continuing past the budget | structural | grep anchor for the disposition's terms (`limitation`, `budget`), plus reviewer adjudication that the substitution prohibition and the no-continuation clause are both stated |
| S-3 | `skills/dispatch-allocation/SKILL.md` states that the dispatching session states the dispatched unit's bound in the session's own reasoning before the governed dispatch issues | structural | grep anchor for the bound-stating clause, plus reviewer confirmation that it names the pre-dispatch moment and the session's own reasoning |
| S-4 | `skills/dispatch-allocation/SKILL.md` states the abort-and-recover duty for a dispatch that passed its bound without delivering: the session aborts, records the outcome, and re-dispatches with a bounded charter — agent-owned, no developer token | structural | grep anchor for the abort clause, plus reviewer adjudication that the recording duty, the bounded re-dispatch, and the no-token posture are all present |
| S-5 | `skills/verify/SKILL.md`'s reviewer charter states the review's scope, the checks the reviewer runs, and the point at which the reviewer returns its verdict rather than continuing to verify | structural | grep anchor for the charter's bound clauses, plus reviewer adjudication that all three elements are present in the charter the card dictates into the reviewer prompt |
| S-6 | `skills/verify/SKILL.md`'s reviewer charter states that a check the reviewer cannot complete inside the charter's bound is reported as a stated limitation beside the verdict, never omitted silently and never pursued past the bound | structural | grep anchor for the limitation clause, plus reviewer adjudication of both prohibitions |
| S-7 | `skills/spec/references/validation-standards.md` and `skills/plan/references/plan-validation-standards.md` each state the reviewer-charter bound by reference to the `verify` card's charter | structural | grep anchor per file for the reference to the `verify` card's charter, plus reviewer confirmation that the reference points at the charter and not at a restatement |
| S-8 | No touched card states that a dispatch without a stated stop condition is adequate (absence criterion) | structural | reviewer read of all four touched cards; `rg` for the charter-dictating surfaces in those files, each hit adjudicated as carrying or not carrying a stop condition |
| S-9 | The floor's one-in-flight bound and no-batching rule are byte-unchanged by the change (preservation) | structural | `git diff` of `floor.md` against the change's base commit, with the clause this change targets excluded from the comparison: no line outside the floor's dispatch-scope section is modified or removed, and the modified-and-removed line set outside the untouched clauses is empty |
| S-10 | The `dispatch-allocation` card's allocation decision-record discipline and unit-sizing rule are byte-unchanged by the change (preservation) | structural | `git diff` of `skills/dispatch-allocation/SKILL.md` against the change's base commit, with the clauses this change targets excluded from the comparison: the decision-record sentence and the unit-sizing paragraph are unmodified |
| S-11 | The `verify` card's churn rule and criteria-invariance clause are byte-unchanged by the change (preservation) | structural | `git diff` of `skills/verify/SKILL.md` against the change's base commit, with the clauses this change targets excluded from the comparison: the churn-rule sentence and the criteria-invariance sentence are unmodified |
| S-12 | The deck's own reference-integrity, lint, and test instruments stay green | structural | `./.opencode/tools/reference-integrity` exits 0; `./.opencode/tools/skildeck lint` reports zero findings; `cd .opencode && uv run pytest` exits 0 |

## 5. Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| `.opencode#2670` | Carries the developer's standing ruling that script gates are a waste of time and that the agent always bypasses them — the ground for Alternative 1 and for the framework-enforced branch's closure | satisfied |
| `.opencode#2825` | Carries the loop-owned dispatch-recovery clause R-4 composes with — the agent-owned recovery inside a deck-owned loop | satisfied |
| `.opencode#2660` | Carries the single-sourcing discipline R-3's by-reference composition follows | satisfied |
| `.opencode#2836` | The sibling record whose round-7 validation dispatch produced the measured instance; its spec awaits approval and its implementation will touch `skills/verify/SKILL.md` — the same file R-3 targets, so the two changes stack | pending |
| `tests-v2/AGENTS.md` §14 | The harness surface carrying the behavioral-run form of this failure shape; a read-only source for the doctrine R-1 and R-4 state in the dispatch surface | satisfied (read-only) |
| `skills/dispatch-allocation/SKILL.md`, `skills/verify/SKILL.md`, `skills/spec/references/validation-standards.md`, `skills/plan/references/plan-validation-standards.md` | The four files the change touches; each must exist and carry the clause its requirement places | satisfied (verified 2026-12-15) |

## 6. Traceability

| Requirement | Success criteria |
|-------------|------------------|
| R-1 | S-1, S-2, S-8 |
| R-2 | S-3, S-10 |
| R-3 | S-5, S-6, S-7, S-11 |
| R-4 | S-4, S-9 |

| Negation | Success criteria |
|----------|------------------|
| N-1 (R-1) | S-1, S-8 |
| N-2 (R-1, R-4) | S-2, S-4 |
| N-3 (R-1, R-3) | S-2, S-6 |
| N-4 (R-4) | S-4, S-9 |
| N-5 (R-3) | S-5, S-7 |

| Preservation | Success criteria |
|-------------|------------------|
| P-1 | S-9 |
| P-2 | S-9 |
| P-3 | S-9 |
| P-4 | S-10 |
| P-5 | S-11 |
| P-6 | S-10 |

S-12 — the deck's own reference-integrity, lint, and test instruments staying green — is the change-wide regression check; it observes no requirement in particular and is owned by the change as a whole rather than by a requirement row.

## 7. Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| Developer session transcript store | Local database (SQLite, read-only) | `~/.local/share/opencode/opencode.db` — `session_v2` (4,237 rows at 2026-12-15), `session_part` (30,288 rows), `session_message` (178,666 rows); the older `session` / `part` tables carry the pre-migration mined sessions | Read-only queries on 2026-12-15. Each per-instance figure below carries the query that reproduces it |
| The unbounded-charter instance | Transcript record | `ses_d84768acaffeYZKk3t5o1zBD83` — "Validate spec 2836 round 7", 125 tool calls, 74 reasoning parts, 24 text parts, 48.9 minutes, `idle_outcome` = `interrupted`, no verdict | Reproducing query: `SELECT (SELECT count(*) FROM session_part p WHERE p.session_id=s.id AND p.type='tool'), (SELECT count(*) FROM session_part p WHERE p.session_id=s.id AND p.type='reasoning'), (SELECT count(*) FROM session_part p WHERE p.session_id=s.id AND p.type='text'), ROUND((s.time_updated-s.time_created)/60000.0,1), s.idle_outcome FROM session_v2 s WHERE s.id='ses_d84768acaffeYZKk3t5o1zBD83';` → `125 | 74 | 24 | 48.9 | interrupted` |
| The bounded-charter instance | Transcript record | `ses_d8447188cffef3pK0tAQoYfHys` — "Validate spec 2836 round 7", 63 tool calls, 26 reasoning parts, 12.2 minutes, `idle_outcome` = `succeeded`, verdict returned | Reproducing query: the same query with `s.id='ses_d8447188cffef3pK0tAQoYfHys'` → `63 | 26 | 3 | 12.2 | succeeded` |
| The open-ended-enumeration finding | Transcript record | The unbounded dispatch's 114 shell commands were byte-distinct — 114 distinct full command strings and 109 distinct trailing-40 forms — so the failure is an open-ended work list, not a repetition loop | Reproducing query: `WITH c AS (SELECT substr(data, instr(data,'"command":"')+11, instr(data,'"},"content"')-(instr(data,'"command":"')+11)) AS cmd FROM session_part WHERE session_id='ses_d84768acaffeYZKk3t5o1zBD83' AND type='tool' AND data LIKE '%"command":"%' AND data LIKE '%"},"content"%') SELECT count(*), count(DISTINCT cmd), count(DISTINCT substr(cmd, length(cmd)-39)) FROM c;` → `114 | 114 | 109` |
| The class's rarity and cost | Transcript record | Across the store's sub-agent population — `session_v2.parent_id IS NOT NULL`, **3,618 sessions at 2026-12-15** (a live store; the count grows as sessions are added, and a later run of the same query returns 3,619) — **four** dispatches were interrupted and **43** failed; of the four, two had made tool calls and two were zero-tool shells, and of the 43 failures every one was a zero-tool shell that never ran. The unbounded-charter instance is one of the two interrupted dispatches that had actually worked, and it is the only one that ran long while producing no deliverable — no sub-agent session in the population reached fifty tool calls without emitting any text part at all | Reproducing query: `WITH a AS (SELECT s.id, s.idle_outcome io, (SELECT count(*) FROM session_part p WHERE p.session_id=s.id AND p.type='tool') tc, (SELECT count(*) FROM session_part p WHERE p.session_id=s.id AND p.type='text') xc FROM session_v2 s WHERE s.parent_id IS NOT NULL) SELECT count(*), sum(CASE WHEN io='interrupted' THEN 1 ELSE 0 END), sum(CASE WHEN io='interrupted' AND tc>0 THEN 1 ELSE 0 END), sum(CASE WHEN io='failed' THEN 1 ELSE 0 END), sum(CASE WHEN io='failed' AND tc>0 THEN 1 ELSE 0 END), sum(CASE WHEN tc>=50 AND xc=0 THEN 1 ELSE 0 END) FROM a;` → `3618 | 4 | 2 | 43 | 0 | 0` |
| The class's dispatch-outcome distribution | Transcript record | Of the 116 sub-agent dispatches at or above 50 tool calls or 30 minutes, 53 carried a verdict marker and 63 did not; of the 63, 56 emitted no final text part at all — and all six of the high-tool-count sessions without a marker did emit a prose report, so the marker test is a proxy and the true "no report at all" count in the high-tool class is zero | Reproducing query (the marker test is case-insensitive, as the figures below show): `WITH a AS (SELECT s.id, s.time_updated, s.time_created, (SELECT count(*) FROM session_part p WHERE p.session_id=s.id AND p.type='tool') tc, (SELECT count(*) FROM session_part p WHERE p.session_id=s.id AND p.type='text') xc, MAX(CASE WHEN p.type='text' AND (p.data LIKE '%verdict%' OR p.data LIKE '%pass%' OR p.data LIKE '%fail%' OR p.data LIKE '%findings%') THEN 1 ELSE 0 END) v FROM session_v2 s LEFT JOIN session_part p ON p.session_id=s.id WHERE s.parent_id IS NOT NULL GROUP BY s.id) SELECT count(*), sum(v), sum(1-v), sum(CASE WHEN 1-v=1 AND xc=0 THEN 1 ELSE 0 END) FROM a WHERE tc>=50 OR (time_updated-time_created)/60000.0>=30;` → `116 | 53 | 63 | 56` |
| Behavioral-run monitoring doctrine | Deck content | `tests-v2/AGENTS.md` §14 — "Semantic Continuous Monitoring Mandate (Behavioral Runs)": the off-track definition, the four hard-abort signals, the evidence-sufficiency early exit, and the recording duty | Read 2026-12-15; the §14 heading and the hard-abort table quoted in §1 were read from the file |
| The dispatch surface's present state | Deck content | `skills/dispatch-allocation/SKILL.md` (the unit-sizing rule, the decision-record clause, "While a dispatch is in flight"), `skills/verify/SKILL.md` (rule 1's reviewer charter, rule 2's churn rule), `skills/research/SKILL.md` (rule 2's "one clear question per dispatch", rule 3's gap-reporting clause), `floor.md` ("Dispatched sub-agent scope" — the one-in-flight bound, no-batching, slot lifetime, recovery) | Read 2026-12-15; a deck-wide sweep for charter-dictating surfaces returned these files and no other |
| The charter-content sweep | Deck sweep | `rg` over the deck's tracked cards, references, and guidelines (excluding `attic/` and `tests-v2/`) for the charter-dictating forms (`dispatch prompt`, `in the reviewer prompt`, `prompt states`, `prompt names`, `prompt carries`, `prompt includes`) returned eleven hits across six files — `floor.md` (three), `skills/work/SKILL.md` (two), `skills/behavioral-testing/SKILL.md` (one), `skills/implement/SKILL.md` (one), `skills/verify/SKILL.md` (one), `skills/git-workflow-cleanup/SKILL.md` (three) | Run 2026-12-15. Every hit adjudicated: `git-workflow-cleanup`'s three name the deletion and its target on a dispatched task — a content-preservation duty for a destructive action, composed with and not displaced by R-1; `implement`'s one carries the scoped reason in the prompt — composed with; `verify`'s one includes the churn rule — composed with; `behavioral-testing`'s one names the criterion and the artifact path in the clean-room evaluator's prompt — composed with; `work`'s two and `floor`'s three concern where the scope statement lives, not the charter's content. **No live surface states a dispatch prompt's stop condition** — the sweep is the evidence for R-1's net-new ground |
| Prior deck records | Local store artifacts | `.opencode/.issues/2670/spec.md` (the standing rulings), `.opencode/.issues/2825/spec.md` (the loop-owned recovery clause), `.opencode/.issues/2660/spec.md` (single-sourcing), `.opencode/.issues/2836/spec.md` (the sibling record) | Read 2026-12-15 |
| Class-population measurement | Sub-agent findings (2026-12-15) | The corpus measurement of the endless-deliberation class — population, distribution, the interrupted instances, and the byte-distinctness finding — produced by a dispatched read-only measurement over the same store | Produced by a dispatched measurement on 2026-12-15 with an explicit budget and a stop instruction; every figure it returned carries the query that produced it, and its own unmeasured items are stated rather than estimated. The per-instance facts it returned were re-verified by the queries in this table |

## 8. Cost Frame

| Criterion group | Acting on the verification costs | Skipping it costs |
|-----------------|------------------------------|-------------------|
| S-1, S-2 (the charter's stop condition and its budget disposition) | Two greps over one card plus a reviewer read of two clauses | The unbounded charter survives — the measured instance's failure mode, with a review dispatch that returns nothing and a loop that cannot advance |
| S-3, S-4 (the session's bound-stating and abort duties) | Two greps over one card plus a reviewer read of two clauses | A dispatch that has passed its bound runs to its natural end; the only recourse stays the manual cancel, and the abort decision stays outside the deck's rules |
| S-5, S-6, S-7 (the reviewer charter and its two references) | Three greps across three files plus a reviewer read | The reviewer dispatch — the most-measured dispatch class in the deck — keeps the charter that produced the measured instance, in all three places the deck owns one |
| S-8 (absence criterion) | A reviewer read of all four touched cards plus an adjudicated `rg` | A charter that states no stop condition re-enters the deck unnoticed, and the deck's own coverage claim about its dispatches becomes false |
| S-9, S-10, S-11 (the preservation diffs) | Three `git diff`s against the change's base commit, each scoped to named clauses | A change that silently relaxes the one-in-flight bound, the decision-record discipline, or the churn rule would trade one defect for another while claiming to fix this one |
| S-12 (the deck's own instruments) | `reference-integrity`, `skildeck lint`, and the deck's `pytest` suite | The change lands with broken Read-links, lint findings, or a failing deck suite — the deck's own instruments are the cheapest available evidence that the edit did not break what already worked |

## 9. Edge Cases

| Category | Condition | Expected behavior |
|----------|-----------|-------------------|
| Boundary | The unit's budget is exhausted exactly as the last named check completes | The unit returns its deliverable; the limit is not itself a finding, and the charter's stop condition is met |
| Boundary | A named check cannot be completed inside the budget | The unit reports the check as a stated limitation beside its findings and returns; it does not substitute a weaker check, and it does not continue past the budget to finish it |
| Boundary | The dispatched unit finishes well inside its budget with findings in hand | The session integrates the return; the budget is a ceiling, not a target, and an early return is not a defect |
| Boundary | The dispatched unit exceeds its budget *while still delivering* | The session accepts the return; the bound governs the unit's charter, not the session's judgment of the work's completeness |
| Boundary | The unit returns findings that turn out to be wrong | The session treats the findings as findings; a bound never reduces the bar a finding must clear |
| Failure and recovery | A dispatch passes its bound with no deliverable | The session aborts it, records the bound stated, what the unit had returned, and that no deliverable came back, and re-dispatches with a bounded charter — agent-owned, no developer token |
| Failure and recovery | The aborted dispatch was a deck-owned validation loop's dispatch | The loop's own recovery clause applies unchanged; the re-dispatch produces the cycle's verdict and the recovery is recorded in the issue's validation record |
| Failure and recovery | The aborted dispatch was outside any deck-owned loop | The authorization vocabulary's `re-dispatch and continue` token governs the recovery; R-4 adds the abort, not a new recovery authority |
| Failure and recovery | The re-dispatch with a bounded charter also passes its bound | The session aborts again and escalates with the recorded outcomes; the bound does not create an infinite re-dispatch loop, and the second abort is the escalation's evidence |
| Prohibited state | A dispatch prompt issues with no stop condition | Prohibited (N-1); a reviewer of the changed cards reports it as a failure against S-1 and S-8 |
| Prohibited state | A unit continues past its stated budget extending its own work list | Prohibited (N-2); the charter's budget is the unit's completion condition, and the session's abort is the enforcement that exists |
| Prohibited state | A check the unit could not complete is silently dropped or reported as done | Prohibited (N-3); the limitation is reported beside the findings |
| Prohibited state | An abort waits on a developer token | Prohibited (N-4); the abort is the session's own judgment inside every case, and only the *recovery* outside a deck-owned loop needs the token |
| Concurrency | A second dispatch is issued while one is in flight | Prohibited by the floor's one-in-flight bound (P-1), unchanged by this change; R-4 adds no concurrency carve-out |
| Concurrency | The session aborts a dispatch while another dispatch is in flight | Not reachable: one dispatch at a time, so the abort frees the slot and the recovery re-dispatches into it |
| Interaction | The unit's work genuinely needs more than one context's worth of reading | The `dispatch-allocation` card's unit-sizing rule governs — that is several units, not one bigger dispatch (P-6); the budget never authorizes an oversized unit |
| Interaction | The deck's work classes differ by an order of magnitude in reading volume | The bound is stated per unit by the session that knows the unit; no universal number applies (Alternative 2's ground) |

## 10. Completion gate

Every success criterion (S-1 through S-12) passes before the deliverable is complete — all-or-nothing; partial implementation is not permitted. A criterion that cannot pass stops the cycle for the reason it cannot pass, never a silent pass.

## 11. Adoption posture

Newly authored — the standard binds this artifact wholly and unchanged. The body's footer allowlist and the self-containment rule are the spec card's rule 6's property; this artifact states each operative fact once, in the section that owns it, and the loop's history lives in the issue's validation record (`.opencode/.issues/2837/audit/validation.yaml`), never here.

<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
