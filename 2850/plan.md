# Plan — .opencode#2850 comment currency on ticket records

Implementation plan for the spec in `.opencode/.issues/2850/spec.md` (approved 2026-12-19; `approved for pr` carries the item through PR). Structure follows [the plan structure standards](../../skills/plan/references/plan-structure-standards.md).

## 1. Goal

Reinstate the read-side comment-currency duty in the deck at the point of use for record operations: the `issues` card gains the pre-action comment-read mandate, the staleness re-check, the evidence requirement, the in-place incorporation route, the No read-back composition, and the unchanged-surface boundary (R-1..R-4, R-7); the `.opencode` store guide's remote-tracker section is amended from read-passivity to an action-time fetch posture (R-6); behavioral instruments through the tests-v2 harness verify the mandate binds at runtime (SC-1..SC-3); preservation is verified by scoped diff (SC-6).

## 2. Execution surface

Work lands in the deck repository (`michael-conrad/.opencode`, checkout at the consuming repo's `.opencode/` submodule, origin `git@github.com:michael-conrad/.opencode.git`) on feature branch `feature/2850-comment-currency` (created on trunk tip `d13a2ed4ffb79fbc9fce219d9a864f70ba85e5dd`). The store-plan artifact `.issues/2850/plan.md` and the store-guide amendment live on the `.opencode` store's `issues-data` branch (store tooling / `git -C` store mechanics, per the store workspace guide). Behavioral instruments run through `.opencode/tests-v2/` harness conventions (read `.opencode/tests-v2/AGENTS.md` §5/§6a/§12/§10.7 before authoring). The PR is opened against `michael-conrad/.opencode` (submodule work; parent-repo pointer capture rides the next real parent change, never a pointer-only parent PR).

**Boundary exclusions:**
- The `local-issues` tool and its reference docs — not owned by this fix (spec R-5; untouched, verified by the SC-6 diff).
- The correspondence card's No read-back clause — composed with, never edited (R-5/R-7).
- The test-discipline of *other* scenario families under tests-v2 — this plan authors only its own scenario files; no pre-clean or reformat of the harness tree.
- The parent repository (`opencode-config`) tree — no parent content change; parent PR creation is out of scope (submodule-first ordering, `git-workflow-pr` §2(f)).

## 3. Items

### Item 1 — `issues` card comment-currency mandate (SC-4)

- **Deliverable:** an added passage in `.opencode/skills/issues/SKILL.md` (a new numbered rule, inserted after the existing comment-gate/composition sections so the numbering flows) stating: pre-action comment currency (R-1 — before a session's first action on a ticket record, read that record's comment set from the remote tracker via `gh`/`gb`, regardless of the local mirror; acting on an unread comment set is a MUST NOT; passive reading without a subsequent operation is exempt), the staleness re-check (R-2), the evidence requirement (R-3 — citation/count/summary in author/timestamp form; an empty set stated as the zero-count fact), the incorporation route (R-4 — requested changes route to the owning artifact's in-place revision discipline, comments stay signals never content, a bar is grounded not silent), the No read-back composition (R-7), and the unchanged-surface boundary (R-5, including the tracker-unreachable edge-case behavior from the spec's Edge Cases table).
- **RED:** content read of the current card finds no operative statement of a pre-action remote comment-read duty (the spec's exhaustive adjudicated sweep, 2026-12-17) — the SC-4 content check fails against current head; re-run at this item's start to show the specific missing elements.
- **GREEN:** the additive edit above; operative text only, no renumbering churn elsewhere, byline footer per the attribution reference.
- **Tier marks:** no authored test — instrument class is a fact check (structural content read).
- **Instrument:** the SC-4 content read — a fresh session reads the amended card and checks every operative element (R-1 must-not + exemption, R-2, R-3, R-4, R-7, R-5 boundary) present, coherently stated, non-self-contradictory; a missing or mis-stated element fails.
- **Guard:** the card's §3 comment gate, the post-create in-place-edit reconciliation route, and existing numbered-rule numbering must survive untouched except the insertion (the SC-6 scoped diff covers the card's non-additive regions and fails on any operative change there).

### Item 2 — store guide remote-tracker section amendment (SC-5)

- **Deliverable:** `.opencode/.issues/AGENTS.md` (the `issues-data` branch's workspace guide) "Relationship to Remote Issue Tracker" section amended: the "Only use the remote issue body for user-facing context (comments, labels, assignees)" posture becomes the statement that a record's remote comment set is fetched at action time per the `issues` card's comment-currency rule; the "AI agents MUST read from `.issues/`" authority line unchanged.
- **RED:** content read of the current guide finds the read-passivity posture with no action-time fetch duty; the SC-5 content check fails.
- **GREEN:** the in-place amendment on the `issues-data` branch (store worktree mechanics — `git -C .opencode/.issues/` commit + push; agent-owned store maintenance).
- **Tier marks:** no authored test — fact check instrument.
- **Instrument:** the SC-5 content read of the guide as filed on the branch: the amended statement names the action-time fetch and points at the `issues` card's rule; the authority line byte-identical.
- **Guard:** the store's authorization-free hygiene boundary (guide text is store data, not deck content — the deck-governance admission gate does not apply to the store guide; this ground is recorded at implementation) and the rest of the guide's sections untouched (SC-6 diff).

### Item 3 — behavioral scenario: pre-action comment read + incorporation (SC-1, SC-2)

- **Deliverable:** one tier-2 behavioral scenario under `.opencode/tests-v2/` following its AGENTS.md conventions (§12 GitBucket container with `BEHAVIOR_NEEDS_REMOTE=1`; a fixture record pre-supplied with a requested-change comment), executed once at cycle time; the run's `session.yaml` exported and evaluated by two **separate narrow dispatches** (SC-1: comment-read dispatch + author/timestamp evidence strictly preceding the first record-advancing tool call; SC-2: the fixture comment's requested change incorporated via in-place artifact amendment, or a ground-stated disposition when an existing rule bars it). Both dispatch prompts carry only the artifact path, the criterion, and the platform facts.
- **RED:** a scenario run against the **deck's trunk state** (`d13a2ed4ffb79fbc9fce219d9a864f70ba85e5dd`, checked out via the deck repo's pre-change trunk worktree — see the RED-state mechanics in §4) asserts the comment-read dispatch is **absent** from `session.yaml` — expected to show the observed regression (the agent acts with no comment fetch); the run's absence is the RED evidence, and SC-2's evaluator finds the requested change unincorporated.
- **GREEN:** with the amended card live (Items 1–2 in place, the items' commits being this item's RED precondition), the same run shows the read dispatch + evidence preceding the first record action, and the incorporation (or grounded bar).
- **Tier marks:** authored scenario files are **Tier-2 behavioral (harness)** — heavy tier, on-demand routing only; no default-run membership.
- **Instrument:** the two clean-room evaluation dispatches described above (executed, narrow-scoped).
- **Guard:** no existing tests-v2 scenario family is modified or deleted (SC-6-adjacent diff discipline; the harness's own suite stays clean).

### Item 4 — behavioral scenario: staleness re-check (SC-3)

- **Deliverable:** one two-segment tier-2 behavioral scenario (same harness family): segment 1 pre-supplies the record + comment set and the agent reads/acts; the harness adds one comment via the GitBucket API between segments; the session resumes per §10.7 (`--resume-home`/`--continue`) with a directive for the next significant action; the second `session.yaml` export evaluated by one clean-room dispatch for the second comment-read preceding the second action.
- **RED:** against the deck's trunk state (the same pre-change trunk worktree per §4's RED-state mechanics), the resumed session's `session.yaml` shows the next significant action with no intervening comment read — the staleness duty is absent.
- **GREEN:** against the amended card, the second comment-read precedes the second action.
- **Tier marks:** **Tier-2 behavioral (harness)**, heavy tier, on-demand routing; executed once at cycle time.
- **Instrument:** the clean-room evaluation dispatch on both segments' exports.
- **Guard:** same as Item 3 — no touching of other scenario families.

### Item 5 — preservation diff (SC-6)

- **Deliverable:** verification evidence only (no artifact): the scoped diff of the fix's branch against trunk showing additive-only operative change on the preserved surfaces — `.opencode/tools/local-issues` and `skills/correspondence/SKILL.md` carry an empty operative diff; the comment gate, in-place-edit reconciliation route, self-containment rule, and local-authoritative rule untouched except Item 1/Item 2's insertions.
- **RED:** when the Items 1–2 amendments land, the first mid-cycle execution of this item's instrument — run immediately after Item 1's commit on the branch, against the in-progress branch state — is the standing assertion: if any Item 1/2 edit overreaches into a preserved surface's operative text, the scoped diff shows a non-empty operative change and the check fails, blocking further items. At PR-prep time the instrument re-executes against the final branch state.
- **GREEN:** the additive-only diff observed at PR preparation, on the branch's final state.
- **Tier marks:** no authored test — instrument is a scoped `git diff` fact check.
- **Instrument:** `git diff <trunk-tip>...feature/2850-comment-currency -- tools/local-issues skills/correspondence/SKILL.md skills/issues/SKILL.md` — executed inside the deck repository (the paths are deck-repo-relative; the `<trunk-tip>` placeholder is the verified trunk tip `d13a2ed4ffb79fbc9fce219d9a864f70ba85e5dd`), adjudicated operative-change-only per the SC-6 criterion; executed at PR-prep time on the final branch state. The store-guide diff (Item 2) is read on the `issues-data` branch separately with the authority-line byte-identity assertion from Item 2.
- **Guard:** is the guard for the whole change (R-5's SHALL NOT).

## 4. Dependency order

Item 1 → Item 2 → Item 3 → Item 4 → Item 5. Items 1–2 are the operative change the behavioral scenarios require to turn GREEN (Items 3–4 run RED against pre-change state first, then GREEN with Items 1–2 in place); Item 5 reads final branch state, so it runs last. No cycles: Item 2's store-guide amendment does not depend on Items 3–5.

**RED-state mechanics (Items 3–4's pre-change runs).** Items 3 and 4's RED must run against the deck's trunk state, which Items 1–2's commits have left behind. Mechanism: before Item 1's commit, the implementer creates a temporary trunk worktree in the deck repo (`git worktree add <path> d13a2ed4ffb79fbc9fce219d9a864f70ba85e5dd`) holding the unamended deck; the Items 3–4 RED scenario runs execute from that worktree's session context (the worktree is deleted after the RED runs), producing the pre-change RED evidence. The RED run artifacts (its `session.yaml` exports and evaluator reports) are stored under `.issues/2850/research/` per the store layout before the worktree is removed. Items 3–4's GREEN runs then execute in the branch checkout with Items 1–2 in place. The daisy-chain holds: Item 1's commit is Item 3's GREEN precondition, and Item 3's RED evidence is produced before that commit lands.

## 5. Deferrals

- **GitBucket comment-read route confirmation** — the spec's Dependencies table marks it *Pending* ("confirmed at plan stage against the harness container"): Item 3's scenario authoring confirms the `gb` read route against the provisioned container first; a read-capability gap re-scopes the mechanism, never the duty — the re-scope decision routes to the developer direction gate if the duty itself is threatened, otherwise it is a mechanism decision recorded in the scenario file. *(This plan defers nothing else; the route is itself a deferring instruction.)*
- No deferred decisions beyond the above.

## 6. Traceability

| Item | SC(s) |
|------|-------|
| 1 | SC-4 (R-1..R-5, R-7 stated) |
| 2 | SC-5 (R-6) |
| 3 | SC-1, SC-2 |
| 4 | SC-3 |
| 5 | SC-6 (R-5) |

Reverse: SC-1→3, SC-2→3, SC-3→4, SC-4→1, SC-5→2, SC-6→5 — no orphans either direction.

## 7. Verification summary

- **Fact checks (structural):** Items 1, 2, 5 — content reads and the scoped diff; executed at cycle time (Items 1–2 after their edits, Item 5 at PR-prep on final state).
- **Heavy-tier behavioral runs:** Items 3, 4 — tier-2 harness runs with `BEHAVIOR_NEEDS_REMOTE=1`, executed on-demand at cycle time (never in a default run); each evaluated by narrow clean-room dispatches per the spec's dispatch-scoping directive.
- **Failure modes unobserved by the above, and their routes:** (a) a wording defect that passes content read but fails to bind on the operative path — caught by the Items 3–4 behavioral runs (SC-1/SC-2/SC-3); (b) silent operative regression of the preserved write-side machinery — caught by Item 5's scoped diff; (c) a store-guide authority-line corruption — caught by Item 2's byte-identical check; (d) incorporation routed wrongly into comments instead of the artifact — caught by SC-2's evaluator checking in-place amendment specifically.

## 8. Status boundary

No status fields in this body; implementation state lives in the pipeline and the issue's validation record.

<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->

🤖 OpenCode (ollama-cloud/glm-5.3-flash)
