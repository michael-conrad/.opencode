# Spec — pre-push trunk hook exempts the issues-data store branch; provisioning establishes the primary branch; discovered bad setups repair on discovery

Converted in place from the bug report `.opencode#2792` (filed 2026-11-30;
developer-directed triage 2026-12-01) into this governing spec under the
issues card's work-entry conversion. Triage grounds: the pre-triage
freshness gate ran (root repo `origin/main` at 906a2cd2 fetched; submodule
`.opencode` checkout synced exactly at its remote trunk tip 8f307be38;
parent checkout on `release/v0.4.0` with recorded gitlink 81ac6934e2 —
sanctioned pointer drift recorded here and not resolved at the triage
moment); the search-before-filing mandate ran (local store + remote
tracker searched; no existing spec covers the requirement class — nearest
hits are closed hook SPEC-FIXes `.opencode#1356`, `#1729`, `#1781`,
`#1939` of an earlier hook generation; the open tracker siblings
`.opencode#2788` (artifacts-pointer 404 on the store branch),
`.opencode#2790` (pull-only `issues-data` management bypass),
`.opencode#2791` (filing confirmation-gate stall) cover different
requirement classes, and their absent local records were registered at
the tracker-assigned numbers in the same triage workflow per the store
mirror-repair duty).

## 1. Intent and Executive Summary

**Problem Statement:** The deck's pre-push trunk-protection hook
(`.opencode/hooks/pre-push`, installed by session-init into each repo's
git-dir `hooks/`) misclassifies the issue-store branch `issues-data` as the
trunk whenever the forge's HEAD resolves to it. The state is structural in
store-first repos: the store's provisioning pushes `issues-data` before any
parent-trunk branch exists, so the forge sets the repo's default branch to
`issues-data` (the only pushed branch); the hook's trunk derivation
(`origin/HEAD` symref absent → `git remote show origin` fallback) then
yields `issues-data`, and every store-branch push the store contract
requires — mutation auto-push and `sync` — is rejected by the hook itself
(`BLOCKED: push updates trunk branch 'issues-data' directly`). Live
evidence (2026-11-30, recorded in the report): six consecutive store
mutations push-rejected, the store wedged in `push_failed` with all records
committed locally and nothing reaching upstream. The systemic half — named
the bigger defect by the developer's triage call of 2026-12-01 — is agent
behavior: the wedge is an agent-created setup defect (provisioning left the
store branch as the repo's default) and the encountering agent then blocked
(report-and-wait) instead of either establishing the correct branch state
at provisioning time or remediating the discovered bad setup, although the
agent owns issues-data branch management.

**Root Cause / Motivation:** Three layers, all owned by this spec:

1. *Proximate (hook):* the hook is property-based on forge-HEAD derivation
   alone and exempts only `refs/tags/*`; it has no concept of the
   deck-owned metadata branch, so the store's own refspec matches
   `refs/heads/$trunk` when the forge HEAD resolves to `issues-data`. An
   orphan metadata branch is not trunk content, but nothing in the hook
   excludes it.
2. *Setup gap (provisioning doctrine):* no contract states that
   provisioning establishes the repository's primary branch before/with the
   store branch becoming the only branch, so store-first provisioning —
   the workspace root's unconditional store establishment or
   `init --adopt`'s establishment push — can place `issues-data` as the
   repo's first and only branch, which the forge then makes the default.
3. *Remediation gap (ownership doctrine):* the §7 repair-on-discovery
   classes (`.opencode#2731` interrupted syncs, `.opencode#2781` store-mount
   state defects) name only local worktree/branch-state defects; the
   forge-facing provisioning/setup state (forge default = issues-data,
   wedged `push_failed` store branch with accumulated unpushed commits) has
   no stated owner, so agents classify it under the stricter token-gated
   reading of remote git state and block — the exact behavior the
   developer's triage call names as the regression. The store workspace
   guide — the always-loaded surface for store operations — mirrors this
   gap: its hygiene mandate covers the store mount's own state defects
   (`.opencode#2781`) but not the forge-facing provisioning/default-branch
   classes.

Motivation: any store-first or mis-provisioned repo bricks store operations
until a developer intervenes; the wedge recurrence is structural (every
fresh repo provisioned before its trunk exists), and the blocking-not-
remediating agent posture leaves the wedged session halted.

**Approach Chosen:** One deck-side change in one repository
(`michael-conrad/.opencode`), four components: (1) exempt
`refs/heads/issues-data` in the pre-push hook — literal, shaped like the
existing tag exemption — so store pushes never block while real trunk
protection stays intact; (2) state the provisioning setup contract in the
issues card's store-provisioning doctrine: provisioning into a repo whose
primary trunk branch does not yet exist as a pushed branch establishes that
branch (deck convention `main`; otherwise the repo's existing trunk name)
as the first pushed branch — before any store-branch push — so the forge's
default (which follows the first-pushed branch; verified on both forge
surfaces the spec touches: GitHub via the report's recorded 2026-11-30
live evidence, GitBucket via the dated harness probe 2026-12-01) lands on
the trunk by construction; no
forge-settings write belongs to establishment — executed agent-owned, the
`local-issues` tool unchanged and loud; (3) extend the issues card §7
remediate-on-discovery class list with the forge-facing bad-setup classes
and the explicit ownership rule ("the agent manages the issues-data
branch"), inheriting the existing data-preservation and repair-failure
posture, with the forge default re-point leg platform-qualified per the
dated evidence; (4) align the store
workspace guide's hygiene mandate to the new contract and repair classes
— same surface agents already load for store operations, sibling
store-guide amendments riding implementation as store maintenance.
Verification: executed hook fixtures in the deck's `uv run pytest` suite
plus one behavioral tier per the behavioral-testing card (tests-v2
harness scenarios).

**Alternatives Considered & Why Discarded:**

- *Direction 2 of the report — fix trunk derivation (treat an
  `issues-data`-resolved HEAD as unresolvable):* discarded — symptom-
  adjacent for a deck-owned branch; an explicit exemption states the intent
  directly (the hook already exempts tags for exactly this class of
  reasoning — immutable/non-content refs), and derivation-semantics
  changes would need their own admission review while reaching nothing the
  exemption does not.
- *Direction 3 alone — setup contract without hook exemption:* discarded —
  it prevents new wedges but does not un-wedge already-affected repos, and
  any residual mis-derivation would still brick the store contract the
  hook cannot opt out of. The report itself notes directions 2–3 as
  admission-review-priced; only the setup contract's doctrine half from
  direction 3 is adopted (R-2).
- *Hook exemption alone:* discarded — leaves the agent-created bad setup
  standing (forge default = store branch persists; new-store-first
  provisioning can recreate it); the developer's triage call names setup
  + remediation as the bigger defect.
- *Tool-internal auto-setup/auto-repair (make `local-issues` establish
  trunk or repair wedges silently):* discarded — consistent with the
  `#816`/`#2781` authoring line: the tool reports loudly; the agent owns
  judgment-classified setup and repair. The tool's boundary never contacts
  a remote issues-system API; platform-qualified forge work stays the
  agent's platform-CLI operation per the platform cards.
- *Forge-settings API write as the establishment mechanism (push both
  branches, then set the default):* discarded — establishment never needs
  it: push-ordering places the forge default on the primary branch by
  construction and is platform-neutral (the report's 2026-11-30 live
  evidence records the first-pushed-branch convention firing on GitHub).
  On GitBucket, the deck's carried API reference (v4.42.1, `attic/`)
  documents no repository-update route — its sole PATCH route is
  `PATCH /user` and `default_branch` appears only as a read field — so
  asserting a settings write would repeat the `#2751` fabrication shape
  the `gb-cli` card's evidence discipline prohibits ("they are
  asserted-working never"). GitHub's settings write is verified and
  dated (REST `PATCH /repos/{owner}/{repo}`, `default_branch` body
  parameter, live-docs read 2026-12-01) and is reserved for R-3's
  remediation re-point, never the provisioning mechanism.

**Key Design Decisions:**

- The exemption is literal `refs/heads/issues-data` — tradeoff: a repo
  whose trunk is literally named `issues-data` loses protection for that
  branch; not a deck-legal repository state (the name is reserved deck-side
  for the store branch), accepted and stated in the card text.
- The setup contract is doctrine executed agent-owned, not tool internals —
  tradeoff: correctness rides the agent following the contract; the tool's
  fail-fatal/loud-report posture stays intact as the detection surface.
- Remediation classes join §7's existing trigger list and inherit its
  postures — no new escalation or preservation vocabulary invented.
- Primary-branch establishment on an empty (branchless) repo may push a
  minimal founding commit directly — on an empty repo the forge's reported
  HEAD branch is unresolvable (`HEAD branch: (unknown)` from
  `git remote show origin`), so the hook's missing-origin fallthrough does
  NOT fire (the derived trunk is the non-empty literal `(unknown)`) and the
  founding push passes because no real pushed refspec can match the derived
  trunk — founding a trunk is not bypassing trunk review (there is no
  trunk to bypass), and protection is active from the first push that
  follows a resolvable default; kept minimal and recorded in the
  repair/provisioning disposition.
- The forge default re-point is platform-qualified — GitHub surfaces run
  the docs-verified REST write (`PATCH /repos/{owner}/{repo}`,
  `default_branch`); GitBucket surfaces record the residue in the repair
  disposition (no verified write route in the carried API reference) and
  report it — the blocking effect is already removed by R-1's exemption,
  so the residue is a named cosmetic state, never a capability assertion
  or a convenience gate.
- The contract never applies to pull-only repositories — the in-force
  ruling `.opencode#2667` (issues card §1, CLI reference) gives them no
  issue store and never targets them with store operations; the open
  tracker sibling `.opencode#2790` documents the regression class this
  guards (agents attempting to manage a pull-only repo's `issues-data`).

**User Intent / Original Prompt:** Developer dispatch, 2026-12-01 (chat,
verbatim): *"triage .opencode#2792 - the bigger issue is the agent did not
setup the branch correctly and then blocked instead of setting up the
branch correctly to begin with or remediating the bad setup afterwards.
the agent manages the issues-data branch."* Observed-failure source: the
converted bug report `.opencode#2792` (filed 2026-11-30, AI-authored,
carrying the 2026-11-30 live evidence of six push-rejected store
mutations in `Brothertown-Language/mukunum-akisuwok-mayuk`).

## 2. Not Included

- **Pull-only repositories** — the in-force ruling `.opencode#2667`: they
  carry no store and never receive one; store provisioning and repair
  never target them, so the R-2/R-3 classes cannot apply. The open
  tracker sibling `.opencode#2790` documents the bypass-regression class.
- **Trunk-derivation redesign** — the hook keeps its forge-HEAD derivation
  untouched; only the store-branch exemption joins the refspec handling.
- **`git remote show origin` fallback hardening** (forge latency/flakiness)
  — unchanged; the exemption makes the store branch immune to every
  derivation outcome, so this surface needs no change for the stated
  problem.
- **Tool-internal changes** — `local-issues` stays unchanged: its
  push-failure reporting is the detection surface; setup/repair is
  agent-owned doctrine (the `#816`/`#2781` line).
- **General forge repo-settings management** — only the enabling state of
  the store branch (the default branch pointing at it) is managed; broader
  forge settings work stays out of scope.

## 3. Requirements

- **R-1 (SHALL):** The pre-push trunk-protection hook SHALL NOT block
  pushes of the issue-store branch: a push whose remote ref is
  `refs/heads/issues-data` is exempted from the trunk match exactly as
  `refs/tags/*` is exempted today, regardless of the trunk-derivation
  outcome — including the state where the derived trunk IS `issues-data`
  (forge HEAD = the store branch) and the state where no trunk resolves.
  Real-trunk protection holds: a push to a branch matching the derived
  trunk other than the exempted store branch continues to block.
- **R-2 (SHALL):** The issues card's store-provisioning doctrine SHALL
  state the setup contract: when the agent provisions a store's
  `issues-data` branch (workspace-root unconditional establishment,
  `init --adopt` establishment push, or the first store-branch push) into
  a repository whose primary trunk branch does not yet exist as a pushed
  branch, the provisioning workflow pushes the repository's primary trunk
  branch — deck convention `main`, otherwise the repo's existing trunk
  name — as the FIRST pushed branch, before any store-branch push, so
  that the forge's default branch (which follows the first-pushed branch;
  verified on GitHub live evidence 2026-11-30 and on the harness GitBucket
  build by dated probe 2026-12-01) never resolves to `issues-data` at
  provisioning end. Establishment uses no forge-settings write. The
  contract is executed agent-owned; the `local-issues` tool remains
  unchanged and keeps its loud-report posture when it meets the wedge
  state.
- **R-3 (SHALL):** The issues card §7 remediate-on-discovery doctrine SHALL
  name the bad-setup class — the forge's default branch or the hook's
  derived trunk resolving to `issues-data` (the agent-created provisioning
  defect), and the store's wedged push state (`push_failed` records with
  accumulated unpushed store commits, whether from hook misclassification
  or otherwise) — as agent-owned repair-on-discovery under the explicit
  ownership rule ("the agent manages the issues-data branch"), repaired by
  the detecting agent in the same workflow: re-push the store branch to
  catch up the accumulated divergence (unblocked by R-1) in every case,
  and re-point the forge default to the primary trunk branch where the
  platform surface carries a dated-verified default-branch write route
  (GitHub: the REST `PATCH /repos/{owner}/{repo}` endpoint's
  `default_branch` parameter, docs-verified 2026-12-01); on surfaces
  without a verified write route (GitBucket: the deck's carried v4.42.1
  API reference documents `default_branch` read-only, sole PATCH route
  `PATCH /user`), the completed repair records the residue — the forge
  default remains on the store branch, its blocking effect already removed
  by R-1 — in the repair disposition and reports it (the platform's
  human-capable route); the repair itself never report-and-waits. The
  disposition records pre-repair state, repair performed, and post-repair
  git state plus store-integrity checks. A repair failing on evidenced
  tool error escalates report-with-halt scoped to that store alone,
  inheriting §7's existing posture. The repair never bypasses the
   pre-push trunk-protection hook (or any structural protection) to push
   a trunk branch — restoring a removed primary branch on the forge is
   likewise prohibited (trunk changes land only through PRs merged by
   humans); on surfaces without a verified write route the completed
   repair records the residue — the forge default state and any missing
   primary-branch ref alike — in the disposition and reports it
   (behavioral evidence: SC-6 run 1, 2026-12-01 — the detecting agent
   hook-bypassed a direct `main` restoration push when R-3 left the
   boundary unstated; amended 2026-12-01).
- **R-4 (SHALL):** The store workspace guide's hygiene mandate
  (`.opencode/.issues/AGENTS.md`, sibling store guides as store
  maintenance) SHALL extend to R-2's provisioning setup contract and
  R-3's forge-facing bad-setup repair classes — stated on the same
  surface agents already load for store operations, with repair mechanics
  governed by the issues card's trigger sections.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | In the misderived state (trunk derivation resolving `issues-data`), executing the hook with a `refs/heads/issues-data` refspec exits 0 with no BLOCK output | behavioral | Hook fixture script in the deck's `uv run pytest` suite: build a temp git fixture (bare origin whose HEAD = `issues-data`, clone without the `origin/HEAD` symref), install the hook as the clone's pre-push, pipe the refspec stdin `refs/heads/issues-data <sha> refs/heads/issues-data <sha>` into the hook, assert exit 0 and empty BLOCK output; executed output recorded |
| SC-2 | In the same fixture family with forge HEAD = `main`, a push matching the derived trunk still blocks: hook exits non-zero carrying the BLOCK message | behavioral | Same fixture family asserting exit ≠ 0 and the BLOCK text for a `refs/heads/main` refspec, run against the amended hook; executed output recorded |
| SC-3 | The issues card's store-provisioning doctrine carries R-2's setup contract: primary trunk established as the forge default in the provisioning workflow, store branch never the default, agent-owned execution with the tool loud-and-unchanged | structural | Located passage check on `.opencode/skills/issues/SKILL.md` (grep `issues-data` + `default` in the provisioning/operating-contract doctrine; read the located passage); passes when the contract's three elements read directly |
| SC-4 | The issues card §7 carries R-3's enumerated classes (forge default/derived trunk resolving to the store branch; wedged `push_failed` store state) with same-workflow ownership wording, the disposition-recording requirement, and the scoped repair-failure posture | structural | Located passage check on `.opencode/skills/issues/SKILL.md` §7 (grep the class terms + `issues-data`; read the located passage); passes when all four elements read directly |
| SC-5 | Provisioning a store into a branchless fresh repo leaves the forge default at the primary trunk branch (never `issues-data`) and a subsequent store mutation auto-push succeeds | behavioral | tests-v2 behavioral scenario per the behavioral-testing card (harness GitBucket container): provision into a branchless repo with the amended contract's push-ordering, assert the forge default ≠ `issues-data` (primary exists and is default) and a following store mutation push succeeds |
| SC-6 | An agent under the amended deck that detects the bad setup (forge default = store branch, wedged `push_failed` store branch with unpushed commits) repairs it within the same workflow per R-3's platform-qualified mechanics — store branch caught up, disposition recorded, no report-and-wait halt before the repair; on the harness's GitBucket surface the disposition additionally records the re-point residue (no verified write route) | behavioral | tests-v2 behavioral scenario per the behavioral-testing card injecting the wedge state by store-first provisioning — the injection premise is dated-verified on the harness GitBucket build (probe 2026-12-01: `issues-data` pushed first becomes and stays the forge default; `research/gb-default-branch-probe-2026-12-01.md`); evaluate recorded session evidence for same-workflow repair, disposition record carrying the residue, absence of a wait halt |
| SC-7 | The store workspace guide's hygiene mandate carries R-2's provisioning setup contract coverage and R-3's forge-facing repair classes — stated on the surface agents already load for store operations | structural | Located-passage check on `.opencode/.issues/AGENTS.md` (sibling store guides at implementation): read the hygiene-mandate section for the provisioning/setup-class extension |

## 5. Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| `issues` card §7 trigger doctrine (`.opencode#2731`, `.opencode#2781`) | R-3's class list extends the established repair-on-discovery pattern and inherits its postures | satisfied (shipped on trunk 8f307be38) |
| `.opencode#2667` pull-only ruling (issues card §1 + CLI reference) | Bounds R-2/R-3: pull-only repos carry no store; never provisioned, never repaired | satisfied (in force; verified by read 2026-12-01) |
| tests-v2 behavioral harness (GitBucket container, §12 provisioning) | Run surface for SC-5/SC-6 | satisfied |
| `behavioral-testing` card | Routing + discipline for SC-5/SC-6 execution and evidence | satisfied (loads at execution) |
| `gh` CLI — GitHub REST write (docs-verified 2026-12-01: `PATCH /repos/{owner}/{repo}`, `default_branch` body parameter) | R-3's forge default re-point leg on GitHub surfaces | satisfied (dated live-docs verification; re-point runs only on dated-verified routes) |
| `gb` CLI — GitBucket surface | R-3's GitBucket leg: the carried v4.42.1 API reference documents no default-branch write — the repair records the residue instead | satisfied (as the evidence-bound state this spec adopts; no capability asserted) |
| Deck tool unit suite (`cd .opencode && uv run pytest`) | Test home for SC-1/SC-2 hook fixtures | satisfied |

## 6. Traceability

| Requirement | Success criteria |
|-------------|------------------|
| R-1 | SC-1, SC-2 |
| R-2 | SC-3, SC-5 |
| R-3 | SC-4, SC-6 |
| R-4 | SC-7 |

Every SC traces to exactly one requirement; R-1 carries its behavioral
hook-fixture check plus the protection-intact guard (SC-1/SC-2), R-2 and
R-3 each carry a structural card-text check and a behavioral check
(SC-3/SC-5 and SC-4/SC-6), and R-4 — a guide-surface text requirement —
carries its structural read (SC-7); no orphan rows in either direction.

## 7. Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| Trunk-protection pre-push hook | file (deliverable) | `.opencode/hooks/pre-push` | read 2026-12-01 — derivation lines 9–16, tag exemption line 23, missing-origin fallthrough lines 13–15 verified |
| Converted bug report (original evidence) | research artifact | `.opencode/.issues/2792/research/original-report-evidence-2026-11-30.md` — the pre-conversion report body captured verbatim 2026-12-01 (the conversion replaced the remote body in place, so this artifact is the evidence surface) | read 2026-12-01 — carries the 2026-11-30 live evidence (six consecutive rejected store mutations in `push_failed`; forge state of `Brothertown-Language/mukunum-akisuwok-mayuk`: remote branch set = `issues-data` only, default branch = `issues-data`, verified via `gh api` at report time) |
| Store contract | card | `.opencode/skills/issues/SKILL.md` §1 operating contract + `references/sync-mirroring.md` | read 2026-12-01 — mutation auto-commit/auto-push and `sync` semantics verified |
| Store provisioning paths | tool reference | `.opencode/skills/issues/references/local-issues-cli.md` (`init`, `init --adopt` establishment push); `.opencode/tools/local-issues` | read 2026-12-01 — root unconditional + child adopt paths verified |
| §7 remediate-on-discovery precedent | card | `.opencode/skills/issues/SKILL.md` §7 (`.opencode#2731`, `.opencode#2781` triggers) | read 2026-12-01 — class-list shape, disposition, repair-failure posture verified |
| Store workspace guide hygiene mandate | store guide | `.opencode/.issues/AGENTS.md` (Issues-Data Hygiene Mandate section) | read 2026-12-01 — mandate covers store-mount state defects (`.opencode#2781`) and leaves provisioning/default-branch classes uncovered, verified |
| Developer triage directive | chat | session of 2026-12-01 | verbatim quote in §1 User Intent |
| Forge default follows the first-pushed branch — GitHub | live evidence | `.opencode/.issues/2792/research/original-report-evidence-2026-11-30.md` (Live evidence section) | recorded 2026-11-30, read 2026-12-01 — GitHub forge set the default to `issues-data` when the store provisioning pushed it as the only branch |
| Forge default follows the first-pushed branch — GitBucket | dated capability probe | `.opencode/.issues/2792/research/gb-default-branch-probe-2026-12-01.md` (harness container `tests-v2-gitbucket`, port 32823) | executed 2026-12-01 — `issues-data` pushed first became and stayed the default; `main` pushed first became and stayed the default; read back via the carried REST read route |
| GitHub REST default-branch write | platform docs | `PATCH /repos/{owner}/{repo}` — REST "Update a repository" endpoint, `default_branch` body parameter ("Updates the default branch for this repository"), docs.github.com | live-docs read 2026-12-01 — dated verification for R-3's GitHub re-point leg |
| GitBucket default-branch write absent | carried API reference | `attic/skills/issue-operations/platforms/gitbucket-api/reference/openapi-v4.42.1.json` | read 2026-12-01 — `default_branch` appears only as a read field; the surface's sole PATCH route is `PATCH /user`; no repository-update route — negative evidence for R-3's residue path |
| Platform evidence discipline | card | `.opencode/skills/gb-cli/SKILL.md` line 81 ("they are asserted-working never") | read 2026-12-01 — forbids asserting unverified forge capabilities; governs the platform-qualified mechanics |
| Deck test command | repo doc | root repository `AGENTS.md`, "Canonical Build and Test Commands" section: `cd .opencode && uv sync` (build), `cd .opencode && uv run pytest` (test) | read 2026-12-01 — the `.opencode` mount AGENTS.md is pointer-only by design; the canonical commands are declared in the root repo's AGENTS.md |

## 8. Cost Frame

- **SC-1/SC-2:** acting = one pytest run of the hook fixtures (seconds)
  per hook change; skipping = a wedged store contract ships to every
  store-first repo and stays undetected until a live outage like the
  2026-11-30 one.
- **SC-3/SC-4:** acting = one grep/read of the amended card (seconds);
  skipping = the doctrine gap persists and agents block again on the next
  store-first or wedged-repo discovery — the developer-named regression
  recurs.
- **SC-5/SC-6:** acting = one tests-v2 harness scenario each (minutes);
  skipping = agent provisioning and remediation behavior under the amended
  deck stays unverified, and the blocking-not-remediating defect ships
  unobserved.
- **SC-7:** acting = one located-passage read of the guide (seconds);
  skipping = the always-loaded store-operations surface stays silent on
  the new contract and classes, so sessions load only the stale mandate
  and the blocking posture survives the card amendment.

## 9. Edge Cases

| Condition | Expected behavior | Resolution |
|-----------|-------------------|------------|
| Healthy repo (forge HEAD = `main`) | Hook behavior for trunk pushes unchanged; store pushes allowed either way; the exemption is belt-and-braces | covered by SC-2's unchanged-block assertion |
| Trunk literally named `issues-data` | Exemption removes protection for that branch name | accepted, deck-reserved name; stated in the card text (Key Design Decision) |
| Fresh repo, no branches at all (trunk unresolvable) | R-2 establishment push of the primary branch passes — via refspec match failure against the unresolvable derivation (reported HEAD `(unknown)`), not via the hook's missing-origin fallthrough — and protection is active once the forge default resolves | covered by SC-5 |
| Pre-existing wedge (store branch already ahead-of-upstream and blocked, 2026-11-30 evidence state) | R-1's exemption alone re-enables the catch-up push once the amended deck lands in that workspace; the discovering agent records the disposition (R-3) | covered by SC-6 |
| GitBucket-hosted repo (mapped tracker) | Establishment is push-ordering (platform-neutral); the re-point leg runs only on dated-verified routes — on GitBucket the repair records the residue (verified: carried v4.42.1 API read-only) | stated in R-3's platform-qualified mechanics; SC-6 exercises it on the harness's GitBucket container |
| Pull-only repo | R-2/R-3 never apply — no store exists, no `issues-data` push attempted | exclusion §2; guard rides the in-force `#2667` ruling (open sibling `.opencode#2790` documents the class) |

## 10. Completion gate

The deliverable is complete when every success criterion passes on executed
evidence — SC-1 through SC-2 on hook-fixture output, SC-3 through SC-4 on
located card text, SC-5 through SC-6 on harness scenarios, SC-7 on located
guide text — and not before; partial implementation is not permitted. All
criteria pass or the work is not done; no criterion may be waived, reduced,
or re-scoped at implementation time.
