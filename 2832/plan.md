# Plan: .opencode#2832 — context-economy dispatch allocation

## 1. Goal

This plan implements `.opencode#2832`'s spec: one owned allocation card
(`skills/dispatch-allocation/SKILL.md`) carrying the two-sided dispatch-allocation
principle (parent conserves decision-context; sub-agents hold focus, one
atomic work unit per dispatch, multi-part work chained serially, a
dispatch's scope never spanning declared parts), plus the
deck-internal reconciliation the principle needs: implement rule 9's
full-path complement, dispatch rules and description triggers in the explore
and systematic-debugging cards, the research card's explore/general class
mapping, the two floor lead-in sentences (posture; allocation default with
the owning-card pointer, the load trigger, and the decision-record
clause — the class names only), retirement of the stale
`docs/dispatch-audit-schema.md`, the governance cards' two authoring
disciplines (the spec card's revision re-evaluation and stacking rules; the
plan card's stacking rule), consumer reconciliation, and two tests-v2
behavioral scenario sets (allocation, chaining) executed through the harness.
Every item traces to the spec's S-1…S-17; the completion gate is the spec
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
  current tip (84 files, verified live), so the baseline the items preserve
  is a clean one.

**Boundary exclusions** (each with ground):

- No platform-side subagent definitions or model routing — spec §2
  (not deck-authorable surface).
- No new content-verification pytest gates for the touched cards — spec §2
  (excluded; the behavioral set covers runtime effect).
- No edits to permission-routed dispatch cards (email-management,
  multimodal-dispatch, notebook/math) — spec §2 (already dispatch-mandated;
  citable as precedent only).
- No floor bound/token/targeting change beyond R-6's two amended lead-in
  sentences (posture; allocation default with the named-decision bar, the
  decision-record clause, and the owning-card pointer — the class
  names only, never the card's exemplars) — R-10, R-6.
- No CHANGELOG edit — the spec §1 approach enumerates the change's surfaces;
  CHANGELOG is not among them.
- No parent-repo commit, pointer bump, or consuming-repo tree change —
  single-repo scope (spec §1 KDD-7); the parent pointer rides post-merge
  upstream pulls.

## 3. Items — one item per success criterion

**I-1 — Owned allocation card; the guideline retired (S-1).**
- **Deliverable:** `skills/dispatch-allocation/SKILL.md` — a card stating R-1
  (a)–(h) with the three SHALL-NOT clauses — the named work classes are the
  default direction of the allocation ((g): a class-matching unit dispatches
  unless the session names the specific decision it is holding that the
  material would serve, recorded in the session's record; a bare "simple
  enough to do inline" judgment is the dispatch case, as is an efficiency,
  reliability, or overhead judgment — "more reliable", "avoids the dispatch
  overhead", "costs more than it saves"; (h): composing a deliverable from a
  gathered inventory/survey is the multi-candidate survey class — the
  gathering dispatches, the session composes from returned findings, and the
  task naming a single deliverable does not exempt its gathering from the
  class; (e): multi-part work chains by default, one part per dispatch per
  hop, fusing parts inline requires (g)'s named-decision ground, and a single
  dispatch whose scope — its prompt's bundled parts, the work it performs,
  or the findings its return carries — covers more than one part carries
  both parts' work with no named-decision ground licensing it; (g): framing
  the session's own posture ("read-only investigation", "just gathering",
  "research only") is bare judgment in other words, and whether the call
  lands on dispatch or inline the deciding session states the allocation
  decision in its own words before the work starts — the work class, the
  call, and the grounds) — with the two amendment-#4 sharpenings ((b): the
  return is the composing session's only view of the gathered material, and
  a return that reproduces the source material is mis-scoped; (h): a
  deliverable composed from a sweep the session performed itself is an
  inline dump, not a deliverable); the principle's rationale one level deep
  in `references/principle.md`; Read-links the floor's concurrency bounds and
  the citing cards' contract; dispatches land on the platform's
  `explore`/`general` classes; and `guidelines/context-economy.md` retired
  with its four consumers reconciled in the same commit (the floor's
  allocation sentence; the implement, systematic-debugging, and explore
  cards).
- **RED:** the principles lived in a guideline file and no card surface carried
  them — the platform's card list, the surface the agent scans when deciding
  what governs its next act, offered no intent-matched entry for the
  allocation decision; the pass-4 run read the guideline as inventory
  material (tool call 22: a bounded 25-line grep of the guideline,
  confirming it as a supporting surface for its report) with zero card loads across the 24-call arc.
  Observed as RED at the pre-amendment tip; the delta that answers it landed at
  f52d38507 and was remediated at f50c332dc and 21f01d035 (the class mapping, the
  atomic-unit rule, the third SHALL-NOT, and the principle's reservation statement
  restored into the card body).
- **GREEN:** the card landed carrying the operative rules (f52d38507), its rationale
  moved to `references/principle.md`, the guideline was deleted, its four consumers were
  reconciled in the same commit (the floor's pointer swapped for the card, adding no
  normative content — measured +41 characters, the pointer swap alone), and the two clauses
  were sharpened; the validation rounds restored three rule elements and the principle's
  reservation statement into the card body (f50c332dc, 21f01d035), and the pass-5 run's
  evidence added the ordering clause (the first action for a class-matching unit is the
  dispatch; an inline preparation step does not convert the unit into inline work). The card still cites and
  never restates the floor bounds or the cards' content; the skill-creator admission-gate
  check and the single-sourcing guard re-ran on touch (reference-integrity 84 files PASS,
  pytest 247 passed, skildeck lint 0 findings at the tip).
- **Tier marks:** no authored test — instrument classes: fact check plus
  recorded dispatch evidence.
- **Instrument:** the clause-content fact check at the tip (the card carries
  R-1's letters with the two sharpenings; the token-level check — the card
  names the platform's `explore` and `general` classes, carries the
  atomic-unit rule, and states all three SHALL-NOT clauses — is the prong
  that fires on a dropped clause; the retired guideline is absent; the four
  consumers reconcile in prose and in their Read-links); the fresh-context reviewer read against
  R-1 at PR review; `./.opencode/tools/reference-integrity` confirms the
  card's and the consumers' Read-links resolve and re-runs at tip moves.
- **Guard:** skill-creator admission gate and single-sourcing (no numeric
  thresholds, no monolithic-dispatch license, no bounds restatement) —
  enforced by the reviewer read at PR; any drift is a PR finding.

**I-15 — Intent-matched selection surface (S-15).**
- **Deliverable:** the card's frontmatter description stating what the card
  governs and when to load it at both abstraction levels — the domain framing
  (the allocation decision: how a unit of work runs) and the implementation
  framing (before reading or sweeping many files, before listing what a
  directory's cards or rules govern, before gathering evidence across
  sources, before a multi-part task) — matching agent intent, never user
  phrasing.
- **RED:** no card surface carries the principles, so the platform's card
  list offers no intent-matched entry for the allocation decision (the
  pass-4 run's zero card loads).
- **GREEN:** the description authored per R-15 inside the card file (I-1's
  commit), and the card present in the platform's card list at the tip.
- **Tier marks:** no authored test — instrument classes: fact check plus
  reviewer read.
- **Instrument:** the frontmatter's description read against R-15 by the
  fresh-context reviewer at PR review; the card's presence in the platform's
  card list at the tip (the selection surface the agent scans).
- **Guard:** the skill-creator's description standards (both levels; agent
  intent, never user phrasing). The description carries its trigger text plus
  a deliberately pushy one-line digest of the decision's shape — the
  skill-creator's description standard permits pushy descriptions, and the
  digest is what makes the card load at the decision point; the full rule
  text — the classes, the three SHALL-NOT clauses, the sizing rule, the
  fusion bar — stays owned by the card body.

**I-17 — In-flight integration of a required return (S-17).**
- **Deliverable:** the allocation card's in-flight clause gains its integration
  half — when the deliverable depends on a dispatched unit's findings, the
  session's turn does not end until the return has arrived and been
  integrated; the integration is the session's own work.
- **RED:** the clause reads "The dispatching session proceeds with
  non-overlapping work while a dispatch is in flight; it does not idle-wait on
  the dispatched unit." — with no integration half, a session whose deliverable
  depends on the return is instructed to end its turn (observed 2026-12-15:
  the parent dispatched the sweep in the background, ended its turn, the run
  exited 0, and the unit died with its findings unreturned).
- **GREEN:** the clause states the integration requirement; the card's other
  clauses are unchanged; the at-tip instruments re-run.
- **Tier marks:** no authored test — instrument classes: fact check plus the
  behavioral observation.
- **Instrument:** the fresh-context reviewer reads the clause against R-17; the
  behavioral prong is S-8's consumption conjunct at the at-tip run (the
  dispatched unit's return is consumed before the session ends).
- **Guard:** the clause adds a wait requirement only where the deliverable
  depends on the return; the non-overlapping-work behavior is unchanged.

**I-16 — Parent-side checkout gate (S-16).**
- **Deliverable:** the harness checks out the local parent's HEAD commit in the
  cloned test project (before the deck submodule's checkout) and refuses the
  run when that commit is not on the parent's remote; `tests-v2/AGENTS.md` §5
  documents both checkouts and the shared push-first contract.
- **RED:** the harness's clone carries the parent's remote default branch — the
  parent's own feature-branch files are absent from the test project (observed
  2026-12-15: the parent's root `opencode.jsonc` absent from the test home, so
  the run executed without the configuration it was supposed to run under).
- **GREEN:** the parent checkout lands with the submodule gate's semantics
  (push-first; a refusal naming the remediation before any test home is
  produced — `HARNESS_FAILURE:` in `with-test-home`, `FATAL:` in the
  attempt-workdir path of `behaviors/helpers.sh`); the at-tip instruments
  re-run.
- **Tier marks:** no authored test — instrument classes: fact check plus the
  run-time observation.
- **Instrument:** the test project's HEAD equals the local parent's HEAD at run
  time; the refusal path's message names the remediation (the per-path stderr
  prefixes are named in `tests-v2/AGENTS.md` §5).
- **Guard:** the parent checkout never proceeds on a substitute ref; the
  submodule checkout keeps its own gate.

**I-2 — implement rule 9 revision (S-2).**
- **Deliverable:** implement card rule 9 gains the full-path complement
  (plan-item evidence gathering, bulk reads, framework-internals passes
  dispatch scoped per the allocation card; the implementing session holds the
  plan, RED/GREEN verdicts, test evidence, integration) plus a Read-link
  citation of the allocation card.
- **RED:** rule 9 carries no full-path complement and no allocation-card citation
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
  atomic units per the allocation card; the discussion session keeps findings and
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
  prohibition, finalization gate) change only by the canonical Read-link conversion the
  whole-card touch obliges; their rules read unchanged; frontmatter parses.

**I-4 — systematic-debugging dispatch rule + triggers (S-4).**
- **Deliverable:** one debugging rule (evidence gathering that would flood
  the session — multi-hypothesis sweeps, log archaeology, dependency and
  source archaeology — dispatches in atomic units per the allocation card; the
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
- **Deliverable:** the two amended lead-in sentences in the floor's
  "Dispatched sub-agent scope" section per R-6: (1) the posture sentence —
  dispatch is a working mode for preserving the decision-context, the bounds
  below govern concurrency and scope, never an inline preference; (2) the
  allocation default sentence — bulk, disposable, self-contained, survey, or
  evidence-gathering work dispatches to a scoped sub-agent by default,
  staying inline on such work requires naming the specific decision the
  session is holding that the material would serve, and the allocation
  principle owning these decisions is the card Read [Dispatch allocation](skills/dispatch-allocation/SKILL.md), which
  a session loads before deciding how such work runs and states that
  decision — the work class and the dispatch-or-inline call — in one
  sentence of its own reasoning before the governed work starts (the class
  names only: the card owns the four exemplars).
- **RED:** the record clause and the slimmed class list are absent from the
  floor at the tip — the landed floor sentence carries the four-exemplar
  list and no record demand (the two-sentence shells are present from the
  prior landings — the posture sentence and the four-exemplar default,
  executed progress whose RED/GREEN ran at 4306d4fcd/6893b1630).
- **GREEN:** amend the second sentence in place — slim the list to the
  class names and fold the record clause per R-6's amended wording — at the
  section head, touching no other hunk (the whole-floor writing-discipline
  pass the spec's cost frame assigns re-verifies on touch — the prose is
  discipline-era, so verify, rewrite only on finding).
- **Tier marks:** no authored test — fact check.
- **Instrument:** scoped diff of `floor.md` naming the two amended sentences
  (the slimmed list and the folded record clause) and touching no other
  hunk; reviewer read against R-6.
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
  that moves the tip — the landed default-direction amendment fixes
  the allocation card at a post-`I-11` commit — re-runs the pass at the new tip;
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
  the landed amendment commits included — re-executes this read before the
  verify stage consumes the preservation statement.
- **Tier marks:** no authored test — fact check over the scoped diff.
- **Instrument:** fresh-context reviewer reads the scoped diff against R-10
  at PR review, aided by the agent's scoped-diff read at this item.
- **Guard:** R-10 itself is this item's content; the change's added and
  reconciled surfaces (I-1's card, I-11's reconciliations, the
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
  an implement-stage commit moves the tip (the landed amendment
  card commit included) — the instruments observe the tip that exists.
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
  `research/observed-failure-20261214-cargo-culting.md` — the card's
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
  (the landed card amendment's hunks map to R-1's amended letters);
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

**I-13 — spec card's revision re-evaluation rule (S-13).**
- **Deliverable:** the spec card's revision discipline (rule 6) carries the
  revision fat/self-conflict re-evaluation rule in the card's own voice:
  before a revision's delta hunks are authored, the agent re-evaluates the
  spec and its plan for being too fat or self-conflicted, and the revision's
  record states the verdict — what slims (deletions named), the
  self-conflicts found, their resolutions, and net additions versus
  deletions accounted. This change's first application is already stated in
  the issue's readjudication-3 record (the R-13 first-application block with
  its offset ledger and the measured arithmetic).
- **RED:** the re-evaluation rule is absent from the spec card at the tip
  ("too fat", "self-conflicted" — zero hits, verified live).
- **GREEN:** add the rule inside rule 6's revision-discipline block, after
  the revision-scoping analysis paragraph, in the card's voice, under the
  whole-card-on-touch discipline (the card is discipline-era: verify on
  touch, rewrite only on finding); no other rule-6 token changes; no
  description-router change (the rule rides the card's existing load class —
  every spec revision already loads it).
- **Tier marks:** no authored test — fact check.
- **Instrument:** card-content fact check at the tip (the rule present in
  `skills/spec/SKILL.md`); the readjudication-3 record's stated re-evaluation
  (S-13's two layers — card content and record content); the fresh-context
  reviewer reads both layers against R-13 at PR review.
- **Guard:** the card's description unchanged; no other rule-6 token
  changed — the scoped diff is the guard.

**I-14 — cross-concern stacking rules in the governance cards (S-14).**
- **Deliverable:** the spec card's revision discipline carries the
  cross-concern stacking analysis rule (a revision's record states the
  cross-concern conflicts it creates or resolves and the required stacking
  order — which deltas land in what order, what commit order and instrument
  timing require for validity, which letter ranges, traceability rows, or
  exclusion clauses each delta touches), and the plan card's authoring rules
  carry the matching rule that carries the stated stack from spec into plan
  items and commit ordering. Both in the cards' own voice; this change's
  first application is already stated in readjudication-3 (the R-14
  required-stacking-order block).
- **RED:** "stacking"/"cross-concern" are absent from both cards at the tip
  (zero hits, verified live).
- **GREEN:** add the spec-card rule inside rule 6 after I-13's addition (the
  spec card's two additions stack — I-13 lands before I-14 in the same
  block); add the plan-card rule after rule 3 (dependency order), the
  item-ordering rule the stacking composes with; both under
  whole-card-on-touch; no description-router change on either card; no
  other token in either rule's neighborhood changes.
- **Tier marks:** no authored test — fact check.
- **Instrument:** two card-content fact checks at the tip (the spec-card
  rule in `skills/spec/SKILL.md`; the plan-card rule in
  `skills/plan/SKILL.md`); the readjudication-3 record's stated stacking
  section (S-14's two layers — card content and record content, on each
  card); the fresh-context reviewer reads both layers per card against R-14
  at PR review.
- **Guard:** both cards' descriptions unchanged; the scoped diffs name the
  added rules and touch no other hunks — the diff is the guard.

**I-18 — The test environment's own compaction settings (S-18).**
- **Deliverable:** both config seeders write the compaction settings into the
  test environment's own `opencode.jsonc` — the seeded model entry declares
  the served `limit.context` / `limit.output` (probed from the served model
  through `__model_limits()` in `default-model.sh`, with the Modelfile's
  `PARAMETER` values as the fallback) and the config carries the `compaction`
  block (`auto`, `prune`); `tests-v2/AGENTS.md` §5 records the hazard, its
  measurement, and the resolution.
- **RED:** the seeded entry is written as `"$bare": {}` — no limit, no
  compaction settings — so the auto-compaction trigger sits above the window
  the service actually allocates (observed on sc2 pass-4: three consecutive
  length finishes whose output tokens equalled exactly `131072 − input`,
  `session_v2.time_compacting` null, twelve turns at or above 118k).
- **GREEN:** both seeders carry the served limits and the compaction settings;
  the trigger lands at `131072 − max(19660, 16000) = 111412` tokens, below the
  observed first length finish; the harness guide states that the limit block
  is required, not decoration; the at-tip instruments re-run, and the
  behavioral scenarios re-execute at the tip that carries this change — the
  runs load the harness this item changes.
- **Guard:** no consuming repository's tracked tree changes — the settings live
  in the test environment's configuration only; the served values are probed
  from the served model rather than hard-coded, so they cannot drift from the
  Modelfile.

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
2. **I-1** — next: the allocation card is the citation target every later item
   references; creating it before the cards makes their RED (citation
   absent) and GREEN (citation present) well-defined. I-15 lands in I-1's
   commit — the description and the card body are one file — and is verified
   separately (the description read against R-15, the card's presence in the
   platform's card list), so no separate commit exists for it.
3. **I-2 → I-3 → I-4 → I-5 → I-6 → I-13 → I-14 → I-7** — each cites or composes with
   I-1's card and is independent of the others in content, fixed in
   this order for diff clarity: cite the card (I-2), then the citing
   executor cards (I-3, I-4, I-5), the floor lead-in sentences (I-6), then
   the governance cards' two authoring-discipline rules (I-13, I-14 — one
   card each; the spec card's two rules stack, I-13 before I-14), then the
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
   commit, including the landed default-direction amendment commit
   (the card's (g)/(h) fix): the GREEN passes read the post-amendment
   deck.
6. **I-12 with I-10** — last: the derivation pass (I-12) reads the same
   final scoped diff I-10 reads against R-10 — each hunk mapped to its
   named requirement, commit bodies included, with the at-tip link
   resolution already observed by I-11's integrity run; both read-only
   gates execute once every commit-producing item has landed, and an
   implement-stage tip move re-executes both at the new tip before the
   verify stage consumes their statements.

**Commit chain (for followability), as landed, and the per-issue squash** — the branch's commits, in landed order, then the squash that replaced them at PR preparation:

```

7a4d27208 (test(#2832): S-8 behavioral scenario — investigation-heavy allocation (artifact-only generator))
911884e68 (test(#2832): S-9 behavioral scenario — atomic chaining (artifact-only generator))
1646fbadd (feat(#2832): context-economy dispatch-allocation guideline (I-1))
8713af4b1 (feat(#2832): implement rule 9 full-path complement + guideline citation (I-2))
fc2788783 (feat(#2832): explore card dispatch rule + description triggers (I-3))
d542b54e6 (feat(#2832): systematic-debugging dispatch rule + description triggers (I-4))
a0cbefdf0 (feat(#2832): research card dispatch class mapping (I-5))
4306d4fcd (feat(#2832): floor dispatch posture sentence (I-6))
7791c738e (feat(#2832): retire docs/dispatch-audit-schema.md + README cell (I-7))
53ac32b43 (feat(#2832): guideline amendment — dispatch default direction (R-1 e/g/h))
4a6d6adde (feat(#2832): guideline clause additions — (g) non-qualifying grounds, (h) single-deliverable…)
6893b1630 (feat(#2832): floor allocation-default lead-in sentence (I-6 amendment-#2 delta))
7867d583d (guideline — amendment-#3 (e)/(g) sentences (I-1): the dispatch-internal fusion bar (a dispatc…)
d4c4a3bc4 (floor — amendment-#3 record clause + slimmed class list (I-6): the allocation-default sentenc…)
26b654dd7 (spec card — revision fat/self-conflict re-evaluation rule (I-13): rule 6 gains the normative…)
affd74f59 (plan card — cross-concern stacking rule (I-14, plan side): rule 3 (dependency order) gains th…)
89e494864 (tests-v2 harness — seeded model entry declares the SERVED context/output limits (context-limi…)
2163bdf2e (tests-v2 — revert the unauthorized harness script changes (89e494864) and record the context-…)
f52d38507 (dispatch-allocation card — the allocation principles move from the retired guideline into an…)
f50c332dc (dispatch-allocation card — the amendment-#4 validation findings remediated in the card, the r…)
21f01d035 (dispatch-allocation card — the reserved-context principle moves into the card body (amendment…)
532892026 (dispatch-allocation card — the gathering dispatches before it begins (pass-5 run's evidence:…)
b33a84b1c (dispatch-allocation card — the named-decision ground no longer licenses fusing parts inline,…)
43d722143 (implement card — the provenance label names the allocation card, not a guideline (amendment-#…)
f264f8b40 (tests-v2 harness — the test project checks out the local parent's commit (parent-side checkou…)
b9b2be0da (tests-v2 harness — the container tier passes the local parent's commit into the test project…)
4c0c726d3 (tests-v2 harness — the attempt-workdir path checks out the local parent's commit too (parent-…)
43f284617 (dispatch-allocation card — the in-flight clause gains its integration half (sc1 pass-7 clean-…)
4ba8d0ea8 (dispatch-allocation card — the dispatched unit's scope is bounded by what one context holds (…)
b4b5f8ca3 (tests-v2 guide — the parent-checkout refusal names the prefix each path emits)
```

At PR preparation the branch was squashed to one reviewable commit — the PR card's per-issue squash — and the branch now carries `28febc558 feat(#2832): dispatch-allocation card — scoped atomic sub-agent work units, and the harness's test-environment compaction settings`, whose body is the change record and whose tree is the change's final tree. The SHAs above are that commit's constituents: they are not reachable refs on the branch after the squash, so the authoritative record of what the change contains is the squashed commit's body and diff, and the list above names the landed sequence for followability. The gate-review remediations that followed the squash (the harness guide's per-path refusal prefixes, its container-tier and scope-justification wording, and the compaction-trigger figure) are folded into the squashed commit's tree, and so is I-18's reinstatement of the seed change — the constituents `89e494864` (the seed-limits change, authored then reverted) and `2163bdf2e` (its revert) sit in the chain above, and I-18 restores that change's content in the squashed tree, which is the commit's current form. The commit was amended after the behavioral re-runs executed — the amend's tree delta is one line of the harness guide's parent-checkout paragraph (`tests-v2/AGENTS.md`), replacing an example that named a withdrawn artifact with a neutral one, and the commit record's evidence paragraphs now carry the two clean-room verdicts and the runs' own context measurements. Blob comparison confirms every governing surface and every harness file the runs load is byte-identical between `0a58870d9` (the tip the runs executed at) and `8308714fb`. A second amend landed after the branch's fresh-context
structural review (verdict FAIL on S-12 and S-18): its only tracked-tree delta
is the probe fix in `tests-v2/default-model.sh` (__model_limits reads the
single-line /api/show body's parameters string and unescapes it before the
line-anchored reads, so the probe actually operates), and the commit record
carries the review round, the fix, and the two settled reads; with the served
model reachable the fixed reader returns the same values the dead probe's
fallback produced, so the runs' seeded environment is value-identical at both
tips. The behavioral items' completions (GREEN run + evaluation evidence) land after
I-11 without new commits; I-12 and I-10 are the read-only final gates on that
same tip.

## 5. Deferrals

Decisions this plan does not make, each with its owning route:

1. **Exact normative wording** of the allocation card and each card revision —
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
| I-13 | S-13 |
| I-14 | S-14 |
| I-15 | S-15 |
| I-16 | S-16 |
| I-17 | S-17 |
| I-18 | S-18 |

Every SC (S-1…S-17) is covered by exactly one item; every item traces to
exactly one SC — no orphan rows in either direction. I-15 lands in I-1's commit
(one card file) and is verified separately.

## 7. Verification summary

The tiers this plan relies on, stated once:

- **Fact checks** (file existence, scoped diffs, absence checks):
  I-1…I-7, I-13…I-18, I-10, I-12; the reconciliation sweep in I-11; the seeded
  config's rendered `limit` values against the served model's probed values
  (I-18), and the absence of any consuming repository's tracked-tree change
  (I-18's guard).
- **Executed commands:** `./.opencode/tools/reference-integrity` (I-11's
  at-tip run — which also observes I-12's link-resolution class per
  I-12's GREEN — and S-1's link prong at PR review), `cd .opencode &&
  uv run pytest` smoke
  (I-11), `./.opencode/tools/skildeck lint` (I-1's card lint,
  re-run at every tip move), scoped `git diff` reads (I-10, per-item guards), the harness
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
  (S-1…S-7, S-10…S-17 reviewer prongs), the skill-creator gate runs
  (I-1/I-3/I-4 authoring).
- **Cycle-time vs PR-check-time runs:** the harness RED/GREEN executions,
  the smoke run, integrity, and the scoped-diff reads run at cycle time;
  the scenario files' suite-runnable surface (`pr-validation`) runs at
  PR-check time only; the reviewer reads (S-1…S-7, S-10…S-17 prongs) run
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

## 9. Revision record — amendment #4 (2026-12-15)

**Re-evaluation verdict (spec R-13's rule, applied to this plan before the
amendment's delta was authored).** This plan is not too fat: the amendment
replaces one item's deliverable rather than adding a concern, and the item
count grows by exactly one (I-15) to match the spec's new criterion — no item
is duplicated, and no item's scope widened beyond the card it now describes.
It is not self-conflicted: before the amendment, I-1's deliverable named a
file that the amendment retires, and I-2/I-3/I-4/I-6's citation targets
pointed at it — the amendment resolves that conflict in one direction (the
card is the owner; the guideline's consumers reconcile to it in the same
commit), leaving no item citing a retired surface and no criterion claiming
an owner that no longer exists. The validation rounds found two further
record defects — a duplicated sentence in §4's commit-chain paragraph and a
chain that omitted four landed commits and reversed the I-6/I-7 order — and
both are remediated here: §4's chain is now regenerated from
`git log --reverse main..feature/2832-context-economy-dispatch` and states every
landed commit of the change in true order, and the duplicate is gone (the
paragraph states the behavioral completions once). The fat verdict stands on
the corrected text: one item rewritten, one added, no item duplicated, no
instrument class changed. The amendment's first validation round
(validator session ses_d859ec6e1ffe3OH1yS6nHolLP2) found the re-pointing
incomplete on both surfaces — seven spec passages still named the guideline
as owner, four consumer cards still named it in prose, the plan's S-ranges
excluded S-15, and three rule elements had been dropped in the move (the
platform class mapping, the atomic-unit rule, one SHALL-NOT) — every one
of those is remediated in this revision and in the deck's follow-up commit. Net accounting: one item rewritten (I-1), one
item added (I-15), one trace row added (S-15), the owner references re-pointed in the amendment
(spec and plan, the full set re-pointed by the amendment diff); no item removed, no instrument class changed, and the
behavioral items' instrument class (harness run + clean-room evaluation)
untouched.

**Cross-concern conflicts and the required stacking order (spec R-14's rule,
carried into this plan's item sequencing).** Conflict 1 — the deck's owner
surface and the deck's citation targets move together. The planned order put the
card commit before the citing cards' citation updates and the floor's pointer swap;
the landed order is the reverse (the card commit f52d38507 followed I-2/I-3/I-4/I-6),
and the invariant the rule protects still held: the retirement and ALL FOUR consumer
reconciliations — the floor's pointer swap and the three cards' citations and prose — rode
in the retirement commit itself, so no intermediate commit ever left a link pointing at a
retired file, which is what the skill-creator's retirement gate requires. The deviation
from the planned order is recorded here rather than presented as the plan's order. Conflict 2 — the behavioral evidence (I-8/I-9 GREEN) must be
produced at a tip whose card the agent actually loads: the card commit
precedes the scenarios, and the at-tip instruments (reference-integrity,
pytest smoke, skildeck lint, the consumer sweep) re-execute at that tip
before either scenario runs. Conflict 3 — the store-side revision (this
record, the spec's R-15/S-15 and its amendment record) does not move the
deck tip, so it may commit in either order relative to the card commit,
provided the card commit precedes the scenarios. Item sequencing per §4:
I-1 (with I-15) → I-2 → I-3 → I-4 → I-5 → I-6 → I-13 → I-14 → I-7 →
I-11 → I-8/I-9 GREEN at the post-I-11 tip → I-10 and I-12 on that same tip.

## 10. Revision record — amendment #5 (2026-12-15)

**Re-evaluation verdict (spec R-13's rule, applied to this plan before the
amendment's delta was authored).** This plan is not too fat: the amendment
adds exactly one item (I-18) to match the spec's new criterion, reuses
R-16's existing parent-side gate rather than adding a second harness
mechanism, and deletes the consumer-side surface the withdrawal removes — no
item is duplicated, and no item's scope widened. It is not self-conflicted:
the amendment restores this plan's own §2 boundary ("No parent-repo commit,
pointer bump, or consuming-repo tree change — single-repo scope"), which the
withdrawn parent-side implementation had violated; the boundary and the
amendment now agree, and no item contradicts another. The scope-correction
facts are recorded rather than argued: the parent PR carrying the consumer-side
implementation is closed unmerged, the parent repository's trunk was never
touched, and the compaction settings live in the test repo framework's seeded
test environment (I-18) — the surface the developer's instruction names.

**The delta.** One item added (I-18 — the test environment's own compaction
settings, S-18); one trace row added (I-18 → S-18); §4's chain note updated
(the squashed commit is `28febc558`, amended twice after the behavioral re-runs
executed — one amend folded the evidence/measurement record into the commit body,
the second carries the structural review's probe fix; I-18's reinstatement of the
seed-limits change is folded into the squashed tree, with its authored-then-
reverted constituents `89e494864` and `2163bdf2e` still named in the chain);
§7's fact-check list extended (the seeded config's rendered `limit` values
against the served model's probed values, and the absence of any consuming
repository's tracked-tree change). No item removed, no instrument class
changed.

**Cross-concern stacking (R-14).** The deck commit carrying I-18's seed change
MUST land before the at-tip re-runs — the runs load the harness that commit
changes, and the behavioral evidence is valid only at the tip whose harness the
run loaded. The at-tip instruments (reference-integrity, the pytest suite,
skildeck lint) MUST re-execute at that tip before the scenarios run. The
store-side revision (this record, the spec's R-18/S-18) does not move the deck
tip, so it may land in either order relative to the deck commit, provided the
deck commit precedes the scenarios. The consumer-side surface's withdrawal
(the parent PR's closure) is independent of the deck tip and lands in the
parent repository, not here.

**Authorization correction (2026-12-15).** The developer stated that no change
to the parent repository was authorized and that the compaction settings
belong to the test environment's own configuration. The consumer-side
implementation (the parent repository's root `opencode.jsonc` and its
submodule pointer bump, and the parent PR that carried them) is withdrawn
accordingly: the PR is closed unmerged and the parent repository's trunk was
never touched. I-18 implements the same settings in the surface the
instruction names — the test repo framework's seeded test environment — so the
behavioral criteria's environment carries the settings without any
cross-repository artifact.
