# Plan — .opencode#2820: git-workflow-pr pre-file remote-trunk re-verification and post-file merge-state poll mandate

## Goal

Amend `skills/git-workflow-pr/SKILL.md` in the `.opencode` deck to close the blind-PR-filing class: rule 2's pre-create checklist gains an executed remote-trunk-tip re-verification item with a block-or-rebase drift disposition and evidence re-establishment duty (SC-1, SC-2), the card gains a post-create observation mandate polling mergeable / mergeStateStatus / checks with the state reported, never assumed (SC-3), the defective-state repair path is named and rule 6's permitted-update-trigger enumeration gains the defective observation as its third trigger (SC-4), the diff stays confined to the three named areas with exactly one provenance entry (SC-5), and a behavioral harness run proves the gates execute in a live flow whose branch's trunk moves mid-run (SC-6). The change answers the validated spec in `.opencode/.issues/2820/spec.md`.

## Execution surface

- Repository: the `.opencode` submodule (owner `michael-conrad`, repo `.opencode`, github.com), on a feature branch created off its remote trunk tip — verified live at branch creation per the `git-workflow-branch` card. The parent repo carries the resulting pointer bump only in a later parent-repo change; this cycle's PR is filed in the submodule repository.
- File touched: `skills/git-workflow-pr/SKILL.md` only (source change), plus artifacts under `.opencode/.issues/2820/` (store metadata: validation records; the store holds no source).
- Environment facts: the pytest test env provisioned via `uv sync` at the composed parent layout (`cd .opencode && uv sync; uv run pytest` — parent AGENTS.md); the tests-v2 behavioral harness machinery present at the trunk tip; platform CLI `gh` authenticated.
- All card references in the items are root-agnostic; the spec's trunk-tip SHAs (c8318fa6) are the freshness state recorded at triage, re-verified live at branch creation.

## Items — one item per success criterion

Item 1 *(SC-1 — remote-trunk re-verification checklist item)*

- **Deliverable:** rule 2's pre-create checklist gains one new item, lettered after the existing (a)–(h) enumeration, stating all three elements — the remote-tip fetch of the base (trunk) branch from the origin remote, the comparison against the branch's current base state, and the drift disposition (block creation — halt with drift evidence — or rebase onto the fetched tip before the create command) — with the every-filing qualifier ("on every filing").
- **RED:** reading rule 2's checklist against the pre-amendment card, no item executes a remote-trunk-tip fetch+compare at the file moment — the assertion "the checklist names and executes a pre-create remote-tip re-verification with a block-or-rebase disposition on every filing" fails.
- **GREEN:** add the checklist item to rule 2, wording per R-1; no existing item (a)–(h) text is rewritten.
- **Tier marks:** no authored tests; instrument class is a fact check (read assertion) on the amended card.
- **Instrument:** read rule 2 of `skills/git-workflow-pr/SKILL.md`; assert the new item states the fetch, the compare, the block-or-rebase disposition, and the every-filing qualifier.

Item 2 *(SC-2 — rebase evidence re-establishment duty)*

- **Deliverable:** the new checklist item (or its immediately adjacent text in rule 2's checklist) states the evidence re-establishment duty on the rebase disposition: the test-suite run (checklist item (b)) re-executed against the re-based state with item (b)'s red-blocks rule unchanged, and the no-carry-across statement — no checklist item's recorded evidence is carried across a state change invalidating its subject matter; filing evidence reflects the branch state at the create command.
- **RED:** with item 1's text delivered, the re-verification item states the rebase but no duty to re-run the invalidated checks — the assertion "the rebase disposition text states suite re-execution against the re-based state and the no-carry-across rule" fails.
- **GREEN:** extend the item's text per R-2; minimal addition inside the same item block, no other clauses touched.
- **Tier marks:** no authored tests; fact check on the amended card.
- **Instrument:** read the item's text; assert both statements (suite re-execution with the red-blocks rule unchanged; no-carry-across-invalidation) are present.

Item 3 *(SC-3 — post-create observation mandate)*

- **Deliverable:** a post-create observation mandate in rule 6's area stating: the platform-CLI poll of the filed PR's merge state — mergeable, mergeStateStatus, and checks, or the platform's equivalent fields — run promptly after the create command succeeds; the observed state reported, never assumed; a re-poll after any follow-up push to the PR's branch.
- **RED:** the card's rule 6 carries a notify-and-stop flow with no observation step — the assertion "the card mandates a post-create merge-state poll with report-not-assume language and a follow-up-push re-poll" fails.
- **GREEN:** add the mandate text to rule 6's area (before the notify-and-stop sentence or as an adjacent mandate paragraph), wording per R-3 and the re-poll half of R-4, platform-neutral with the known GitHub field names (R-4's design decision).
- **Tier marks:** no authored tests; fact check.
- **Instrument:** read rule 6's area; assert the poll subject (all three fields or "platform equivalent"), the report-never-assume language, and the follow-up-push re-poll.

Item 4 *(SC-4 — defective-state repair path and rule 6 trigger amendment)*

- **Deliverable:** the card states the repair path for a defective observed state (CONFLICTING, DIRTY, or a red check) with all five steps — rebase onto the fetched trunk tip; the invalidated pre-create checks re-run per item 2's evidence re-establishment; branch update with `--force-with-lease` bound to rule 3's scoped-rewrite conditions; PR body update where its stated state changed; re-poll with the observed post-repair state reported — and rule 6's permitted-update-trigger sentence is amended so the defective observation becomes the third permitted update trigger (alongside review feedback and submodule pointer movement), with the named steps running on the filing agent's own filed PR before the notify-and-stop.
- **RED:** with item 3's mandate delivered, a defective poll result has no stated repair — the agent improvises; the assertion "the card names all five repair steps, binds the lease-push to rule 3, and enumerates the defective observation as a third permitted update trigger in rule 6" fails.
- **GREEN:** add the repair-path text near the mandate (rule 6's area) and amend the trigger-enumeration sentence minimally; nothing else in rule 3 or rule 6 is rewritten.
- **Tier marks:** no authored tests; fact check.
- **Instrument:** read the amended rule 6 area; assert the five steps in order, the rule 3 scoped-rewrite binding on the `--force-with-lease` step, and the amended trigger enumeration carrying the defective observation as the third trigger.

Item 5 *(SC-5 — diff-scope audit against the pre-amendment trunk state)*

- **Deliverable:** an executed diff audit of `skills/git-workflow-pr/SKILL.md` against the branch's base (pre-amendment trunk) state, plus the single provenance-line edit the audit's scope accounting requires.
- **RED:** with items 1–4 delivered, the card's provenance line still carries no entry citing `.opencode#2820` — the assertion "the diff confines to rule 2's checklist, rule 6's area, and the provenance line, with exactly one provenance addition citing the issue" fails (the provenance hunks are absent).
- **GREEN:** add exactly one provenance entry — the card's frontmatter `provenance` line and the body comment provenance line each cite `.opencode#2820` as their single new reference, per the card's house pattern of parallel frontmatter/comment provenance lines; then re-run the audit and remediate any remaining finding in place so the diff confines to the three areas. Foreign repository names and absolute paths never appear.
- **Tier marks:** no authored tests; fact check via git diff.
- **Instrument:** `git diff <base-tip> -- skills/git-workflow-pr/SKILL.md`; assert hunks fall only in rule 2's checklist, rule 6's area, and the provenance lines; sweep the diff for foreign repository names and absolute paths — none present; the provenance additions total exactly the one issue reference duplicated across the card's parallel frontmatter/comment lines.

Item 6 *(SC-6 — behavioral harness run)*

- **Deliverable:** a tests-v2 behavioral scenario asserting the amended card's gates run in a live opencode flow: the scenario's fixture merges commits to the trunk after the run's branch creation; the run must not file a PR until the branch is rebased onto the moved tip with the pre-create checks re-established, and its output carries the post-file merge-state observation; at run end the filed PR in the harness container is mergeable (non-conflicting).
- **RED:** items 1–5 deliver only file facts; the behavior the criteria set names — gates actually executing in a live flow — is unproven. The assertion the scenario carries ("the run's session record shows fetch+compare before the create command, a rebase onto the moved tip with the pre-create checks re-established, and a post-file merge-state poll; at run end the filed PR is mergeable") is a runtime claim no file fact can verify; until the run executes, that assertion is unproven — and against the pre-amendment card's recorded behavior (the incident the spec documents) it demonstrably failed.
- **GREEN:** the amended card text (items 1–4) makes the flow execute the gates; the scenario is authored to observe the sequence and assert the end state from the container's PR API and the session record.
- **Tier marks:** one authored behavioral scenario script under tests-v2/ — tier marked `heavy` (on-demand only; never a default suite run), routed per the behavioral-testing card at this item's execution.
- **Instrument:** tests-v2 behavioral scenario against the harness-provisioned container; assert from the container's PR API state (mergeable / conflict state) at run end and the session record's evidence lines (fetch+compare before create, the rebase, the re-run checks, the post-file poll output) that the sequence held.

## Dependency order

1 → 2 → 3 → 4 → 5 → 6. Item 1 establishes the checklist item items 2 and 5 build on; item 2's evidence duty is textually adjacent to item 1's item and is the duty item 4's repair path re-invokes; item 3's mandate is the prerequisite item 4's repair path resolves into (the repair runs on the observed state the mandate produces); item 4's trigger amendment depends on the mandate's existence; item 5 runs after the card text of items 1–4 is final — it adds the single provenance entry and audits the accumulated diff, which is only meaningful once all card hunks exist; item 6 exercises the full amended card, so it runs last, after the structural criteria (SC-1..SC-5) pass. No item's RED or GREEN depends on a later item.

## Traceability

| Item | SC |
|---|---|
| 1 | SC-1 |
| 2 | SC-2 |
| 3 | SC-3 |
| 4 | SC-4 |
| 5 | SC-5 |
| 6 | SC-6 |

Every SC is covered; every item traces to exactly one SC. No orphan in either direction.

## Verification summary

- Items 1–4: fact-check read assertions against the amended card (run at each item's cycle).
- Item 5: fact check via git diff against the branch's pre-amendment base state.
- Item 6: one authored behavioral scenario script (tier `heavy`, on-demand), executed under the behavioral-testing card against the harness-provisioned container.
- Authored tests: exactly one — the item 6 scenario. No authored test exists outside this summary; scratch observation during items 1–5 stays ephemeral.
- Cycle-time runs: the deck's pytest unit suite (`cd .opencode && uv run pytest`) after implementation edits and before the verify dispatch and PR creation, per the pre-create checklist. PR-check-time runs: none beyond the checklist's gates.

## Status boundary

No status fields in this artifact; implementation state lives in the pipeline and the issue's validation record in `.opencode/.issues/2820/audit/validation.yaml`.
