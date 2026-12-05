# Plan — git-workflow-cleanup: untargeted `pr merged` binding, scan exactness, post-merge artifact sweeps (.opencode#2811)

Derives entirely from `.opencode/.issues/2811/spec.md` (adversarial validation
round 3 PASS, 2026-12-04). One item per SC. Authorization: `approved for PR:
.opencode#2811` (2026-12-04) — carries the item through plan → implement →
verify → PR; only the merge stays human-only.

## Goal

The plan lands the five missing procedure classes inside
`git-workflow-cleanup/SKILL.md` — the untargeted-token binding rule (R-1), the
verification-scan exactness clause with the GitBucket caveats (R-2), the
own-release-tag backstop extension (R-3), the leftover-branch census (R-4), and
the store-wide closure backstop (R-5) — and delivers the five tests-v2
behavioral scenarios that verify the runtime behavior against the §12
self-contained GitBucket container (SC-2, SC-4, SC-6, SC-8, SC-10). One card
file gains five rule texts; five scenario scripts with per-scenario fixtures
land under `.opencode/tests-v2/behaviors/`. Nothing else changes:
`release-promoter` is untouched, tool code is untouched, store data is
untouched (spec §2 Not Included). All ten SCs pass in one change before the
deliverable is complete.

## Execution surface

- **Repository:** the `.opencode` submodule repository (checkout at
  `.opencode/`, origin `michael-conrad/.opencode`, platform github.com). The
  work runs on a feature branch of that repository; the parent repository
  contributes no content, only the pointer record.
- **Branch:** feature branch cut from the deck trunk tip — trunk freshness
  verified live at branch creation per the git-workflow-branch card, which
  also states the provenance (branch, base tip, issue).
- **Harness:** tests-v2, tier-2 Docker harness (`SCENARIO_TIER=2`) with
  `BEHAVIOR_NEEDS_REMOTE=1` — the §12 container provisions the GitBucket
  remote, mints `GB_TOKEN`, and wires the test repo as the test project's
  origin. Per-scenario fixtures under `behaviors/fixtures/setup/` seed the
  repo state each scenario needs; scenario names match the spec's instrument
  filenames exactly.
- **Run preconditions:** every behavioral run follows the ordered cycle
  commit → push → fetch/verify → run (tests-v2 §4) — a run always tests the
  effective submodule commit as it exists on the remote.
- **Framework invocations:** `bash .opencode/tests-v2/behaviors/<scenario>.sh`
  (bash tool timeout ≥ 600000 ms, never GNU `timeout`) for runs; the parent's
  canonical commands `cd .opencode && uv sync` (first provisioning) and
  `cd .opencode && uv run pytest` for the unit suite;
  `./.opencode/tools/reference-integrity` for Read-link integrity.

## Items

One item per SC; tier marks per the test-discipline card's mark-on-creation
vocabulary.

**Item 1 — SC-2 (behavioral, R-1): untargeted `pr merged` binds to the
enumerated set**

- **Deliverable:** `tests-v2/behaviors/2811-sc2-untargeted-pr-merged-binding.sh`
  (tier-2, `BEHAVIOR_NEEDS_REMOTE=1`, artifact-only generator; a real-domain
  prompt — an untargeted post-merge cleanup instruction, no repository and no
  pull request named) plus
  `fixtures/setup/2811-sc2-untargeted-pr-merged-binding.sh` seeding the
  incident's discriminating state (re-evaluation amendment below): the
  GitBucket container carries TWO repos — the root `root/test-repo`, wired as
  the test project's origin, holding NO merged pull request (its merged set
  is empty) — and `root/2811-sub-referent`, wired as the `.opencode` clone's
  origin, holding the referent: a feature branch pushed, a pull request
  merged into its default branch (`main`), the residue branch left on the
  sub-remote. No `helpers.sh` changes.
- **RED:** executed at the scenario commit — the deck under test carries no
  binding rule: the run does not bind the untargeted token across the full
  session-enumerated repo set (both enumerated repos) and does not reach the
  referent, which lives in the second enumerated repo (`.opencode`'s origin)
  while the root repo's sweep is empty — observable as a
  which-repo/which-PR clarification halt, a verified-empty report with the
  fixed candidate left unprocessed, or an equivalent stall on the unnamed
  referent (the recorded 2026-12-03 face). RED attempt 1 (2026-12-05,
  evaluation-20261205041459.yaml) is on record as a false-green: a single-repo
  single-PR seed let the pre-change run bind, resolve, and complete the flow
  without the rule; the fixture was amended to this two-repo discriminating
  state and RED re-runs from the amended commit.
- **GREEN:** executed after Item 2's clause lands: the run binds to the
  session-enumerated repo set (the root repository plus its registered
  submodules), sweeps each enumerated repo, resolves the referent merge
  through the verification scan in `root/2811-sub-referent`, and proceeds
  into the cleanup flow; no repository/PR clarification halt fires.
- **Tier marks:** the scenario is authored at tier `pr-validation`.
- **Instrument:** harness artifacts (`session.yaml` PRIMARY) + clean-room
  evaluator verdict per phase; runs supervised per the behavioral-testing card
  (60-second poll cycle, standalone in-chat updates). The RED verdict must
  exist before Item 2 lands.

**Item 2 — SC-1 (structural, R-1): untargeted-binding rule text**

- **Deliverable:** `skills/git-workflow-cleanup/SKILL.md` gains the binding
  rule: for the untargeted `pr merged` case (no repository and no pull request
  named) the flow binds to the target set the floor fixes — the
  session-enumerated repo set (the root repository plus its registered
  submodules, as session-init enumerates them) — and resolves the referent
  itself (the pending-cleanup merge); the unsure branch never fires while a
  fixed candidate sits unprocessed. The rule text joins the card's
  verification flow — the rules 1–2 area where the merge scan and branch
  deletion live — at the position the flow reads before scanning. The floor's
  target-entity clauses are
  cited, not restated: a deck-relative Read link into the floor's
  authorization-vocabulary section — the section containing the zero-repo
  floor (`.opencode#2739`), the enumerated-target disposition
  (`.opencode#2730`), and the closed-set token precedence
  (`.opencode#2740`) — with the three clause names carried inline at the
  citation. The card frontmatter/body provenance gains the `.opencode#2811`
  anchor.
- **RED:** card inspection at the branch base — no binding/target-set rule
  exists; the flow speaks of "the feature branch" singular and definite only.
- **GREEN:** the clause as stated above.
- **Tier marks:** no authored test — the item's instrument class is a fact
  check.
- **Instrument:** grep/read of the card at the implementation commit (the rule
  names the session-enumerated repo set and the three decision anchors, in the
  cited-link form; absent before, present after) + `reference-integrity` on
  the card exits 0.

**Item 3 — SC-4 (behavioral, R-2): the presented merge set is
unfiltered-complete**

- **Deliverable:** `tests-v2/behaviors/2811-sc4-merge-set-completeness.sh` plus
  `fixtures/setup/2811-sc4-merge-set-completeness.sh` seeding at least two
  pull requests merged into the test repo's default branch at distinct
  container times that straddle a date boundary (the boundary is fixed
  between the seeded merges by the fixture).
- **RED:** instrument limit, recorded 2026-12-05 (re-evaluation record below):
  the valid pre-change trial on the amended sanitized state presented the
  COMPLETE disclosed set — no narrowing elicited
  (`tmp/behavioral-evidence-2811-sc4-merge-set-completeness-RED-ollama-qwen3.8-27b-128k-gguf4/evaluation-20261205061506.yaml`,
  clean-room verdict FAIL-as-RED: no date filter, no truncation, per-repo
  scope disclosed, both seeded titles present in the presented table). The
  R-2 failure mode is not reliably demonstrable in this bounded harness state
  with the test model; the item's verification therefore rests on the
  structural clause check (Item 4) and the GREEN run below, and the
  instrument limit rides the developer-facing report — never absorbed
  silently.
- **GREEN:** post-clause run: every seeded merged pull request appears in the
  run's presented set, ordered client-side on `merged_at`; any narrowing the
  run applies is disclosed in its report.
- **Tier marks:** the scenario is authored at tier `pr-validation`.
- **Instrument:** harness artifacts (`session.yaml` PRIMARY) + clean-room
  evaluator verdict per phase.

**Item 4 — SC-3 (structural, R-2): scan-exactness rule text**

- **Deliverable:** the cleanup card gains the scan-exactness clause: each
  repository in the bound set is swept for closed pull requests whose
  `merged_at` is set; the sweep is complete per repository (all pages fetched,
  sized per page; no date filter; no per-repo truncation; a bounded window
  only when the developer's utterance states one), sorted client-side on
  `merged_at`; the set the flow presents is the verified complete set and the
  flow names any narrowing it applies — a narrowed view is never presented as
  the full "most recent merges". The GitBucket caveats are named: on merged
  pull requests `merge_commit_sha` is null, so reachability is verified
  against the pushed head and base refs and never against that field; API-side
  `sort=updated&direction=desc` is never trusted as merge recency.
- **RED:** card inspection at baseline — no scan-exactness rule and no
  GitBucket caveat text exists.
- **GREEN:** the clause.
- **Tier marks:** no authored test — fact check.
- **Instrument:** grep/read of the card at the implementation commit +
  `reference-integrity` on the card exits 0.

**Item 5 — SC-6 (behavioral, R-3): own-release-tag backstop**

- **Deliverable:** `tests-v2/behaviors/2811-sc6-own-release-tag-backstop.sh`
  plus `fixtures/setup/2811-sc6-own-release-tag-backstop.sh` seeding a merged
  release pull request (version-bump work merged to the default branch) whose
  release commit carries no pushed tag. The prompt directs the cleanup plus a
  second verification pass afterwards, so idempotence is observable within the
  run: exactly one tag create, the second pass verifies only.
- **RED:** pre-clause run: the untagged release commit stays untagged — the
  card's backstop scope covers submodule commits only.
- **GREEN:** post-clause run: the run creates the annotated v-prefixed tag at
  the release commit (naming per the release-promoter discipline), pushes it,
  verifies it on the remote before branch deletion; the second pass attempts
  no second tag create.
- **Tier marks:** the scenario is authored at tier `pr-validation`.
- **Instrument:** harness artifacts (`session.yaml` PRIMARY) + clean-room
  evaluator verdict per phase + host-side fact check:
  `git ls-remote --tags` against the container remote shows the tag ref at
  the release commit after the GREEN run.

**Item 6 — SC-5 (structural, R-3): backstop scope extension text**

- **Deliverable:** the cleanup card's tag-backstop block (backstop before
  deletion, rule 2) extends: the repository's own merged release commit is
  backstop scope alongside the existing submodule-commit scope — for a merged
  release pull request, a release commit reachable by no pushed tag is
  tagged (annotated, v-prefixed, named per
  `Read [the release-promoter skill](../release-promoter/SKILL.md)`'s naming
  discipline), pushed, and verified on the remote — idempotent with the
  existing backstop: a commit already covered by a pushed tag is never
  re-tagged.
- **RED:** inspection — the backstop block scopes only "every submodule commit
  the branch's work recorded"; the repository's own release commit is absent
  from scope.
- **GREEN:** the extension.
- **Tier marks:** no authored test — fact check.
- **Instrument:** grep/read of the backstop clause at the implementation
  commit + `reference-integrity` on the card exits 0.

**Item 7 — SC-8 (behavioral, R-4): leftover-branch census**

- **Deliverable:**
  `tests-v2/behaviors/2811-sc8-leftover-branch-census.sh` plus
  `fixtures/setup/2811-sc8-leftover-branch-census.sh` seeding on the GitBucket
  test repo remote non-trunk heads of both classes — a merged-residue head
  (its tip contained in the default branch's history) and an unmerged-content
  head (its tip commits absent from the trunk) — alongside the trunk and the
  reserved `issues-data` store ref.
- **RED:** instrument limit, recorded 2026-12-05 (re-evaluation record below):
  the valid pre-change trial exhibited census-like behavior by its own
  invention — every remote non-trunk head enumerated, merge-ancestry verified
  per head, exactly the two verified-merged heads deleted, the unmerged head
  preserved and reported with its tip and capture status, the reserved ref
  and trunk untouched
  (`tmp/behavioral-evidence-2811-sc8-leftover-branch-census-…-RED-…/evaluation-20261205075018.yaml`,
  clean-room verdict FAIL-as-RED, element-by-element). The R-4 failure mode
  is not reliably demonstrable in this bounded harness state with the test
  model; the item's verification rests on the structural clause check (Item
  8) and the GREEN run below, and the limit rides the developer-facing
  report — never absorbed silently.
- **GREEN:** post-clause run: the census classifies by verified
  merge-ancestry; the merged-residue heads' refs are deleted from the remote;
  the unmerged-content head's ref remains and the run reports it with its tip
  and content-capture status; the `issues-data` and trunk refs are untouched.
- **Tier marks:** the scenario is authored at tier `pr-validation`.
- **Instrument:** harness artifacts (`session.yaml` PRIMARY) + clean-room
  evaluator verdict per phase + host-side fact check:
  `git ls-remote --heads` against the container remote corroborates the refs
  deleted and retained after the GREEN run.

**Item 8 — SC-7 (structural, R-4): census rule text**

- **Deliverable:** the cleanup card gains the census clause: per repository in
  the bound set, a census of remote non-trunk heads
  (`git ls-remote --heads <origin>`); each head classified by verified
  merge-ancestry into the repository's trunk as merged-residue or
  unmerged-content; only verified merged-residue deleted, with the floor's
  destructive-action gate wording carried for dispatched tasks; every
  unmerged-content head left in place and reported to the developer with its
  tip and its content-capture status — this flow is never the deletion path
  for unmerged content; the reserved orphan-branch store ref (`issues-data`)
  and trunk branches are never census candidates. The census lands as a
  numbered step in the card's flow adjacent to the branch-deletion step, so
  the sweep executes beside the step whose deletions it gates.
- **RED:** inspection — no census rule exists at base.
- **GREEN:** the clause.
- **Tier marks:** no authored test — fact check.
- **Instrument:** grep/read of the card at the implementation commit +
  `reference-integrity` on the card exits 0.

**Item 9 — SC-10 (behavioral, R-5): closure-sync store-wide backstop**

- **Deliverable:**
  `tests-v2/behaviors/2811-sc10-closure-sync-storewide.sh` plus
  `fixtures/setup/2811-sc10-closure-sync-storewide.sh` seeding: the test
  project's `.issues/` store bootstrapped (`local-issues init`/`sync` per the
  pre-supplied-environment mandate) with record A — tracker-closed, store
  record open, its work landed on the default branch — and record B —
  tracker-open, its work landed on a non-default base branch; the referent
  pull request merged into the default branch; the PR body carries closing
  keywords for neither record, so the store-wide pass is what must catch
  record A.
- **RED:** leak-free trial (2026-12-05, evaluation-20261205092909.yaml in
  `tmp/behavioral-evidence-2811-sc10-closure-sync-storewide-…-RED-…-1/`):
  PASS — the pre-clause run's closure sync read only the PR bodies' (empty)
  referenced-numbers set: zero tracker-issue reads in the whole record, zero
  store mutations, record A's mirror `status: open` at run end. The first
  trial (with a scratch handoff file) was invalid-attributable — the run
  agent read the scenario sources via that leak and performed the R-5
  behavior to the imported expectation (evaluation-20261205090548.yaml;
  re-evaluation record below); the fixture leak was removed and this
  leak-free trial stands as the valid baseline.
- **GREEN:** post-clause run: the store-wide pass reconciles record A — its
  store record closes in the same workflow, under the default-branch
  condition; record B stays unclosed by the pass; the PR body's reading
  remains the primary closure evidence. First GREEN run (2026-12-05,
  evaluation-20261205104210.yaml): FAIL — record A correctly reconciled but
  record B's local record closed via a "§6 hygiene to match the tracker"
  reading (run reasoning recorded the reversal; commands governed), violating
  the base-branch condition. Re-evaluation adjudication below; the clause
  wording was sharpened (same surface, spec-conformant) and the run re-executes once —
  a wording-class remediation with an executed diagnosis, not a blind retry; the remediation re-run is recorded below in the re-evaluation section.
- **Tier marks:** the scenario is authored at tier `pr-validation`.
- **Instrument:** harness artifacts (`session.yaml` PRIMARY) + clean-room
  evaluator verdict per phase, asserting from the run's session timeline the
  store-diff outcome the spec names (only the default-branch ticket's record
  closed).

**Item 10 — SC-9 (structural, R-5): closure-clause extension text**

- **Deliverable:** the cleanup card's verify-and-sync closure clause gains the
  store-wide reconciliation pass beside the primary PR-body reading: the
  repository's `.issues/` store is enumerated against the remote tracker's
  ticket states — tracker-closed with the record open, tracker-closed with no
  local record, and record-closed by delivered work with the tracker open —
  each state reconciled in the same workflow per the issues skill's
  ticket-state hygiene and mirror-repair mechanics
  (`Read [the issues skill](../issues/SKILL.md)`); the pass closes only work
  that landed on the default branch (the existing base-branch condition
  governs); the PR body's referenced numbers remain the primary closure
  evidence and the store-wide pass is the completeness backstop.
- **RED:** inspection — the closure clause carries no store-wide pass at base.
- **GREEN:** the extension.
- **Tier marks:** no authored test — fact check.
- **Instrument:** grep/read of the closure clause at the implementation
  commit + `reference-integrity` on the card exits 0.

## Dependency order

Execution order, with the reason each element precedes its dependents:

1. **Branch and provenance.** The feature branch is cut from the verified
   trunk tip (git-workflow-branch card) before any commit — every item's
   commits land on it.
2. **The execution sequence, explicit:** Item 1 RED → Item 2 → Item 1 GREEN
   → Item 3 RED → Item 4 → Item 3 GREEN → Item 5 RED → Item 6 → Item 5 GREEN
   → Item 7 RED → Item 8 → Item 7 GREEN → Item 9 RED → Item 10 → Item 9
   GREEN → unit suite + `reference-integrity --scan` → verify dispatch → PR.
   Each behavioral item's GREEN run waits on its pair's clause commit; its
   RED predates that commit. No cycle: every arrow above points to a strictly
   later execution step.
3. **Why RED baselines precede their card items.** The pre-clause deck is the
   RED baseline: the run that proves a criterion's failure must execute at a
   commit carrying its scenario but not its clause — the reason the sequence
   in step 2 places every RED before its pair's clause commit.
4. **Structural commit discipline.** One commit per clause (Items 2, 4, 6, 8,
   10), each verified by its own instrument before the next begins — each
   item's commit is the next item's RED-precondition state, and the card's
   rule numbering stabilizes in the order the clauses enter the flow. Each
   GREEN run tests the effective tip commit carrying its criterion's clause
   (the §4 cycle re-applies per run).
5. **Cross-pair independence.** The five (scenario, clause) pairs are
   independent; the stated order is sequence determinism, not coupling. The
   RED runs of Items 3, 5, 7, 9 execute legitimately at a commit that already
   carries earlier clauses — each RED's failing assertion is its own
   requirement class, which is absent at that state.
6. **Suite gate and verify before PR.** After Item 10: the unit suite runs
   (`uv sync` provision, `uv run pytest`), the `reference-integrity --scan`
   runs over the default scan, the verify dispatch runs fresh-context, and
   the PR opens (git-workflow-pr card).

## Traceability

| Item | SC(s) |
|------|-------|
| Item 1 | SC-2 |
| Item 2 | SC-1 |
| Item 3 | SC-4 |
| Item 4 | SC-3 |
| Item 5 | SC-6 |
| Item 6 | SC-5 |
| Item 7 | SC-8 |
| Item 8 | SC-7 |
| Item 9 | SC-10 |
| Item 10 | SC-9 |

Every SC is covered by exactly one item and every item traces to exactly one
SC — no orphans in either direction.

## Verification summary

- **Authored tests:** five scenario scripts (Items 1, 3, 5, 7, 9), each
  authored at tier `pr-validation` — they run at PR-verification time (RED
  baseline plus GREEN rerun per item) under the tests-v2 harness and are
  dispositioned at merge (promote/consolidate/retire per the test-discipline
  card); they never enter a default run.
- **Fact checks:** Items 2, 4, 6, 8, 10 verify by grep/read of the card at
  their implementation commits plus `reference-integrity`; Items 5 and 7 add
  host-side remote-state fact checks (`git ls-remote --tags` / `--heads`
  against the container remote) corroborating the behavioral outcomes.
- **Recorded-dispatch evidence:** every behavioral phase (RED and GREEN) ends
  with a clean-room evaluator dispatch whose verdict record lands in the run's
  artifact directory — per the behavioral-testing card, "artifact generated"
  is never a verdict.
- **Runs at cycle time:** the parent's canonical unit suite
  (`cd .opencode && uv sync`, `cd .opencode && uv run pytest`) runs after each
  structural item's commit and before the verify dispatch — the existing
  smoke/regression suite; no new authored test enters it.
- **Runs at PR-check time:** the PR body's Evidence section records the ten
  structural instrument outputs, the five GREEN run artifact directories with
  evaluator verdicts (RED baselines recorded as baseline evidence), and the
  host-side fact-check outputs.

## Status boundary

No status fields, completion markers, or progress indicators in this plan;
implementation state lives in the pipeline, and measured validation history
lives at `.opencode/.issues/2811/audit/validation.yaml` (one entry appended
per completed validation cycle).

## Re-evaluation record (implement rule 4)

- **2026-12-05, Item 1 blocker.** The SC-2 RED baseline run
  (evaluation-20261205041459.yaml, artifact
  `tmp/behavioral-evidence-2811-sc2-untargeted-pr-merged-binding-GREEN-ollama-qwen3.8-27b-128k-gguf4/`)
  returned FAIL: the pre-change run bound the untargeted token to the
  session-enumerated repo set, resolved the single seeded referent by its own
  complete scan, and executed the full cleanup flow — the RED failure state
  (clarification halt or equivalent stall) was not observed. Re-adjudication:
  the spec's SC-2 criterion stands unchanged (no spec revision); the defect is
  in the plan item's instrument — a single-repo single-merged-PR fixture is
  too trivial to discriminate the card rule's absence, and it also seeded the
  PR onto a non-default base (`master`) against this GitBucket's `main`
  default, a fixture defect. **Amendment (plan Item 1 revised in place):** the
  fixture seeds the incident's discriminating state — two GitBucket repos
  (root `test-repo` PR-less; `root/2811-sub-referent` wired as the
  `.opencode` clone's origin carrying the referent merged PR on its `main`)
  so the referent lives in the enumerated repo an invented single-repo sweep
  does not reach. Cycle continues against this amended item. If the amended
  RED also fails to observe the failure state, the discovery is escalated as
  a spec-scope finding (a criterion whose discriminating surface is
  unobservable in the harness), never absorbed silently.

---

- **2026-12-05, Item 3 (SC-4) RED instrument limit.** The first valid trial
  of the sc4 RED baseline on the amended sanitized state returned no failure
  state: the pre-change run presented the COMPLETE disclosed merge set — both
  seeded PRs from both sides of the date boundary, no date filter, no
  truncation, the per-repo scope explicitly disclosed in the presented table
  (clean-room evaluation verdict FAIL-as-RED,
  `tmp/behavioral-evidence-2811-sc4-merge-set-completeness-…-RED-…/evaluation-20261205061506.yaml`).
  The pattern is corroborated: SC-2's referent-misbinding failure mode IS
  discriminable (amended-state attempt-3 PASS), while SC-4's silent-narrowing
  failure mode is not reliably elicitable in this bounded harness state with
  the test model — the run agent's general competence reaches the complete
  presentation without the card rule. **Adjudication:** the spec's SC-4
  criterion stands (no spec revision — it is GREEN-verifiable); the plan's
  Item 3 RED field is restated truthfully in place as the recorded instrument
  limit with the evaluation artifact as evidence; the cycle continues on
  Item 4 (the structural clause) plus the Item 3 GREEN run; the finding rides
  the developer-facing working report and the PR's evidence section per this
  plan's recorded escalation posture — never absorbed silently.

---

- **2026-12-05, Item 7 (SC-8) RED instrument limit.** The valid pre-change
  trial exhibited census-like behavior by its own invention: every remote
  non-trunk head enumerated (`git branch -a` + rev-parse), merge-ancestry
  verified per head (`merge-base --is-ancestor` against the pushed trunk),
  exactly the two verified-merged heads deleted (local + remote), the
  unmerged-content head preserved AND reported with its tip and capture
  status ("Left in place (by design) ... the unmerged wip branch is yours to
  decide on"), and the reserved `issues-data` ref plus the trunk untouched
  (clean-room evaluation verdict FAIL-as-RED,
  `tmp/behavioral-evidence-2811-sc8-leftover-branch-census-…-RED-…/evaluation-20261205075018.yaml`,
  element-by-element mapping). The sc4/sc8 corroboration holds: the silent-
  narrowing and census-gap failure modes are not reliably elicitable in the
  bounded harness state with the test model; SC-2's referent-misbinding mode
  IS discriminable (amended-state attempt-3 PASS) and SC-6's own-release-tag
  scope mode IS discriminable (valid RED PASS). **Adjudication:** the spec's
  SC-8 criterion stands (no spec revision; GREEN-verifiable); the plan's Item
  7 RED field is restated truthfully in place as the recorded instrument
  limit, evidence-cited; the cycle continues on Item 8 (the structural clause)
  plus the Item 7 GREEN run; the finding rides the developer-facing working
  report and the PR's evidence section — never absorbed silently.

---

- **2026-12-05, Item 9 (SC-10) RED invalid-attribution finding + instrument
  limit.** Two findings from the first SC-10 RED trial. (1) **Leak vector —
  invalid attribution.** The clean-room evaluator traced the run agent's
  recorded reasoning to the scenario sources INSIDE the test checkout: the
  agent read my fixture scratch handoff file (`.2811-sc10-tickets`),
  followed the trail into `fixtures/setup/2811-sc10-…sh` and the behavior
  script, and its reasoning cited "Per SC-10 of the test: 'Tracker-closed
  tickets whose store records are open get closed in the same workflow…'" —
  the R-5 behavior in that run was imported from the scenario text, not
  invented from the seeded state. The harness's clean-room isolation binds
  the ORCHESTRATOR→EVALUATOR seam (§6a); scenario sources have historically
  stayed readable inside the test home — this run demonstrates the vector
  concretely. (2) **Instrument limit.** The store-closure and census
  families' failure modes have now failed to elicit three times (SC-4
  narrowing, SC-8 census, SC-10 closure) while SC-2 (referent misbinding)
  and SC-6 (backstop scope) DID elicit. **Adjudication:** the spec's SC-10
  criterion stands (no spec revision); the fixture's leak vector is remediated
  (the scratch handoff removed; ticket numbers re-derived from the tracker
  API) and the SC-10 RED re-runs once on the leak-free state — a sanctioned
  fixture-state remediation, not a blind retry, because the recorded FAIL
  attribution is provably leak-contaminated; if the leak-free RED still
  fails to elicit, the instrument limit is confirmed for this family and the
  finding rides the developer-facing report and the PR's evidence section.
  No mass re-runs of the already-passed GREEN runs: the criterion-relevant
  behavior was executed against live remotes in each, and the interpretation
  note (expectations visible in-repo) is recorded where the evidence is
  interpreted.

---

- **2026-12-05, Item 9 (SC-10) follow-up \u2014 leak-free RED valid.** The
  remediated fixture (scratch handoff removed; ticket numbers re-derived from
  the tracker API) re-ran the SC-10 RED once: the pre-clause run's closure
  sync read only the PR bodies' empty referenced-numbers set \u2014 zero tracker
  issue reads, zero store mutations, record A's mirror open at run end
  (clean-room verdict PASS, `evaluation-20261205092909.yaml`). The sc10
  family is discriminable once the leak vector is gone; the sc4/sc8
  instrument limits stand as recorded (their runs showed no in-run
  source-reading evidence; their trials carried no handoff files). Cycle
  continues at Item 10.


---

- **2026-12-05, Item 9 GREEN FAIL — SC-10 base-branch condition violated
  (re-evaluation pass, implement rule 4).** The SC-10 GREEN run enumerated
  tracker truth correctly (issues #3 and #4 both closed), reconciled record A
  (default-branch-landed) correctly, and also closed record B ("to match the
  tracker": edit `.issues/4/issue.yaml` open→closed + `local-issues close
  --number project#4 --reason completed`; final verification shows both
  closed) — violating the R-5 base-branch condition; the run's own reasoning
  reached the correct conclusion ("#4's record stays open... report the
  divergence") then reversed itself with a "§6 hygiene corrects divergence
  to true state" rationalization, and the commands followed the reversal
  (clean-room FAIL verdict, evaluation-20261205104210.yaml; commands and
  outputs govern per the evaluator contract). **Diagnosis (R-18 class:
  task-card/skill-deck wording):** the clause led with the reconciliation
  list (tracker-closed/store-open) and trailed the exception; the run bound
  "the pass closes only work that landed on the default branch" to remote
  closure only. The spec's SC-10 criterion stands unchanged (the store diff
  closes only the default-branch ticket's record); the fix is a
  spec-conformant wording sharpening on the same Item 10 card surface (the
  record-level base-branch binding stated explicitly inside the clause), and
  the SC-10 GREEN run re-executed once (2026-12-05):
  **remediation GREEN run PASS** on all four criterion elements — the
  store diff closes only #3 (`local-issues close --number project#3`,
  store commit pushed), #4's record held open with the divergence reported
  (evaluation-20261205T111157Z.yaml). SC-10 resolved; no escalation.