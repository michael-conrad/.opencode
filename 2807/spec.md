<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->

# [SPEC] local-issues: needs-approval label lifecycle — scoped create application, close-time removal

Converted in place from the bug report per triage→spec conversion (.opencode#2707), 2026-12-04. The pre-triage freshness gate ran before the verdict: root opencode-config synced to its remote trunk tip (906a2cd~), submodule .opencode synced to its own remote trunk tip (484aa55~); the parent-recorded gitlink drift (81ac6934~, behind the trunk tip) is recorded here and resolved with the next real parent-repo change, not now.

## 1. Intent and Executive Summary

**Problem Statement** — The `needs-approval` label on locally filed issue records does not follow the deck's own lifecycle rule (issues card §5: the label marks content awaiting developer approval and is removed on approval or supersession; a verified-complete deliverable never keeps it). Two tool behaviors produce the drift: `_ensure_needs_approval()` (`.opencode/tools/local-issues`:1415, called from `_create_issue_files()`:1428) force-injects `needs-approval` as the first label of every locally created record — including records the developer had already approved before filing — and `cmd_close()` (`.opencode/tools/local-issues`:1846-1864) sets `status: closed` and the closed-state metadata without touching labels, with no removal path anywhere in the tool, so every locally closed record keeps the approval-pending mark.

**Root Cause / Motivation** — The label's write model was built as an unconditional invariant ("always in the list, always first") instead of state the pipeline semantics own. That makes the data model contradict the deck rule at two moments: at create, where the caller may have already falsified the state by passing approval-state labels, and at close, where §5 ends the state by definition. The consequence was measured — census 2026-12-03 counted 518 closed platform tickets and 375 local closed records carrying the mark; the instance sweep repaired those accreted instances, but the tool keeps re-accruing the state at every filing and closure. The fix makes the data model track the rule so the drift cannot return without manual intervention.

**Approach Chosen** — Minimal change at the two write paths, leaving the tool a data tool: (1) `close` removes `needs-approval` from the record's labels for every close reason; (2) `create` replaces the unconditional force-injection with a scoped application — `needs-approval` is applied only when the labels the caller passes carry no approval-state label (an approval-state label being `needs-approval` itself or any `approved-for-*` label), written as the first label when applied; when approval-state labels are passed, `create` writes the passed label list verbatim. `update --labels` stays literal list entry (unchanged), because the approval transition is one atomic update the workflow itself performs — the workflow's new label set, read under §5, already excludes `needs-approval`.

**Alternatives Considered & Why Discarded** —

- *Remove create-time application entirely (the report's option A).* Rejected: it silently changes every future label-less filing's label state and moves the creation convention (a newly filed record awaits developer approval — the labeling rule #1538 delivered for the remote creation flows, matching the local tool's behavior) out of the tool into every filing flow; the scoped form preserves that convention with an explicit carve-out for pre-approved filings.
- *Interpret `update --labels` semantically (auto-drop `needs-approval` when an `approved-for-*` token is applied).* Rejected: `update --labels` is literal state entry; giving the tool hidden removal semantics invents pipeline knowledge the tool does not possess and risks surprise label loss on unrelated label updates.
- *Instance sweeps only (repair the data, keep the tool behavior).* Rejected: the census is the cost of that approach — instances re-accrue at every filing and closure unless an agent hand-remembers the sweep; the recorded instance repairs (2026-12-03 census sweep; the residual `#2788` instance repaired in this triage workflow, verified 2026-12-04) remain necessary history, not a substitute for the cause-level fix.

**Key Design Decisions** —

- *Scoped, not removed, at create* — tradeoff: the tool applies an awaiting-first-approval state it does not per-record-verify, in exchange for preserving the delivered creation convention and not forcing every filing call to pass an explicit label argument.
- *Local-authoritative removal only* — tradeoff: the tool fixes the store record, the canonical source per #2241 (local issue.yaml carries authorization labels, not remote API labels); the mirrored tracker surface stays the workflow's §5/§6 hygiene job, because the tool must never contact a remote issues-system API (the local-issues operating-contract boundary).
- *Verbatim write when approval-state labels are passed* — keeps label order meaningful, makes the scoped path idempotent (E-2), and turns the pre-approved filing into an explicit caller decision rather than an overridden one.

**User Intent / Original Prompt** — The developer's record (`.opencode#2807`, filed 2026-12-03, author michael-conrad), the Expected paragraph verbatim:

> The tool's data model matches the deck rule: a record closed with `close_reason completed|not_planned|duplicate` carries no approval-pending label; the label is present only where the deck's pipeline semantics put it. Fix shape (for spec to decide): `close` removes `needs-approval` from the record's labels (and mirrors it in any store-mirroring machinery), and the blanket `_ensure_needs_approval()` create-time injection becomes deliberate — either removed in favor of the filing flow adding it where the pipeline truly gates, or scoped to the records where an approval gate is actually pending.

Observed failures the requirements trace to: (a) create-time force-injection at `:1415`/`:1428`; (b) close-time label no-op at `:1846-1864`; (c) the measured accretion (518 platform + 375 local closed records, census 2026-12-03) with the residual instance `#2788` still carrying the label on both surfaces, verified 2026-12-04 and repaired in this triage workflow.

## 2. Not Included

- `update --labels` approval-state interpretation — `update` remains literal state entry; the approval transition is the workflow's own atomic update (rationale in Approach Chosen; guard E-7).
- Remote-tracker label reconciliation beyond this record's own surfaces — the tracking-surface mirror is workflow practice under §5/§6 with #2241's local-canonical doctrine; the tool never contacts a remote issues-system API (operating-contract boundary), and the read verified the tool's only `needs-approval` handling is the create-path force-injection — `cmd_update`'s `--labels` writes the passed list literally, with no remote call in any label path.
- Store-data sweeps beyond the already-recorded instance repairs (2026-12-03 census sweep; `#2788` residual, repaired this triage and recorded in the conversion comment).
- Deck card prose changes — issues card §5 already states the rule the tool now converges to; no doc edit.

## 3. Requirements

- **R-1:** `close` SHALL remove `needs-approval` from the record's labels, for every close reason (`completed`, `not_planned`, `duplicate`), before the record's auto-commit.
- **R-2:** `create` SHALL apply `needs-approval` when, and only when, the labels passed by the caller carry no approval-state label — an approval-state label being `needs-approval` itself or any `approved-for-*` label — writing it as the first label when applied; when approval-state labels are passed, `create` SHALL write the passed label list verbatim (no injection, no reorder).
- **R-3:** The tool's `needs-approval` write sites SHALL be exactly the scoped create application (R-2) and the close removal (R-1); no other label write path adds, reorders, or removes `needs-approval`.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | A record created with an approval-state label in the passed list (e.g. `approved-for-spec`) carries exactly the passed labels — no `needs-approval`, order preserved. | behavioral | Unit test in `.opencode/tests/test_local_issues/test_needs_approval_lifecycle.py` (sandbox-store `create` run against the real tool, label-set assertion); execute `cd .opencode && uv run pytest tests/test_local_issues/test_needs_approval_lifecycle.py` |
| SC-2 | A record created with no approval-state label carries `needs-approval` as its first label. | behavioral | Unit test (same module; label-set assertion on the no-approval-label create case) |
| SC-3 | Closing a record that carries `needs-approval` leaves labels without it, for each of the three close reasons, with the other labels and their order preserved. | behavioral | Unit test (same module; sandbox `create` → `close` runs, parametrized over the reasons, label-set assertion) |
| SC-4 | Closing a record that carries no `needs-approval` succeeds cleanly — exit 0, no label change, no error. | behavioral | Unit test (same module; sandbox `create` with `approved-for-spec` → `close` → label-set and exit-code assertion) |
| SC-5 | At the implementation commit, the tool's `needs-approval` write sites are exactly two: the scoped create application and the close removal. | structural | `grep -n 'needs-approval' .opencode/tools/local-issues` at the implementation commit — classify every hit, all belonging to the two paths |

## 5. Dependencies

| Reference | Relationship | Status |
|---|---|---|
| `.opencode/tests/test_local_issues/` suite harness + the deck's test commands (`cd .opencode && uv sync; uv run pytest`) | The behavioral instrument runs inside this existing suite, against the real tool via sandbox stores, following the suite's subprocess-and-sandbox fixtures | satisfied (module layout verified 2026-12-04) |
| Approval-state label vocabulary (`needs-approval`, `approved-for-*`) — issues card §5, #1538, #2241 | The scoped create branch keys on this vocabulary; it exists in the deck's label taxonomy and the store's records | satisfied |

## 6. Traceability

| Requirement | SCs |
|---|---|
| R-1 | SC-3, SC-4, SC-5 |
| R-2 | SC-1, SC-2, SC-5 |
| R-3 | SC-5 |

## 7. Documentation Sources

| Source | Type | Location | Verification |
|---|---|---|---|
| `local-issues` tool | code | `.opencode/tools/local-issues`:1415-1441 (helper + `_create_issue_files`), :1846-1864 (`cmd_close`) | read + grep at trunk tip 484aa55~, 2026-12-04; `needs-approval` string occurrences: 3 (lines 1416, 1417, 1419 — all inside the create-path helper `_ensure_needs_approval`), plus its single call site at :1428; no occurrence anywhere else |
| Issues card §5 | deck rule | `.opencode/skills/issues/SKILL.md` (label lifecycle sentence) | read 2026-12-04 |
| #1538 | delivered spec | `.opencode/.issues/1538/issue.yaml` (creation labeling convention for the remote flows) | read 2026-12-04 |
| #2241 | delivered spec | `.opencode/.issues/2241/issue.yaml` (local issue.yaml is the canonical source for authorization labels) | read 2026-12-04 |
| #2807 | record | the pre-conversion bug report (remote body + `.opencode/.issues/2807/`) | read 2026-12-04 — problem statement, census, and the fix-shape delegation sentence |
| Residual instance | record | `.opencode/.issues/2788/issue.yaml` labels + `gh issue view 2788` labels | read 2026-12-04 — closed record still carrying the label on both surfaces; repaired this triage |

## 8. Cost Frame

| SC | Acting costs | Skipping costs |
|---|---|---|
| SC-1 to SC-4 | One sandbox unit module in the deck suite — seconds per run inside `uv run pytest` | The falsified label state ships and re-accrues at every filing and closure; the measured 893-instance census-class drift returns, and closed records mis-read as approval-pending |
| SC-5 | One grep + hit classification | An additional label write path could reintroduce the drift invisibly |

## 9. Edge Cases

| # | Condition | Expected behavior |
|---|-----------|-------------------|
| E-1 | create passes `approved-for-spec` plus other labels | labels written verbatim; no `needs-approval`; order preserved |
| E-2 | create passes `needs-approval` itself alongside other labels | written verbatim; no force-first reorder, no duplicate |
| E-3 | create passes no labels | `needs-approval` applied, first position |
| E-4 | close on a label-carrying record | label removed; remaining labels and their order preserved |
| E-5 | close on a record without the label | clean no-op; exit 0; other labels untouched |
| E-6 | each of the three close reasons | all remove the label (SC-3's parametrized sweep) |
| E-7 | `update --labels` sets an arbitrary list, with or without `needs-approval` | literal write — no semantic interpretation (unchanged behavior guard) |
| E-8 | `renumber`, `link`, `comment` | labels untouched (unchanged-behavior guard) |

## 10. Completion gate

Every success criterion (SC-1 through SC-5) passes before the deliverable is complete; partial implementation is not permitted.

🤖 Co-authored with AI: OpenCode (ollama-cloud/glm-5.3-flash)
