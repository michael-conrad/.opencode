<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-generated; converted in place from the bug report .opencode#2793 (filed 2026-12-01) under the issues card's work-entry conversion, triage 2026-12-02 -->

Co-authored with AI: OpenCode (ollama-cloud/glm-5.3-flash)

# [SPEC] Scope-match behavioral-SC evidence routing: harness-only in the deck repo, sanctioned instrument classes in consuming repos

Converted in place from the bug report `.opencode#2793` (filed 2026-12-01 from
the `Brothertown-Language/mukunum-akisuwok-mayuk` #6 consuming-repo cycle)
into this governing spec under the issues card's work-entry conversion.
Triage grounds: the pre-triage freshness gate ran (root repo
`origin/main` at 906a2cd2; submodule `.opencode` checkout synced exactly at
its own remote trunk tip 22cc1f1ab; the parent's recorded gitlink is stale
against that checkout — sanctioned pointer drift, recorded here and not
resolved at the triage moment); the search-before-filing mandate ran (local
store + remote tracker searched — nearest prior is closed `.opencode#2469`,
whose landing surfaces mostly predate the post-rip deck rebuild; the two
cards this spec names postdate it, and no open spec covers the requirement).
Verdict: actionable deck-governance amendment.

## 1. Intent and Executive Summary

1. **Problem Statement** — For any consuming-repo spec (a deliverable living
   outside the `.opencode` deck) that pins a runtime behavioral success
   criterion, the deck's evidence rules collide with no sanctioned route out:
   four live surfaces assert the harness-only gate unconditionally — the
   `behavioral-testing` card routes behavioral evidence through
   `.opencode/tests-v2/` only ("an ad-hoc `opencode run` is never behavioral
   evidence", description + §1), the `verify` card accepts behavioral evidence
   only from the harness (§12), the `implement` card mandates behavioral
   evidence "produced only by the `tests-v2` behavioral harness" with the
   `with-test-home` + 60-second supervision cycle machinery (§11), and the
   `tests-v2/AGENTS.md` Scope Anchor
   declares the harness `.opencode`-targeted ONLY and out of scope for every
   other spec target. The squeezed consuming-repo session improvises
   harness-shaped machinery — `opencode run` model sessions, per-probe
   isolated test homes, 60-second polled supervision — which the Scope Anchor
   excludes, the implement card's §11 machinery wording invites, and the
   developer has ruled out of consuming repos.
2. **Root Cause / Motivation** — The current-generation deck (post-rip
   rebuild, `.opencode#2490`) re-asserted harness-only gates across its
   evidence surfaces (the two evidence cards and the implement card's
   producer-side mandate) without carrying the instrument-conditionality the
   pre-rip scoping spec (`.opencode#2469`) had established; #2469's landing surfaces
   (guidelines 020/080/091, TDD card, pre-rip spec-structure-standards) no
   longer exist, so no live deck surface states the consuming-repo route.
   Live-verified 2026-12-02 against trunk tip 22cc1f1ab on all four named
   surfaces. The defect is rule interplay, not a single file's error, and it
   has already produced an observed incident (2026-12-01).
3. **Approach Chosen** — Scope-match the evidence routing in the evidence
   cards: `.opencode`-targeted work keeps the harness-only acceptance gate
   unchanged; consuming-repo work gains a named sanctioned instrument class —
   engine-resolution outputs (`opencode debug agents` composed with the deck
   mount), recorded clean-room sub-agent dispatches, and recorded direct
   executions of the deliverable — and the amended surfaces explicitly
   prohibit importing harness-run machinery (`opencode run` model sessions,
   test homes, the harness supervision loop) into consuming-repo behavioral
   verification. One canonical two-sided statement lives on the deck's
   existing scope-anchor surface; the four amended surfaces
   (verify, behavioral-testing, implement, scope anchor) Read-link it per the
   deck's single-sourcing discipline.
4. **Alternatives Considered & Why Discarded** — (a) Re-scope the harness's
   Scope Anchor to admit the harness into consuming repos: discarded — it
   contradicts the developer ruling below and `.opencode#2469`'s binding
   direction; the harness is deck-repo infrastructure. (b) Treat
   consuming-repo behavioral SCs as unsatisfiable (report at authoring time,
   leave the cards unchanged): discarded — reports a legitimate spec shape as
   impossible while the incident shows the real cost is the improvised-run
   squeeze. (c) Weaken the harness-only acceptance gate inside the deck repo
   too: discarded — the incident questions nothing about deck-repo evidence
   rigor, and the harness-only gate stands there.
5. **Key Design Decisions** — (i) Acceptance-gate ownership stays with the
   `verify` card: the carve-out is stated in its §12 gate, not in a new card.
   (ii) The `behavioral-testing` card keeps harness-only routing for
   `.opencode`-targeted work and gains an applicability posture naming the
   consuming-repo route and the import prohibition; its description line
   carries the same scope-match so load-time wording does not contradict the
   body. (ii-a) The `implement` card's §11 producer-side mandate carries the
   same scope-match — it is the operative mandate where behavioral-SC
   evidence is actually produced, and it survives the amendment otherwise as
   a contradicting surface. (iii) The canonical two-sided statement is placed
   on the deck's existing scope-anchor surface (`tests-v2/AGENTS.md`), which
   already owns the "out of scope" declaration and therefore owns naming
   where that exclusion routes. (iv) The sanctioned instrument list is a
   closed, named class — the three instrument forms above — so the amendment
   cannot re-open the ad-hoc-run loop these rules exist to close.
6. **User Intent / Original Prompt** — Developer ruling, 2026-12-01, in the
   `mukunum-akisuwok-mayuk` #6 cycle: *"this is not the opencode editing repo
   — only the opencode editing repo does opencode run testing."* Developer
   ruling, same cycle: *"you are not updating/analyzing/editing .opencode —
   why are you running polled probes?"* The triage request (`.opencode#2793`,
   filed 2026-12-01, verbatim Expected): "For `.opencode`-targeted work:
   unchanged — harness-only acceptance stands. For consuming-repo work (any
   spec whose deliverable lives outside `.opencode/`): the behavioral-testing
   and verify cards should name the sanctioned instrument class —
   engine-resolution outputs (`opencode debug agents` for permission/agent/
   skill composition), recorded clean-room sub-agent dispatches, or recorded
   direct executions — and should explicitly prohibit importing harness-run
   machinery (`opencode run` sessions, test homes, harness supervision
   cadence) into consuming-repo verification." And: "`verify` §11/§12 wording
   needs the same carve-out so the reviewer's acceptance bar doesn't reject
   engine-resolution evidence by rule while the harness route is excluded by
   scope."

## 2. Not Included

- Any file outside the `.opencode` repository — single-repo scope; consuming
  repos never gain harness access and are never edited by this change.
- tests-v2 harness mechanics, scenario scripts, fixtures, or §12 container —
  the fix is evidence-routing rule text; the harness itself is correct for
  its own repo.
- The `.opencode`-targeted acceptance gate (verify §12) and the harness-only
  routing of `behavioral-testing` §1 for deck work — unchanged by design.
- The general supervised-operation update duty (`behavioral-testing` §9 as it
  applies to any model run or background job the agent actively supervises)
  — the prohibition below targets importing harness-run machinery into
  consuming-repo verification, not the general duty to report on supervised
  operations.
- The deck-governance process itself (skill-creator admission gate, upstream
  PR) — it governs the amendment automatically; this spec adds no second
  route, and text amendments land only through that process.

## 3. Requirements

R-1. The `verify` card's behavioral-evidence acceptance gate (§12) SHALL be
scope-matched: for deliverables living in the deck repository the
harness-only acceptance gate stands unchanged; for deliverables living in any
consuming repository the gate SHALL accept behavioral evidence produced by
the sanctioned instrument class named in R-2.

R-2. The sanctioned instrument class is a closed, named class and SHALL name
exactly: (a) engine-resolution outputs of the permission/agent/skill layer (for example
`opencode debug agents` resolved with the deck mount, with programmatic
last-match evaluation against the composed rule list), (b) recorded clean-room
sub-agent dispatches verifying the criterion directly (the dispatch prompt,
the criterion judged, and the returned verdict persisted as evidence), and
(c) recorded direct executions of the deliverable (the deliverable's own
runtime behavior observed and recorded).

R-3. The `verify` card's instrument-capability rule (§11) and its acceptance
gate (§12) SHALL read consistently for both scopes: the wording SHALL NOT
leave a sanctioned-class instrument rejectable "by rule" in one scope while
the harness route is scope-excluded in the same scope. Engine-resolution and
execution-based instruments exercise the deliverable's runtime resolution or
behavior — reading-cannot-verify-runtime-effect continues to exclude static
reads, and the consistent wording keeps that exclusion without folding the
sanctioned class into it.

R-4. The `behavioral-testing` card (§1's gate statement and the description
line that loads the card) SHALL carry the scope-match applicability posture:
the harness routes, clean-room tier designations, and supervision mandates
bind `.opencode`-targeted work; for consuming-repo work the card names the
sanctioned instrument class of R-2 and SHALL prohibit importing harness-run
machinery — `opencode run` model sessions, per-target test homes, the
harness's poll-run supervision loop — into consuming-repo behavioral
verification.

R-5. The `tests-v2/AGENTS.md` Scope Anchor SHALL carry the two-sided
statement: the harness stays scoped to `.opencode`-targeted work (unchanged),
and the anchor names the sanctioned consuming-repo route of R-2. This anchor
is the canonical single source of the two-sided semantics; the amended cards
Read-link it rather than restating divergent inline variants.

R-6. The four amended surfaces (verify SKILL.md, behavioral-testing SKILL.md,
implement SKILL.md, tests-v2/AGENTS.md) SHALL read semantically identical
scope-match semantics — every Read-link resolves, and no surface carries a
scope contradiction against the others at trunk tip.

R-7. The `implement` card's behavioral-evidence clause (§11) SHALL carry the
scope-match for the producing side as well: for deliverables living in the
deck repository the clause's mandate stands unchanged (harness production);
for deliverables living in any consuming repository the clause SHALL accept
behavioral evidence produced by the sanctioned instrument class of R-2 and
SHALL prohibit importing harness-run machinery — `opencode run` model
sessions, per-target test homes, the harness's poll-run supervision loop —
into consuming-repo behavioral verification, reading consistently with the
anchor and the amended cards.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | `.opencode/skills/verify/SKILL.md` §12 carries the scope-match acceptance gate: harness-only acceptance asserted for deck-repo deliverables, and acceptance of the sanctioned instrument class asserted for consuming-repo deliverables, in one coherent §12 gate. | structural | Live trunk-tip read + grep of `verify/SKILL.md` §12 for both scope statements; a grep returning only one scope side fails the check. |
| SC-2 | verify §12 names the three sanctioned instrument forms — engine-resolution outputs, recorded clean-room sub-agent dispatches, recorded direct executions. | structural | Live trunk-tip read + grep of `verify/SKILL.md` §12 for all three named forms. |
| SC-3 | verify §11 and §12 read consistently across scopes (R-3): a stated reader test — a reading of both sections for a consuming-repo behavioral SC and for a deck-repo behavioral SC yields an accepted route in each, with static reads still excluded. | structural | Live trunk-tip read of §11 + §12 end-to-end; the recorded reading exercise against both scope scenarios, checked by grep for the consistency clause's anchoring sentence. |
| SC-4 | `behavioral-testing/SKILL.md`: §1 and the front-matter description line both carry the applicability posture — harness and supervision bind `.opencode`-targeted work; the sanctioned instrument class named; harness-machinery import into consuming-repo verification prohibited. | structural | Live trunk-tip read + grep of the description line and §1 in `behavioral-testing/SKILL.md`. |
| SC-5 | `tests-v2/AGENTS.md` Scope Anchor carries the two-sided statement: harness remains `.opencode`-targeted ONLY, and the anchor names the sanctioned consuming-repo instrument route (R-5's canonical statement). | structural | Live trunk-tip read + grep of the Scope Anchor section in `tests-v2/AGENTS.md`. |
| SC-6 | Cross-surface consistency: each amended surface (verify, behavioral-testing, implement SKILL.md, the tests-v2 Scope Anchor) Read-links the anchor (or names its location) and every link resolves; no two surfaces carry conflicting scope semantics at trunk tip. | structural | Live read of all four files; each Read-link target resolved by reading its target; semantic comparison of the scope statements. |
| SC-7 | `implement/SKILL.md` §11 carries the producer-side scope-match: harness production asserted for deck-repo deliverables; sanctioned-class acceptance and the harness-run import prohibition asserted for consuming-repo deliverables, reading consistently with the anchor. | structural | Live trunk-tip read + grep of `implement/SKILL.md` §11 for both scope statements and the prohibition; a grep returning only one scope side fails the check. |

## 5. Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| `.opencode/skills/verify/SKILL.md` §11–§12 | The acceptance gate being amended | Satisfied (exists at trunk tip) |
| `.opencode/skills/implement/SKILL.md` §11 | The producer-side behavioral-evidence mandate being amended | Satisfied (exists at trunk tip) |
| `.opencode/skills/behavioral-testing/SKILL.md` description + §1, §9 | The routing/supervision surface being amended | Satisfied (exists at trunk tip) |
| `.opencode/tests-v2/AGENTS.md` Scope Anchor + R-6 directive | The canonical anchor surface | Satisfied (exists at trunk tip) |
| Deck-governance process (skill-creator card; upstream PR) | Governs how the text amendments land | Satisfied (live process) |
| `.opencode#2793` incident record | The observed failure motivating the change | Satisfied (remote body read 2026-12-02) |

## 6. Traceability

| Requirement | SC(s) |
|-------------|-------|
| R-1 | SC-1, SC-6 |
| R-2 | SC-2, SC-6 |
| R-3 | SC-3 |
| R-4 | SC-4 |
| R-5 | SC-5, SC-6 |
| R-6 | SC-6 |
| R-7 | SC-7, SC-6 |

## 7. Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| verify card behavioral-evidence gate + instrument-capability rule | skill card | `.opencode/skills/verify/SKILL.md` §11–§12 | Live read at trunk tip 22cc1f1ab, 2026-12-02 |
| behavioral-testing card harness gate + supervision mandate | skill card | `.opencode/skills/behavioral-testing/SKILL.md` description, §1, §9 | Live read at trunk tip 22cc1f1ab, 2026-12-02 |
| implement card behavioral-evidence mandate | skill card | `.opencode/skills/implement/SKILL.md` §11 | Live read at trunk tip 22cc1f1ab, 2026-12-02 |
| tests-v2 Scope Anchor + R-6 routing directive | harness spec | `.opencode/tests-v2/AGENTS.md` §Scope Anchor | Live read at trunk tip 22cc1f1ab, 2026-12-02 |
| Incident report (pre-conversion bug report preserved verbatim) | issue record | `.opencode/.issues/2793/research/original-report-2026-12-01.md` | Captured via `gh issue view` 2026-12-02 immediately before the conversion body edit; the report is no longer carried by the remote body (the conversion replaced it in place) |
| Pre-rip scoping spec (historical) | closed spec | `.opencode#2469` spec.md | Store read 2026-12-02 |

## 8. Cost Frame

- **SC-1:** One grep + read passes. Skipping leaves the acceptance gate
  scope-blind, and the next consuming-repo behavioral SC repeats the
  incident: improvised runs, developer stop, mid-implementation instrument
  amendment.
- **SC-2:** One grep pass. Skipping makes the sanctioned class unnameable —
  the reviewer cannot accept what the gate does not name.
- **SC-3:** One end-to-end read. Skipping leaves the two provisions
  half-carved, and a reviewer rejecting by §11 wording while §12 admits is
  the by-rule rejection the report names.
- **SC-4:** One grep pass. Skipping keeps the load-time description
  contradicting the amended gate — the deck's own loading surface would
  still push a consuming-repo session toward harness-shaped machinery.
- **SC-5:** One grep pass. Skipping leaves the anchor naming the exclusion
  without naming where the excluded work routes — the original hole's
  quiet half.
- **SC-6:** One four-file read. Skipping allows divergent variants to ship,
  recreating the #2469-class drift the post-rip deck erased.
- **SC-7:** One grep + read pass. Skipping leaves the producing side
  scope-blind: every SC can pass and a consuming-repo implementation session
  still loads an unconditional harness-only production mandate — the incident
  mechanism, surviving on the very card that governs evidence production.

## 9. Edge Cases

- **Condition:** A consuming-repo spec pins a runtime behavioral SC and no
  sanctioned-class instrument exists in that repo. **Expected behavior:** the
  spec's instrument choice happens at spec authoring — the agent reports the
  missing instrument rather than improvising harness-shaped machinery;
  fabrication is prohibited. **Resolution:** R-4's import prohibition +
  R-2's closed class.
- **Condition:** A spec's deliverable spans the deck repo and a consuming
  repo. **Expected behavior:** the spec card's single-repo scope rule
  decomposes it — one spec per repository — and each follows its own scope's
  evidence routing. **Resolution:** single-repo scope rule (spec card rule
  2); no mixed-routing case exists.
- **Condition:** A consuming-repo verification runs a long supervised
  operation. **Expected behavior:** the behavioral-testing card's general
  supervised-operation update duty still applies; only harness-run machinery
  import is prohibited. **Resolution:** R-4 scopes the prohibition to
  harness-run machinery, not to the update duty.
- **Condition:** Deck-repo work is verified while the amendment is pending.
  **Expected behavior:** nothing changes for `.opencode`-targeted work —
  the harness-only gate stands before and after. **Resolution:** R-1's
  unchanged-deck-repo clause.
- **Condition:** A consuming-repo implementation cycle produces the
  behavioral-SC evidence. **Expected behavior:** the producing side routes to
  the sanctioned instrument class of R-2 — never harness-run machinery.
  **Resolution:** R-7 + SC-7.
- **Failure mode:** a consuming-repo session loads the amended cards and
  still improvises. **Expected behavior:** a routing-hole recurrence is
  triaged as a new defect against the amended text — this spec's SCs are
  content checks, not an agent-behavior guarantee. **Resolution:** new
  triage; no hidden behavioral SC is smuggled in by wording.

## 10. Completion gate

Every success criterion passes before the deliverable is complete; partial
implementation is not permitted.

🤖 Co-authored with AI: OpenCode (huggingface/zai-org/GLM-5.3-Flash)
