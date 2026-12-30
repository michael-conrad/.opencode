<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, .opencode#2918 plan stage; derives from spec at .issues/2918/spec.md (validation: PASS, cycle 2, 2026-12-30); plan validation cycle 1 FAIL remediated: per-SC item decomposition, I-5 GREEN count corrected -->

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

All items edit the same single file, `floor.md`; each item adds one
addition-only sentence (I-9 checks the diff). The instrument class is a fact
check — a bounded grep/read of `floor.md` after the item's edit; no tests are
authored anywhere in this plan (the change is prose in a markdown instruction
surface).

- **I-1** — submodule-PR ordering (SC-1).
  - **Deliverable:** one floor sentence, independent of card loading, stating
    parent-repo PR creation is blocked while any registered submodule PR is
    filed and unmerged, with the platform-CLI pending-PR check as its
    fact-decidable condition.
  - **RED:** `grep` over `floor.md` for the unmerged-submodule-PR block
    condition finds no floor sentence binding it independent of card loading.
  - **GREEN:** add the sentence to the floor's Authorization-vocabulary
    vicinity.
  - **Tier marks:** none — fact-check instrument only.
  - **Instrument:** bounded read/grep of `floor.md` matching SC-1.
  - **Guard:** neighboring floor rules — the edit inserts an addition-only
    sentence near the existing Human-only-merge-boundary sentence without
    touching any existing line (I-9 verifies).
- **I-2** — tag-pushed gate (SC-2).
  - **Deliverable:** one floor sentence, independent of card loading, stating
    PR creation carrying a submodule pointer bump is blocked until each
    recorded SHA's hash-permanence tag — commit or peel equal to the SHA — is
    verifiably on the submodule's remote (one `git ls-remote --tags`
    invocation).
  - **RED:** no floor sentence binds creation to tag-pushed pointer SHAs.
  - **GREEN:** add the sentence adjacent to I-1's.
  - **Tier marks:** none — fact-check instrument only.
  - **Instrument:** bounded read/grep matching SC-2.
  - **Guard:** neighboring floor text — addition-only insertion (I-9 verifies).
- **I-3** — pointer-only prohibition (SC-3).
  - **Deliverable:** one floor sentence, independent of card loading, stating a
    parent-repo PR whose diff is exactly gitlink changes is forbidden, with the
    release-PR exemption preserved.
  - **RED:** no floor sentence forbids the exactly-gitlink parent PR diff.
  - **GREEN:** add the sentence adjacent to I-2's.
  - **Tier marks:** none — fact-check instrument only.
  - **Instrument:** bounded read/grep matching SC-3.
  - **Guard:** neighboring floor text — addition-only insertion (I-9 verifies).
- **I-4** — second-PR raise (SC-4).
  - **Deliverable:** one floor sentence, independent of card loading, stating
    PR creation in a repository other than the one the authorization named, or
    a second PR for one authorization scope, without a recorded developer
    statement naming head, base, and sequencing, blocks creation pending the
    raise.
  - **RED:** no floor sentence names the cross-repo/second-PR raise.
  - **GREEN:** add the sentence adjacent to I-3's.
  - **Tier marks:** none — fact-check instrument only.
  - **Instrument:** bounded read/grep matching SC-4.
  - **Guard:** unchanged authorization-vocabulary text — addition-only
    insertion (I-9 verifies).
- **I-5** — test-suite gate (SC-8).
  - **Deliverable:** one floor sentence, independent of card loading, stating
    PR creation is blocked while the full test suite has not run green this
    session with captured output — red output blocking until every failure is
    remediated or dispositioned via a filed fix issue.
  - **RED:** no floor sentence binds creation to a green suite run.
  - **GREEN:** add the sentence adjacent to I-4's.
  - **Tier marks:** none — fact-check instrument only.
  - **Instrument:** bounded read/grep matching SC-8.
  - **Guard:** unchanged build-tooling exclusivity bullet — insertion only
    (I-9 verifies).
- **I-6** — verify gate (SC-9).
  - **Deliverable:** one floor sentence, independent of card loading, stating
    PR creation is blocked while the fresh-context verify PASS is not recorded
    against the issue's spec — the scope statement on the short path.
  - **RED:** no floor sentence binds creation to a recorded verify PASS.
  - **GREEN:** add the sentence adjacent to I-5's.
  - **Tier marks:** none — fact-check instrument only.
  - **Instrument:** bounded read/grep matching SC-9.
  - **Guard:** unchanged floor text — addition-only insertion (I-9 verifies).
- **I-7** — body contract (SC-10).
  - **Deliverable:** one floor sentence, independent of card loading, stating
    the PR body carries the §4 contract sections — closing lines at the top,
    `## Summary`, `## Evidence`, `## Submodule bump` exactly when the PR
    carries pointer bumps, and `## Provenance`.
  - **RED:** no floor sentence names the body-contract sections.
  - **GREEN:** add the sentence adjacent to I-6's.
  - **Tier marks:** none — fact-check instrument only.
  - **Instrument:** bounded read/grep matching SC-10.
  - **Guard:** unchanged floor text — addition-only insertion (I-9 verifies).
- **I-8** — post-create observation duty (SC-11).
  - **Deliverable:** one floor sentence, independent of card loading, stating
    after the create command succeeds the filing agent polls the filed PR's
    merge state and reports the observed state to the developer.
  - **RED:** no floor sentence names the post-create observation duty.
  - **GREEN:** add the sentence adjacent to I-7's.
  - **Tier marks:** none — fact-check instrument only.
  - **Instrument:** bounded read/grep matching SC-11.
  - **Guard:** unchanged floor text — addition-only insertion (I-9 verifies).
- **I-9** — preservation sweep.
  - **Deliverable:** none (verification outcome recorded in the PR body's
    Evidence section).
  - **RED:** the diff against trunk `bb0bebf62`, limited to the floor file(s),
    contains a non-addition hunk, or the full diff contains a file under
    `skills/`, `guidelines/`, `hooks/`, `tools/`, `reference/`, or added text
    carrying incident dates/PR numbers/repository names (SC-5/6/7 failing).
  - **GREEN:** the additions are exactly the eight gate sentences of I-1
    through I-8 in `floor.md` and nothing else; no pre-existing floor line is
    modified or deleted; the added text carries no incident references.
  - **Tier marks:** none — fact-check instrument only.
  - **Instrument:** `git diff bb0bebf62..HEAD --` inspection: hunks, changed
    files, added-text read (SC-5, SC-6, SC-7).
  - **Guard:** this item is the guard; it preserves spec R-5 verbatim.

## 4. Dependency order

I-1 → I-2 → I-3 → I-4 → I-5 → I-6 → I-7 → I-8 → I-9. The sentences share one
floor insertion region and one contiguous always-bound block, so each earlier
item fixes neighboring text and the later sentences compose onto it (the
shared-placement dependency); I-9 runs last because its diff checks close
over every preceding item's committed text. No item's RED or GREEN depends on
a later item.

## 5. Deferrals

- Sentence wording within each SC's stated conditions — the spec's SC
  instruments state the conditions; composing them into floor prose is the
  implementing judgment, checked by the SC instruments. No route deferral:
  the check closes in this cycle (reviewer judgment at the verify dispatch).
- No other deferred decisions.

## 6. Traceability

| Item | SC |
|------|----|
| I-1 | SC-1 |
| I-2 | SC-2 |
| I-3 | SC-3 |
| I-4 | SC-4 |
| I-5 | SC-8 |
| I-6 | SC-9 |
| I-7 | SC-10 |
| I-8 | SC-11 |
| I-9 | SC-5, SC-6, SC-7 |

All eleven SCs covered; no orphan items.

## 7. Verification summary

Every item verifies through fact checks (bounded reads/greps at item time;
SC-5/6/7 through `git diff` inspection at cycle end). No authored tests exist
— the deliverable is prose in a markdown instruction floor, with no
executable surface. Failure modes the instruments do not observe: semantic
wording defects inside SC-conforming sentences and unintended meaning shifts
in neighboring text — caught by reviewer judgment at the fresh-context verify
dispatch, a recorded dispatch in this cycle.
