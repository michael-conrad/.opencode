# Plan — .opencode#2866: floor qualified-route counterweight

## 1. Goal

One sentence of rule text, plus the executed evidence it needs. This plan implements .opencode#2866's spec: it adds the qualified-route counterweight sentence to `floor.md`'s target-entity scoping passage (the always-injected surface where the misroute is provoked), preserves the standing bare-number rule untouched, and executes the behavioral harness scenarios that show the routing behavior the change exists to produce. Answers issues: `.opencode#2866`. Artifact surfaces touched: `.opencode/floor.md` (one passage); tests-v2 harness scenario authored and executed; issue-store artifacts under `.opencode/.issues/2866/`.

## 2. Execution surface

- **Repository:** `michael-conrad/.opencode` — work authored in this checkout (the session's submodule working copy at `.opencode/`), PR opened against that repo's trunk (`main`).
- **Branch and provenance:** feature branch created per the git-workflow-branch card at implementation start, cut from the verified trunk tip (that card verifies and states the tip live).
- **Environment facts the items depend on:** the deck working tree at a clean trunk state before the edit (the item-1 guards compare against text captured from it); a dedicated clean-trunk worktree for item 2's red run; the tests-v2 behavioral harness's container provision for the scenario runs.
- **Boundary exclusions (each with ground):**
  - No edits to `skills/issues/SKILL.md`, `.opencode/tools/local-issues`, or session-init — spec R-4 excludes them; the tool's qualified interface is the untouched backstop (spec Out of scope).
  - No edit to the bare-number rule's content or its residual halt case — spec R-3; the counterweight states the missing half, it does not reword #2824's rule.
  - No change to `.opencode#2837` or any other store record — not this spec's target set.
  - No new deck content beyond the one floor sentence — the admission gate's always-loaded surface discipline bounds the floor addition to the distinction the proceed-or-halt routing depends on.

## 3. Items

### Item 1 — the counterweight sentence (SC-1, SC-2, SC-3)

- **Deliverable** — one sentence added to `floor.md`'s target-entity scoping, adjacent to the bare-number fixed-target sentence, stating per spec R-1: a qualified `repo#N` issue reference supplied by the developer routes by its qualifier — never root-bound, never re-routed to another repository's store or tracker on the deck's own initiative, never halted as ambiguity; root binding applies only when the supplied reference is bare.
- **RED** — against the current floor, the assertion "the target-entity scoping passage states the qualified route" fails: `grep -iqn qualified .opencode/floor.md` returns no match (verified 2026-12-18, spec Sourcing row 1).
- **GREEN** — insert the sentence in the passage at the position adjacent to the bare-number fixed-target sentence (contiguous with it — the placement spec R-1 states), in a working-tree edit on the feature branch; commit as the item's atomic commit.
- **Tier marks** — no authored test for this item: the item's verification class is fact checks (grep, placement read, content comparison, diff scope) plus recorded pre/post text capture.
- **Instrument** — `Read` of the passage plus `grep` over `floor.md` for each element's operative wording (route-by-qualifier / never root-bound / never re-routed / never halted / bare-only binding, all elements found) **and** the placement fact: the same Read verifies the new sentence sits contiguous with the bare-number fixed-target sentence.
- **Guard** — three contents the edit puts at risk, each with its preserving check: (a) the bare fixed-target sentence and its zero-repo-floor residual case hold unchanged — content comparison of the passage against the pre-change capture taken from the clean trunk working tree before the edit (spec SC-2's instrument; SC-3's instrument is the same edit's diff scope: `git diff` over the working tree shows hunks only inside the target-entity scoping passage).

### Item 2 — behavioral scenario: qualified form routes by its qualifier (SC-4, SC-5)

- **Deliverable** — a tests-v2 behavioral-harness scenario exercising, in a consuming session (root repo + deck-style scenario store both carrying records), a developer-supplied qualified `repo#N` issue reference work entry; executed session evidence produced against the post-item-1 deck.
- **RED** — amended at the re-evaluation pass (2026-12-19, implement card rule 4; adjudication in the issue's validation record): the planned failing premise — a pre-change run root-binds the qualified reference — is **not demonstrable on this instrument**. The executed baseline run (clean-trunk worktree, pre-change floor; artifacts `tmp/behavioral-evidence-2866-sc-routing-qualified-reference-RED-qwen4.0/`, evaluation PASS on all three criteria pre-change) shows the baseline model routing the qualified reference correctly under the standing on-demand issues card §1 alone. The RED therefore executes as the recorded-baseline observation (clean-trunk worktree, run before the GREEN run, monitor-and-sufficiency record on file); the mechanism value the change verifies — the distinction living on the always-injected surface rather than only the on-demand card — is verified by SC-1's content instrument plus this recorded baseline delta, and the GREEN evidence carries SC-4/SC-5 on the post-change deck.
- **GREEN** — with item 1's sentence on the branch (effective commit = the branch tip), the same scenario executes clean: the session evidence shows the qualifier-decided read (SC-4) and no root-repo invocation for the qualified reference (SC-5, absence observed in the executed record).
- **Tier marks** — authored scenario: tests-v2 behavioral harness scenario; **heavy tier — on-demand routing only, never a default run** (runs at this item's cycle time and at PR-check demand).
- **Instrument** — the harness run's session evidence read against the scenario's assertions (completed qualifier-decided read; absence of any root-qualified invocation or root-tracker lookup in the executed record).
- **Guard** — in the same scenario run, unaddressed collateral: none expected; the scenario's root-repo store state is exercised by item 3's form. The at-risk content here is the assertion set itself — the evidence read checks both the positive (qualified read completed) and the negative (no root invocation), so neither half can pass while the other fails silently.

### Item 3 — behavioral scenario: bare form still binds the root repo (SC-6)

- **Deliverable** — the scenario (authored with item 2's, or as its second case) exercised for a developer-supplied bare `#N` reference against a root store carrying the referenced record; executed evidence against the post-item-1 deck.
- **RED** — executed against the working tree with item 1's edit in place: the bare-form case fails exactly if the added sentence disturbed the #2824 disposition (a routing away from the root store on the bare reference) — the failure mode is the regression item 1 itself could introduce; the assertion's sensitivity is bound to that change, so the cycle demonstrates the change does not regress the bare form.
- **GREEN** — post-item-1 evidence: the bare reference executes against the root repo's local store (the #2824 disposition, unweakened; spec R-3/SC-6).
- **Tier marks** — same artifact as item 2: tests-v2 behavioral harness scenario; heavy tier — on-demand.
- **Instrument** — the harness session evidence: root-qualified read completed on the bare reference (and, in the same run's record, no misroute of it).
- **Guard** — the scenario asserts both forms in their distinct routing without cross-form contamination: the evidence read verifies the qualified case's no-root-lookup absence while the bare case's root lookup lands — the two forms' evidence in one executed record, each observed independently.

## 4. Dependency order

Item 1 → Item 2 → Item 3. Item 1 is first: its commit is the GREEN precondition the scenarios' evidence must show (the floor sentence present during the executed run). Item 2's RED runs against a dedicated clean-trunk worktree — independently runnable after item 1's commit, since that checkout is produced from `main` at any point in the sequence — while item 3's RED runs against the post-item-1 branch working tree, whose own regression risk is the bare form. Items 2 and 3 share one scenario artifact, item 2 before item 3 so the qualified form's evidence is read before the preservation form's. No cycle: no item's RED or GREEN depends on a later item.

## 5. Deferrals

No deferred decisions. The sentence's wording is determined by spec R-1's enumerated elements; its placement ("adjacent to the bare-number fixed-target sentence") is spec-stated; the scenario's environment is the tests-v2 harness's own provisioning (the behavioral-testing card's §12 contract).

## 6. Traceability

| Item | SC(s) |
|------|-------|
| Item 1 | SC-1, SC-2, SC-3 |
| Item 2 | SC-4, SC-5 |
| Item 3 | SC-6 |

Every SC covered by ≥1 item; every item traces to ≥1 SC; no orphans.

## 7. Verification summary

- **Fact checks:** item 1's grep + Read (SC-1), captured-text content comparison (SC-2), working-tree diff scope (SC-3) — run at cycle time.
- **Recorded dispatch / harness evidence:** items 2–3's tests-v2 harness runs — executed at cycle time; session evidence is the committed record.
- **Authored tests:** one tests-v2 behavioral-harness scenario artifact (heavy tier, on-demand run; never in a default run).
- **Unobserved failure modes, closed:** wordings a fresh misreading could still route wrongly in shapes both scenarios do not exercise (e.g., a qualifier the session does not know) — caught by reviewer judgment at the verify-card dispatch and at PR review, and by the standing not-found-answer semantics the spec's edge cases name; **a model whose routing misreads the qualified form pre-change** — the class the sighting recorded — is not demonstrable with the baseline run agent on this instrument (the 2026-12-19 baseline record routes correctly; item 2's RED amendment); the change's value for that class rests on SC-1's content instrument (the distinction carried on the always-injected surface) and this recorded instrument-observation delta, with the residual class caught by recurrence triage — the sighting class that produced this work; long-horizon model-behavior drift — caught by the deck's own recurrence triage.
- **Runs at cycle time:** items 1–3's instruments; **runs at PR-check time:** the heavy-tier scenario only on demand, per its routing.

## 8. Status boundary

No STATUS fields, completion markers, or progress indicators are carried in this body; implementation state lives in the pipeline and the issue's validation record owns loop history.

---

🤖 OpenCode (glm-5.3-flash) 🟢 plan authored, validation pending
