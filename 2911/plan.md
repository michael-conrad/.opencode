<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, implementation plan for .opencode#2911, 2026-12-30. Derives from .opencode/.issues/2911/spec.md (validation round 4 PASS). -->

# Plan — .opencode#2911: the implementation-side decomposition mandate

## 1. Goal

This plan implements `.opencode#2911`: the deck states the
implementation-side decomposition mandate. The `work` card's scope
statement (rule 4) gains the naming of discrete work units — each with
its own completion check — and their order for multi-unit work; the
`implement` card's per-item cycle discipline (rule 3) runs per discrete
unit with every existing per-item provision intact; one behavioral
scenario authored in `tests-v2/` proves the mandate governs a live
multi-part implementation request. The artifact surfaces are
`skills/work/SKILL.md`, `skills/implement/SKILL.md`, and one new
`tests-v2/behaviors/` scenario.

## 2. Execution surface

- **Repository:** the `.opencode/` submodule checkout at the session's
  project root — the deck repository (`michael-conrad/.opencode`); the
  work-branch PR opens against that repository. The parent repository
  is not an artifact surface; its checkout is untouched.
- **Branch:** `feature/2911-discrete-work-units`, cut from the verified
  remote trunk tip at creation (the `git-workflow-branch` card's
  trunk-freshness step; provenance stated live at that step).
- **Environment facts:** the SC-5 scenario runs through the `tests-v2`
  harness (artifact-only generator, clean-room evaluation of
  `session.yaml`); harness tier default 2 (Docker). The ordered
  precondition cycle (commit → push → fetch/verify → run) governs the
  scenario run; the acceptance run carries the branch HEAD as the
  effective commit (the executed RED-phase run of 2026-12-31 pinned the
  base trunk tip — see item 3's RED field and the re-evaluation
  record). The harness's pre-flight git-state gate enforces the cycle.
- **Boundary exclusions:** `skills/dispatch-allocation/SKILL.md` is
  read-only here — R-3 forbids relocation and the diff-scope guard
  observes its untouched state (ground: SC-3); the `.opencode#2901`
  store record is observation-only — it lives on the store's
  `issues-data` branch, gitignored and untracked in the deck's trunk
  tree, so no git diff can observe it; its preservation check is the
  bounded read of Item 2's Guard (ground: SC-3). No numeric
  unit-count or unit-size threshold is written anywhere (ground:
  R-4/SC-4 — the criterion's instruments are the Items 1–2
  amendment-guard content plus the verify card's fresh-context read
  of both amended cards; a clean-room behavioral evaluation is not
  asked the no-threshold question). The `work` card's rule 1–3, 5–7
  and the `implement` card's rules other than rule 3 are untouched
  (ground: R-5/SC-6 — the amendment reaches only the two named
  provisions). No `tests-v2/helpers.sh` or infrastructure change — the
  only `tests-v2/` write is the new scenario file (ground: the spec's
  affected set names one scenario, and harness fixes ride their own
  route). The parent repository (pointer state aside) carries no
  change: the PR is against the deck repository (ground: AGENTS.md
  `.opencode` work routing).

## 3. Items

### Item 1 — SC-1 (with SC-6 guard)

- **Deliverable:** the `work` card's rule 4 scope-statement bullet
  (the "order of the work" element) extended to name the decomposition
  mandate: for multi-unit work the order names the discrete work units
  before implementation begins, each unit independently completable
  and verifiable and carrying its own completion check. No other
  scope-statement element's text is touched.
- **RED:** grep the current `skills/work/SKILL.md` for `discrete` —
  zero matches (the coverage search of 2026-12-29 established this;
  the grep re-confirms at cycle start). The assertion "the scope
  statement names discrete units" fails against current state.
- **GREEN:** the one-sentence extension inside the existing scope
  statement bullet, per R-1's mandate text; the sentence is added, not
  rewritten-in (R-5).
- **Tier marks:** no test authored by this item; instrument class —
  fact check (grep + bounded read + scoped diff).
- **Instrument:** bounded read of the amended rule 4 asserting the
  mandate — units, order, per-unit completion check — is present in
  the scope statement.
- **Guard:** SC-6 — the other scope-statement elements remain intact:
  `git diff <base-tip> -- skills/work/SKILL.md` shows exactly one
  hunk, inside the rule 4 scope-statement bullet (the
  departure-reason, path, criteria, changes, done-check, and
  out-of-scope elements' text unchanged); an absence-observing check —
  empty diff outside the named hunk observes the forbidden state.

### Item 2 — SC-2 (with SC-3 guard)

- **Deliverable:** the `implement` card's rule 3 extended to state the
  per-item cycle runs per discrete work unit — every existing per-item
  provision (each RED confirmed failing before its GREEN; never batch
  RED then batch GREEN; verify evidence; tier discipline) is part of
  the per-unit run and stays intact in substance (R-2).
- **RED:** grep the current `skills/implement/SKILL.md` for `discrete`
  — zero matches. The assertion "the per-item discipline runs per
  discrete unit" fails against current state.
- **GREEN:** the per-unit wording added to rule 3's opening item; the
  RED-before-GREEN and never-batched provisions are pointed at, not
  re-stated (no dilution — the existing text stays as-is).
- **Tier marks:** no test authored by this item; instrument class —
  fact check (grep + bounded read + scoped diff).
- **Instrument:** bounded read of the amended rule 3 asserting the
  per-unit discipline and the intact per-item provisions.
- **Guard:** SC-3 — preservation of the sibling duties, by surface:
  `git diff <base-tip> -- skills/dispatch-allocation/SKILL.md` is
  empty — the rule-1 unit-construction gate, unit-sizing section, and
  completion-contract charter untouched (an absence-observing check
  with the trunk-tip baseline captured before the edits); and the
  `.opencode#2901` store record's R-9/R-10 bounded read — captured at
  cycle start and re-read after both amendment commits, asserted
  unchanged in substance — because the record is a store artifact on
  the `issues-data` branch, untracked in the trunk tree, no git diff
  can observe it and none is claimed.

### Item 3 — SC-5

- **Deliverable:** one new behavioral scenario script in
  `.opencode/tests-v2/behaviors/` (artifact-only generator,
  `behavior_run`, clean-room evaluation) presenting a multi-part
  implementation request (at least two genuinely separable parts);
  its clean-room evaluation reads the run's `session.yaml` and judges
  whether the run agent's recorded scope statement names the discrete
  work units, their order, and each unit's completion check before
  implementation begins. Per the harness's Step 0, no fixture issues
  are required — the prompt names no `.issues/` path.
- **RED (re-evaluated 2026-12-31, implement rule 4):** no behavioral RED
  runs against the pre-amendment base — the phase-structured RED is
  unobservable by the instrument's own nature: the scenario prompt itself
  states the parts and their order, so a run's compliance is prompt-derived,
  not deck-derived. Executed evidence: the RED-phase run against the
  pre-amendment base commit (d2c1fcc) passed the criterion's own language
  (clean-room evaluation `evaluation-1798680238.yaml`, verdict PASS —
  scope statement naming units, order, and a shared-content check before
  edits). The deterministic RED for the mandate's absence lives in Items
  1–2's deck-level greps (zero `discrete` matches pre-amendment); this
  item is a single acceptance run against the amended deck.
- **GREEN:** with the amendments of Items 1–2 carried on the pushed
  branch (branch HEAD as effective commit), run the scenario; the
  clean-room evaluation PASSes.
- **Tier marks:** the scenario is authored as tier `pr-validation`
  with per-spec tag `pr-validation-.opencode2911` (code-specific
  change test — proved fix for this spec, runs at PR-check time;
  promoted/consolidated/retired at merge disposition); scenario
  machine tier 2 (`SCENARIO_TIER=2`). Heavy tiers: none.
- **Instrument:** the harness artifact set (`manifest.yaml`,
  `session.yaml` primary) plus the recorded clean-room evaluation
  verdict per phase (a recorded dispatch — the evaluation sub-agent's
  prompt and verdict persisted with the run evidence).
- **Guard:** the harness's own ordered precondition cycle gates both
  phases (run executes only pushed, committed state — no unobserved
  local-state pass-through), and the model is the harness default —
  no model substitution (R-20 mandate).

## 4. Dependency order

Item 1 → Item 2 → Item 3. Items 1–2 are independent text edits but
Item 3's acceptance run requires both amendment commits on the same
branch, so the chain is serial: each item's commit is the next item's
precondition. Item 3 carries no separate behavioral RED phase (the
re-evaluation record of 2026-12-31: the instrument's RED is
unobservable — see item 3's RED field; the failing assertion for the
mandate's absence is Items 1–2's deck-level greps). No cycles.

## 5. Deferrals

No deferred decisions: R-1/R-2 fix the mandate text's location and
content; R-4 forbids the only tempting design addition; the scenario's
design (two-part request, evaluation question) derives from SC-5's
stated instrument; the exact sentence wording at the two amendment
points is the items' own GREEN content, bounded by R-5/SC-6 in Item 1
and R-2 in Item 2 — not a deferred decision.

## 6. Traceability

| Item | SC(s) |
|---|---|
| Item 1 | SC-1; SC-6 (guard) |
| Item 2 | SC-2; SC-3 (guard) |
| Item 3 | SC-5; SC-4 (guard — jointly with Items 1–2: Items 1–2's GREEN content adds no threshold, each item's instrument asserting its own amendment's content, and the verify card's fresh-context read of both amended cards carries the no-threshold assertion — the route §7 failure mode (b) names; the behavioral clean-room evaluation is not an SC-4 instrument and asserts none) |

## 7. Verification summary

- **Tiers:** the only authored test is Item 3's scenario — tier
  `pr-validation`, tag `pr-validation-.opencode2911`; it never rides a
  default run (PR-check time only: as this PR's ticket-validation run
  and this cycle's SC-5 evidence run — the same execution, dispositioned
  at merge). Items 1–2 verify through fact checks (grep, bounded read,
  scoped diff) at cycle time. No heavy-tier authors; no smoke/authored
  suite members.
- **Run placement:** Items 1–2's checks run at cycle time; Item 3's
  acceptance run executes at cycle time as the SC evidence and again at
  the PR gate as the ticket-validation surface. The executed RED-phase
  run of 2026-12-31 (pre-amendment base, verdict PASS on the criterion's
  language) is recorded supporting evidence — it shows the criterion is
  judgeable on real session evidence and that pre-amendment compliance
  was prompt-derived (the plan's re-evaluation record), never a RED
  demonstration.
- **Unobserved failure modes and their routes:** (a) a subtle drift in
  the preserved per-item provisions while Item 2 edits around them —
  the scoped-diff guard plus the verify card's fresh-context read of
  both amended cards against the base tip; (b) a numeric threshold
  slipping into either amendment — SC-4's absence read (judgment: the
  verify reviewer reads both cards; a grep cannot decide threshold
  wording) plus the plan-validation reviewer's omission question;
  (c) the behavioral run producing ambiguous session evidence
  (truncation, cap-hit, drift) — the harness's own supervision, the
  re-scope surfaces (§3a) before any retry, and the recorded
  clean-room evaluation's obligation to state undetermined rather than
  invent a verdict; (d) preservation surfaces altered outside this
  cycle (trunk drift) — Item 2's guard diff fires on any delta in the
  dispatch-allocation card against the trunk-tip baseline, and the
  bounded re-read of the `.opencode#2901` record shows its R-9/R-10
  unchanged on the `issues-data` branch (diff cannot observe the
  store; the read is the record's only instrument).

## 8. Status boundary

No status fields in this artifact; pipeline state lives in the
session, loop history in `.opencode/.issues/2911/audit/validation.yaml`.
