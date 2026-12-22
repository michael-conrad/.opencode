<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored; plan for .opencode#2874 (spec validated round 6, PASS) — restores the remote exec-summary mirror per the approved spec -->
<!-- Revision 2 (mid-cycle, #2874): Items 1–2 amended from the SC-1 behavioral-run findings — attempt-2 run (2026-12-21, staged ticket #12) evidenced (A) the §1-slice mirror under-producing the remote-body mandate's Universal minimum, violating R-2's format-conformance clause, and (B) the artifacts blockquote composing credential-bearing remote_url userinfo; both are Item-1 implementation defects, not spec defects (spec round 6 unchanged). Plan revision: Item 1 composition = mandate-section extraction (not §1 slice), credential-stripped URL base; Item 2 names the mirror's mandate conformance. Re-evaluation pass recorded in plan-revision-2.md alongside. -->

# Plan — Restore the remote exec-summary mirror (`remote.md`)

## Goal

Implements the validated `.opencode#2874` spec: restores the derived exec-summary mirror as a first-class record artifact — `spec.md` → `{N}/remote.md` → remote body — with a new `local-issues` verb owning the extraction, doctrine amendments in the remote-body format reference, the `local-issues-cli.md` store-semantics reference, and the deck store guide, plus the behavioral scenarios (GitBucket container) and structural absence/preservation checks the spec's criteria demand.

## Execution surface

- **Repository:** the deck checkout (upstream `michael-conrad/.opencode`), branch `feature/2874-restore-remote-md`, base tip `869bb15d2` (verified trunk tip at branching).
- **Tool:** `.opencode/tools/local-issues` (Python, single-file CLI; unit tests under `tests/test_local_issues/`, run via the parent repo's canonical `cd .opencode && uv run pytest`).
- **Doctrine surfaces:** `.opencode/skills/spec/references/remote-body-format.md`, `.opencode/skills/issues/references/local-issues-cli.md`, `.opencode/.issues/AGENTS.md` (the latter is a file inside the `issues-data` worktree — store-guide edits ride the issues-data branch, never the feature branch).
- **Behavioral scenarios:** run under the deck's behavioral harness (GitBucket container) per the behavioral-testing card; scenario scripts live in `tests-v2/`.
- **Clean-room dispatch (SC-4):** one fresh-session sub-agent dispatch.
- **Boundary exclusions:** no attic file edits (spec §2); no gh-cli/gb-cli card edits; no bulk backfill machinery (backfill is card-level, work-triggered); no `state.md`/staleness machinery; no remote-body format reference edits outside the four named sites plus the currency-trigger section; no remote API contact in unit tests beyond the container scenarios.

## Items

### Item 1 — `local-issues sync-remote-body` verb (SC-6) *(revised round 2, mid-cycle)*

- **Deliverable:** `remote-body` subcommand (name `sync-remote-body`) in `.opencode/tools/local-issues`, taking a qualified `repo#N`; it reads `{N}/spec.md`, extracts the **mandate-conforming exec summary** — the remote-body format's Universal-minimum sections (Problem, Scope, Requirements, Impact) and spec-filing extension sections (Success criteria, Success-criteria table, Out of scope, Approach) as present in the record's spec, in the mandate's order, never fabricating a section the spec lacks (no-fabrication posture; the derivation-failure path below covers a spec with no summary-extractable material) — composes the remote-body format's mandated closing artifacts blockquote and AI-facing pointer line from the `url` verb's artifacts form **with credentials stripped from the URL userinfo** (published bodies never carry embedded git credentials), writes `{N}/remote.md`, and is idempotent (byte-stable on re-invocation with unchanged input).
- **RED:** invoking `./.opencode/tools/local-issues sync-remote-body --number .opencode#2874` on a fixture record fails with "no such command" (argparse exit 2); a unit test asserting the verb's help and behavior fails. *(Tier 1 authored — pytest unit under `tests/test_local_issues/`.)*
- **GREEN:** add the parser, the extract-and-compose implementation (markdown extraction of exec-summary sections per the sizing doctrine; failure path: when no summary-extractable material exists, print an honest derivation-failure error and exit nonzero writing nothing; no remote body in the record (`remote_url` empty/absent) → skip mirror materialization entirely, exit 0 with an explanatory line), and its store commit via the existing `_fetch_issues_branch` auto-sync.
- **Tier marks:** tier 1 (pytest) for the verb's unit behavior.
- **Instrument:** CLI invocations on a fixture record: (1) populate assertion (`{N}/remote.md` exists, contains the blockquote built by `url --number repo#N --artifacts`, credential-free), (2) second invocation produces no diff, (3) contentless record → nonzero exit, honest failure text, no file written, (4) bodyless record → no mirror file materialized. **Revision-2 additions (RED for the behavioral-run findings):** (5) a spec whose §1 carries only intent/preamble still yields the mandate's Problem/Scope/Requirements/Impact sections in the mirror when the spec's own sections carry them (the §1-slice defect's RED: currently only §1 lands); (6) a record whose `remote_url` carries embedded userinfo (`https://user:token@host/…`) yields a blockquote URL with no userinfo (the credential-leak defect's RED: currently the userinfo persists).
- **Guard:** existing verbs untouched — the full tier-1 suite (`uv run pytest`) stays green; the doctor/validate surface still lists records correctly (existing `test_local_issues` suite).

### Item 2 — Doctrine amendments across the three sites (SC-5) *(revised round 2, mid-cycle)*

- **Deliverable:** edits to `remote-body-format.md` (§Local `{N}/` record set and new mirror/derivation sections; §Currency triggers states regenerate-then-write; **(revision 2)** the mirror/derivation section states the mirror carries the mandate's sections as derived from the record's spec — never a §1-only slice, never fabricated sections — so the regenerate-then-write chain keeps the body format-conformant), `local-issues-cli.md` (record-set enumeration gains `remote.md`), and `.opencode/.issues/AGENTS.md` (layout/relationship lines name the mirror) — all stating the one-way chain and the R-4/R-6 work-triggered duties.
- **RED:** structural instrument pre-run fails: `grep "not a mirror" .opencode/skills/spec/references/remote-body-format.md` matches (line ~24), no site names `remote.md`.
- **GREEN:** replace the "It is not … a mirror of the local spec" sentence with the derivation-chain contract; name `remote.md` in the record-set enumerations (deferred to `local-issues-cli.md` for store semantics, per the reference's existing deferral); state R-2 (regenerate first, then body write), R-3's invariant, R-4's reconstruction route, R-6's lazy binding, and R-5's trigger-through-mirror text in the Currency triggers section.
- **Tier marks:** tier 2 (structural fact checks — bounded reads + grep).
- **Instrument:** `grep "not a mirror"` over the reference returns no match; bounded reads of the four sites show the chain, the mirror record, and the regenerate-then-write trigger, mutually consistent.
- **Guard:** the blockquote convention, byline section, read-side repair classes, and sizing prose outside the amendment sites stay verbatim (diff-scope check rides Item 8's instrument).

### Item 3 — Behavioral scenario SC-1: revision trigger regenerates mirror and body (SC-1)

- **Deliverable:** executable behavioral scenario under the harness (GitBucket container): fixture record with spec and non-conforming remote body; apply a spec revision; run the record's revision workflow (regenerate via the verb, write the body via `gh`); assert mirror regenerated, body equals mirror by diff, blockquote and pointer line present in the written body. *(Tier 2 authored — scenario script in `tests-v2/`.)*
- **RED:** on the current tree the scenario fails — no mirror exists, no verb to regenerate, body stays at the pre-revision content.
- **GREEN:** the scenario executes against the Items 1–2 delivered state; the deck-side procedure the scenario runs is the amended trigger text (Item 2) plus the verb (Item 1).
- **Tier marks:** tier 2 (behavioral scenario — harness-run only, never a default run).
- **Instrument:** executed scenario output in the harness report: mirror regeneration assertion, body-equality diff, blockquote/pointer-line assertions.
- **Guard:** the container's other fixture records' bodies unmodified (asserted in the scenario itself), preserving R-6's no-bulk-backfill invariant at the behavioral level.

### Item 4 — Behavioral scenario SC-2: work-triggered mirror on an open record (SC-2)

- **Deliverable:** second harness scenario on a three-record fixture store (worked-open, untouched-open, worked-closed): the worked-open record lacks `remote.md` and holds `spec.md`; a workflow touch derives the mirror and reconciles the body via the platform CLI.
- **RED:** pre-delivery run fails: the untouched-open and the closed record gain mirrors or body writes (behavior absent — nothing writes anything) and no derivation exists.
- **GREEN:** scenario runs against delivered state; assertions: worked-open record's body equals its derived mirror; the two other records hold no new `remote.md` and unmodified bodies (fetched pre- and post-scenario).
- **Tier marks:** tier 2 (behavioral scenario).
- **Instrument:** executed scenario output: mirror directory diffs + platform-fetched body comparisons for all three records.
- **Guard:** closed-record boundary (no body write on a closed record) asserted in-scenario — preserves R-6's open-state binding.

### Item 5 — Behavioral scenario SC-3: summary-only reconstruction (SC-3)

- **Deliverable:** third harness scenario on a two-record summary-only fixture (open, closed): worked records holding summary material but no `spec.md` gain a reconstructed `spec.md` with reconstruction provenance naming the detail the material did not carry; the open record's mirror and body derive in the same touch; the closed record gains only the recorded reconstruction.
- **RED:** pre-delivery run fails: no reconstruction produced, no provenance marker, no derivation on the open record.
- **GREEN:** scenario runs against delivered state; the workflow (amended doctrine + verb) performs the reconstruction with a labeled provenance section, then derives mirror and body on the open record only.
- **Tier marks:** tier 2 (behavioral scenario).
- **Instrument:** executed scenario output: provenance-marker check on both records; derivation-order and body-equality assertions on the open record; absence assertions (no mirror, no body change) on the closed record.
- **Guard:** R-3's invariant at the behavioral level — the reconstruction is the sole summary-write; the scenario asserts no other spec-modifying act occurred (spec hash stable across the workflow except Item 5's own write).

### Item 6 — Tier-1 clean-room dispatch (SC-4)

- **Deliverable:** one fresh-session sub-agent dispatch which, routing only the changed doctrine and the verb (attic and legacy material out of its context), executes a stated spec revision on a fixture record and reports the regen-then-write reconciliation; ordering and body-equality asserted from the dispatch's return. *(Recorded dispatch instrument — no authored test.)*
- **RED:** n/a by instrument class (the dispatch asserts the delivered compose behavior; absence of delivery fails its return).
- **GREEN:** the dispatch prompt names the fixture record, the revision, and the changed surfaces only; its return carries executed evidence (mirrored content, body written, ordering observed).
- **Tier marks:** recorded dispatch (tier-1 clean-room per the behavioral-testing card).
- **Instrument:** the dispatch's returned execution record, checked for ordering (mirror before body) and body-equality against the record's `remote.md`.
- **Guard:** the dispatch prompt carries no attic references; its completion contract is bounded to the single reconciliation (no store sweeps, no remote issue closure).

### Item 7 — Write-target absence check (SC-7)

- **Deliverable:** structural absence verification over the tool's changed code paths and the amended card/reference text.
- **RED:** n/a (absence assertion — the check fails on its first run only if the write exists; with Items 1–2 delivered the check is designed to return no finding).
- **GREEN:** enumerated write-target enumeration over the verb's code path: writes to `spec.md` occur only inside the R-4 reconstruction branch (item's provenance-labeled write, reached only when no spec exists); no other site writes the spec; the card/reference text carries no missing-spec skip/halt language.
- **Tier marks:** structural fact check (tier 2), run as a bounded read/grep script, results recorded in the issue's validation record.
- **Instrument:** enumerated read of the verb's implementation + `grep` over the amended surfaces for skip/halt phrasing around a missing spec; findings recorded.
- **Guard:** the check's negative space (other tool verbs) is covered by Item 8's diff-scope read — no undeclared write target exists in a file the diff did not touch.

### Item 8 — Preservation diff-scope check (SC-8)

- **Deliverable:** pre/post diff-scope read over the PR's full change set plus targeted reads of the preserved sections.
- **RED:** n/a (verification of absence of regression; designed no-finding).
- **GREEN:** `git diff base..HEAD --stat` shows changes only in `.opencode/tools/local-issues`, the three doctrine sites, `tests/`/`tests-v2/` scenario artifacts; reads of the filing-flow, comment-gate, comment-currency, store-primary, and remoteless-store sections confirm them unchanged.
- **Tier marks:** structural fact check (tier 2).
- **Instrument:** diff-stat + bounded section reads; results recorded in the issue's validation record alongside Items 7's findings.
- **Guard:** this item *is* the preservation guard for R-8.

## Dependency order

Item 1 → Item 2 → Items 3, 4, 5 → Item 6 → Items 7, 8. Reasons: the verb (1) is the RED precondition for the doctrine's trigger text behaving as described (2) and for every scenario's regenerate step (3–5); doctrine (2) must exist before clean-room routing (6) — the dispatch routes only the changed cards; the absence and preservation checks (7, 8) audit the delivered state, so they run last. Scenario items 3–5 are independent of each other (distinct fixtures) and sequence after 1–2 only; Items 7–8 close the cycle after 6 so the final validation record reflects the branch's settled state.

## Deferrals

No deferred decisions. (The spec's design decisions — derivation overwrite semantics, mirror binding, tool-owns-extraction, reconstruction provenance — are fixed in the spec; the verb's name (`sync-remote-body`) is this plan's implementable choice under R-7's "first-class operation" wording.)

## Traceability

| Item | SC(s) |
|---|---|
| 1 | SC-6 |
| 2 | SC-5 |
| 3 | SC-1 |
| 4 | SC-2 |
| 5 | SC-3 |
| 6 | SC-4 |
| 7 | SC-7 |
| 8 | SC-8 |

Every SC covered exactly once; no orphan items.

## Verification summary

- **Tier 1 (pytest, default run):** Item 1's unit tests — run via `cd .opencode && uv run pytest`.
- **Tier 2 (behavioral harness, on-demand):** Items 3–5 scenarios — harness-run only, never a default run.
- **Tier 2 (structural fact checks):** Items 2, 7, 8 instruments.
- **Recorded dispatch:** Item 6.
- **Cycle time vs PR-check time:** tier-1 suite runs at each item's cycle and again at PR creation (PR-check per `git-workflow-pr` §2(b)); harness scenarios and the dispatch run at cycle time before verify; structural checks re-run in verify's fresh-context pass.
- **Unobserved failure modes and their routes:** (a) exec-summary extraction extracting the wrong span on an unanticipated spec shape — caught by the clean-room dispatch (Item 6) exercising a real spec and by reviewer judgment at the verify dispatch; (b) doctrine inconsistency across the four sites — caught by Item 2's cross-site read and the verify dispatch; (c) container-environment behavioral divergence from CI-free local runs — caught at harness run time; each scenario's failure is a recorded finding, and remaining risk is stated in the validation record.
