# Plan — work-substance duties for agent output (`.opencode#2836`)

## Goal

Implements spec `.opencode/.issues/2836/spec.md`: twelve content-only duties (derivation, currency, adapt-and-report, evidence-carrying claims, intent-checking review) across nine cards, ten references, and `floor.md`, replacing the imitation-licensing clause and adding the paired adapt-and-report disposition. Twenty deck files; no plugin, script, hook, or harness change. Every item is a content or structure edit verified by fact check, reviewer judgment, or a deck tool run at the change tip.

## Execution surface

- **Repository:** `michael-conrad/.opencode` (this checkout), trunk `main`.
- **Branch:** `feature/2836-work-substance-duties`, cut from the verified trunk tip (provenance verified live by `git-workflow-branch` before the first edit; `#2832`'s delivered content is already on trunk, so no re-base step exists).
- **Environment:** the deck's own tools from the checkout root: `./.opencode/tools/reference-integrity`, `./.opencode/tools/skildeck lint`, `cd .opencode && uv run pytest`.
- **Base for all diffs:** the trunk tip the branch is cut from (`git diff <base> -- <path>`).
- **Boundary exclusions:** no `attic/` content edited or copied (frozen archive — evidence source only); no card-description frontmatter (descriptions are the router, P-8); no tool files under `.opencode/tools/` (script work out of scope); no `skills/dispatch-allocation/` content (P-6, verified by S-21); `tests-v2/` receives no new scenario (script work out of scope).

## Items

Fields per item: **Deliverable / RED / GREEN / Tier marks / Instrument / Guard**. Verification relies on fact checks (grep/diff/rg — run in-session, `ephemeral`, recorded in the validation record, never committed as tests), reviewer adjudications (recorded dispatches), and deck tool runs; no item authors a test — the deck's existing rule-assertion suite is the only test run. Items daisy-chain: item N's commit is item N+1's RED precondition.

### Content phase

1. **Deliverable:** `skills/programming-principles/SKILL.md` — fit test procedure.
   **RED:** the card states principle 2 without a fitness check that a binary procedure can fail: *"The codebase does it this way"* stands as a sufficient reason to adopt. **GREEN:** principle 2 becomes the fit test as a numbered procedure with binary steps (state (a) the requirement/consumer served, (b) the specific fitting fact; terminal branch = recorded deviation with reason), with the deference default preserved as a qualified default (S-20's shape). **Tier marks:** none authored — fact check + reviewer (`ephemeral`). **Instrument:** S-1 (grep for anchor steps + reviewer for binary form and terminal branch). **Guard:** the deference default (P-5, S-20) — reviewer reads the delivered principle and confirms both parts.

2. **Deliverable:** the same edit's removal side, deck-wide.
   **RED:** `rg -U "Existing patterns,\s+naming,\s+and\s+structure\s+win\s+over\s+personal\s+preference"` matches at base. **GREEN:** the unqualified clause is gone from tracked content (its replacement item 1 carries the qualified form). **Tier marks:** none authored — fact check (`ephemeral`). **Instrument:** S-2 (whitespace-tolerant `rg -U` over tracked files, excluding `attic/` and `node_modules/`, no match at tip). **Guard:** the replacement's qualified form stays present (S-20 read confirms no over-deletion).

3. **Deliverable:** derivation requirement in `skills/implement/SKILL.md` and `skills/verify/SKILL.md`.
   **RED:** no card states derivation-not-transplant as a numbered procedure with the precedent-is-not-a-trace branch. **GREEN:** each card carries the numbered procedure — every added element traces to a named requirement, consumer, or stated fact; precedent alone does not qualify. **Tier marks:** none authored. **Instrument:** S-3 (grep per card + reviewer for branch and binary form). **Guard:** untargeted content of both cards byte-unchanged (S-27's diff, run per touched card at this commit and at cycle end); no existing item renumbered (S-26's diff method).

4. **Deliverable:** `skills/implement/references/implementation-workflow.md` — first-use interface step.
   **RED:** the pre-implementation table has no first-use step and no failed-invocation disposition. **GREEN:** one table row: before the first invocation of any command-line tool, script, library API, or service interface, read its documented form; a failed invocation caused by a guessed subcommand/flag/parameter/signature is a defect and the interface is read before the next attempt. **Tier marks:** none authored. **Instrument:** S-4 (grep + reviewer for scope, step form, disposition). **Guard:** the `#2670` docs-currentness row byte-unchanged (S-18, diff at this commit).

5. **Deliverable:** the literal-token clause on the same row (R-3's 2026-12-18 addition).
   **RED:** the table carries the interface step with no developer-input instance: nothing forbids classifying a supplied token from a reformulated form. **GREEN:** the row (and the implement card's binding text, for the S-3-style duty inheritance) states the instruction-token instance — a supplied token is used, classified, routed as literally written; never on a reformulated or recalled form; rule applicability checked against the input as written. **Tier marks:** none authored. **Instrument:** S-29 (grep + reviewer for both branches). **Guard:** S-4's step form is unchanged beyond the added instance (S-4 re-checked at this commit).

6. **Deliverable:** fetch-before-cite in `skills/research/SKILL.md` + review-side instance in `skills/verify/SKILL.md`.
   **RED:** the cards do not state the fetch-before-cite rule as a numbered procedure, nor the unfetchable-source disposition. **GREEN:** research card gains the numbered procedure (search snippet, cached summary, recollection never serve as evidence for a cited claim; unfetchable → state the limit); verify card gains the review-side instance. **Tier marks:** none authored. **Instrument:** S-6 (grep per card + reviewer for step form and the stated disposition). **Guard:** research card's existing source rule (P-3) unchanged (S-27 diff).

7. **Deliverable:** currency fields on the in-scope practice rows — batch 1 (four files): `skills/programming-principles/references/practices.md`, `skills/programming-principles/SKILL.md` industry rows, `skills/programming-principles/references/dependency-injection.md` tier table, `skills/python/references/conventions.md`.
   **RED:** each row asserts practice currency with either no date, no refresh trigger, or both missing. **GREEN:** each in-scope row gains a dated currency state and a refresh trigger whose re-verification condition is work-relative (a predating claim is re-verified before it is relied on). **Tier marks:** none authored. **Instrument:** S-7 adjudication for these files (partial; criterion closes at item 9). **Guard:** the rows' operative content beyond currency fields byte-unchanged (S-27 diff). **Deferral to item 9:** criterion-level closure over the full sweep.

8. **Deliverable:** currency fields batch 2 (ten files): `skills/java/SKILL.md`, `skills/java/references/dependency-injection.md`, `skills/python/references/uv.md`, `skills/gradle/references/packaging-spi.md`, `skills/godot/SKILL.md`, `skills/test-discipline/SKILL.md`, `skills/zola/references/source-registry.md`, `skills/zola/references/tera-template-context.md`, `skills/wiki-operations/references/remediation-submodule-to-subrepo.md` (also gains its own date), `skills/issues/SKILL.md`.
   **RED:** same shape as item 7 for these rows (dated verifications with no refresh trigger; undated assertions). **GREEN:** same field addition, work-relative triggers. **Tier marks:** none authored. **Instrument:** S-7 continuation for these files. **Guard:** S-27 diff per file.

9. **Deliverable:** criterion-level closure of the currency sweep (the sweep-adjudication run recorded against the spec's table).
   **RED:** run at this commit, the S-7 sweep returns hits lacking both fields or carrying calendar-only triggers. **GREEN:** every in-scope hit carries date + work-relative trigger; every out-of-scope hit reconciled to the spec's adjudication table. **Tier marks:** none authored — reviewer adjudication (`ephemeral`). **Instrument:** S-7, S-8, S-28 (full sweep + adjudication; the adjudication table is the spec's). **Guard:** six out-of-scope adjudications stand (S-27 diff shows those files untouched).

10. **Deliverable:** `skills/implement/SKILL.md` item 12 — paired adapt-and-report clause.
    **RED:** item 12's anti-skip clause has no disposition for a situation the step does not cover. **GREEN:** the paired clause — where the governing procedure does not cover the situation, proceed under the card's governing principle and record the gap (naming situation and principle); steps still run. The record carrier is stated in the clause as R-6 names it: the session's own record, carried into the deliverable when the work has one — the clause names that carrier explicitly, so the reviewer's S-9 check closes on the named text. **Tier marks:** none authored. **Instrument:** S-9 (grep + reviewer for named carrier). **Guard:** anti-skip clause byte-unchanged (S-17 diff at this commit).

11. **Deliverable:** `floor.md` — uncovered-situation routing sentence.
    **RED:** the floor carries no routing for the uncovered case. **GREEN:** exactly one added sentence routing an uncovered situation to the governing-principle-and-record disposition (composition with R-6 and item 10, not restatement). **Tier marks:** none authored. **Instrument:** S-10 (floor diff shows one added sentence, nothing else). **Guard:** the floor's counterweight clauses unchanged (P-4; diff).

12. **Deliverable:** verdicts-cite-instrument in `skills/implement/SKILL.md` and `skills/verify/SKILL.md`.
    **RED:** neither card states that a verified/passing/complete verdict cites its executed output with a matching question. **GREEN:** numbered procedure in both — no verdict whose instrument was not executed; instrument question = claim question. **Tier marks:** none authored. **Instrument:** S-11 (grep + reviewer both cards). **Guard:** S-27 diff.

13. **Deliverable:** evidence-carrying quality claims in the same two cards.
    **RED:** neither card states the evidence-carrying duty with scope matching. **GREEN:** numbered procedure — claim carries check/source/basis; one-axis claim not stated as general; evidence scope = claim scope. **Tier marks:** none authored. **Instrument:** S-12. **Guard:** S-27 diff.

14. **Deliverable:** absence claims state search scope in `skills/research/SKILL.md` and `skills/verify/SKILL.md`.
    **RED:** neither card states the search-scope duty with the containment rule. **GREEN:** numbered procedure — scope stated, scope would contain the subject were it present. **Tier marks:** none authored. **Instrument:** S-13. **Guard:** S-27 diff.

15. **Deliverable:** criteria-authoring anti-imitation rule in `skills/spec/SKILL.md`.
    **RED:** the spec card's rule 4 has no criteria-side anti-imitation branch. **GREEN:** clause with precedent-is-not-a-derivation branch (the `implement` test-value rule as the criterion-side form), landing in rule 4 — never colliding with `#2832`'s rule-6 clauses. **Tier marks:** none authored. **Instrument:** S-14 (grep + reviewer). **Guard:** rule 6's `#2832` clauses byte-unchanged (S-27 diff).

16. **Deliverable:** `skills/verify/SKILL.md` reviewer charter — intent question.
    **RED:** the charter asks criteria-only. **GREEN:** the intent-versus-criteria question added, naming the `work` card's scope statement as the intent's carrier. **Tier marks:** none authored. **Instrument:** S-16 (grep + reviewer). **Guard:** churn rule byte-unchanged (S-19 diff).

### Verification phase

17. **Deliverable:** memory-invocation absence adjudication over all touched files.
    **RED:** `rg -in "from memory" <touched list>` plus comparable phrasings returns unadjudicated hits. **GREEN:** every hit adjudicated (added procedures' own phrasing expected and counted as in-scope-anchored); no touched card states or implies memory invocation outside R-3's procedures. **Tier marks:** none authored — reviewer (`ephemeral`). **Instrument:** S-5. **Guard:** touched-list fidelity (reviewer enumerates the list from the delivered diff).

18. **Deliverable:** preservation diff set (S-17…S-19, S-21, S-22, S-26, S-27).
    **RED:** any diff against base shows modification outside the displacement register's targeted clauses. **GREEN:** diffs clean — empty modified/removed set outside targeted clauses, numbering original, descriptions untouched, `dispatch-allocation/` untouched. **Tier marks:** none authored — fact checks recorded in validation record. **Instrument:** S-17, S-18, S-19, S-21, S-22, S-26, S-27 (`git diff <base>` per file, targeted clauses excluded per S-27's method). **Guard:** S-27's method is the shared one; targeted-clause set = §3's displacement register.

19. **Deliverable:** dogfood adjudication (S-15) — runs against the item-18 diff set.
    **RED:** a delivered passage or criterion matches prior store artifact wording without a recorded derivation. **GREEN:** reviewer compares this spec's criterion table and each delivered passage against the store's prior spec artifacts; each diff derives from a named requirement. **Tier marks:** none authored — reviewer dispatch (`ephemeral`, grounds in validation record). **Instrument:** S-15. **Guard:** derivations recorded in the validation record, not restated in cards.

20. **Deliverable:** reviewer reads for S-20 and the R-12-integrity set's judgment-side checks.
    **RED:** judgment-only criteria (S-20; S-3/S-5 branch-form sides) cannot close on greps. **GREEN:** the fresh-context reviewer's reads recorded against those criteria. **Tier marks:** none authored — reviewer dispatch. **Instrument:** S-20 (+ form sides of S-1, S-3). **Guard:** P-2 — findings are correctness-or-stated-requirements only.

21. **Deliverable:** tooling runs at the cycle tip.
    **RED:** any of the three tools exits non-zero or reports findings. **GREEN:** `reference-integrity` exits 0 (S-23), `skildeck lint` 0 findings (S-24), `uv run pytest` exits 0 (S-25) — runs recorded in validation record. **Tier marks:** none authored — tool runs (S-25's suite is existing, tier-0-default). **Instrument:** S-23, S-24, S-25. **Guard:** the suite's assertions read deck content — a passing run evidences rule content (S-25's own clause).

## Dependency order

Items 1–2 (one file's replacement and its deck-wide absence) precede the derivation items because the implementation cards' procedures are authored under the new fit test. Items 3–6, 10–16 are the per-card procedure edits — ordered per file so each card's S-27 diff is clean at its own commit; item 5 requires item 4 (same table row); item 16 requires item 3 and 13 (same card, later edits preserve earlier ones via the running diffs). Items 7–9 (currency) are independent of procedure items but sequenced after them so the S-7 sweep runs once over the settled content state it closes on. The verification phase daisy-chains on the delivered state, not on each other's outputs beyond what is stated: item 17 (absence adjudication) runs on the delivered touched-file list from the content commits; item 18 (preservation diff set) runs the diffs the guard clauses above cite, supplying the diff set items 19–20 read; item 19 (dogfood) consumes item 18's diff set; item 20 (judgment reads) consumes the settled content and the item-18 diffs; item 21 commits last (tooling green is the cycle-tip guard S-25 states). No item RED or GREEN depends on a later item.

## Deferrals

- The S-7 sweep's coverage statement (unmarked-currency-claim class) is owned by the criterion's reviewer adjudication at item 9, per the spec's sweep-adjudication method — not a new deck mechanism.
- Reopening the retired pre-rip principle list, the known-gap register artifact, and scripted gates: spec-discarded, `Not Included` — no plan surface.
- Any criterion an item cannot pass: route is the completion gate (all-or-nothing stop, named reason in the validation record), never reinterpretation.

## Traceability

| Item | SC(s) | Item | SC(s) |
|------|-------|------|-------|
| 1 | S-1, S-20 (partial) | 12 | S-11 |
| 2 | S-2 | 13 | S-12 |
| 3 | S-3 | 14 | S-13 |
| 4 | S-4 | 15 | S-14 |
| 5 | S-29 | 16 | S-16, S-22 (S-19 partial) |
| 6 | S-6, P-3 | 17 | S-5 |
| 7 | S-7 (partial) | 18 | S-17, S-18, S-19, S-21, S-22, S-26, S-27 (closure) |
| 8 | S-7 (partial), S-8 (partial) | 19 | S-15 |
| 9 | S-7, S-8, S-28 (closure) | 20 | S-20, form sides of S-1, S-3 |
| 10 | S-9, S-17 (partial) | 21 | S-23, S-24, S-25 |
| 11 | S-10, S-21 (partial) | — | — |

Coverage check: S-1…S-29 each trace to at least one item; no item traces to no SC.

## Verification summary

- **Fact checks (ephemeral, in-session, validation record):** all greps, `rg`, and `git diff` instruments — items 1–6, 7–14, 15, 16, and 18 (the diff set); never committed as tests.
- **Reviewer adjudications (fresh-context dispatches, grounds in the validation record):** items 9, 17, 19, 20 (+ form-side reads of items 1, 3, 4, 5, 6, 10, 12–14, 15, 16 — S-6, S-14, and S-29's judgment halves ride these reads).
- **Tool runs at cycle time:** item 21 (S-23, S-24, S-25). **PR-check time:** the same three re-run at the PR boundary (S-23–S-25 are tip-anchored). No authored tests exist; the only test run is the deck's existing rule-assertion suite (default tier).
- **Unobserved failure modes closed outside instruments:** semantic drift in delivered clause wording (reviewer reads, items 19–20); targeted-clause boundary judgment (S-27's reviewer-side exclusion adjudication, item 18); criterion-pass/intent-gap (out of implementation scope — the verify stage's R-11 check applies when the cycle verifies); sweep-vocabulary misses (item 9's reviewer coverage statement, per spec §9).

## Status boundary

No completion or progress state in this artifact; implementation state lives in the pipeline and the issue's validation record.
