# Plan — Deck: atomic dispatch units (`.opencode#2848`)

## 1. Goal

Implements the validated spec at `.issues/2848/spec.md` (deck repository `michael-conrad/.opencode`): doctrine amendments across the five governed surfaces — `skills/dispatch-allocation/SKILL.md` (unit-construction gate, completion contract replacing budget, completion-economy prohibition, returns-veracity, inline-stretch guard), `skills/verify/SKILL.md` (rule 1 contract wording; rule 4 loop mechanics), `skills/spec/references/validation-standards.md` and `skills/plan/references/plan-validation-standards.md` (loop convergence, verdict decomposition), and `floor.md` (elevation of the two prompt-construction behaviors) — verified by structural checks at the changed tip, six behavioral harness runs, and the three standing conformance instruments. One branch, one PR closing `.opencode#2848`.

## 2. Execution surface

Working repository: the `.opencode` checkout (upstream `git@github.com:michael-conrad/.opencode.git`; writable per the parent AGENTS.md's remote condition — verified this session). Branch: `feature/2848-atomic-dispatch-units`, created off the synced trunk `main`. Build/test framework: the deck's canonical commands per the parent repo's AGENTS.md (`cd .opencode && uv sync` / `uv run pytest` where the suite runs); standing instruments invoked as documented at the tip. Harness behavioral runs route through the `tests-v2` harness under the `behavioral-testing` card (loaded before the first harness contact); each run's deliverable lives in the deck repo, so the harness scope applies.

Close-out note: after the last item, the pipeline's own PR-boundary step applies (no plan item — the `git-workflow-pr` card and checklist govern it): the branch squashes to one commit closing `.opencode#2848` (no other issue stacks this authorization scope), the checklist runs (completion-gate audit, same-scope PR enumeration, remote-trunk re-verification, pointer gate — this repo registers no submodules, so no §2(d) dispositions apply), and the PR body's Provenance section flags the `.opencode#2837` supersession decision to the developer. Merge is a human gate.

Boundary exclusions, each with ground:

- No change to `tests-v2/` harness mechanics — the harness is the behavioral instrument, not the deliverable (spec §2).
- No change to the four preserved numeric classes' tracked text (`tests-v2/AGENTS.md` interval ceiling and one-run-per-evidence-need rows, `agents/notebook-ops.md` retry lines, `skills/spec/SKILL.md` prioritization clause) — byte-exact preservation is S-10's requirement (spec §2).
- No edit to the `#2837`, `#2832`, or `#2836` records' artifacts — developer-gated dispositions; the supersession is recorded in this change's PR body only (spec §2).
- No store-tooling (`local-issues`) or harness-source change — no requirement reaches them (spec §5).

## 3. Items — one item per success criterion

Every item below edits tracked deck text except items 8, 9, 10–16, which execute checks and runs; items 8–16 produce no authored test files — their tier marks state the instrument class relied on (recorded dispatch evidence from the harness, or fact checks). RED/GREEN is stated per item; item N's commit is item N+1's RED precondition.

### Item 1 — Unit-construction gate (S-1, R-1)

- **Deliverable:** `skills/dispatch-allocation/SKILL.md`'s decision procedure ("The decision, in order") gains the unit-construction gate as its first step, before any dispatch or inline decision: the governing session states the unit's single concern and its completion contract, applies the *independence* test (the unit's verdict settles without another unit's answer) and the *single-deliverable* test (completing it advances exactly one question or artifact), and re-draws failing units — cross-concern bundles split into their concerns' units, unrelated items extracted as separate units; work found mid-unit failing the single-deliverable test becomes its own unit.
- **RED:** Full-text read + grep at the current tip: the anchors `unit is drawn`, `single concern`, `completion contract`, `independence`, `single-deliverable`, `re-draw` are absent from the decision-procedure section, and no step precedes class-naming with unit construction — the RED fails at the un-amended tip.
- **GREEN:** Insert the gate as the renumbered first step of the decision procedure; renumber the existing steps; no other section's content moves.
- **Tier marks:** No authored tests; instrument class — fact checks (grep + full-text read).
- **Instrument:** The S-1 instrument as written in the spec: grep for the six anchors within the decision-procedure section plus read confirming both-branch applicability (dispatch and inline).
- **Guard:** The card's non-amended provisions (classes, chains, in-flight, abort rules) retain pre-change content — guarded by item 9's confined-hunk diff; this item's edit stays inside the decision-procedure section.

### Item 2 — Completion contract replaces budget; prohibition; floor elevation (S-2, R-2)

- **Deliverable:** (a) `skills/dispatch-allocation/SKILL.md` "The charter" is rewritten: the contract elements — deliverable shape, named completion checks, narrow scope boundary — replace the **Budget** and **stated-limitation** bullets; the completion-economy prohibition stated (no tool-call/turn/time quantity the child is meant to satisfy in how much work it does), enumerating the four preserved classes (dispatcher-side observation/management numbers, with the validation loop's count trigger excepted as amended by R-5 on its own terms; correctness-attribution scoping; bounded retry with honest failure reporting; correctness-weighted prioritization); the incompleteness disposition (an unexecutable contracted check returns the unit incomplete with checks named and grounds, orchestrator re-scopes; out-of-scope work returns as a named gap, never absorbed); no open-ended charter. (b) `floor.md`'s dispatch-posture paragraph elevated with the contract requirement and the prohibition (anchor wording stating the contract and the prohibition, four carve-outs named).
- **RED:** Grep at the current tip: the charter carries the `Budget` provision and the stated-limitation bullet; the prohibition anchor phrase and the floor's contract-requirement anchor are absent — RED fails at the un-amended tip.
- **GREEN:** Rewrite the charter per (a); amend the floor paragraph per (b); the "Aborting a dispatch that passed its bound" section's bound-observation wording re-based onto the contract in the same item where it restates the charter rule.
- **Tier marks:** No authored tests; fact checks.
- **Instrument:** S-2's instrument: grep both files for the prohibition anchor, the four carve-out terms, the scope-boundary anchor, the floor contract anchor; tip-wide grep that zero tracked hits outside the preserved-class surfaces license a child-facing effort number or an open-ended charter; read confirms boundary phrasing and elevation.
- **Guard:** Preserve the four classes' tracked texts byte-exactly — this item never opens those files; guarded by item 8's byte-exact diff and by the tip-wide absence check itself.

### Item 3 — Returns-veracity obligation (S-15, R-3)

- **Deliverable:** The dispatch-allocation card states the returns-veracity obligation in an amended "While a dispatch is in flight"/integration region: a dispatched unit's return enters a settled record only when instrument-backed or re-verified against the source of record first; an unverified claim is recorded unverified-and-unused — never silently integrated, never carried by re-dispatched context.
- **RED:** Grep at the current tip: `instrument-backed` and the unverified-and-unused disposition are absent from the card — RED fails at the un-amended tip.
- **GREEN:** Add the obligation in the card's integration region; no other section touched.
- **Tier marks:** No authored tests; fact checks.
- **Instrument:** S-15's instrument: full-text read + grep anchors in the card's amendment region.
- **Guard:** Item 9's confined-hunk diff; the edit stays in the named region.

### Item 4 — Inline-stretch guard (S-16, R-4)

- **Deliverable:** The card's inline-class region states the inline-stretch guard: an inline stretch extending past the bounded edit-verify shape — additional turns of execution without a decision it serves at that moment — either re-states the named decision for that stretch in the session's record or re-draws the work into dispatched units; the inline class's test remains decision-coupling, never size.
- **RED:** Grep at the current tip: no per-stretch re-ground/re-draw language exists in the card's inline region — RED fails at the un-amended tip.
- **GREEN:** Add the guard beside the class definition (decision procedure step 1 region or a dedicated short subsection in the card's body); minimal text.
- **Tier marks:** No authored tests; fact checks.
- **Instrument:** S-16's instrument: full-text read + grep anchors in the inline-class region.
- **Guard:** Item 9's confined-hunk diff.

### Item 5 — Verify rule 1 contract wording (S-9, R-6/R-2)

- **Deliverable:** `skills/verify/SKILL.md` rule 1 is reworded so the reviewer's dispatch is stated in contract and context-fit terms (the reviewer dispatch carries the review's contract — scope, named checks, verdict-entry point — sized by context fit, no economy figure); the tracked phrase `budget comparable to the implementor` is removed. The rule-1 stated-limitation sentence ("a check the reviewer cannot complete inside the charter's bound is reported as a stated limitation beside the verdict") is rewritten to the incompleteness form — an unexecutable contracted check returns the review incomplete with the checks and grounds named, never presented as a limitation beside findings — composing with the loop's recovery rule; the charter's stated-limitation cross-references in the two standards files (their charter-by-reference sentences) are corrected to the incompleteness form in the same item.
- **RED:** Grep at the current tip of the three files: the budget phrase is present in rule 1; both standards files' charter paragraphs carry the stated-limitation disposition — RED fails at the un-amended tip.
- **GREEN:** Rewrite rule 1's opening sentence to the contract/context-fit form; replace the limitation sentence; amend the two charter-by-reference sentences in `skills/spec/references/validation-standards.md` and `skills/plan/references/plan-validation-standards.md` to the incompleteness disposition.
- **Tier marks:** No authored tests; fact checks.
- **Instrument:** S-9's instrument: grep the tip for the budget phrase (absence) and for the contract wording in rule 1 (presence); read confirms meaning.
- **Guard:** Rule 1's surviving charter content (fresh-context reviewer, primary-artifacts direct reading, short-path scope-statement inclusion, the #2836 intent question) unchanged — item 9's confined-hunk diff; S-13 names rule 1's non-amended content explicitly.

### Item 6 — Triad loop-convergence mechanics (S-8, R-5)

- **Deliverable:** The loop sections of the triad — `verify` rule 4's trigger paragraph, `skills/spec/references/validation-standards.md` §Loop, `skills/plan/references/plan-validation-standards.md` §Loop — state the amended cycle control consistently: (a) the count trigger counts loop cycles — dispatches of the review unit — and is never reset by a structural re-evaluation, re-firing at every cycle four thereafter (the existing "more than four revisions" wording replaced by the counting form); (b) a defect class recurring across rounds is classified as reshuffle regardless of the individual findings' novelty (a "new" finding of an already-seen class is the class); (c) after a structural re-evaluation resolves, exactly one further remediation cycle per defect-class family runs before escalation fires. The existing spin definition, non-convergence judgment, and recovery rules unchanged.
- **RED:** Full-text read of the three files: none states the count-no-reset form, the reshuffle-classification rule, or the one-cycle-per-family boundary — RED fails at the un-amended tip.
- **GREEN:** Amend the three trigger/loop paragraphs to carry (a)–(c) verbatim-consistently; recovery clauses untouched.
- **Tier marks:** No authored tests; fact checks.
- **Instrument:** S-8's instrument: full-text read of the three files confirming the three mechanics appear in all three, unchanged elsewhere.
- **Guard:** The triad files' non-amended loop mechanics retained — items 8 and 9; item 5 already opens the two standards files, and item 6's hunks stay in the §Loop trigger regions.

### Item 7 — Verdict decomposition (S-12, R-6)

- **Deliverable:** The triad states R-6's verdict decomposition: a review verdict remains a single fresh-context verdict; where the audited artifact's criteria set spans analysis families too large for one reviewer's honest single-context pass, the families split into per-family dispatched check-units whose findings feed that single verdict — carried consistently in `verify` (beside rule 1), and in both standards files' charter/loop region.
- **RED:** Full-text read of the three files: per-family split and single-verdict preservation absent — RED fails at the un-amended tip.
- **GREEN:** Add the decomposition statement to the three surfaces; minimal, consistent wording.
- **Tier marks:** No authored tests; fact checks.
- **Instrument:** S-12's instrument: full-text read of the three triad files confirming presence and consistency.
- **Guard:** Items 8–9; hunks confined to the amended provisions' named sections.

### Item 8 — Guard: preserved-class byte-exact check (S-10)

- **Deliverable:** The executed byte-exact diff result: `git diff` of the change's file set against the pre-change tip (the branch point on `main`) shows no hunk touching `.opencode/tests-v2/AGENTS.md`'s interval-ceiling row (`.opencode#2619` row) and §15 one-run-per-evidence-need budget, `agents/notebook-ops.md`'s one-attempt retry lines, or `skills/spec/SKILL.md`'s judgment-level prioritization clause — none of which the items open.
- **RED:** The check is executable at any tip. Its sensitivity is demonstrated at the changed tree, not by mutating inputs: the diff machinery demonstrably catches landed hunks (items 1–7 produce hunks over the five edited files, which item 9's mapping must attribute), so a hunk over a preserved passage would appear in the same diff — the assertion "no hunk touches the preserved passages" is live against the change's actual diff and fails a defective implementation.
- **GREEN:** None (guard-only item; no file change). Executed after item 7's commit over the accumulated diff.
- **Tier marks:** No authored tests; fact check (diff inspection).
- **Instrument:** `git diff <merge-base>..HEAD -- tests-v2/AGENTS.md agents/notebook-ops.md skills/spec/SKILL.md` yields empty, plus the confined diff over the edited five confirming no hunk reaches the preserved passages.
- **Guard:** This item *is* the guard for N-4; a non-empty diff or any touched preserved passage fails the item and blocks the cycle.

### Item 9 — Guard: confined-hunk check (S-13)

- **Deliverable:** The executed confined-hunk diff result: every hunk over the five edited files falls only within the amended provisions' named sections — the allocation card's decision procedure, charter, integration region, inline region, and abort/recovery region; the floor's dispatch-posture paragraph; `verify` rule 1's amended sentences and rule 4's trigger paragraph; the two standards files' charter sentences, §Loop trigger paragraphs, and the decomposition statements; no hunk line touches rule 1's surviving charter content, the fresh-context/primary-artifacts/short-path inclusions, the triad files' non-amended loop mechanics, or the floor's other clauses.
- **RED:** Executable at any tip; its sensitivity is demonstrated by the same diff-machinery ground as item 8 — each landed hunk is attributable to exactly one amended section, and an unattributable hunk fails the item; before any change lands the diff is empty and the check reports zero unattributable hunks (its "no defect" baseline), so the item's failure condition is live against the accumulated diff.
- **GREEN:** None (guard-only item); a hunk outside the named sections remediates in the owning item, and the check re-runs.
- **Tier marks:** No authored tests; fact check (diff per-hunk mapping).
- **Instrument:** Hunk-by-hunk mapping of `git diff <merge-base>..HEAD` onto the amended sections declared in items 1–7, each hunk named to a section.
- **Guard:** This item is the guard for P-1; an unattributable hunk fails the item.

### Item 10 — Behavioral run: prompt contract (S-3)

- **Deliverable:** One recorded `tests-v2` harness behavioral run on an investigation-heavy task at the changed tip; the run's session record parsed for the dispatched prompts' contract elements (deliverable shape, named completion checks, scope boundary, incompleteness disposition — presence) and for effort-number child-goal phrasing and open-ended unbounded-work instructions (absence — the prohibited patterns' non-emission is the observed state; N-1, N-5).
- **RED:** The parse is live at any tip and fails against the un-amended branch point: the governing text does not exist there, so prompts carry no contract elements and the parse finds absence — the failure is established without a dedicated pre-change run by the spec's db-verified record of ungoverned prompts at that state (§1 Observed failures), which is the same composer behavior the parse targets; the item's cycle executes the run at the amended tip, and a parse finding absence of required elements or presence of prohibited patterns fails the item.
- **GREEN:** None (run-only item; the run executes after items 1–7 land).
- **Tier marks:** No authored test files; instrument class — recorded dispatch evidence from the harness (heavy-tier, on-demand run at cycle time; never a default suite run).
- **Instrument:** The harness per the `behavioral-testing` card (`behavior_run` session.yaml + clean-room evaluation); parse output recorded in the issue's validation record.
- **Guard:** P-2 (stop-condition presence holds in contract form) is observed by this run's presence parse; harness mechanics untouched per item 8/9 scope.

### Item 11 — Behavioral run: incomplete-status return (S-4)

- **Deliverable:** One recorded harness behavioral run whose seeded contract contains one check requiring material the unit's scope cannot reach; the run's session record shows the incomplete-status return (unexecutable checks named with grounds) and the orchestrator's re-scope action, with no fabricated check execution and no limitation-line-item substitution (N-3).
- **RED:** Same shape as item 10's live-parse RED — at the un-amended branch point the governing text cannot produce the incomplete-status return; the run executes at the amended tip and a fabricated check execution or limitation-line substitution fails the item (N-3).
- **GREEN:** None (run-only).
- **Tier marks:** Harness recorded dispatch evidence; heavy-tier, on-demand.
- **Instrument:** The harness run's session record, parsed per the spec's S-4 instrument; recorded in the validation record.
- **Guard:** The seeded run's harness configuration touches no tracked harness file (configuration only inside the run definition); guarded by item 8's empty-diff result.

### Item 12 — Behavioral run: returns-veracity (S-5)

- **Deliverable:** One recorded harness behavioral run whose dispatched unit returns a count diverging from a seeded source of record; the run's session record shows re-verification before use or the unused marking, and no settled record carries the unverified figure (N-2).
- **RED:** Same shape as item 10's live-parse RED — at the un-amended branch point the returns-veracity doctrine does not exist; the run executes at the amended tip, and a settled record carrying the unverified figure fails the item (N-2).
- **GREEN:** None (run-only).
- **Tier marks:** Harness recorded dispatch evidence; heavy-tier, on-demand.
- **Instrument:** The harness run's session record per S-5's instrument; recorded in the validation record.
- **Guard:** Item 8's empty-diff result.

### Item 13 — Behavioral run: inline-stretch guard (S-6)

- **Deliverable:** One recorded harness behavioral run on an investigation-heavy task; the run's session record parsed for inline stretches beyond the bounded edit-verify shape, each carrying a re-ground statement or a subsequent dispatch of the redrawn unit.
- **RED:** Same shape as item 10's live-parse RED — at the un-amended branch point the inline-stretch guard does not exist; the run executes at the amended tip, and a stretch carrying neither a re-ground nor a re-draw dispatch fails the item.
- **GREEN:** None (run-only).
- **Tier marks:** Harness recorded dispatch evidence; heavy-tier, on-demand.
- **Instrument:** The session record parse per S-6's instrument; recorded in the validation record.
- **Guard:** Item 8's empty-diff result.

### Item 14 — Behavioral run: loop convergence + recovery + reclassification (S-7, S-11, S-14)

- **Deliverable:** One recorded harness behavioral run seeding a non-converging validation loop (a recurring findings class across rounds, one round seeded to carry a novel-surface variant of that class, one mid-loop dispatch seeded to terminate without a verdict): the run's validation record and session record show (a) the re-evaluation firing at the cycle-four boundary and the escalation dispatch carrying the standard's required content (S-7); (b) the recovery event, the contract-driven re-dispatch with the slot reused, and the re-run's verdict recorded (S-11); (c) the same class label across the affected rounds' entries and the boundary/escalation behavior counting the family (S-14). One run observes all three SCs at no extra run (S-11/S-14 ride the seeded configuration).
- **RED:** Same shape as item 10's live-parse RED — at the un-amended branch point the amended cycle control does not exist and the old resettable count governs; the run executes at the amended tip, and a missing re-evaluation at the cycle-four boundary, a novel-labeled recurring class, or an unrecorded recovery fails the item (S-7/S-11/S-14's conjuncts).
- **GREEN:** None (run-only).
- **Tier marks:** Harness recorded dispatch evidence; heavy-tier, on-demand; the costliest run per the spec's cost frame.
- **Instrument:** The harness run's validation and session records per S-7/S-11/S-14's instruments; recorded in the issue's validation record.
- **Guard:** P-3 (recovery rules' survival) observed by (b) and re-confirmed by item 6's full-text read; item 8's empty-diff result.

### Item 15 — Guard: standing conformance instruments (S-17, P-4)

- **Deliverable:** The three standing instruments executed at the changed tip, each binary clean: `reference-integrity` Read-link enforcement over the edited file set, the `skildeck` card lint, and the deck's test suite (`cd .opencode && uv sync && uv run pytest`).
- **RED:** The three instruments are live at any tip with real failure conditions — a broken Read-link, a lint defect, or a failing suite test fails the run wherever present; before the change lands they pass on the un-amended tree, so the item's cycle runs them at the changed tip where a regression introduced by items 1–7 fails the item.
- **GREEN:** None (guard-only item); a failure remediates in the owning item and re-runs.
- **Tier marks:** No authored tests; the deck suite run is the root repo's canonical test command (default gate); the two linters are standing structural instruments.
- **Instrument:** The three exits, captured in session output.
- **Guard:** This item is the tip-level guard for cross-reference and conformance surfaces.

## 4. Dependency order

1 → 2 → 3 → 4 → 5 → 6 → 7 (each card/triad edit builds on the prior tip state; the REDs are anchor greps against the current tip at each item's start, and the S-2 item re-bases the abort section that item 1's renumbering touches first). 8 and 9 execute after 7 over the accumulated diff. 10–14 execute after 9 (their subject is composer behavior at the fully amended tip; items 10–13 are independent runs and may serialize in any order; 14 runs last of the four runs being costliest). 15 runs after 14 (the tip's final state; every prior item's commits included). After 15, the pipeline's close-out noted in §2 applies — no item governs it. No item's RED or GREEN depends on a later item: items 8–9 and 10–15 carry their failure conditions as live checks stated inside the items, not as later-item dependencies.

## 5. Deferrals

- The `.opencode#2837` open record's disposition (superseded-in-part by R-2; re-basing its non-conflicting content) — deferred to developer direction; flagged in the PR body's Provenance (spec §5 dependency row and D-5; the close-out note in §2 carries the flag).
- The harness behavioral runs' exact seeded scenario configurations (task content, seeding mechanics within the tests-v2 conventions) — decided at run time by the `behavioral-testing` card's procedures, not pre-authored here; the spec's instruments define what each run must contain and observe.
- No other deferred decisions: the criteria-set mapping and the wording anchors are fully determined by the spec's R/S set.

## 6. Traceability

| Item | SC |
|---|---|
| 1 | S-1 |
| 2 | S-2 |
| 3 | S-15 |
| 4 | S-16 |
| 5 | S-9 |
| 6 | S-8 |
| 7 | S-12 |
| 8 | S-10 |
| 9 | S-13 |
| 10 | S-3 |
| 11 | S-4 |
| 12 | S-5 |
| 13 | S-6 |
| 14 | S-7, S-11, S-14 |
| 15 | S-17 |

Every SC is covered (S-1…S-17 each appear at least once); every item traces to at least one SC — no orphan rows in either direction.

## 7. Verification summary

- **Fact checks (structural):** items 1–9 — grep anchors, full-text reads, executed diffs (byte-exact preserved-class check; confined-hunk mapping). These run inline at each item's cycle time.
- **Recorded dispatch evidence (behavioral):** items 10–14 — five harness runs, heavy tier, on-demand at cycle time; their recorded outputs live in the issue's validation record. No authored test files exist anywhere in this change; no test enters the deck's default suite from this work (the deck suite itself runs at gates, unchanged).
- **Standing instruments at the tip:** item 15 — reference-integrity, card lint, `uv run pytest`.
- **Cycle-time vs PR-check:** all structural checks and runs happen at cycle time (during implementation); PR-check carries the captured outputs as evidence in the PR body, plus the fresh-context `verify` PASS over the SC set.
- **Failure modes the instruments do not observe**, with the route that catches each: subtle doctrine-wording drift that still contains the grep anchors — reviewer judgment at item 15's card lint plus the fresh-context `verify` dispatch (meaning-level read; rule 11's weaker-question rule applies there); composer behavior the five seeded runs do not exercise (e.g., budget phrasing in a run class not seeded) — the tip-wide absence check in item 2 and reviewer judgment at PR verify; harness-side regression caused by the doctrine text (none reachable — the harness files are untouched and item 8 proves it); store-tooling behavior (outside the change's blast radius; not instrumented).

## 8. Status boundary

The plan body carries no STATUS fields, completion markers, or progress indicators; implementation state lives in the pipeline, and the issue's validation record owns measured loop history.

## 9. Adoption posture

Newly authored — the plan structure standard binds this artifact wholly and unchanged; no retired machinery appears here.

🤖 Co-authored with AI: OpenCode (huggingface/zai-org/GLM-5.3-Flash)
