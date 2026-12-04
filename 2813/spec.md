<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->

# Spec — In-card sanctioned rule for changelog-absent release version derivation (.opencode#2813)

## 1. Intent and Executive Summary

**Problem Statement.** `release-promoter`'s operating protocol states the
release version derivation as a dependency on the changelog ("the release
number is re-derived from the changelog, authoritative over the dev base's
claim", `skills/release-promoter/references/operating-protocol.md`, Tag and
release step 2) with no stated resolution for the case where the changelog
source is absent, and no cross-reference to the card that does carry the
resolution (`version-manager` rules 7–8). At the observed live run
(2026-12-03, ButterLoader release-prep, recorded in `.opencode#2813`), the
agent executing the release path had no in-card resolution and improvised from
the repository's pre-SemVer date-based tag convention (`v-YYYY-MM-DD-<epoch>`
→ `v-2026-12-03-<epoch>`), which the developer corrected to `v1.0.0` mid-run.

**Root Cause / Motivation.** `.opencode#2732` (delivered 2026-11-12, commit
`fec195613`) placed the sanctioned resolution in `version-manager` rule 8
(First-semver adoption) and rule 7 (Numbering authority), but the
`release-promoter` card — the card an agent loads mandatorily for release
work — never gained the absence branch that routes the changelog-absent case
to those rules. A rule whose dependency is absent and whose in-card text
carries no resolution is a deck-composition defect: the developer's
classification (2026-12-04) states the agent's improvisation is the
indication of the deck being defective, superseding this record's earlier
verified-resolved triage verdict (2026-12-04, same date) that had classified
the incident as an application failure of an existing rule.

**Approach Chosen.** Amend one passage: `release-promoter`'s Tag and release
section gains the changelog-absent branch, stated in-card, routing the
derivation to `version-manager`'s first-semver adoption rule (rules 7–8) and
prohibiting derivation from historical tag conventions. No semantic change to
`version-manager`; no change to any other card or section.

**Alternatives Considered & Why Discarded.**
- *Deck-wide principle that every operative rule state its absent-dependency
  branch* — discarded: not traceable to a developer statement or an observed
  failure; deck-wide governance without a stated requirement is scope creep.
- *Halt-for-direction branch instead of a rule route* — discarded: the
  report's expected behavior offered this as one alternative, but `.opencode#2732`
  delivered the delegation that removed the first-semver halt
  ("the release pipeline's first-semver halt is removed: the agent selects and
  justifies instead of halting"); a halt branch would re-introduce the stall.
- *Amend `version-manager` instead* — discarded: rule 8 exists with the right
  semantics; the defect is the release card's unilateral reading of the
  derivation, not the routing target's content.
- *Also amend `release-promoter/SKILL.md`* — discarded: SKILL.md carries no
  version-derivation text (its tag step names the tag format only); the
  operating protocol is the section where the derivation dependency lives.
- *Do nothing; rely on agents locating `version-manager`* — discarded: the
  observed 2026-12-03 run is the demonstration that the agent does not find
  the resolution reliably when the card it loads carries an unresolved
  dependency.

**Key Design Decisions.**
- The branch routes to the delivered rules rather than restating them
  (`version-manager` rules 7–8 own selection mechanics, justification, the
  developer-directive override, and the date-tag-untouched clause) — tradeoff:
  the release card does not duplicate the derivation rules (single-sourcing),
  while gaining the resolution it lacks.
- The prohibition on historical-tag derivation is stated in the branch —
  tradeoff: one sentence of stated prohibition in-card prevents precisely the
  observed improvisation class, rather than relying on the load trigger of a
  satellite card.
- Scope stays the recorded failure case (no changelog, no declared version,
  no semver history) — tradeoff: the changelog-absent-but-semver-history case
  is untouched (Not Included) because no developer statement or observed
  failure covers it.

**User Intent / Original Prompt.**
- `.opencode#2813` (filed 2026-12-03), Expected Behavior: "The deck supplies a
  deterministic, sanctioned derivation rule for the next semver number when
  the changelog source is absent (e.g. initial-semver rule, or an explicit
  halt-for-direction instead of a historical-data fallback)."
- Developer, 2026-12-04 (chat, on this record's triage): "the fact the agent
  did this is a clear indication of the deck being defective" — classifying
  the deck's composition (the missing in-card absence branch, recorded in the
  triage as a residual observation) as the report's governing defect and
  superseding the verified-resolved triage verdict.

## 2. Not Included

- No change to `skills/version-manager/SKILL.md` — rules 7–8 carry the
  semantics the branch routes to; changing them is untraced scope.
- No change to `skills/release-promoter/SKILL.md` — it carries no
  version-derivation text; the operating protocol owns the dependency.
- No changelog-absent-with-semver-history branch — no developer statement or
  observed failure covers that configuration; the delivered release-conversion
  text for repositories with a changelog stays unchanged.
- No changelog-generator changes — untouched surface, per `.opencode#2732`'s
  own scope.
- No changes outside the `.opencode` repository (single-repo scope rule; the
  record is filed in the `.opencode` store, the scope repo's home store).

## 3. Requirements

- R-1: `skills/release-promoter/references/operating-protocol.md`'s Tag and
  release section SHALL state, at the release-conversion step, the
  changelog-absent branch: when the changelog source for the release version
  is absent in the release repository — the repository having no changelog
  and no declared version, i.e. no semver history — the release version
  follows `version-manager`'s first-semver adoption rule (rules 7–8, the
  agent selects and justifies the first version from repository evidence; an
  explicit developer version directive overrides), and the version SHALL NOT
  be derived from the repository's historical tag conventions.
- R-2: The amendment SHALL be additive to the release-conversion step: the
  delivered changelog-present derivation behavior (``.opencode#2732`` R-4 —
  the release number re-derived from the changelog, authoritative over the
  dev base's claim) remains in force and stated at that step when the
  changelog source exists.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | `release-promoter`'s Tag and release section (operating protocol) states the changelog-absent branch of R-1: the absent-source condition, the route to `version-manager`'s first-semver adoption (rules 7–8), and the historical-tag-derivation prohibition. | structural | read the section; each of the three elements is stated and matches this requirement's text; a section lacking any one element fails |
| SC-2 | The amended release-conversion step preserves the delivered changelog-present derivation of R-2: the changelog-sourced release number (`#2732` R-4's re-derivation, authoritative over the dev base's claim) remains stated at the step, and the new branch is positioned at the changelog-absent case rather than replacing the delivered derivation. | structural | read the section; the delivered changelog-derivation sentence is present and in substance unmodified, and the section states both the changelog-present derivation and the absent-source branch |

## 5. Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| `.opencode#2732` (delivered 2026-11-12, commit `fec195613`) | supplies the resolution the branch routes to (`version-manager` rules 7–8); without it the branch would have no governing rule | satisfied |
| `.opencode#2813` (this record) | the converted bug report; its Expected Behavior and the 2026-12-03 incident are the observed-failure provenance | satisfied |
| `gh` CLI + GitHub (`michael-conrad/.opencode`) | deck-content change lands through the deck's own PR process (human merge); the record surfaces carry the spec | satisfied |

## 6. Traceability

| Requirement | Success criteria |
|-------------|------------------|
| R-1 | SC-1 |
| R-2 | SC-2 |

## 7. Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| `version-manager` SKILL.md rules 7–8 | in-repo, authoritative | `skills/version-manager/SKILL.md` | read, 2026-12-04 |
| `release-promoter` operating protocol, Tag and release | in-repo, authoritative | `skills/release-promoter/references/operating-protocol.md` | read, 2026-12-04 |
| `programming-principles` versioning discipline | in-repo, authoritative | `skills/programming-principles/references/practices.md` | read, 2026-12-04 |
| No `version-manager` reference in `release-promoter` | absence claim | `skills/release-promoter/**` | grep (`version-manager\|first-semver`), "No matches found", 2026-12-04 |
| `.opencode#2732` delivery commit | in-repo, evidence | commit `fec195613` (2026-11-12), `git show --stat` | executed, 2026-12-04 |
| The #2813 incident report | remote record | https://github.com/michael-conrad/.opencode/issues/2813 | gh read, 2026-12-03 |
| Developer's defect classification | chat statement | developer, 2026-12-04 | session transcript |

## 8. Cost Frame

| SC | Acting on verification | Skipping it |
|----|------------------------|-------------|
| SC-1 | a card-section read (grep/read pass) at implementation check | the deck-composition defect persists in the release path's most-load-bearing derivation step; recurrence exposure of the 2026-12-03 improvisation class on every future changelog-absent release |
| SC-2 | the same card-section read confirms the delivered changelog-present derivation survived the amendment | a silent regression of the working changelog-present path ships unnoticed; every release with a changelog loses its derivation |

## 9. Edge Cases

| Condition | Expected behavior | Resolution |
|-----------|-------------------|------------|
| Release repo has a changelog (with releasable categories) | delivered changelog-present derivation (`.opencode#2732` R-4) unchanged: the release number is derived from the changelog, authoritative over the dev base | out of the branch's condition; R-1 does not alter it and R-2 preserves it |
| Release repo has no changelog, no declared version, no semver history (the observed case) | the branch engages: derivation routes to `version-manager` rules 7–8; historical tag conventions are never the source | R-1's condition |
| Developer supplies an explicit version directive during the release | the directive overrides any derivation (rule 7's clause, referenced by the branch) | R-1's routed rule handles it; the branch adds no second override clause |
| Historical date-based tags exist in the repo | they remain untouched as history (rule 8's clause) and never re-enter derivation | R-1's prohibition |

## 10. Completion gate

Every success criterion passes before this deliverable is complete; partial
implementation is not permitted.

---
🤖 Co-authored with AI: OpenCode (huggingface/zai-org/GLM-5.3-Flash)
