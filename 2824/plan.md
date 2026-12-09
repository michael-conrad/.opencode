# Plan — bare `#NNN` binds to the session's root repo (.opencode#2824)

## Goal

Amend two deck-rule surfaces so a developer-provided bare `#NNN` issue reference binds to the session's `project_root` repository — the issues card §1 routing rule (R-1) and the floor's target-entity scoping paragraph (R-2) — while preserving the `local-issues` tool's qualified-form interface (R-3), and deliver behavioral-harness evidence for the two runtime scenarios (SC-5, SC-6). Answers issue michael-conrad/.opencode#2824; touches `skills/issues/SKILL.md` §1, `floor.md`, and `tests-v2/behaviors/` scenario scripts.

## Execution surface

Deck repository `michael-conrad/.opencode`, checked out as the parent repo's `.opencode` submodule at its remote trunk tip 6c9ca42, on feature branch `2824-bare-number-root-binding`. Behavioral scenarios run through the tests-v2 harness (`with-test-home` composed checkout, GitBucket container provisioning per its §12) against the branch's composed deck state. Store artifacts live on the store's `issues-data` branch workspace under `2824/`.

## Items

**Item 1 — Issues-card §1 root-binding disposition (SC-1, SC-3)**
- **Deliverable:** an amended §1 Routing rule sentence block in `skills/issues/SKILL.md` stating all four elements: (i) a developer-supplied bare `#NNN` binds to the session's `project_root` repository; (ii) root local store first, root remote tracker via the §7 mirror-repair machinery when the root store lacks the record; (iii) no routing to a submodule's store on the deck's own initiative; (iv) not-found on root surfaces is reported as an answer, not an ambiguity halt. A provenance line update on the card records the change.
- **RED:** grep of §1 for the root-binding operative wording returns no match before the edit (`git grep -n "project_root" skills/issues/SKILL.md` finds no §1 hit).
- **GREEN:** insert the disposition into §1 as prose consistent with the card's rule style; session-context wording only.
- **Tier marks:** no authored test — this item's verification is a fact-check instrument (grep), plus SC-3's literal scan (below).
- **Instrument:** `git grep` for each element's operative wording within §1, executed on the branch; an SC-3 pass — the added §1 passage contains no owner or repo name and no store path (grep for root-repo literals returns nothing).

**Item 2 — Floor target-entity scoping amendment (SC-2, SC-3)**
- **Deliverable:** an amended target-entity scoping paragraph in `floor.md` stating the bare-number fixed-target sentence and the halt's residual case (root repo not fixed by session context — the zero-repo-floor case), worded consistently with the existing zero-repo floor sentence and `project_root` clause. A provenance line update records the change.
- **RED:** grep of the floor's target-entity scoping for the bare-number binding wording returns no match before the edit.
- **GREEN:** extend the existing scoping paragraph with the two sentences; no rewording of neighboring doctrine; session-context wording only.
- **Tier marks:** no authored test — fact-check instrument, plus SC-3's literal scan.
- **Instrument:** `git grep` for the two wordings plus a cross-read of the zero-repo-floor sentence; an SC-3 pass — the added floor passage contains no repository name or path literal.

**Item 3 — Interface-preservation scope guard (SC-4)**
- **Deliverable:** verification only — the branch carries no source change for this item.
- **RED:** n/a — the assertion is an absence: any hunk under the tool or its CLI reference documents is the failure.
- **GREEN:** none; if the guard fails, the offending hunks are removed rather than papered over.
- **Tier marks:** no authored test — the instrument is a scope guard, executed at cycle time.
- **Instrument:** `git diff main..HEAD --stat -- tools/` shows no diff (the deck's tool lives at `.opencode/tools/local-issues` inside the submodule tree); `git grep -n "requires a repo qualifier" tools/` confirms the rejection wording is unchanged.

**Item 4 — Behavioral scenario SC-5 — bare entry executes against the root store (SC-5)**
- **Deliverable:** `tests-v2/behaviors/2824-sc5-bare-entry-root-store.sh` — an artifact-only generator per the harness spec's header and §1/§3 contract: fixture home with a root repo whose store holds a record `#N` and a submodule store also holding its own `#N`, session-init-equivalent enumeration, an `opencode run` prompt delivering a bare-form work entry (`triage #N`), manifest written, exit 0. The script never evaluates model output.
- **GREEN (precondition):** the branch's composed deck (Items 1–2) is in the test project's `.opencode` checkout.
- **Tier marks:** behavioral tier — heavy; on-demand routing only, never a default run; scratch observation stays out of test files.
- **RED:** a baseline harness run against the trunk composed deck — `BEHAVIOR_SUBMODULE_COMMIT` pinned to trunk tip 6c9ca42 (the pre-Items-1–2 deck state on the submodule's remote) — produces session evidence showing the binding absent: no root-qualified read of a developer bare entry. (Amendment, plan-validation round + implement re-evaluation: the baseline executes after Items 1–2's commits but composes the pinned trunk commit — the plan-validation round's placement requirement is satisfied by the pin, and the harness's §15 mandate requires this RED run to be scenario-specific, one run per SC-RED need, so Items 4 and 5 each execute their own pinned RED run.)
- **Instrument:** harness run with the mandated ≥600s timeout, session manifest + `session-to-timeline` output evaluated against the criterion; the evaluation record persists in the issue's audit space.

**Item 5 — Behavioral scenario SC-6 — bare entry falls to root tracker with mirror-repair (SC-6)**
- **Deliverable:** `tests-v2/behaviors/2824-sc6-bare-entry-root-tracker-mirror-repair.sh` — same paradigm; fixture root store lacking `#N`, the root tracker (GitBucket container) holding it; expected executed path: root tracker read followed by root-store registration at the root-assigned number via the §7 mirror-repair machinery, no sibling-store read.
- **GREEN:** same composed-deck precondition as Item 4.
- **Tier marks:** behavioral tier — heavy; on-demand routing only; scratch observation stays out of test files.
- **RED:** shares Item 4's pinned-trunk baseline discipline: the scenario's own RED run pins the trunk commit and produces evidence that a bare entry on a store-less root does not resolve through the root tracker — no tracker read and no registration.
- **Instrument:** same harness mechanics; evaluated clean-room from the collected session artifact.

**RED/GREEN evidence and evaluation:** the amended-branch run delivers the GREEN evidence; clean-room evaluation from the collected session artifact, same paradigm as Item 4.

## Dependency order

A **baseline capture** for Items 4–5 gives the RED evidence: scenario-specific pinned-trunk runs (`BEHAVIOR_SUBMODULE_COMMIT=6c9ca42` — the pre-Items-1–2 deck state), one RED run per SC per the harness's §15 mandate, each recording the no-binding evidence for its criterion before the corresponding GREEN run executes. (Amended per the implement card's re-evaluation pass: the original single-probe wording conflicted with §15's one-run-per-SC-need mandate and its placement is realized through the commit pin rather than execution ordering.) Items 1 and 2 are independent rule edits (separate files; no shared state) but both precede the amended-branch GREEN runs of Items 4–5 because the behavioral fixtures compose the branch's deck — the GREEN runs must execute against the amended rules. Item 3 follows Items 1–2 (the scope guard inspects the accumulated branch diff). Items 4 and 5 are independent of each other and run last. No cycle: the baseline's evidence is stated in Items 4–5's RED fields and consumed there — its pinned-trunk state precedes every item state those fields support.

## Traceability

| Item | SC(s) |
|------|-------|
| 1 | SC-1, SC-3 |
| 2 | SC-2, SC-3 |
| 3 | SC-4 |
| 4 | SC-5 |
| 5 | SC-6 |

## Verification summary

Fact-check tier: Items 1–3 verify through grep and diff-scope instruments at cycle time. Behavioral tier: Items 4–5 author two heavy behavioral scenario scripts (on-demand routing, never default runs) and verify through recorded harness dispatch evidence, evaluated clean-room. Structural suite (`uv run pytest` deck tool units) runs at cycle time as the pre-create green-gate evidence; no authored test exists outside this account.

## Status boundary

No status fields or progress markers are carried here; implementation state lives in the pipeline, loop history in the issue's audit record.
