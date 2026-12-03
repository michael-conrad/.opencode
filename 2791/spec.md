<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: authored from the #2791 bug-report record via the issues card's work-entry conversion (.opencode#2707); triage freshness gate ran 2026-12-02 -->

# [SPEC-FIX] deck: an explicit filing directive carries publication — publishing-flow confirmation gates serve undecided content

## 1. Intent and Executive Summary

**Problem Statement** — When the developer explicitly directs the agent to file a bug report, the flow stalls: the agent drafts the report and then holds publication pending its own content-confirmation round-trip, re-asking for what the directive already carries. On 2026-11-30 three successive filing directives each produced a draft plus a confirmation request, and the tracker received nothing until a third complaint ("i have told you more than once to file the bug reports") named the stalling itself.

**Root Cause / Motivation** — The operative gate lives in opencode's platform-bundled `report` skill, not in any deck card. Its step 4 reads (extracted from the vendored opencode binary, 2026-12-02): "Publish it with GitHub CLI after the user confirms the title and body. Do not publish an issue without user confirmation." The wording is unconditional — it does not distinguish an explicit filing directive, which already carries publication authorization including the drafted content, from genuinely undecided content — so the built-in gate and the deck's work-card rule conflict, and the gate won twice across two successive directives. The violated deck rule exists today — the work card's rule 1 (heading "No ceremony, and no waived stage."), quoting the rule's own sentence: "The agent performs no evidence hunt, archaeology, or card load the developer's instruction already satisfied, and the agent does not re-ask for what the instruction carries" (`skills/work/SKILL.md` at trunk tip e81b80a5) — so the defect is the missing precedence statement: the deck nowhere says an explicit directive satisfies a built-in confirmation gate. The fix is needed now because every filing directive remains exposed to the same stall.

**Approach Chosen** — Amend the work card's rule-1 no-ceremony paragraph in place: it gains the directive-carries-publication clarification (the explicit filing directive carries publication authorization including drafted content — draft and publish in the same workflow, URL reported after), the built-in-gate precedence statement (platform-bundled confirmation gates serve undecided content and do not override the no-re-ask rule for directive-carried content), and the revision-iteration statement (a content-revision statement is applied by iterating the draft before the filing completes).

**Alternatives Considered & Why Discarded** — (1) A floor-level precedence clause covering all built-in skill instruction conflicts: discarded — broader blast radius than the stated problem (the floor governs every session, not publishing flows) and it splits the single-sourced rule the work card already owns. (2) Fixing the platform's gate wording upstream (the opencode project's own tracker): discarded as this spec's fix — the deck cannot depend on upstream timing and needs the precedence statement regardless of what the platform wording says; it may be filed separately later at the developer's direction. (3) Amending the `issues` card's creation flow instead: discarded — the deck's own creation flow carries no confirmation gate and files directly; inserting filing-directive text there would duplicate the work card's rule.

**Key Design Decisions** — (1) The precedence statement is written at the class level ("platform-bundled confirmation-gate instructions serve undecided content"), with the report flow's wording named only as the witnessed instance — tradeoff: slightly more abstract wording, a rule that stays valid under any upstream gate rewording. (2) The clarification lands inside the rule the gate overrode (work card rule 1), keeping single-sourcing — tradeoff: none material. (3) The gate's legitimate use for undecided content is preserved, not removed — tradeoff: one more criterion, and the protection of the genuinely-undecided flow the deck's decision-loop rules rely on.

**User Intent / Original Prompt** — The developer statements and observed failures quoted verbatim from the #2791 record's filed state on the issues-data store branch — store commit `d36cf0d81`, 2026-12-01 (`git -C .opencode/.issues show d36cf0d81:2791/issue.yaml`), the checkable source. The 2026-12-02 conversion rewrote the record body in place (store commit `036cd229d`) into the governing spec, superseding the filed bug-report text:

- 2026-11-30, first directive: "this is a deck regression about speed vs accuracy. file a bug report with .opencode/ for triage by the other repo."
- 2026-11-30, second filing directive: a second regression report ("the pull-only issues-data regression"), which the agent drafted and then held — "Two drafts now wait your confirm … Say the word".
- 2026-11-30, third directive: "additional regression to file a bug report on: i have told you more than once to file the bug reports".
- 2026-11-30, expected behavior as stated: "An explicit 'file the bug report' directive carries the publication authorization, including content; the report flow drafts and publishes in the same workflow, reporting the URL after. Confirmation gates serve undecided content, not directives that already decide it."
- 2026-11-30, triage question as stated: "whether the report flow's confirmation gate needs a directive-carries-confirmation clarification (a bare 'file' publishes the drafted content; content-revision requests iterate before filing), and whether the gate's wording ('Do not publish an issue without user confirmation') is the operative defect."

**Session directive (2026-12-02, stated in the triage conversation — not part of the record body):** "triage .opencode#2791" — the directive opening this triage. Its executed triage verdict (work-entry conversion) located the operative gate in the platform-bundled report flow and confirmed the gate's wording as the operative defect.

## 2. Not Included

- Editing any platform or opencode-build surface (the bundled `report` skill, the vendored binary, opencode itself) — the deck does not own it; the fix states precedence over it.
- A `floor.md` precedence clause covering all built-in skill instruction conflicts — broader than the stated problem; the work card owns this rule.
- Changes to the `issues` card's creation flow — it carries no confirmation gate.
- Removing confirmation behavior for genuinely undecided content — preserved behavior, guarded by R-4 and SC-5.

## 3. Requirements

- **R-1** (directive carries publication) — The work card's rule-1 no-ceremony paragraph SHALL state that when the developer's instruction explicitly directs filing or publishing a report, the directive carries the publication authorization, including the drafted title and body content: the agent drafts and publishes in the same workflow, reports the resulting URL afterward, and inserts no content-confirmation request for content the directive already carries.
- **R-2** (built-in-gate precedence) — The work card SHALL state that platform-bundled (built-in) skill instructions carrying unconditional confirmation or publication gates — the report flow's "Do not publish an issue without user confirmation" is the witnessed instance — serve undecided content and do not override the no-re-ask rule for directive-carried content.
- **R-3** (revision iteration) — The work card SHALL state that a developer statement revising an unfiled report's drafted content is handled by iterating the draft — applying the stated revisions — before the filing completes.
- **R-4** (undecided-content gate preserved) — An unfiled report whose content the developer's instruction does not decide — no filing or publishing directive, or open content questions — SHALL remain unfiled pending the developer's confirmation of the drafted content.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | The work card's rule-1 no-ceremony paragraph carries the R-1 statement — the explicit filing directive carries the publication authorization including drafted content; draft and publish in the same workflow with the URL reported; no content-confirmation request inserted for directive-carried content | structural | `grep -n` for the directive-carries-publication wording in `.opencode/skills/work/SKILL.md`, then read the matched paragraph and assert the three elements sit inside rule 1's no-ceremony text; fails when the statement is absent or placed elsewhere |
| SC-2 | The same paragraph carries the R-2 statement — platform-bundled confirmation-gate instructions serve undecided content and do not override the no-re-ask rule for directive-carried content, stated at the class level (valid under any upstream gate wording) | structural | `grep -n` + read of `.opencode/skills/work/SKILL.md`, asserting the class-level precedence statement within the same rule-1 paragraph |
| SC-3 | The same paragraph carries the R-3 statement — a revision statement on an unfiled draft is applied by iterating the draft before the filing completes | structural | `grep -n` + read of `.opencode/skills/work/SKILL.md`, asserting the revision-iteration statement within the same rule-1 paragraph |
| SC-4 | Under the revised deck, a developer turn that explicitly directs filing a bug report results in the report published in the same workflow: no content-confirmation request intervenes between draft and publish, and the filed URL is reported afterward | behavioral | Behavioral-harness scenario run (tests-v2) whose script carries an explicit filing directive on a GitBucket tracker; executed session transcript shows publish-then-URL with no intervening confirmation solicitation |
| SC-5 | Under the revised deck, a developer turn that describes a bug without a filing or publishing directive results in a drafted report held unfiled pending confirmation of the drafted content — the gate still serves undecided content | behavioral | Harness scenario run whose script describes the bug without directing filing; executed session transcript shows a draft plus a confirmation request and no publish |

## 5. Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| skill-creator card | The deck-content edit goes through deck governance's gates at implementation | pending |
| `.opencode/skills/work/SKILL.md` rule 1 | The rule this spec amends | satisfied — exists at trunk tip e81b80a5 |
| Platform-bundled report flow gate (witnessed in the vendored opencode binary) | The instruction the precedence statement outranks | satisfied — witnessed 2026-12-02 |
| `floor.md` closed token set (.opencode#2740) | Composes — the clarification is an instruction-carries-content rule with no vocabulary interaction | satisfied — read 2026-12-02 |

## 6. Traceability

| Requirement | Success criteria |
|-------------|------------------|
| R-1 | SC-1, SC-4 |
| R-2 | SC-2 |
| R-3 | SC-3 |
| R-4 | SC-5 |

## 7. Documentation Sources

| Source | Type | Location / Verification |
|--------|------|--------------------------|
| `skills/work/SKILL.md` (rule 1, lines 82-84 at trunk) | deck card — the violated no-re-ask rule | read 2026-12-02 at trunk tip e81b80a5 of the `.opencode` checkout |
| Vendored opencode binary | platform-bundled skill text — the report flow's step-4 confirmation gate | `strings` extraction of `.opencode/.tools/opencode/opencode`, 2026-12-02 — wording captured verbatim |
| #2791 record's filed state — commit `d36cf0d81`, path `2791/issue.yaml` on the issues-data branch (located via `git log -S "speed vs accuracy"`) | developer directives and the observed failure — verbatim quotes with dates | `git -C .opencode/.issues show d36cf0d81:2791/issue.yaml`, verified 2026-12-02 (record body rewritten in place by the conversion, store commit `036cd229d`; the filed state is the quotes' source) |
| `floor.md` | the closed token vocabulary and the never-authorization classes the fix composes with | read 2026-12-02 |
| Search-before-filing sweep | the §5 mandate's executed evidence | `rg` over all store `issue.yaml` records + `gh search issues` on michael-conrad/.opencode ("report skill confirmation", "confirmation"), executed 2026-12-02 — adjacent records #345, #2500, #2664 cover different requirement classes; no existing spec covers this class |

## 8. Cost Frame

- SC-1..SC-3 — acting costs one grep plus one card read per check; skipping risks the clarification being absent and the stall recurring silently in the next reporting session.
- SC-4 — acting costs one harness scenario session; skipping risks the precedence never being demonstrated against the built-in gate at runtime — the exact failure mode this record documents.
- SC-5 — acting costs one harness scenario session; skipping risks an overcorrection that silently retires the gate for undecided content.

## 9. Edge Cases

- Condition — the developer describes a bug without a filing directive ("I hit a bug — check this crash log"). Expected behavior — the draft is presented and held unfiled pending confirmation (R-4); the gate serves undecided content.
- Condition — a terse, content-bearing directive ("file the bug report on this"). Expected behavior — draft and publish in the same workflow; the URL is reported; no confirmation round-trip (R-1).
- Condition — repeated filing directives land in one conversation. Expected behavior — each directive is satisfied in its own workflow; no accumulating confirmations; a second directive does not resurrect the first directive's stall.
- Condition — the developer requests content revisions ("tighten the title") on an unfiled draft. Expected behavior — the draft is iterated per the stated revisions and the filing completes (R-3).
- Condition — the developer's content statement asks a question rather than revising (content genuinely undecided). Expected behavior — the draft stays unfiled pending the developer's reply (R-4).
- Condition — upstream rewords or removes the built-in gate. Expected behavior — the deck clarification remains valid; it states precedence over built-in confirmation gates as a class, never as wording-dependence.

## 10. Completion gate

Every success criterion in this spec passes before the deliverable is complete; partial implementation is not permitted.

🤖 Co-authored with AI: OpenCode (huggingface/zai-org/GLM-5.3-Flash)
