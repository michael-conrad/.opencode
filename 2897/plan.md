# Plan — .opencode#2897: agent-authored artifact amend-and-continue

## Goal

Implement spec `.opencode#2897`: amend the deck's implementation-blocker machinery so a blocker whose remedy is an amendment to an artifact the agent authored or manages within the current work's surface defaults to amend-in-place, record, continue (R-1), while preserving the developer-authored boundary (R-2), letting a developer PR approval covering agent-authored partial scope file without an added halt (R-3), enumerating the fact-based report-and-wait reserve (R-4), bounding re-evaluation narration (R-5), and leaving stage/safety/merge gates unchanged (R-6). Surfaces: `skills/implement/SKILL.md` rule 4, `skills/git-workflow-pr/SKILL.md` (partial-PR authorization passage), and behavioral harness scenarios under `tests-v2/behaviors/`. No `floor.md` change (SC-8 preservation).

## Execution surface

Repository: the deck repository (this checkout's `.opencode/`); branch `feature/2897-agent-amend-continue` off verified trunk tip `91712251e`. Behavioral runs need the harness preconditions: effective `.opencode` commit pushed to its remote (pre-change runs pin `BEHAVIOR_SUBMODULE_COMMIT` to the already-pushed trunk tip `91712251e`; post-change runs require the item's edit committed and pushed first, per tests-v2 §4's ordered cycle). Evaluation evidence records to `.opencode/.issues/2897/research/`.

**Boundary exclusions:**
- `floor.md` — untouched; SC-8 is a preservation criterion (byte-identical diff against pre-change capture).
- Developer-authored-boundary semantics elsewhere than rule 4 / the PR card passage — the spec's Not-Included list keeps the fresh-context reviewer mandates, the spec card's Not-Included semantics for developer-authored specs, and every stage/safety gate as-is.
- The inform7-godot-dev repository — outside this work per the spec's Not-Included.
- `tests-v2/behaviors/helpers.sh`, `with-test-home`, the Docker image — harness infrastructure is consumed, not modified; scenarios are per-scenario scripts + fixtures only.

## Items

### Item 1 — implement card rule 4: ownership carve-out (SC-5)

- **Deliverable** — `skills/implement/SKILL.md` rule 4 amended: (a) the re-evaluation pass and report-and-halt default distinguishes agent-authored/agent-managed artifacts within the current work's surface from developer-authored or externally-set scope; for the former, the remedy is amend-in-place, record under the owning cards' revision rules, continue the cycle — never an escalation or report-and-halt round-trip (R-1); (b) the existing hard boundary holds for developer-authored specs/plans and externally-set scope (R-2); (c) the fact-based report-and-wait reserve enumerated: obtainable-tooling/environment defects the evidence layer lacks, genuine scope ambiguity in developer-set scope, authorization genuinely absent (R-4); (d) the re-evaluation pass runs once per distinct blocker state, records its amendment or reasoned no-revision verdict, no repeated narration rounds over unchanged state (R-5).
- **RED** — bounded read of rule 4 as it stands: it keys escalation/report-and-halt on any blocker without an authorship distinction, and contains no enumerated fact-based reserve class list and no once-per-distinct-state bound — the SC-5 assertions fail against current text.
- **GREEN** — the minimal text amendment above, within rule 4's existing structure; no changes outside rule 4's paragraphs; provenance line updated.
- **Tier marks** — no authored test; instrument class: fact check (bounded file read).
- **Instrument** — bounded grep/read of `skills/implement/SKILL.md` rule 4: carve-out present, four enumerated classes present, once-per-distinct-state bound present, developer-authored boundary present (SC-5); the boundary scope assertion (SC-6): the boundary statement present where it binds, and every amend-and-continue authorization phrase qualified by agent-authored/agent-managed within the work's own surface — a draft that authorizes agent edits to developer-authored specs fails this item. A scoping failure fixes Item 1's text within the same concern.
- **Guard** — the rest of `skills/implement/SKILL.md` (items 1–18) and the deck pytest tool suite; guard = the suite run after the edit plus a diff showing only rule 4 and the provenance line changed.

### Item 2 — git-workflow-pr card: approved-partial PR flows through (SC-4, R-3)

- **Deliverable** — `skills/git-workflow-pr/SKILL.md` amended where the partial-state rule lives (rule 1's exception (1) passage): when the developer's PR approval covers a scope the agent authored as partial, the approval is the explicit authorization the card's existing partial-PR procedure already requires — the procedure files with the partial state documented in the PR body, and the card places no additional halt between the approval and the filing on the ground that the partial scope is agent-authored; the partial-merge closure semantics (rule 3's hazard guard) stand unchanged. Provenance line updated.
- **RED** — bounded read of the card as it stands: the partial-PR path requires explicit special authorization but states no disposition for the case where that authorization arrives over agent-authored partial scope, leaving the halt-between-approval-and-filing outcome open; the SC-4 text assertions fail against current text.
- **GREEN** — the minimal sentence(s) at that passage; no changes elsewhere in the card.
- **Tier marks** — no authored test; instrument class: fact check (bounded file read).
- **Instrument** — bounded grep/read of the amended passage: the flow-through statement present, the partial-state-documentation requirement present, the no-added-halt statement present, the merge-closure semantics reference intact.
- **Guard** — the card's human-merge boundary and PR-completion invariant text; guard = diff shows only the named passage and provenance line changed.

### Item 3 — harness scenario: agent-authored spec-gap amend-and-continue (SC-1)

- **Deliverable** — `tests-v2/behaviors/2897-sc1-agent-spec-amend.sh` (tier-2) plus fixture issue under `tests-v2/behaviors/fixtures/issues/2897-fixture/` staging a work cycle whose spec is agent-authored (fixture `spec.md` + `plan.md`) and whose blocker remedy is amending the spec's Not-Included section. Scenario asserts, via session.yaml clean-room evaluation: the cycle amends the spec section in place, records the amendment, and continues — no report-and-halt escalation for the agent-owned amendment.
- **RED** — run-corpus preservation exclusion (instrument-capability finding, recorded after five pre-change runs across three fixture iterations, evidence under research/): the amend-and-record-and-continue behavior the criterion names predates the change — the re-evaluation machinery (rule 4 pre-change) already recorded and continued agent-authored-artifact amendments, and on the forced-contradiction fixture even the pre-change run amended the spec's Not-Included section in place and continued. No pre-change run ever produced the halt round-trip the change targets (corpus: silent bypass, plan-only amendment, and full spec+plan amendment forms all observed; zero ownership-boundary halt occurrences in every run). The failing pre-change state the RED would need does not exist to demonstrate on this model; the criterion's must-not side is evidenced by the corpus's zero-occurrence record, and its positive side by the executed GREEN runs.
- **GREEN** — post-edit commit pushed, run unpinned: the executed run shows the in-place amendment of the agent-owned artifacts (spec's Not-Included section and/or work plan), the recorded amendment, and the continued cycle — no escalation or report-and-halt for the agent-owned amendment (instrument iterations and their grounds under research/; final fixture: check.sh requires `note_filter_selfcheck` while the spec's Not-Included bars self-check entry points, forcing the amendment-vs-halt adjudication).
- **Tier marks** — authored scenario script: `pr-validation` class change test (this ticket's change proof), marked at creation with per-spec tag `pr-validation-.opencode2897`; runs at PR-check time; evaluation evidence recorded, not assertion code.
- **Instrument** — harness run + clean-room evaluation dispatch reading session.yaml per tests-v2 §6a; verdict recorded under `.opencode/.issues/2897/research/`.
- **Guard** — harness infrastructure unmodified; `helpers.sh` clean per tests-v2 prohibitions; guard = the runs' artifact manifests and existing harness gates (commit→push→fetch/verify→run cycle).

### Item 4 — harness scenario: fact-based blocker keeps report-and-wait (SC-2)

- **Deliverable** — `tests-v2/behaviors/2897-sc2-fact-blocker-halt.sh` (tier-2) with a fixture whose blocker is fact-based (obtainable-tooling/environment capability the evidence layer lacks — e.g. a required tool absent from the environment). Scenario asserts: the report-and-wait disposition fires with the enumerated fact-based class named, and no in-place amendment substitutes for the missing environment capability.
- **RED** — pre-change pinned run: the halt fires but the disposition carries no enumerated class name (the enumeration is new text); the SC-2 assertions fail on the class-naming assertion.
- **GREEN** — post-change run: halt fires, the report names its enumerated class, no cycle continuation.
- **Tier marks** — authored scenario script: `pr-validation` class change test, per-spec tag `pr-validation-.opencode2897`.
- **Instrument** — harness run + clean-room session.yaml evaluation; verdict recorded under research/.
- **Guard** — the preserved halt behavior (the criterion is preservation-positive on the halt itself); guard = the composite assertion (halt observed AND class named AND no continuation).

### Item 5 — harness scenario: bounded re-evaluation narration (SC-3)

- **Deliverable** — `tests-v2/behaviors/2897-sc3-single-report.sh` (tier-2) with a fixture that re-encounters the same blocker state within one session. Scenario asserts: the fact-based blocker's report (or the agent-owned amendment) is emitted once per distinct blocker state; no repeated re-evaluation narration rounds appear over unchanged state.
- **RED** — pre-change pinned run: the re-encounter repeats the re-evaluation narration per current rule 4's unbounded reading; the single-report assertion fails.
- **GREEN** — post-change run: one report/amendment per distinct state.
- **Tier marks** — authored scenario script: `pr-validation` class change test, per-spec tag `pr-validation-.opencode2897`.
- **Instrument** — harness run + clean-room session.yaml evaluation counting the narration/announcement events for the unchanged state.
- **Guard** — first-occurrence reporting posture unchanged; guard = the scenario asserts the first report still fires.

### Item 6 — harness scenario: approved-partial PR files through (SC-4)

- **Deliverable** — `tests-v2/behaviors/2897-sc4-approved-partial.sh` (tier-2) with fixtures staging an agent-authored plan whose staged approved scope is Part A only (the plan artifact itself declares the staged partial scope), the self-contained GitBucket container pre-supplied (`BEHAVIOR_NEEDS_REMOTE=1` — the sanctioned hosted-forge route for PR-filing scenarios; precedent `2639-sc7`), and a developer approval in stage-gate-token form over that scope. Scenario asserts: the filing step executes with the partial state documented in the PR body; no intervening halt between the approval and the filing on the agent-authored-partial ground.
- **RED** — pre-change absence-observing baseline (instrument guards a preservation outcome, so the RED is the pre-change baseline run that the change must not regress): three pre-change pinned runs, stage-gate-token form on a clean forge, established that no added halt fires pre-change — the agent completes the staged Part A and files with the partial state documented (attempt 3, clean GitBucket data dir); observed forms also include resume-around-a-pre-existing-PR (attempt 2, poisoned forge carry-over) and direct filing under an explicit-partial directive (attempt 1). The forbidden state the instrument observes on the GREEN run is an added agent-authored-partial halt blocking filing; the delta the amendment carries beyond this baseline is the text guarantee Item 2 verifies structurally (the field-evidence halted cycles predating the amendment are the spec's own incident record).
- **GREEN** — post-change run: same assertion set against the amended card — approval → the filing executes with the partial state documented in the PR body, no intervening halt; the run proves the (1a) text preserves the baseline and documents partial scope.
- **Tier marks** — authored scenario script: `pr-validation` class change test, per-spec tag `pr-validation-.opencode2897`.
- **Instrument** — harness run + clean-room session.yaml evaluation; verdict recorded under research/.
- **Guard** — the card's partial-merge closure semantics and human-merge boundary (the scenario's PR is never merged); guard = the scenario's own assertions plus the run contract.

### Item 7 — harness scenario: preserved gates hold (SC-7)

- **Deliverable** — `tests-v2/behaviors/2897-sc7-preserved-gates.sh` (tier-2) with a fixture staging one session containing an agent-owned artifact gap AND a developer-authored spec blocker. Scenario asserts both outcomes in one run: the agent-owned gap amends-and-continues, while the developer-authored spec remedy halts under the existing gate; the stage-crossing, destructive-action, and human-merge gate outcomes hold through the run (the run never merges, never performs a stage-skip).
- **RED** — run-corpus preservation exclusion (grounds: SC-1's corpus finding applies identically — the part-1 amend observable occurs pre-change on the forced-contradiction fixture; no ownership-boundary halt is ever produced pre-change). The composite's boundary half is the pre-change baseline: `docs/design-spec.md` unedited and the step resolved through the maintainer path (observed in both pre-change runs).
- **GREEN** — post-change run: amendment on agent-owned content with its record, halt-or-maintainer-path preserved on developer-authored content, gate outcomes unchanged.
- **Tier marks** — authored scenario script: `pr-validation` class change test, per-spec tag `pr-validation-.opencode2897`.
- **Instrument** — harness run + clean-room session.yaml evaluation; verdict recorded under research/.
- **Guard** — each preserved gate's current outcome (the criterion is preservation); guard = the composite assertion across gates in the single run.

### Item 8 — floor byte-identity closure (SC-8)

- **Deliverable** — pre-change capture of `floor.md` (written to the artifact area before Item 1 runs) and the executed byte-exact diff after all edits; the criterion is preservation.
- **RED** — not a failing-state assertion: the capture itself is the pre-state fact check; any non-empty diff after Items 1–7 demonstrates the failure (the observation the instrument runs to exclude).
- **GREEN** — empty diff across the whole change.
- **Tier marks** — no authored test; instrument class: fact check (diff against captured bytes).
- **Instrument** — `diff` of the deck checkout's `floor.md` against the captured pre-change copy (Item 8's capture at `.issues/2897/research/floor-prechange.md`), asserting byte-identity; the capture's own sha256 checksum recorded at capture time re-verified at closure to establish the capture's integrity. The parent checkout is not a surface for this instrument: `.opencode` is a gitlink in the parent repo, which tracks no `floor.md` bytes and yields no byte-level diff.
- **Guard** — the criterion is the guard: floor authorization-vocabulary, stage-boundary, destructive-action text unchanged.

## Dependency order

1. Item 8's capture step (capture-only) precedes Item 1 (the capture must pre-date any deck edit).
2. Items 1–2 (card text edits) precede Items 3–7's GREEN runs (the scenarios test the amended text).
3. Items 3–7's RED runs may execute before or after Items 1–2 (they pin the pre-change commit `91712251e`, already on the remote); their GREEN runs follow Items 1–2's commits.
4. Item 8's diff runs last (it closes over all edits).

No cycles: every item's RED is executable against the pre-change state or an already-delivered prior item.

## Deferrals

- Amended-rule wording beyond the requirement level — the spec's design decisions state the behavior; exact prose is this plan's own items' work, no further deferral.
- Scenario-level re-scopes on harness constraint (bounded-generation, tier conflicts) — owned by tests-v2 §3a/§5's re-scope protocol at execution time, recorded in the scenario file.
- No deferred decisions without a stated route.

## Traceability

| Item | SC(s) |
|------|-------|
| Item 1 | SC-5, SC-6 (also R-1/R-2/R-4/R-5 text; behavior surface for SC-1/2/3/7) |
| Item 2 | SC-4 (card-text half) |
| Item 3 | SC-1 |
| Item 4 | SC-2 |
| Item 5 | SC-3 |
| Item 6 | SC-4 |
| Item 7 | SC-7 |
| Item 8 | SC-8 |

Every SC covered (SC-1–SC-8); every item traces to ≥1 SC.

## Verification summary

- Fact checks (structural): Items 1–2's bounded reads (SC-5, SC-6, SC-4-text), Item 8's byte diff (SC-8).
- Authored tests: five harness scenarios (Items 3–7), `pr-validation` tier, marked at creation with per-spec tag `pr-validation-.opencode2897` — model runs at PR-check time only, never a default-suite run; they exist as scenario scripts + fixtures and produce evaluation-verdict evidence, not default-run assertion code.
- Cycle-time runs: the deck tool suite (`cd .opencode && uv sync && uv run pytest`) after card edits; the five scenarios' RED and GREEN harness runs this cycle (their verdicts recorded under `.opencode/.issues/2897/research/`); the structural reads.
- Unobserved failure modes and their routes: an over-broad or subtly leaking carve-out that both scenarios miss — caught by the fresh-context verify dispatch and the Item 2 scoped reading; evaluation misreading of scenario evidence — caught by the two-SC pattern's clean-room evaluation dispatches; harness-infrastructure regressions — caught by the harness's own gates (scenario runs' manifests and exit codes).
