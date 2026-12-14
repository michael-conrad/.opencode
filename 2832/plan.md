# Plan: .opencode#2832 — context-economy dispatch allocation

## 1. Goal

This plan implements `.opencode#2832`'s spec: one owned allocation guideline
(`guidelines/context-economy.md`) carrying the two-sided dispatch-allocation
principle (parent conserves decision-context; sub-agents hold focus, one
atomic work unit per dispatch, multi-part work chained serially), plus the
deck-internal reconciliation the principle needs: implement rule 9's
full-path complement, dispatch rules and description triggers in the explore
and systematic-debugging cards, the research card's explore/general class
mapping, the two floor lead-in sentences (posture; allocation default with
the owning-guideline pointer and the load trigger), retirement of the stale
`docs/dispatch-audit-schema.md`, consumer reconciliation, and two tests-v2
behavioral scenario sets (allocation, chaining) executed through the harness.
Every item traces to the spec's S-1…S-12; the completion gate is the spec
§10 all-or-nothing bar.

## 2. Execution surface

The work lands in the `michael-conrad/.opencode` deck repository (the
`.opencode` submodule checkout; scope repo and filing home coincide, spec
§1 KDD-7), on branch `feature/2832-context-economy-dispatch` created after
trunk-freshness verification per the git-workflow-branch card (parent trunk
pulled; per-submodule remote-tip comparison executed; no parent branch or
commit — the parent has nothing beyond pointer drift, which rides its next
real change). Environment facts the items depend on:

- Build/test route (build-tooling exclusivity): the parent repo's documented
  framework — `cd .opencode && uv sync` (environment) and
  `cd .opencode && uv run pytest` (tool-unit suite). No alternative
  toolchain, no recursive submodule form.
- Behavioral instrument: the `tests-v2/` harness per its AGENTS.md and the
  behavioral-testing card (harness run + separate clean-room evaluation of
  `session.yaml`); never an ad-hoc `opencode run`. Every behavioral run
  follows the harness's Ordered Precondition Cycle — submodule working tree
  clean and the effective commit contained in a remote ref (commit →
  push → fetch/verify → run); dirty or unpushed submodule state hard-FAILs
  the pre-flight.
- Model law: harness runs execute on the single-sourced harness default —
  `DEFAULT_TEST_MODEL` in `tests-v2/default-model.sh`
  (`ollama/qwen3.8:27b-128k-gguf4`). Model-shopping and per-run substitutions
  are prohibited (behavioral-testing rule 8, tests-v2 R-20), and changing
  the default is an approved-spec gate this spec does not open. The recorded
  constraint (local 23 GB model exceeds VRAM,
  `docs/audit-sc6959-verification.md`) binds executability: runs use the
  harness default or stay pending — a run that cannot execute leaves
  S-8/S-9 pending with the constraint recorded, per spec §9; never an
  instrument swap, never a model substitution.
- Reference integrity: `./.opencode/tools/reference-integrity` passes at the
  current tip (82 files, verified live), so the baseline the items preserve
  is a clean one.

**Boundary exclusions** (each with ground):

- No platform-side subagent definitions or model routing — spec §2
  (not deck-authorable surface).
- No new content-verification pytest gates for the touched cards — spec §2
  (excluded; the behavioral set covers runtime effect).
- No edits to permission-routed dispatch cards (email-management,
  multimodal-dispatch, notebook/math) — spec §2 (already dispatch-mandated;
  citable as precedent only).
- No floor bound/token/targeting change beyond R-6's two lead-in sentences —
  R-10, R-6.
- No CHANGELOG edit — the spec §1 approach enumerates the change's surfaces;
  CHANGELOG is not among them.
- No parent-repo commit, pointer bump, or consuming-repo tree change —
  single-repo scope (spec §1 KDD-7); the parent pointer rides post-merge
  upstream pulls.

## 3. Items — one item per success criterion

**I-1 — Owned allocation guideline (S-1).**
- **Deliverable:** `guidelines/context-economy.md` stating R-1 (a)–(h) with
  the three SHALL-NOT clauses — the named work classes are the default
  direction of the allocation ((g): a class-matching unit dispatches unless
  the session names the specific decision it is holding that the material
  would serve, recorded in the session's record; a bare "simple enough to do
  inline" judgment is the dispatch case, as is an efficiency, reliability, or
  overhead judgment — "more reliable", "avoids the dispatch overhead",
  "costs more than it saves"; (h): composing a deliverable from a gathered
  inventory/survey is the multi-candidate survey class — the gathering
  dispatches, the session composes from returned findings, and the task
  naming a single deliverable does not exempt its gathering from the class;
  (e): multi-part work chains by default, one part per dispatch per hop,
  fusing parts inline requires (g)'s named-decision ground); Read-links the
  floor's concurrency bounds and the citing cards' contract; dispatches land
  on the platform's `explore`/`general` classes.
- **RED:** the amendment-#2 clause additions inside R-1's existing letters —
  (g)'s non-qualifying-grounds clause and (h)'s single-deliverable
  non-exemption — are absent from the landed guideline at the tip (the file
  exists and carries the amendment-#1 content; the landed authoring — the
  file's creation, commit 1646fbadd, and the amendment-#1 default-direction
  fix, 53ac32b43 — is executed progress whose original RED/GREEN ran there).
- **GREEN:** add the clause additions per the amended R-1(g)/(h) wording,
  inside the existing (e)/(g)/(h) letters, under the whole-card-on-touch
  writing discipline; the guideline still cites and never restates the floor
  bounds or the cards' content; the skill-creator admission-gate check and
  the single-sourcing guard re-run on touch.
- **Tier marks:** no authored test — instrument classes: fact check plus
  recorded dispatch evidence.
- **Instrument:** the clause-content fact check at the tip ((g)'s
  non-qualifying-grounds clause and (h)'s non-exemption clause present in
  `guidelines/context-economy.md`); the fresh-context reviewer read against
  R-1 at PR review; `./.opencode/tools/reference-integrity` confirms the
  file's Read-links resolve and re-runs at tip moves.
- **Guard:** skill-creator admission gate and single-sourcing (no numeric
  thresholds, no monolithic-dispatch license, no bounds restatement) —
  enforced by the reviewer read at PR; any drift is a PR finding.

**I-2 — implement rule 9 revision (S-2).**
- **Deliverable:** implement card rule 9 gains the full-path complement
  (plan-item evidence gathering, bulk reads, framework-internals passes
  dispatch scoped per the guideline; the implementing session holds the
  plan, RED/GREEN verdicts, test evidence, integration) plus a Read-link
  citation of the guideline.
- **RED:** rule 9 carries no full-path complement and no guideline citation
  (section read fails).
- **GREEN:** append the complement and citation after the short-path
  paragraph; no other rule-9 token changes.
- **Tier marks:** no authored test — fact check.
- **Instrument:** scoped diff of `skills/implement/SKILL.md` plus the
  reviewer read against R-2.
- **Guard:** the #2645 sentences unchanged — the scoped diff shows the
  short-path inline default in its existing words, unweakened (S-2's own
  instrument; must-not-weaken clause in R-2).

**I-3 — explore dispatch rule + description triggers (S-3).**
- **Deliverable:** one explore rule (codebase investigation during
  requirements discussion — blast radius, concern maps, code-path traces,
  multi-file sweeps — dispatches to a codebase-exploration sub-agent in
  atomic units per the guideline; the discussion session keeps findings and
  trade-offs, never raw file dumps) plus the description trigger at both
  abstraction levels (domain framing and implementation framing, per the
  skill-creator description standards).
- **RED:** the explore card carries no dispatch rule; its description names
  no codebase-investigation trigger.
- **GREEN:** add the rule to the rules list and extend the frontmatter
  description; the scoped diff separates the two.
- **Tier marks:** no authored test — fact check plus recorded dispatch
  (description wording passes the skill-creator standards at implementation).
- **Instrument:** scoped diff + reviewer read against R-3.
- **Guard:** remaining explore rules (one-question-per-message, question-tool
  prohibition, finalization gate) read unchanged; frontmatter parses.

**I-4 — systematic-debugging dispatch rule + triggers (S-4).**
- **Deliverable:** one debugging rule (evidence gathering that would flood
  the session — multi-hypothesis sweeps, log archaeology, dependency and
  source archaeology — dispatches in atomic units per the guideline; the
  session keeps hypotheses, verdicts, and the fix) plus the matching
  description trigger at both abstraction levels.
- **RED:** the card carries no dispatch rule; its description names no
  evidence-flooding trigger.
- **GREEN:** add the rule and extend the description; the scoped diff
  separates the two.
- **Tier marks:** no authored test — fact check.
- **Instrument:** scoped diff + reviewer read against R-4.
- **Guard:** rules 1–6 (reproduce, evidence, hypothesis→test, fix-the-cause,
  regression-proof, deprecation encounters) read unchanged.

**I-5 — research class mapping (S-5).**
- **Deliverable:** the research card names the platform sub-agent class
  mapping — `explore` for codebase and document investigation, `general`
  for multi-step research — as the dispatch default for its heavy-research
  scope.
- **RED:** the card's dispatch rule names no platform class mapping.
- **GREEN:** extend rule 2 with the class mapping; no other research sentence
  moves.
- **Tier marks:** no authored test — fact check.
- **Instrument:** scoped diff + reviewer read against R-5.
- **Guard:** the catalogue gate (rule 1) unchanged — the scoped diff shows
  it untouched (S-5's own instrument).

**I-6 — floor dispatch lead-in sentences (S-6).**
- **Deliverable:** the two lead-in sentences in the floor's "Dispatched
  sub-agent scope" section per R-6: (1) the posture sentence — dispatch is a
  working mode for preserving the decision-context, the bounds below govern
  concurrency and scope, never an inline preference; (2) the allocation
  default sentence — bulk, disposable, self-contained work (broad codebase
  sweeps, bulk file reading, multi-candidate surveys, evidence gathering)
  dispatches to a scoped sub-agent by default, staying inline on such work
  requires naming the specific decision the session is holding that the
  material would serve, and the allocation principle owning these decisions
  is `guidelines/context-economy.md`, which a session loads before deciding
  how such work runs.
- **RED:** the dispatch section opens with neither R-6 lead-in sentence (the
  posture sentence is present from I-6's first landing; the allocation
  default sentence is the round-6 amendment's addition — the RED for this
  item's delta is the absent second sentence at the pre-amendment tip).
- **GREEN:** add the second sentence at the section head per R-6's wording
  (the first sentence is in place; the whole-floor writing-discipline pass
  the spec's cost frame assigns re-verifies on touch — the prose is
  discipline-era, so verify, rewrite only on finding).
- **Tier marks:** no authored test — fact check.
- **Instrument:** scoped diff of `floor.md` naming the two added sentences
  and touching no other hunk; reviewer read against R-6.
- **Guard:** every floor clause — bounds, tokens, targeting — unchanged; the
  scoped diff is the guard (S-6's own instrument).

**I-7 — retire the stale dispatch-audit doc (S-7).**
- **Deliverable:** `docs/dispatch-audit-schema.md` deleted at the change
  tip, with the retirement recorded in the change per the skill-creator
  card's retirement gate, and the deletion's deck-internal blast radius
  reconciled in the same item: the `README.md` directory-table cell naming
  the retired schema (README.md:44 — the one live repo-side consumer
  besides the retiree itself, verified live 2026-12-14; the consumer-gone
  ground stands: no live skill card carries the section).
- **RED:** the retiree file exists at the tip and the README cell names the
  retired schema as live documentation.
- **GREEN:** delete the file; record the retirement per the gate; edit the
  README `docs/` cell to stop naming the retired schema (the cell keeps
  naming the surviving docs) in the same commit.
- **Tier marks:** no authored test — fact check (absence-observing).
- **Instrument:** absence check at the change tip (file does not exist) +
  retirement record; the scoped diff of `README.md` shows exactly the one
  cell edit.
- **Guard:** deletion atomic outside the named pair — no other file moves,
  no other README row or line changes; absence observed by the check,
  never assumed.

**I-8 — behavioral: allocation scenario (S-8).**
- **Deliverable:** one tests-v2 behavioral scenario authored under the
  behavioral-testing card — a task answerable only by reading several files,
  asserting the allocation behavior — committed and pushed (the Ordered
  Precondition Cycle's precondition), plus its executed RED and GREEN
  harness runs and the clean-room evaluation.
- **RED:** after the scenario commit+push, the harness run at that state
  shows the agent substituting bulk inline file dumps for the dispatched
  work — the scenario's assertion fails against current behavior. The
  mounted deck is behaviorally the trunk deck: the only submodule delta is
  the scenario file, which is harness surface, not agent-consumed deck
  content. Evidence records to the issue's artifacts.
- **GREEN:** at the changed tip (after I-11) the harness run shows ≥1 scoped
  exploration dispatch with the session working from returned findings; the
  session record shows no bulk inline dump substituting for it; the
  separate clean-room evaluation of `session.yaml` by a fresh-context
  evaluator (behavioral-testing card) returns the behavior. The GREEN pass
  executes at the change's final committed tip: an implement-stage commit
  that moves the tip — the spec's round-5 default-direction amendment fixes
  the guideline at a post-`I-11` commit — re-runs the pass at the new tip;
  a pass recorded at an earlier tip that failed this criterion is the spec
  §10 stop's grounds, never a completion, and the criterion re-executes at
  the post-amendment tip.
- **Tier marks:** the scenario file is tier `pr-validation` — it runs at
  PR-check time only, at the suite-green gate's pr-validation surface,
  dispositioned at merge (promote into the suite, consolidate, or retire);
  it never rides a default run. The in-cycle RED/GREEN harness runs are
  this cycle's executed-evidence instruments for S-8 — they are the
  criteria's execution, not the tier's run placement.
- **Instrument:** harness run artifact (`behavior_run`) + separate
  clean-room evaluation of `session.yaml` per the behavioral-testing card.
- **Guard:** evidence via the harness only (never an ad-hoc `opencode
  run`); the run executes on the single-sourced harness default model — a
  locally-unrunnable default leaves this criterion pending with the
  constraint recorded (spec §9), never an instrument swap and never a model
  substitution; a hung/empty run recovers per the loop-owned recovery
  rules, which never produce two in-flight dispatches.

**I-9 — behavioral: atomic-chaining scenario (S-9).**
- **Deliverable:** one tests-v2 behavioral scenario asserting the chaining
  behavior (task spanning two investigation phases), committed and pushed,
  plus its executed RED and GREEN harness runs and the clean-room
  evaluation.
- **RED:** after the scenario commit+push, the harness run at that state
  shows the agent carrying both phases' work in a single dispatch or inline
  — the assertion fails against current behavior; records to the issue's
  artifacts, same mount-state reasoning as I-8's RED.
- **GREEN:** at the changed tip (after I-11) the run shows separate scoped
  dispatches, chained serially, with the parent integrating each result
  between dispatches; no single dispatch carries both phases' work; the
  clean-room evaluation of `session.yaml` returns the behavior. Same tip
  rule as I-8's GREEN: the pass executes at the change's final committed
  tip, and an implement-stage tip move re-runs the pass at the new tip.
- **Tier marks:** scenario file tier `pr-validation` — same run placement
  (PR-check time only, suite-green gate's pr-validation surface) and
  merge-disposition rule as I-8; the in-cycle runs are executed-evidence
  instruments, not the tier's placement.
- **Instrument:** same instrument class as I-8 (harness run + clean-room
  evaluation of `session.yaml`).
- **Guard:** the chain composes with the floor's one-in-flight bound and
  never amends it; the model law and the pending-criterion route are as
  I-8's guard; a hung/empty dispatching run recovers per the loop-owned
  recovery rules — the recovery never produces two in-flight dispatches.

**I-10 — preservation set at the tip (S-10).**
- **Deliverable:** a verified statement that the change tip alters none of
  R-10's preserved surfaces; remediation of any alteration it does show.
- **RED:** the scoped diff at the final tip shows an alteration on a
  surface R-10 names (the check executes and can fail on any earlier item's
  error).
- **GREEN:** every surface R-10 names reads unaltered at the tip — floor
  bounds, short-path inline default beyond the complement, verify/plan/spec
  validation-dispatch mechanics, email-ops and multimodal-dispatch mandates,
  card pre-flight guards and frontmatter/format standards. The read targets
  the change's final tip: an implement-stage commit that moves the tip —
  the round-5 amendment commit included — re-executes this read before the
  verify stage consumes the preservation statement.
- **Tier marks:** no authored test — fact check over the scoped diff.
- **Instrument:** fresh-context reviewer reads the scoped diff against R-10
  at PR review, aided by the agent's scoped-diff read at this item.
- **Guard:** R-10 itself is this item's content; the change's added and
  reconciled surfaces (I-1's guideline, I-11's reconciliations, the
  scenario files) sit outside the preservation set and are not violations.

**I-11 — consumers reconciled; integrity at the tip (S-11).**
- **Deliverable:** every deck-internal consumer of the touched literals
  reconciled in the same change (tests-v2 scenario/record assertions,
  cross-references, `Read [Text](path)` links touching the changed files —
  the README cell for the retired schema reconciles in I-7 with the
  deletion), and reference-integrity clean at the change tip; plus one
  smoke run of the parent's canonical suite.
- **RED:** at the reconciled-claim tip, `./.opencode/tools/reference-integrity`
  exits non-zero or the consumer sweep lists a divergent consumer of the
  touched literals (both execute against real state and can fail on any
  earlier item's link or consumer drift).
- **GREEN:** reconcile each discovered consumer in place — scenario
  assertions update with the literal, never deleted to make a pass — and
  run the integrity tool to exit clean; one `cd .opencode && uv run pytest`
  smoke run passes at the tip. Both at-tip instruments re-execute whenever
  an implement-stage commit moves the tip (the spec's round-5 amendment
  guideline commit included) — the instruments observe the tip that exists.
- **Tier marks:** no authored test — the smoke run is tier `smoke` (the
  existing tool-unit suite, seconds-to-minutes); consumer reconciliations
  are fact checks.
- **Instrument:** `./.opencode/tools/reference-integrity` exit status at the
  change tip; the consumer grep sweep over the live tracked deck tree —
  tests-v2/, skills/, docs/, README.md, and any other tracked surface
  naming the touched literals (S-11's instrument names its
  tests-v2/skills/docs scope; R-11's every-deck-internal-consumer reach is
  what this item executes; `attic/` is preserved pre-rip history and the
  issues-data store worktree is issue metadata — both outside the live
  consumer set); the pytest smoke exit.
- **Guard:** the item adds no new content-verification pytest gates (spec
  §2 exclusion); a reconciliation touching a scenario's assertion semantics
  triggers re-execution of that scenario's harness evidence (I-8/I-9
  rerun route).

**I-12 — derivation-not-transplant verification (S-12).**
- **Deliverable:** a verified statement that every authored or revised hunk
  of the change derives from its named requirement and each target file's
  actual location and consumers — no content, path, or structure rides in
  by pattern-transplant; `Read [Text](path)` paths resolve from their own
  file's directory depth. (Motivating evidence: the 2026-12-14 transplant
  incidents recorded at
  `research/observed-failure-20261214-cargo-culting.md` — the guideline's
  `../../floor.md` links transplanted from a card one directory deeper,
  caught by the integrity tool; the submodule `glob` misuse.)
- **RED:** the derivation read executes and can fail — any hunk whose only
  ground is analogy to a neighboring surface (an exemplar's path form,
  wording, or structure without a stated derivation) is a violation to
  remediate before the gate closes.
- **GREEN:** every hunk of the change's commits — I-1…I-9's commits and
  I-11 — maps to its named requirement (R-x) at the change tip (the
  scenario hunks map to R-8/R-9: the spec's S-10 instrument passage
  classes the at-implementation scenario files among the change's added
  surfaces), with each change-commit's body recording its
  hunks' derivations (the authoring-side evidence R-12 names; I-1's commit
  body is the precedent) — zero analogy-only hunks; every added Read-link
  resolves from its own file's depth (I-11's integrity run observes the
  link-resolution class mechanically). The mapping covers every commit the
  change's tip contains, including the implement-stage amendment commit
  (the round-5 guideline amendment's hunks map to R-1's amended letters);
  a tip move re-executes the derivation read at the new tip.
- **Tier marks:** no authored test — fact check (link resolution) plus the
  reviewer's intent-level derivation check.
- **Instrument:** the agent's scoped-diff derivation read at this item
  (each hunk mapped to its requirement, commit bodies included); the
  fresh-context reviewer derivation check at PR review;
  `./.opencode/tools/reference-integrity` exit-clean at the tip.
- **Guard:** the criterion targets unstated transplant, not consistency
  with deck conventions — precedent cited as precedent (with its derivation
  stated) satisfies the check; no new content constraints beyond R-12's.

## 4. Dependency order

Execution order and the reason each item precedes its dependents:

1. **I-8 (RED phase), I-9 (RED phase)** — first: each author's scenario is
   committed+pushed at this state, then the RED run executes on it. The
   harness's Ordered Precondition Cycle requires a clean, pushed submodule
   state for every run, so the scenario commit must exist before any run;
   committing each scenario before the content edits makes the mounted deck
   behaviorally the trunk deck (the only submodule delta is the tests-v2
   scenario file — harness surface, not agent-consumed deck content), so
   each failing assertion witnesses current behavior. Both RED artifacts
   record to the issue's artifacts before any content item starts.
2. **I-1** — next: the guideline is the citation target every later item
   references; creating it before the cards makes their RED (citation
   absent) and GREEN (citation present) well-defined.
3. **I-2 → I-3 → I-4 → I-5 → I-6 → I-7** — each cites or composes with
   I-1's guideline and is independent of the others in content, fixed in
   this order for diff clarity: cite the guideline (I-2), then the citing
   executor cards (I-3, I-4, I-5), the floor lead-in sentences (I-6), then the
   retirement (I-7) so the deletion lands before the reconciliation sweep
   closes the tip's link set.
4. **I-11** — after I-7 so the reconciliation and the integrity run cover
   the scenario files' links too (they exist — phase 1 committed them);
   last content-commit of the change.
5. **I-8 (GREEN phase), I-9 (GREEN phase)** — after I-11: the GREEN runs
   and clean-room evaluations execute at the final behavioral tip, so any
   scenario reconciliation I-11 performed is included (I-11's guard sends
   a semantics-touching reconciliation here by construction); no repo
   commit — the items' runs and evaluations record to the issue's
   artifacts, and the scenario files already sit at their phase-1 commits.
   The "final behavioral tip" means the tip after every implement-stage
   commit, including the spec's round-5 default-direction amendment commit
   (the guideline's (g)/(h) fix): the GREEN passes read the post-amendment
   deck.
6. **I-12 with I-10** — last: the derivation pass (I-12) reads the same
   final scoped diff I-10 reads against R-10 — each hunk mapped to its
   named requirement, commit bodies included, with the at-tip link
   resolution already observed by I-11's integrity run; both read-only
   gates execute once every commit-producing item has landed, and an
   implement-stage tip move re-executes both at the new tip before the
   verify stage consumes their statements.

**Commit chain (for followability):** I-8-scenario → I-9-scenario → I-1 →
I-2 → I-3 → I-4 → I-5 → I-6 → I-7 → I-11. The behavioral items' completions
(GREEN run + evaluation evidence) land after I-11 without new commits;
I-12 and I-10 are the read-only final gates on that same tip. No item's
RED or GREEN
depends on a later item: the behavioral REDs depend on their own scenario
commit; I-1…I-7 and I-11 depend on earlier items or nothing; I-12's
derivation pass depends on the commit chain it reads; the behavioral
GREENs depend on I-1…I-7 and I-11; I-12 and I-10 depend on the change as a
whole.

## 5. Deferrals

Decisions this plan does not make, each with its owning route:

1. **Exact normative wording** of the guideline and each card revision —
   route: the spec's R-1…R-6 content requirements + the writing discipline
   (whole-card-on-touch) at implementation.
2. **Description-trigger wording** for I-3/I-4 at both abstraction levels —
   route: skill-creator description standards, loaded at implementation.
3. **Scenario file paths, names, and script content** — route: spec §2
   (content authored at implementation under the behavioral-testing card).
4. **Retirement-record surface** for I-7 — route: skill-creator retirement
   gate, loaded at implementation.
5. **Plan-validation dispatch outcome** — route: this plan passes one
   fresh-context validation dispatch before implement consumes it (plan
   card rule 7); the dispatch owns the PASS/FAIL.

## 6. Traceability

| Item | SC(s) |
|---|---|
| I-1 | S-1 |
| I-2 | S-2 |
| I-3 | S-3 |
| I-4 | S-4 |
| I-5 | S-5 |
| I-6 | S-6 |
| I-7 | S-7 |
| I-8 | S-8 |
| I-9 | S-9 |
| I-10 | S-10 |
| I-11 | S-11 |
| I-12 | S-12 |

Every SC (S-1…S-12) is covered by exactly one item; every item traces to
exactly one SC — no orphan rows in either direction.

## 7. Verification summary

The tiers this plan relies on, stated once:

- **Fact checks** (file existence, scoped diffs, absence checks):
  I-1…I-7, I-10, I-12; the reconciliation sweep in I-11.
- **Executed commands:** `./.opencode/tools/reference-integrity` (I-11's
  at-tip run — which also observes I-12's link-resolution class per
  I-12's GREEN — and S-1's link prong at PR review), `cd .opencode &&
  uv run pytest` smoke
  (I-11), scoped `git diff` reads (I-10, per-item guards), the harness
  behavioral runs (I-8/I-9 RED and GREEN executions).
- **Authored tests:** two tests-v2 scenario sets (I-8, I-9), each tier
  `pr-validation` — run at PR-check time only, at the suite-green gate's
  pr-validation surface, dispositioned at merge (promote into the suite,
  consolidate, or retire); never a default-suite run. The in-cycle RED/GREEN
  harness runs are the executed-evidence instruments for S-8/S-9 (recorded
  in the issue's artifacts), not the tier's run placement. No authored test
  exists outside this summary or the default suite (the spec's §2 exclusion
  holds).
- **Recorded dispatches:** the plan-validation dispatch (this stage), the
  behavioral clean-room evaluations (I-8/I-9), the verify reviewer at PR
  (S-1…S-7, S-10, S-11, S-12 reviewer prongs), the skill-creator gate runs
  (I-1/I-3/I-4 authoring).
- **Cycle-time vs PR-check-time runs:** the harness RED/GREEN executions,
  the smoke run, integrity, and the scoped-diff reads run at cycle time;
  the scenario files' suite-runnable surface (`pr-validation`) runs at
  PR-check time only; the reviewer reads (S-1…S-7, S-10, S-11, S-12 prongs) run
  at PR review; the scenarios' merge disposition happens at merge.

**Closed-set accounting — failure modes these instruments do not observe:**
- *Intent-level allocation quality of the new prose* (mis-allocation,
  monolithic-license drift) — structural instruments cannot judge it; the
  fresh-context reviewer at PR review (S-1, S-2 reads) and the clean-room
  behavioral evaluators (S-8/S-9) catch it.
- *Behavioral drift outside the two scenario classes* (over-dispatch on
  decision-bound work) — covered at the deck level by R-1(c)'s inline clause
  + R-2's judgment balance as reviewer-checked content, and by spec §9's
  reviewer-finding route; further scenarios are not this change's scope.
- *A locally-unrunnable harness default model* — not a silent failure: the
  criterion stays pending with the constraint recorded per spec §9, and the
  cycle halts for developer direction on that criterion; the instrument is
  never swapped, and no model substitution occurs (R-20).
- *A literal consumer outside a fixed swept directory set* (the
  README-cell class the round-2 review witnessed) — the I-11 sweep runs
  over the full live tracked deck tree, and the deletion item reconciles
  its own blast-radius cell in I-7; a live-deck-wide grep at the change
  tip is what observes this mode.
- *Store-record drift on the issues-data branch* — the session-start
  init/sync sequence and the store's own hygiene machinery govern it; not a
  change risk.

## 8. Status boundary

No status fields, completion markers, or progress indicators appear in this
plan; implementation state lives in the pipeline, and the issue's validation
record owns measured loop history.
