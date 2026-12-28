## Intent and Executive Summary

**Problem Statement.** The deck's spec-creation flow (`skills/spec`) and its
criteria source (`skills/spec/references/validation-standards.md`) produced
and validated a filed spec that carried spec-authored determination-class
analysis — copyright-class reasoning, a rights-dossier deliverable, and
"lawful/not lawful" framing — while the consuming project's own
rules-of-record surfaces owned that determination class (observed in
`Brothertown-Language/snea-phonetics#335`, 2026-12-23 → 2026-12-24). The
mandated fresh-context validation returned PASS with zero findings against
that artifact, and only a post-filing developer correction caught it,
requiring a whole-artifact revision of an already-validated, already-filed
spec.

**Root Cause / Motivation.** Neither the authoring-time guidance in the spec
card's extraction discipline nor the validation standards' defect classes or
analysis families measures whether a spec authors its own determination-class
content in a class the consuming project's rule surfaces own. The round-1
reviewer citation-verified every load-bearing claim but had no class to
adjudicate the analysis-with-the-spec shape — so a spec that composes
determination-class reasoning passes a zero-finding validation, and the
only catching mechanism becomes a developer correction between validation
and approval, which is not a deck criterion.

**Approach Chosen.** Add the guard in both places the triage question names:
(1) authoring-side — the spec card's extraction rule states that a spec
states work requirements and cites the consuming project's rules-of-record
surfaces for determination classes, carrying none of its own; and (2)
review-side — the validation standards carry one new defect class covering
spec-authored determination-class analysis where a cited rule-of-record
surface owns that class, so the mandated fresh-context reviewer reports it
as a finding. The two additions are additive to the existing criteria set.

**Alternatives Considered & Why Discarded.**
- Guard only in authoring guidance (criteria source unchanged): discarded —
  the observed failure is precisely a fresh-context review that returned
  PASS; an authoring-only guard leaves the reviewer blind to the recurrence
  the developer's correction names.
- Guard only in the criteria source (authoring guidance unchanged):
  discarded — it catches at validation-after-filing cost; the developer's
  correction targets the analysis appearing in a spec at all, which
  authoring-side guidance prevents before the artifact is composed.
- A keyword list of determination topics (legal, medical, financial, …)
  scanned for in specs: discarded — lexical checks are gamed by rephrasing;
  the validation standards open by rejecting this form ("no keyword lists,
  no trigger-word tables") and the class is judgment-shaped like its
  siblings.

**Key Design Decisions.**
- The class is phrased as a determination-class test keyed to the consuming
  project's own rule surfaces ("rules-of-record surfaces"), not to a topic
  list — the boundary a triaging agent could observe directly in the
  evidence: the consuming repo carried enforced placement rules the spec
  needed nothing but citations of.
- The authoring-side mandate lands in the spec card's rule 1 ("Extract,
  don't invent"), the rule that already owns what a spec may carry — no new
  rule number, no new card section.
- The new validation class is a tenth-plus defect class appended to the
  standards' enumerated list, judged by reviewer judgment like every sibling
  class — no scripted check is created.

**User Intent / Original Prompt.**
- Developer correction (2026-12-24, verbatim): "why do you insist on
  lawyering in your spec creation talking about what is legal or not legal?
  it is not your concern and the debate does NOT belong in a spec as it will
  only cause confusion and misdirection for future agents needing to
  accomplish work."
- Developer authorization (2026-12-28): "approved for triage and spec:
  .opencode#2885".
- Observed failure: `Brothertown-Language/snea-phonetics#335` round-1 spec
  and its PASS verdict with zero findings (store folders `335/spec.md` and
  `335/audit/validation.yaml` on that repo's `issues-data` branch); the
  developer correction triggered a whole-artifact revision recorded in the
  record's round-2 entry.

## Not Included

- The secondary observation in the report (spec-card rule 6's
  before-revision ordering stating no mechanical hook): explicitly not a
  defect claim per the report itself, no fix suggested — excluded; a guard
  for it is unrequested scope.
- Retroactive re-validation of already-filed specs carrying
  determination-class content: no developer statement asks for a sweep; the
  guard binds authoring going forward.
- A keyword or topic list of determination classes: discarded per the
  alternatives record; the negation enumeration is not reduced to a
  lexical check.

## Requirements

- **R-1 (extract/carry mandate, authoring-side).** The spec card's rule 1
  SHALL state that a spec states work requirements and cites the consuming
  project's own rules-of-record surfaces for determination classes (a
  determination a project-level rule surface owns — legal-class, and every
  comparable project-owned determination class); the spec MUST NOT author
  its own determination-class analysis, verdicts, or dossiers in a class a
  rule-of-record surface owns.
- **R-2 (review-side class).** The validation standards' defect classes
  SHALL carry a new enumerated class covering spec-authored
  determination-class analysis where a rule-of-record surface owns the
  class, judged by reviewer judgment in the shape of the existing classes —
  so a fresh-context reviewer reports such content as a finding.
- **R-3 (negation — must-not-happen for deck specs).** A spec artifact
  produced under the deck's flow SHALL NOT carry determination-class
  content (reasoning, verdicts, or deliverable-defined dossiers) in any
  class a cited rule-of-record surface owns; where the consuming project
  names no rule surface for the class, the spec records that absence as
  unowned rather than substituting its own determination.
- **R-4 (preservation).** The validation standards' existing defect
  classes, analysis families, negative-space check, and repo-boundary
  containment carry unchanged — the additions are purely additive and no
  existing class's wording is altered.

## Cost Frame

- SC-1/SC-2/SC-4: bounded file reads — acting costs minutes; skipping risks
  the class passing a future zero-finding validation exactly as observed.
- SC-3: one bounded probe review — acting costs one dispatch; skipping
  leaves the new class's capability asserted rather than demonstrated, the
  same shape the observed failure took.

## Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | The spec card's rule 1 states the R-1 mandate: a spec cites rules-of-record surfaces for determination classes and authors none of its own (the SHALL and the MUST NOT both present). | structural | Bounded read of `skills/spec/SKILL.md` rule 1 confirming both statements present and placed inside rule 1 (fact-decidable content check). |
| SC-2 | The validation standards' defect classes list carries exactly one new enumerated class covering spec-authored determination-class analysis in a rule-of-record-owned class — no keyword list, judged by reviewer judgment — and no existing class's wording differs. | structural | Bounded read of `skills/spec/references/validation-standards.md` defect-class enumeration comparing against the pre-change text (diff shows additions only). |
| SC-3 | A fresh-context reviewer applying the standards to a probe spec excerpt carrying determination-class analysis (rights verdicts, lawful/not-lawful framing) where a rule-of-record surface is cited reports the content as a finding under the new class. | behavioral | One validation-dispatch-shaped review of a probe excerpt against the criteria source, executed by a fresh-context reviewer; the finding under the new class is the expected outcome — a PASS verdict on the probe is the failure evidence. |
| SC-4 | Every pre-existing defect class, analysis family, negative-space check question, and repo-boundary containment question remains enumerated in the standards unchanged. | structural | The SC-2 diff (additions-only) read together with a section-by-section presence check of the standards' sections; absence of any pre-existing class or family in the post-change text fails the criterion. |

> Full spec and plan artifacts: https://github.com/michael-conrad/.opencode/tree/issues-data/2885/
> Artifacts pointer (AI-facing, branch-relative): `2885/` on the `issues-data` branch.
