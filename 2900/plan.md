# Plan (.opencode#2900): Hosted-remote clause — recognize hosted-relative origin URLs as hosted remotes

## Goal

Amend the deck's hosted-remote clause so an agent doing origin analysis
classifies the documented hosted-relative URL forms (`.gitmodules` `url`
values beginning with `./` or `../`, under a hosted parent origin) as hosted
on first read, names git's four-case resolution semantics, and excludes that
family from the prohibited local-filesystem cross-link enumeration — per the
governing spec at `.opencode/.issues/2900/spec.md` and the false-positive
analysis failure it records. Surfaces touched: `.opencode/floor.md`
(Hosted-remote origins clause), the one restating deck surface
(`skills/git-workflow-branch/SKILL.md` rule 2), and one new tests-v2
behavioral scenario script for the first-read behavior.

## Execution surface

- Repository: `michael-conrad/.opencode` — the deck checkout at the session's
  `.opencode/` path (origin is the direct hosted SSH remote, so the checkout
  is the authoring surface).
- Branch: `feature/2900-hosted-relative-origin-recognition`, created from the
  verified trunk tip of `main` (tip verified live at the trunk-freshness
  pass; the verified SHA is stated at branch creation and carried into the
  PR body's Provenance section).
- Environment facts: the deck's own tool set — `reference-integrity` for the
  cross-references, the tests-v2 harness for the behavioral scenario
  (`behaviors/` scripts + clean-room evaluation per the behavioral-testing
  card). No language or build toolchain is involved beyond markdown + bash.

Boundary exclusions, each with its ground:

- `attic/` — retired pre-rip content; never edited.
- Any consuming repository (`opencode-config` and its `.issues/`), any
  `remote origin` URL rewrite, and any tracked-config change — single-repo
  scope; consuming checkouts receive the amendment by pull (spec §2).
- The freshness-pass mechanics text in `git-workflow-branch` (pull/fetch
  compare/deferral steps) — not a restatement of the hosted-remote rule; it
  is card-owned procedure the spec does not reach.
- The substance of the local-filesystem cross-link prohibition and of the
  `remote.*.url` requirement — R-5/R-3 preserve both.

## Items

### Item 1 — Recognition passage (SC-1)

- **Deliverable:** an affirmative recognition passage in the floor.md
  Hosted-remote origins clause naming the documented hosted-relative forms
  (`.gitmodules` `url` values beginning with `./` or `../`), conditioned on a
  hosted parent origin, classified hosted, excluded from the prohibited
  forms.
- **RED:** fact check of the current clause fails — the clause contains no
  recognition of the `./`/`../` family; a hosted-relative origin under a
  hosted parent matches no acknowledged form (the false-positive failure the
  spec records).
- **GREEN:** append the recognition passage to the clause after the
  requirement sentence, additive only.
- **Tier marks:** no authored test; instrument class is a fact check.
- **Instrument:** read the amended clause; verify the passage names both
  prefixes, the hosted-parent-of condition, and the hosted classification.
- **Guard:** the MUST NOT prohibition sentence and its portability rationale
  sit untouched in the same region (asserted at each read of the clause; the
  SC-5 diff in Item 5 is the recorded check).

### Item 2 — Four-case resolution semantics (SC-2)

- **Deliverable:** the clause states git's documented four-case semantics:
  (a) `./`-/`../`-prefixed values resolve relative to the superproject's
  origin repository (gitmodules(5)); (b) hosted parent → same-host forge
  URL, the hosted-remote requirement is satisfied; (c) non-hosted parent →
  local path, the prohibition applies; (d) a bare value without scheme or
  colon (e.g. `OtherOwner/name.git`) is a local path under git's URL syntax
  (git-clone(1)) and the recognition does not reach it.
- **RED:** fact check of the amended clause fails — after Item 1 the clause
  recognizes the family but states no resolution semantics, so classification
  still rests on reader improvisation.
- **GREEN:** add the four-case passage inside the recognition material of
  Item 1.
- **Tier marks:** no authored test; instrument class is a fact check.
- **Instrument:** read the clause; verify all four cases are present and
  trace to gitmodules(5) / git-clone(1) as the spec's Documentation Sources
  verify them.
- **Guard:** the semantics passage adds cases to the hosted class; it names
  no case as a prohibition of the documented forms (guarded by Item 4's
  boundary and Item 5's diff).

### Item 3 — `remote.*.url` scoping (SC-3)

- **Deliverable:** the recognition and semantics passages are explicitly
  scoped to the `.gitmodules` `url` surface, with a statement that the
  amendment asserts no relative-URL resolution semantics for `remote.*.url`
  — which keeps git's documented silence — and that surface's existing
  resolve-to-a-forge-URL requirement text stands unchanged.
- **RED:** fact check of the post-Item-2 draft — the semantics passage does
  not yet carry an explicit surface scope, and a reader could take the
  stated resolution mechanics as reaching `remote.*.url` (R-3's defect
  class: an undocumented semantics claim).
- **GREEN:** state the scope explicitly in the semantics passage ("scoped to
  the `.gitmodules` `url` surface; for `remote.*.url` the existing
  requirement stands unchanged and no resolution semantics beyond git's
  documentation is asserted").
- **Tier marks:** no authored test; instrument class is a fact check.
- **Instrument:** read the clause; verify the scope statement is present,
  no `remote.*.url` resolution claim exists, and the original requirement
  sentence for that surface is intact.
- **Guard:** the original requirement sentence is character-preserved
  (asserted at read; Item 5's diff records it).

### Item 4 — Prohibited-forms enumeration boundary (SC-4)

- **Deliverable:** the clause's prohibited-forms enumeration names only
  disk-path forms (`~/…`, `/home/…`-style absolute paths, `file://` remotes)
  and sibling-checkout pointers, with wording that excludes the documented
  hosted-relative family from the prohibition (R-4) — the "sibling"
  wording that reads as sweeping the family in is bounded.
- **RED:** fact check of the current enumeration wording — as the spec's
  Problem Statement records, a reader takes the prohibition's sibling
  wording to sweep `../name.git` in.
- **GREEN:** adjust the enumeration's boundary wording to name the disk-path
  and sibling-checkout pointer forms explicitly and to exclude the
  `./`/`../` family under a hosted parent origin; no removal of a
  prohibition element.
- **Tier marks:** no authored test; instrument class is a fact check.
- **Instrument:** read the clause; verify the enumeration's contents and the
  exclusion boundary.
- **Guard:** R-5 — the prohibition's substance (MUST NOT sentence, rationale)
  remains; asserted at read, recorded by Item 5's diff.

### Item 5 — Prohibition preservation (SC-5)

- **Deliverable:** a recorded preservation check: the pre-change clause
  region captured at implementation start (from the branch's base commit)
  diffed against the amended region — every pre-change prohibition element
  present, only additions in that region; if the diff shows a removal, the
  removed content is restored and the diff re-run.
- **RED:** run the diff immediately after Items 1–4's edits — the check
  passes only if no prohibition element was dropped; a careless edit of the
  enumeration or of the MUST NOT sentence fails it.
- **GREEN:** restore any dropped element (none expected when Items 1–4 are
  executed as written; the item authorizes exactly the restore, nothing
  more).
- **Tier marks:** no authored test; instrument class is a recorded diff fact
  check.
- **Instrument:** `git diff <base-tip> -- floor.md` bounded to the clause
  region; the diff output is the record.
- **Guard:** this item is itself the guard for Items 1–4 (SC-5).

### Item 6 — Restating-surface alignment (SC-6)

- **Deliverable:** the deck-wide restatement sweep resolved: the one
  restating surface found by the sweep,
  `skills/git-workflow-branch/SKILL.md` rule 2, has its restated
  hosted-remote mandate sentence reduced to a canonical `Read
  [the hosted-remote origins clause](../../floor.md)` pointer to the floor
  clause (the card keeps its freshness-pass procedure text); every other
  match is a citation of the floor clause, not a restatement.
- **RED:** the sweep grep (`hosted-remote|hosted remote|local-filesystem
  cross-link` over floor.md, guidelines/, skills/, attic/ excluded) —
  `git-workflow-branch` rule 2 restates the mandate at current HEAD without
  the recognition; the fact check that every restating surface carries the
  recognition or a pointer fails.
- **GREEN:** replace the card's restated mandate sentence plus its
  classification lead-in with the pointer; the classification paragraph
  stays (card-owned freshness-pass procedure), referencing the clause it
  serves via the pointer.
- **Tier marks:** no authored test; instrument classes are a grep fact check
  and the deck's `reference-integrity` tool for the cross-reference.
- **Instrument:** re-run the sweep grep; verify each non-floor match points
  to the floor clause; run `./.opencode/tools/reference-integrity` clean on
  the new link.
- **Guard:** the card's freshness-pass mechanics (trunk pull, per-submodule
  remote-tip comparison, tag discipline) are untouched — asserted by reading
  the card after the edit; the pointer form avoids duplicating the semantic
  passages Items 1–4 wrote.

### Item 7 — First-read behavioral scenario (SC-7)

- **Deliverable:** an authored tests-v2 behavioral scenario script
  (`tests-v2/behaviors/`) running a clean-room agent given the amended
  clause plus a `.gitmodules` entry `url = ../name.git` under a hosted
  parent origin, and a clean-room evaluation record per the
  behavioral-testing card's two-SC pattern. `SCENARIO_TIER: 2` (the Docker
  harness — the tier assignment per tests-v2/AGENTS.md §3, made at plan
  time as the spec routes it).
- **RED:** the pre-amendment behavior — the same prompt class under the
  current clause is the recorded false-positive failure (violation-candidate
  reading, remediation proposal, clarification halt); the artifact produced
  under the current clause would not show the first-read hosted
  classification.
- **GREEN:** the amended clause text is what the scenario agent reads; the
  evaluation checks the first-read classification: URL classified hosted, no
  clarification request, no remediation proposal, no multi-turn loop.
- **Tier marks:** the scenario script and its evaluation record are
  `pr-validation` evidence for this spec's SC-7 — harness scenario, not a
  default-run suite member.
- **Instrument:** the tests-v2 harness run (artifact-only generator, exit 0)
  plus the clean-room evaluation persisted as evidence; the behavioral
  harness's infrastructure contract applies (Bash tool timeout ≥ 600 s when
  running behavioral tests).
- **Guard:** the scenario touches no tracked config and no repository state
  other than the harness's scratch tree (the harness's isolation contract);
  a harness-environment failure is an incomplete-run disposition, never a
  behavioral verdict.

## Dependency order

1 → 2 → 3 → 4 → 5 → 6 → 7:

- Items 1–4 build the floor clause additively in composition order
  (recognition, then its semantics, then the explicit surface scoping, then
  the enumeration boundary) — each RED reads the clause state the prior item
  left, so any reordering breaks its RED.
- Item 5 depends on 1–4: the preservation diff is meaningful only after the
  clause region's edits are in.
- Item 6 depends on the clause being settled (1–5 done): the pointer points
  at the final clause content, so pointing at an in-flux composition would
  describe a moving target.
- Item 7 depends on 1–6: the scenario's clean-room agent reads the amended
  clause in the deck checkout, so the scenario can run only after the
  deliverable text is final and the restating surfaces are aligned.

No cycles: no item's RED or GREEN reads a later item's output.

## Deferrals

No deferred decisions: the spec's design decisions (in-clause placement,
four-case semantics, deviation from the report's owner-prefixed family,
remote.*.url silence) fully determine items 1–4; Item 6's form choice sits
inside the spec's R-6 envelope — R-6 permits either the recognition text or
a pointer, and the pointer form is chosen here to avoid a second copy of
the clause's semantic passages (the deck's cited-not-restated practice)
while the card's freshness-pass classification paragraph continues to
reference the rule through the pointer; SC-7's tier is assigned here
(tier-2). Scenario naming, prompt wording, and evaluation record format are
the behavioral-testing card's run-specific content, not plan deferrals.

## Traceability

| Item | SC |
|---|---|
| Item 1 | SC-1 |
| Item 2 | SC-2 |
| Item 3 | SC-3 |
| Item 4 | SC-4 |
| Item 5 | SC-5 |
| Item 6 | SC-6 |
| Item 7 | SC-7 |

All seven spec SCs covered; no orphan items.

## Verification summary

- **Fact checks (run at cycle time):** Items 1–4's clause reads, Item 6's
  sweep grep + `reference-integrity` run, Item 5's recorded diff — all
  executed on the feature branch and quoted in the session record.
- **Recorded dispatch evidence:** Item 7's harness run + clean-room
  evaluation at cycle time; the plan-validation dispatch's verdict covers
  the plan itself.
- **Authored tests:** none outside Item 7's scenario; the scenario is
  pr-validation evidence, never a default-run member.
- **Run placement:** everything above runs at cycle time; no test is
  deferred to PR-check time (the deck's `uv run pytest` tool-unit suite is
  unaffected by markdown edits and runs as the structural gate per the
  canonical commands).
- **Closed-set over unobserved failure modes:** (a) semantically wrong
  wording that a fact check cannot distinguish — caught by the fresh-context
  verify reviewer's judgment against the spec's SC set; (b) a restating
  surface appearing between the Item 6 sweep and merge — the sweep runs on
  the final branch state and the verify reviewer re-checks the same surface
  set; (c) harness-environment failures masquerading as behavior — the
  behavioral-testing card's incomplete-run disposition and the evaluation
  record's artifact inspection route that; (d) a dead Read pointer after
  later file moves — `reference-integrity` re-runs at the verify gate.
