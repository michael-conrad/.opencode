# Plan — .opencode#2885: guard spec-authored determination-class analysis

## Goal

Implement the validated spec `.issues/2885/spec.md` in the deck repository
(michael-conrad/.opencode): add the determination-class guard to the spec
card's rule 1 (authoring-side, R-1) and to the validation standards' defect
classes (review-side, R-2), purely additively (R-4), with an executed probe
review demonstrating the new class detects the observed failure shape (SC-3).

## Execution surface

- **Repository:** michael-conrad/.opencode, working in the parent checkout's `.opencode/` submodule working copy (origin `git@github.com:michael-conrad/.opencode.git`).
- **Branch:** `2885-determination-class-guard`, branched from the verified trunk tip `2e6fdf096`.
- **Test surface:** the deck's own suite — `cd .opencode && uv run pytest` (deck tool unit suite; parent-checkout composed layout). For a change targeting a submodule the root parent is the build framework root.
- **Environment fact:** Item 2's RED baseline is the branch base tip `2e6fdf096` — `git diff 2e6fdf096 -- <files>` empty on both target files (confirmed on this branch before planning).

**Boundary exclusions:**

- Excluded — spec-card rule 6's mechanics-referencing ordering: not a defect claim per the report, no fix requested (the developer correction names determination-class authorship only).
- Excluded — retroactive re-validation of already-filed specs carrying determination-class content: no developer statement asks for a sweep; the guard binds authoring going forward.
- Excluded — any change outside rule 1 of `skills/spec/SKILL.md` and outside the Defect-classes section of `skills/spec/references/validation-standards.md`: R-4's addition-only mandate makes any other edit a drift defect.

## Items

### Item 1 — R-1 mandate in the spec card's rule 1 (SC-1)

- **Deliverable:** rule 1 ("Extract, don't invent") of `skills/spec/SKILL.md` gains a boundary paragraph stating that a spec states work requirements and cites the consuming project's own rules-of-record surfaces for determination classes (a determination a project-level rule surface owns — legal-class and every comparable project-owned class); the spec MUST NOT author its own determination-class analysis, verdicts, or dossiers in a class a rule-of-record surface owns; where the consuming project names no rule surface, the spec records the class as unowned. Provenance anchor: `.opencode#2885`.
- **RED:** applying the bounded-read instrument to the current rule 1 returns neither the SHALL nor the MUST NOT statement — the determination-class mandate is absent, the failing state the spec's problem statement describes.
- **GREEN:** the boundary paragraph inside rule 1, no other rule touched.
- **Tier marks:** the item authors no test — its instrument class is a fact check (bounded read), recorded in the PR evidence.
- **Instrument (SC-1):** bounded read confirming both the SHALL and MUST NOT statements present and placed inside rule 1.
- **Guard:** no existing behavior at risk — the change is additive inside one rule; the guard is the rule-1-only boundary exclusion above plus Item 2's additions-only diff instrument (verify at SC-2/SC-4).

### Item 2 — new defect class 11 in the validation standards (SC-2, SC-4)

- **Deliverable:** append class **11. Determination-class authorship** to the "Defect classes" enumeration: the spec authors its own determination-class analysis, verdicts, or dossiers (reasoning that decides, not cites) in a class a cited rule-of-record surface owns; judged by reviewer judgment like every sibling class; explicitly no keyword or topic list. Wording keyed to the spec card's rule 1 mandate.
- **RED:** the captured pre-change baseline (branch tip `2e6fdf096`, diff empty) shows the enumeration carrying exactly ten classes (1–10) with none covering spec-authored determination-class analysis — applying the current source to Item 3's probe excerpt cannot return a determination-class finding, the failure the spec's root-cause record describes.
- **GREEN:** the appended class — the only change to the file.
- **Tier marks:** the item authors no test — its instrument classes are a recorded diff (additions-only) and a fact check (section presence), recorded in the PR evidence.
- **Instrument (SC-2):** diff of the file against the pre-change baseline showing additions only, the new class the sole enumerated addition.
- **Instrument (SC-4):** section-by-section presence check — every pre-existing defect class (1–10), analysis family, negative-space check question, and repo-boundary containment question unchanged and enumerated in the post-change text.
- **Guard:** R-4's preservation — the guard is the additions-only diff and the SC-4 presence check; no pre-existing class's wording is altered.

### Item 3 — probe review under the new class (SC-3)

- **Deliverable:** an executed review dispatch — a fresh-context reviewer applies the post-change standards to a probe spec excerpt carrying determination-class analysis (rights verdicts, lawful/not-lawful framing) where a rule-of-record surface is cited, and reports the content as a finding under class 11. A PASS verdict on the probe is failure evidence.
- **RED:** applying the pre-change standards (Item 2's baseline — no class 11) to a probe excerpt carrying determination-class analysis returns no determination-class finding: the content passes, which is the observed failure the spec records. (The pre-change absence is established from Item 2's RED baseline, so no separate RED dispatch runs — the RED-side behavior is fact-decidable from the source; the dispatched instrument is the GREEN-side reviewer.)
- **GREEN:** the fresh-context probe review executed against the post-change criteria source; verdict recorded.
- **Tier marks:** the item authors no test — its instrument class is a recorded dispatch whose verdict is the SC evidence; the probe excerpt itself is ephemeral session material, never a committed test artifact.
- **Instrument (SC-3):** the reviewer's returned verdict naming the class 11 finding on the probe excerpt.
- **Guard:** the probe excerpt lives only in the dispatch prompt and session evidence — the guard is the ephemeral-material exclusion above, keeping no test artifact in the tree.

## Dependency order

Item 1 and Item 2 are independent content edits; Item 2 is sequenced after Item 1 because Item 3's instrument requires the criteria source (Item 2's deliverable) complete, and Item 3's prompt cites both surfaces' post-change state. No cycles.

## Deferrals

No deferred decisions — the probe excerpt's content, the dispatch mechanics, the class's place in the enumeration, and the wording boundary are all decided in the items above.

## Verification summary

- **Fact-check instruments (cycle time):** Items 1 and 2 — bounded reads, additions-only diff, section presence check; run per-item, per the implementation workflow's smoke/default tiers (the items author no tests).
- **Recorded dispatch evidence (cycle time):** Item 3 — the fresh-context probe review; Item 3's verdict is recorded in the session evidence and counts as SC-3's instrument.
- **Full suite (cycle time):** `cd .opencode && uv run pytest` green on the branch tip — structural gate, recorded output.
- **Fresh-context full-path verify (PR-check time):** one reviewer reads the spec's SCs against the diff and executed evidence before the PR; it also carries suite-greenness re-verification at PR-prep time.
- **Unobserved failure modes, closed:** wording quality of the new class and its boundary judgment — caught by reviewer judgment at the full-path verify dispatch before PR creation; probe-review honesty — carried by the dispatch's recorded verdict, cited verbatim as executed output; preservation regressions not covered by the diff — carried by the SC-4 section presence check plus the verify dispatch's R-4 read.

## Traceability

| Item | SC | Requirement |
|------|----|-------------|
| Item 1 | SC-1 | R-1, R-3 |
| Item 2 | SC-2, SC-4 | R-2, R-4 |
| Item 3 | SC-3 | R-2, R-3 |
| Full suite + verify dispatch | SC-1..SC-4 (fresh-context re-check) | all |
