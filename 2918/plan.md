<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, .opencode#2918 plan stage; derives from spec at .issues/2918/spec.md (validation: PASS, cycle 2, 2026-12-30) -->

# PLAN — .opencode#2918: always-bound PR-creation gates in the floor

## 1. Goal

Implement the `.opencode#2918` spec: state the PR-creation gates bypassed in the
2026-12-29 incident as always-bound floor obligations — sentences in
`.opencode/floor.md` independent of card loading — covering the
submodule-PR ordering block, the tag-pushed gate, the pointer-only prohibition,
the second-PR raise, the test-suite gate, the verify gate, the body contract,
and the post-create observation duty. Only `floor.md` changes; the
`git-workflow-pr` card stays untouched (spec R-5).

## 2. Execution surface

Repository: the deck (`michael-conrad/.opencode`, worktree checked out in this
project's `.opencode/` submodule checkout). Branch: `2918-floor-always-bound-pr-gates`,
based on trunk tip `bb0bebf62` (verified against `origin/main` 2026-12-30).
The only modified tracked file: `.opencode/floor.md` (deck-relative
`floor.md`). No environment facts beyond the checkout itself.

**Boundary exclusions:**
- `skills/`, `guidelines/`, `hooks/`, `tools/`, `reference/` — spec SC-6;
  the card stays the mechanics authority (spec R-5).
- Any floor text other than the SC-sentence additions — spec SC-5 (additions
  only; no existing floor line modified or deleted).
- Incident narrative (dates, PR numbers, repository names) in the added
  text — spec SC-7; evidence stays on `.issues/2918/`.
- Gates the incident did not violate (§2(a)/(d)/(g)/(h)/(i), §3 shape/precedent)
  — spec Not Included; no observed failure grounds them.

## 3. Items

All items edit the same single file, `floor.md`; each item's change is one or
two addition-only sentences. The instrument class for SC-1–4 and SC-8–11 items
is a fact check — a bounded grep/read of `floor.md` at the item's commit; no
tests are authored anywhere in this plan (the change is prose in a
markdown instruction surface).

- **I-1** — submodule-PR ordering + pointer-only + tag-pushed block.
  - **Deliverable:** an always-bound floor block (one placement in the
    Authorization vocabulary's vicinity) stating, independent of card loading:
    parent-repo PR creation blocked while any registered submodule PR is filed
    and unmerged (checkable via the platform CLI) (SC-1); a pointer-carrying PR
    blocked until each recorded SHA's hash-permanence tag — commit or peel
    equal to the SHA — is verifiably on the submodule's remote (SC-2); and the
    prohibition of a parent-repo PR whose diff is exactly gitlink changes, with
    the release-PR exemption preserved (SC-3).
  - **RED:** `grep` over `floor.md` for the three conditions ("unmerged",
    gitlink/exactly, hash-permanence/tag) finds no floor sentence binding them
    independent of card loading.
  - **GREEN:** add the three sentences to the floor.
  - **Tier marks:** none — fact-check instrument only.
  - **Instrument:** bounded read/grep of `floor.md` after the edit, matching
    SC-1/2/3's instrument text.
  - **Guard:** the surrounding floor rules — verified sentence-by-sentence:
    the edit inserts an addition-only block near the existing
    Human-only-merge-boundary sentence without touching any existing line
    (SC-5's no-modification check at its step).
- **I-2** — second-PR raise.
  - **Deliverable:** floor sentence: PR creation in a repository other than the
    one the authorization named, or a second PR for one authorization scope,
    without a recorded developer statement naming head, base, and sequencing,
    blocks creation pending the raise (SC-4).
  - **RED:** no floor sentence names the cross-repo/second-PR raise.
  - **GREEN:** add the sentence adjacent to I-1's block.
  - **Tier marks:** none — fact-check instrument only.
  - **Instrument:** bounded read/grep matching SC-4.
  - **Guard:** unchanged authorization-vocabulary text; addition-only insertion.
- **I-3** — test-suite gate + verify gate.
  - **Deliverable:** floor sentences: PR creation blocked while the full test
    suite has not run green this session with captured output, red output
    blocking until every failure is remediated or dispositioned via a filed fix
    issue (SC-8); and PR creation blocked while the fresh-context verify PASS
    is not recorded against the issue's spec — the scope statement on the
    short path (SC-9).
  - **RED:** no floor sentence binds creation to a green suite or a recorded
    verify PASS.
  - **GREEN:** add the two sentences adjacent to I-1/I-2's block.
  - **Tier marks:** none — fact-check instrument only.
  - **Instrument:** bounded read/grep matching SC-8/SC-9.
  - **Guard:** unchanged build-tooling exclusivity bullet — insertion only.
- **I-4** — body contract + post-create observation duty.
  - **Deliverable:** floor sentences: the PR body carries the §4 contract
    sections — closing lines at the top, `## Summary`, `## Evidence`,
    `## Submodule bump` exactly when the PR carries pointer bumps, and
    `## Provenance` (SC-10); and after the create command succeeds the filing
    agent polls the filed PR's merge state and reports the observed state to
    the developer (SC-11).
  - **RED:** no floor sentence names the body sections or the post-create
    observation duty.
  - **GREEN:** add the two sentences adjacent to the preceding gates.
  - **Tier marks:** none — fact-check instrument only.
  - **Instrument:** bounded read/grep matching SC-10/SC-11.
  - **Guard:** unchanged floor text; addition-only insertion.
- **I-5** — preservation sweep.
  - **Deliverable:** none (verification outcome recorded in the PR body's
    Evidence section).
  - **RED:** the diff against trunk `bb0bebf62`, limited to the floor file(s),
    contains a non-addition hunk, or the full diff contains a file under
    `skills/`, `guidelines/`, `hooks/`, `tools/`, `reference/`, or added text
    carrying incident dates/PR numbers/repository names (SC-5/6/7 failing).
  - **GREEN:** the diff is exactly the four sentences' additions in `floor.md`
    and nothing else; the added text carries no incident references.
  - **Tier marks:** none — fact-check instrument only.
  - **Instrument:** `git diff bb0bebf62..HEAD --` inspection: hunks, changed
    files, added-text read (SC-5, SC-6, SC-7).
  - **Guard:** this item is the guard; it preserves spec R-5 verbatim.

## 4. Dependency order

I-1 → I-2 → I-3 → I-4 → I-5. The gates' sentences share one floor
insertion region, so each earlier item fixes neighboring text and reduces the
later items' conflict surface; I-5 runs last because its diff checks close
over every preceding item's committed text. No item's RED depends on a later
item.

## 5. Deferrals

- Sentence wording within each SC's stated conditions — the spec's SC
  instruments state the conditions; composing them into floor prose is the
  implementing judgment, checked by the SC instruments. No route deferral:
  the check closes in this cycle (reviewer judgment at the verify dispatch).
- No other deferred decisions.

## 6. Traceability

| Item | SC(s) |
|------|-------|
| I-1 | SC-1, SC-2, SC-3 |
| I-2 | SC-4 |
| I-3 | SC-8, SC-9 |
| I-4 | SC-10, SC-11 |
| I-5 | SC-5, SC-6, SC-7 |

All eleven SCs covered; no orphan items.

## 7. Verification summary

Every item verifies through fact checks (bounded reads/greps at item time;
SC-5/6/7 through `git diff` inspection at cycle end). No authored tests exist
— the deliverable is prose in a markdown instruction floor, with no
executable surface. Failure modes the instruments do not observe: semantic
wording defects inside SC-conforming sentences and unintended meaning shifts
in neighboring text — caught by reviewer judgment at the plan validation
dispatch and the fresh-context verify dispatch; both are recorded dispatches
in this cycle.
