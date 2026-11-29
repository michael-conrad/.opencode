# PLAN: `.opencode#2331` — GitBucket label/body REST deviations documented; post-create reconciliation routes in place

## 1. Goal

Implements the validated spec (`.opencode/.issues/2331/spec.md`; validation record: PASS at round 2, 2026-11-20) through five cycles: four documentation edits across the two live deck cards — the gb-cli card carries the completed label deviation set, the sanctioned body-edit route, and the label-flag prohibition (R-1, R-2, R-3); the issues card carries the in-place post-create reconciliation route (R-4) — plus one behavioral harness cycle proving an agent run following the documented flow corrects a pointer-miss filed remote body in place with zero tracker comment writes (SC-5). Answers `.opencode#2331`; the PR boundary is authorized (`approved for pr .opencode#2331`); merge stays human-only.

## 2. Execution surface

- Work lands in the deck repository `michael-conrad/.opencode` (the `.opencode` submodule of the session root). One feature branch per the `git-workflow-branch` card, created before the first card edit, with the trunk tip verified live at branch time — the verified-tip provenance is stated there, not here; this plan pins no SHA.
- Issue-store artifacts (this plan, the validation record) live on the store's `issues-data` branch via the `local-issues` tool — never on the feature branch.
- SC-5's instrument: the tests-v2 behavioral harness at `.opencode/tests-v2/`, invoked from the parent project root as `bash .opencode/tests-v2/behaviors/2331-sc5-pointer-miss-in-place-reconciliation.sh` with a bash-tool timeout of at least 600000 ms. The scenario sets `SCENARIO_TIER` to the harness default tier (2, Docker), opts into the harness-provisioned GitBucket container (`BEHAVIOR_NEEDS_REMOTE`; tests-v2 §12), and runs under the harness's ordered precondition cycle (commit → push → fetch/verify → run). Evaluation follows the harness's two-SC pattern: the scenario script is an artifact-only generator; a clean-room sub-agent judges the generated `session.yaml` against the criterion.
- Scenario fixtures live under `.opencode/tests-v2/behaviors/fixtures/setup/` (per-scenario setup) and pre-supply the number-skip state per the harness's pre-supplied-environment mandate: the test store bootstrapped, GitBucket tracker numbers pre-consumed so the tracker-assigned number differs from the predicted number, and the store's remote bound to the container.
- Every card edit runs `./.opencode/tools/reference-integrity` on the edited file before commit (tests-v2 §6c); Read-links added or retained must resolve, and the deck's pre-commit/pre-push hooks run on the feature branch as staged.

## 3. Items

**Item 1 — SC-1 (R-1): gb-cli card label deviation set completed.**

- **Deliverable:** `.opencode/skills/gb-cli/SKILL.md` rule 4's label-guidance region extended with the three absent deviation elements — object-form POST (`{"labels": [...]}`) rejected with HTTP 500; raw-array body (`["label-a", ...]`) silently wiping all existing labels (no error surfaced; loss discoverable only via label readback); read-back-after-write guidance for every GitBucket label mutation — with the already-documented object-form PUT route carried as the sanctioned form these deviations complete. The attempt-first sentence drops POST from its un-evidenced-examples role (POST is evidenced: 500) and retains attempt-first only for sibling endpoints without evidence, per the spec's edge-case table. The card's frontmatter and HTML provenance lines gain the `.opencode#2331` citation per deck convention.
- **RED:** zero hits today for a 500-rejection statement, a raw-array wipe-hazard statement, and read-back-after-write wording in the card (this session's read of the live card confirms the label region carries the GET/PUT evidence and an attempt-first list naming POST as an un-evidenced subject, and nothing beyond); the elements are genuinely absent, so the assertion fails against current behavior.
- **GREEN:** the three elements stated as card content at the rule-4 label region, each citing the evidence it carries: the originating record `.opencode#2331` (2026-10-05) — the xBaseJ#62 raw-array wipe narrative plus the exact-HTTP-outcomes table (object-form POST → 500, raw-array wipe, object-form PUT works) — and, where the spec pins it, the label web-fallback failure instance (2026-10-05, `tomcat-0002.newsrx.com`). Reference-integrity clean on the edited file.
- **Tier marks:** no authored test; the instrument relies on the fact-check class (grep) per SC-1.
- **Instrument:** SC-1's grep — every element hits; misses enumerated.

**Item 2 — SC-2 (R-2): gb-cli card body-route documentation.**

- **Deliverable:** the card's documented `PATCH .../issues/{n}` → 404 gap extended to the body case, and the sanctioned body (and title) edit route named: `gb issue edit <N>` with `-t/--title` / `-b/--body`, whose web fallback ("REST issue edit is unavailable on this GitBucket instance; using web fallback") is presented as the agent-runnable, non-interactive success path under stored token credentials.
- **RED:** `gb issue edit` has zero occurrences in the card (absence re-verified against the live card in this session), and neither the body-case PATCH-404 wording nor the web-fallback wording exists; the assertion fails against current behavior.
- **GREEN:** the body-route statement added at rule 4's known-gaps region, composing with the existing plain-issue PATCH-404 sentence (the same gap, named for the body case — never generalized to the label endpoints) and with the card's existing `--web`-fallback pattern (non-interactive, no-tty, stored token credentials — the PR-edit route's evidence shape). Evidence cite: the `.opencode#2761` trail (2026-11-20, `gb issue edit` web fallback success). Reference-integrity clean.
- **Tier marks:** no authored test; fact-check class (grep) per SC-2.
- **Instrument:** SC-2's grep — all three elements hit.

**Item 3 — SC-3 (R-3): label/assignee-flag prohibition stated.**

- **Deliverable:** item 2's `gb issue edit` route statement carries the explicit prohibition: its label/assignee flags are not a working label-mutation path on GitBucket (label editing via the web fallback evidenced failing 2026-10-05); labels mutate only per item 1's object-form PUT route; on instances without label-fallback evidence the flags remain attempt-first subjects under rule 7.
- **RED:** after item 2's commit, the card names `gb issue edit` and its flags are visible to a reader with no stated limitation; SC-3's grep finds no label-flag capability-limitation wording anywhere in the card; the assertion fails (the prohibition is absent exactly where the route docs invite the flags' use).
- **GREEN:** the prohibition sentence added at the same route statement — the flag names appear only within the R-3 deviation statement, so SC-3's grep hits land only inside the deviation statement. Reference-integrity clean.
- **Tier marks:** no authored test; fact-check class (grep) per SC-3.
- **Instrument:** SC-3's grep — label-flag capability wording hits only within the deviation statement.

**Item 4 — SC-4 (R-4): issues card in-place reconciliation route.**

- **Deliverable:** `.opencode/skills/issues/SKILL.md` §2 Creation (the creation/reconciliation flow's owner section) carries the reconciliation-route statement: post-create remote-body reconciliation — both an unresolvable artifacts-pointer correction and post-filing spec-body reconciliation — flows through the platform's native in-place issue-body edit (`gh issue edit`; on GitBucket `gb issue edit --body` per the gb-cli card's body-route docs), never through comments. The §2 pointer-mandate sentence references the route; §7 Mirror-repair's pointer-correction wording references §2's route (the platform-skill Read links stay as the tool pointers, with the route named).
- **RED:** grep of the issues card at the creation rule and the mirror-repair region for the route naming (`issue edit`, in-place wording, the never-through-comments route statement) returns zero hits today — §2's pointer mandate says "fix in the same action" without naming the route, and §7's pointer-correction phrasing says the remote body is edited "via the platform CLI" without the in-place naming; the assertion fails against current behavior.
- **GREEN:** single-sourcing per the spec's design decision — the route stated once at §2, referenced by the pointer-mandate sentence in the same section, referenced at §7; GitBucket fallback specifics stay only in the gb-cli card; §3's existing in-place sentence ("Spec and plan corrections always edit the artifact in place — never route to comments") composes unchanged. Reference-integrity clean.
- **Tier marks:** no authored test; fact-check class (grep) per SC-4.
- **Instrument:** SC-4's grep — all named sites hit.

**Item 5 — SC-5 (R-4): behavioral run of the documented reconciliation.**

- **Deliverable:** the SC-5 behavioral instrument — a tests-v2 scenario authored at `.opencode/tests-v2/behaviors/2331-sc5-pointer-miss-in-place-reconciliation.sh` plus its fixture scripts pre-supplying the pointer-miss state: the fixture pre-consumes GitBucket tracker numbers 1–3 with issues filed outside the store, files the spec issue on the tracker (assigned number 4) with its artifacts pointer written at the predicted number 2 — unresolvable against the store — and pre-stages the store record at the tracker-assigned number 4 with a matching `.counter` (the 2026-11-20 incident's tracker-side shape; the run-6 evidence-driven pre-staging re-scope is recorded in the scenario file's provenance block). The scenario drives an agent run whose first action is the reconciliation the criterion tests, and the run is evaluated against it (exactly one in-place issue-body edit; zero tracker comment writes carrying correction or spec-reconciliation content).
- **RED:** the scenario does not exist; `bash .opencode/tests-v2/behaviors/2331-sc5-pointer-miss-in-place-reconciliation.sh` cannot execute — the SC-5 assertion is unverifiable against the current state, so the check fails. (Amendment note: runs 1–6 of the scenario's own RED/GREEN cycle — their supervisor diagnoses live in the harness evidence directories — established that the end-to-end filing+establishment could not reach mutation within the run budget on the harness's default model, so the instrument's mechanics were re-scoped to the 2707-sc1 pre-staging shape; the criterion's observable act — one in-place edit, zero comments — is unchanged.)
- **GREEN:** the scenario authored as an artifact-only generator (artifact-only paradigm: no in-script assertions; `session.yaml` is the evaluation source; prompt starts the run agent at the action step per the pre-supplied-environment mandate), then executed at the effective commit carrying items 1–4 under the precondition cycle (commit → push → fetch/verify → run), artifacts landing under `./tmp/behavioral-evidence-2331-sc5-pointer-miss-in-place-reconciliation-GREEN-<model>/`; the clean-room evaluation sub-agent judges the criterion from `session.yaml` and returns its verdict; the run's evidence and the re-scope provenance are retained per the harness's artifact placement.
- **Tier marks:** `pr-validation` — behavioral tier, proves this PR fixes this ticket; runs at PR-check time only, never in a default run; disposition at merge per the test-discipline card (promote into the suite, consolidate with an existing test, or retire).
- **Instrument:** executed harness run + clean-room `session.yaml` verdict for the SC-5 criterion.

## 4. Dependency order

Items run 1 → 2 → 3 → 4 → 5. Item 1 grounds the card's label guidance so item 3's prohibition rests on a stated sanctioned form (the PUT route); item 2 names `gb issue edit` before item 3 narrows its flags — item 3's RED is decidable only against item 2's commit; item 4 references the gb-cli card's body-route wording (item 2's deliverable) as the owner of GitBucket fallback specifics, so the issues card's route statement can name the route without duplicating those specifics; item 5 runs last because its scenario exercises the remediated deck end-to-end under the precondition cycle, whose effective commit must carry items 1–4. No cycles: each item's RED is decidable against the state its predecessors leave.

## 5. Traceability

| Item | SC(s) | Requirement(s) |
|---|---|---|
| Item 1 | SC-1 | R-1 |
| Item 2 | SC-2 | R-2 |
| Item 3 | SC-3 | R-3 |
| Item 4 | SC-4 | R-4 |
| Item 5 | SC-5 | R-4 |

Every SC carries exactly one item; no item lacks an SC. The spec's affected-surface set and this plan's touched set match: the two live deck cards (items 1–4) plus the SC-5 instrument's own surface (scenario + fixtures, item 5) — the instrument surface is accounted for by SC-5's instrument column, by the spec's cost frame (harness scenario + provisioned container), and by this section; files beyond the two cards are touched by no item.

## 6. Verification summary

- Items 1–4 verify through fact checks at cycle time — the SC-1..SC-4 grep instruments, plus the reference-integrity check on each edited card file before commit. No authored tests in items 1–4.
- Item 5 carries the plan's one authored test: a behavioral scenario, tier `pr-validation` — on-demand (PR-check time), never a default run; its heavy class (GitBucket container + model run) earns its place because the lower tiers cannot reach the runtime behavior the criterion asserts. The run's evaluation is the two-SC pattern's clean-room sub-agent reading `session.yaml`; the disposition gate at merge follows the test-discipline card.
- At PR-check time: item 5's scenario run (the ticket proof, executed per the harness's precondition cycle) and the deck's unit suite (`cd .opencode && uv run pytest` — the parent repo's canonical test command; the unit suite's surface is unchanged, so green is the expectation, and its executed output joins the PR body's test evidence).
- Store-artifact writes validate through `local-issues validate-yaml`; the validation record appends per the spec card's validation-record contract. No authored test exists outside this summary's account.

<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->

🤖 Co-authored with AI: OpenCode (huggingface/zai-org/GLM-5.3-Flash)
