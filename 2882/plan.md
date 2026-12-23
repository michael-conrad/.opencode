# Plan — .opencode#2882: dispatch prompts carry the browser-first posture

## Goal

Implement `.opencode#2882`'s spec: two targeted card amendments so research-class dispatch prompts carry the browser-first posture by named card. Item 1 adds the dispatch-binding sentence to the research card's browser-first paragraph; item 2 adds the posture-set extension to the dispatch-allocation card's routing-transfer rule; item 3 verifies branch content against R-4/R-5. Touches exactly `skills/research/SKILL.md` and `skills/dispatch-allocation/SKILL.md` in the `.opencode` deck checkout.

## Execution surface

Repository: `.opencode` (deck checkout in the parent tree, upstream `michael-conrad/.opencode`, SSH remote — writable, per the parent AGENTS.md condition). Branch: `feature/2882-dispatch-browser-first-naming`, cut from the verified trunk tip. Items act only on the two named skill files.

Boundary exclusions:
- `skills/playwright-cli/SKILL.md` — spec §2 names it not-amended; its posture matrix is not the defect target.
- Floor/always-injected files — R-4: no always-injected content; the binding is card-scoped.
- Any script or mechanism enforcement — the naming decision is intent-decidable (R-4).
- Every other provision of the two files — R-5; only the passages R-1/R-2 name change.

## Items

### Item 1 — Research card dispatch binding (SC-1)
- **Deliverable**: One binding sentence (plus its Read-form card references) inside the browser-first paragraph of `skills/research/SKILL.md`, stating: a research-class dispatch prompt names the research card and the playwright-cli card as the child's loaded research-surface discipline, in the Read form, over a browser-first posture with raw fetching reserved for clean JSON endpoints.
- **RED**: Bounded read of the browser-first paragraph (item ordering note: paragraph is bullet 2, `**Browser-first posture:**` through the routing-transfer sentence) finds no dispatch binding — no sentence requiring a research-class dispatch prompt to carry the two named cards; the incident prompts naming no card conform.
- **GREEN**: Insert the R-1 binding into that paragraph, keeping it to its sentence(s) as specified; the existing carve-out ("Direct API calls remain appropriate for clean JSON endpoints") and existing routing-transfer sentence remain verbatim.
- **Tier marks**: no authored tests; instrument class = fact check (content read).
- **Instrument**: Bounded read of the paragraph verifying the two named-card Read-form references and the binding language are present (SC-1's content check).
- **Guard**: Existing paragraph behavior at risk — the clean-JSON carve-out and the routing-transfer sentence; the guard is the bounded read confirming both remain verbatim after the edit (SC-3's research-half absence check folds here: the only raw-fetch content in the passage is the carve-out).

### Item 2 — Routing-transfer posture-set extension (SC-2)
- **Deliverable**: One extension sentence in the `## Routing transfer` section of `skills/dispatch-allocation/SKILL.md`: the prompt's named-card set includes the owning card of any mandated posture the dispatched work carries, with the browser-first → playwright-cli pairing stated as the standing example.
- **RED**: Bounded read of the routing-transfer section finds the naming rule scoped to governing-card discipline only — no sentence reaching a mandated posture's owning card; a dispatch whose work carries a mandated posture names no posture-owning card and conforms (incident shape (a)).
- **GREEN**: Add the extension sentence after the existing naming rule, keeping it to the one-sentence scope; the rest of the section (restatement prohibition, failure shapes, intent-decidable classification) stays verbatim.
- **Tier marks**: no authored tests; instrument class = fact check (content read).
- **Instrument**: Bounded read of the section verifying the named-card-set extension and the standing browser-first → playwright-cli example (SC-2's content check).
- **Guard**: Existing rule behavior at risk — the restatement prohibition and the intent-decidable classification; the guard is the bounded read confirming the section outside the added sentence is unchanged (SC-3's allocation-half check: no fetch instruction enters this passage at all).

### Item 3 — Whole-branch content audit (SC-4, R-4/R-5 absence evidence)
- **Deliverable**: Executed instrument output: repo-wide `git status`/`git diff` of the implementing branch plus the two added passages' bounded reads, checked against R-1/R-2's specified sentences.
- **RED**: Items 1–2 are committed to the branch, but the branch's accumulated diff contains content beyond what R-1/R-2 specify, or names a file outside the two named ones — the audit fails. (`main...HEAD` shows nothing while Items 1–2 are uncommitted, so the RED's precondition is Items 1–2 committed; the working-tree state is clean when the commit is made.)
- **GREEN**: No edit item — this item records the audit verdict; any finding (extra file, out-of-passage change, R-4 conjunct wording) returns to the owning item.
- **Tier marks**: no authored tests; instrument class = fact check (git diff + content read).
- **Instrument**: `git -C .opencode diff main...HEAD --stat` and full `--` diff naming exactly the two files; bounded read of both added passages checking the added content is exactly R-1/R-2's content — no completion-economy language, no mechanism-enforcement wording, no dispatch-gate boilerplate.
- **Guard**: The entire remainder of both files; the guard is the diff showing those regions unchanged.

## Dependency order

Item 1 → item 2 → item 3. Item 2 is independent in content but sequenced after item 1 so item 3's branch audit runs once, over both finalized passages; item 3 runs only after both prior items are committed — its RED's `main...HEAD` precondition is that commit state. No cycles.

## Deferrals

No deferred decisions — the spec's §9 edge-case resolutions bind the wording choices; no material choice is left open.

## Traceability

| Item | SC(s) |
|------|-------|
| 1 | SC-1, SC-3 |
| 2 | SC-2, SC-3 |
| 3 | SC-4 (R-4, R-5) |

## Verification summary

All items verify through fact checks (bounded reads) and one git-diff audit; no authored tests exist — the deliverable is deck prose with no runtime surface (spec §4). Cycle-time runs: the three instruments executed on the implementing branch. PR-check: none beyond the recorded instruments; no test tiers apply. Unobserved failure modes and their routes: doctrinal-shape defects in the added prose (a sentence that subtly mandates a browser launch or overloads the naming) — caught by reviewer judgment at the fresh-context validation dispatch and the cycle's verify card; silent collateral edits outside the passages — caught by item 3's git-diff audit. No failure mode the change risks is left unaccounted.

## Status boundary

No STATUS fields or completion markers in this body; implementation state lives in the pipeline.
