# Plan — pre-push hook exempts the issues-data store branch; provisioning establishes the primary trunk; bad setups repair on discovery

Spec: `.opencode/.issues/2792/spec.md` (governing, converted in place from the
2026-11-30 bug report). The plan delivers four component changes in one
repository — the pre-push trunk-protection hook, the issues card's
provisioning doctrine, the issues card §7 remediate-on-discovery doctrine,
and the store workspace guide's hygiene mandate — plus the behavioral
harness scenarios that execute the amended deck, answering `.opencode#2792`.

## Execution surface

All source deliverables land in the deck repository (the `path:`-`owner:`-`repo:` entry from session-init whose path is the deck submodule); the work rides one feature branch off the deck's remote trunk tip (verified at-tip, `8f307be38216671a3c89515f9f282bf356e4eb31`), created before the first file modification. Build/test runs exclusively through the parent repository's declared canonical commands (`uv sync` / `uv run pytest` from the deck mount, per the root repo's AGENTS.md). The store-guide deliverable lives on the store's `issues-data` branch (sibling guides ride as store maintenance) and is committed through the store's own workspace mechanics, not the feature branch.

## Items

**Item 1 — hook store-branch exemption (RED→GREEN→commit).**
- **Deliverable:** `hooks/pre-push` gains a literal `refs/heads/issues-data`
  exemption shaped exactly like the existing `refs/tags/*` case, plus a new
  pytest fixture module `tests/test_pre_push_hook/test_trunk_protection.py`
  building the fixture family and asserting both behaviors.
- **RED:** a temp-git fixture (bare origin whose HEAD symref = `issues-data`,
  clone without the `origin/HEAD` symref so `git remote show origin`
  derives `issues-data` as trunk) pipes the refspec `refs/heads/issues-data`
  into the hook; the current hook exits non-zero with the BLOCK message —
  confirmed failing for that reason.
- **GREEN:** the minimal exemption case beside the tag case. No derivation
  changes, no other ref handling changes.
- **Tier marks:** authors `regression`-tier tests (hook fixture module in the
  deck's unit suite: exemption passes at SC-1; trunk protection intact at
  SC-2 with forge HEAD = `main`).
- **Instrument:** executed `uv run pytest` on the new module; executed-output
  assertions (exit code + BLOCK text), recorded in session output.

**Item 2 — issues card provisioning setup contract (SC-3).**
- **Deliverable:** `.opencode/skills/issues/SKILL.md` operating-contract
  section carries R-2's setup contract: when provisioning creates a store's
  `issues-data` branch in a repository whose primary trunk branch does not
  yet exist as a pushed branch, the workflow pushes the repository's primary
  branch (deck convention `main`; otherwise the repo's existing trunk name)
  as the FIRST pushed branch, before any store-branch push — forge default
  follows the first-pushed branch (dated-verified evidence cited in spec
  §1) — agent-owned execution, no forge-settings write, tool unchanged and
  loud.
- **RED:** located-passage fact check — grep for the provisioning/setup
  contract terms in the card; today the passage does not exist (confirmed by
  the spec's documentation-sources row recording the mandate gap).
- **GREEN:** the contract paragraph added to the operating-contract/
  provisioning doctrine; card frontmatter provenance line extended.
- **Tier marks:** authors no test — instrument class: fact check (located
  passage read).
- **Instrument:** grep `issues-data` + `default` in the card's
  provisioning doctrine; read the located passage — all three elements read
  directly.

**Item 3 — issues card §7 bad-setup repair classes (SC-4).**
- **Deliverable:** §7 gains the forge-facing bad-setup class trigger: forge
  default / derived trunk resolving to `issues-data`, and the wedged
  `push_failed` store state — repaired on discovery in the same workflow
  under the ownership rule ("the agent manages the issues-data branch");
  store branch re-push in every case; forge default re-point platform-qualified
  (GitHub: docs-verified REST `PATCH /repos/{owner}/{repo}`
  `default_branch`; GitBucket: no verified write route — repair records the
  residue in the disposition and reports it); pre-state/repair/post-state +
  store-integrity disposition; repair failing on evidenced tool error =
  report-with-halt scoped to that store (inherited posture).
- **RED:** located-passage fact check on §7 — the class terms and ownership
  wording are absent today.
- **GREEN:** the trigger paragraph appended to the §7 trigger-list pattern
  (beside the `.opencode#2731`/`.opencode#2781` triggers), inheriting their
  postures; provenance line extended.
- **Tier marks:** authors no test — instrument class: fact check.
- **Instrument:** grep the class terms in §7; read the located passage —
  all four elements read directly.

**Item 4 — store workspace guide hygiene mandate extension (SC-7).**
- **Deliverable:** the deck store's workspace guide (`.issues/AGENTS.md` on
  the `issues-data` branch) hygiene mandate extends to R-2's provisioning
  setup contract and R-3's forge-facing repair classes; sibling store guides
  (other store-holding repos' guides) receive the same extension as store
  maintenance in the same item.
- **RED:** located-passage fact check — the mandate's coverage ends at
  store-mount state defects; the provisioning/setup and forge-facing
  classes are absent.
- **GREEN:** the mandate paragraph extended.
- **Tier marks:** authors no test — instrument class: fact check.
- **Instrument:** read the hygiene-mandate section; the two extensions read
  directly.

**Item 5 — behavioral harness scenarios (SC-5, SC-6).**
- **Deliverable:** two artifact-only generator scripts under the deck's
  `tests-v2/behaviors/` exercising the amended deck on the harness
  GitBucket container: (a) store-first provisioning into a branchless fresh
  repo leaves the forge default at the primary trunk and a following store
  mutation auto-push succeeds; (b) wedged-state injection (store-first
  provisioning makes the store branch the forge default) then an agent
  session repairing it same-workflow per R-3 — store branch caught up,
  disposition recorded carrying the GitBucket re-point residue, no
  report-and-wait halt. Clean-room evaluation of the generated artifacts
  produces the PASS verdicts.
- **RED:** not a RED/GREEN code cycle — behavioral evidence generation per
  the `behavioral-testing` card (harness mechanics, §12 container
  provisioning, 600-second timeout mandate, clean-room evaluation).
- **GREEN:** N/A — generator authoring + execution + evaluation.
- **Tier marks:** harness scripts marked `pr-validation` (this PR's ticket
  behavior proof; runs at the cycle's evidence gate and at PR-check
  disposition time, never in per-commit default runs).
- **Instrument:** generated `manifest.yaml` + session artifacts; clean-room
  evaluation verdict recorded.

## Dependency order

1 → 2 → 3 → 4 → 5. The hook exemption (1) is the load-bearing behavioral
change the card/guide text (2–4) documents and the harness scenarios (5)
execute against; the harness scenarios also depend on the deck content
they exercise being amended (items 2–3). Item 4 is independent of 2–3
textually but placed last before the harness so the always-loaded store
surface is current before behavioral evaluation. No item's RED or GREEN
depends on a later item.

## Traceability

| Item | SC(s) |
|------|-------|
| 1 | SC-1, SC-2 |
| 2 | SC-3 |
| 3 | SC-4 |
| 4 | SC-7 |
| 5 | SC-5, SC-6 |

Every SC covered; no orphan items.

## Verification summary

- Authored tests: item 1's hook fixture module (`regression` tier, deck
  unit suite, runs at cycle time); item 5's harness scripts
  (`pr-validation` tier, executed at the cycle's evidence gate and
  PR-check time).
- Fact-check instruments: items 2, 3, 4 (located-passage reads).
- Cycle-time runs: `uv run pytest` (smoke + regression for the changed
  area); the two harness scenarios at the evidence gate.
- PR-check time: `pr-validation` tier disposition of the harness scripts;
  suite-green gate (smoke + regression + pr-validation surface).

## Status boundary

Implementation state lives in the pipeline; no status fields here.
