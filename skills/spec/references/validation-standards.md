<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, .opencode#2550; criteria-depth restoration, .opencode#2601; spin-bounded loop, .opencode#2606; state-decidability class, .opencode#2646; non-convergence judgment, count trigger, re-evaluation outcomes, finding bar, validation record, .opencode#2660; subject-matter shapes in classes 5 and 7, .opencode#2713; proactive repo-boundary containment check, .opencode#2712; negative-space check + extraction-completeness walk, .opencode#2829; codebase-inspecting families relocated to the plan stage, fabricated-claims narrowed, delivered-work exit struck, .opencode#2853; concern-enumeration duty, multi-concern Recompose resolution, shape-rightness, standing re-evaluation authority, governing-doc remedy, tracked roadmap file, record concern sets, .opencode#2901 -->
# Validation Standards

Criteria set for the spec card's validation dispatch — one fresh-context
reviewer reads a spec against this page and returns PASS or FAIL. These are
defect descriptions for reviewer judgment, not patterns to scan for: there are
no keyword lists, no trigger-word tables, and no scripted checks here. A
lexical check is gamed by rephrasing; judgment is not.

## Verdict contract

- **PASS** — the reviewer reports zero findings, and no caveat, concern, or
  note is attached to any criterion's verdict. A PASS with any disclosed
  observation is not a verdict.
- **FAIL** — any reported finding produces FAIL: an enumerated defect class
  below, or any other correction, imprecision, factual error, or gap affecting
  the artifact's correctness or its stated requirements. The verdict names
  each finding and its ground. A FAIL without named findings is not a verdict.
- **Findings are what the reviewer reports.** A substantive observation about
  the artifact is always reported as a finding — the non-finding-note
  disclosure path does not exist.
- The reviewer reports only findings affecting correctness or the stated
  requirements — the same anti-churn binding as the verify card's reviewer.
  Style preferences, phrasing taste, and hypothetical improvements are not
  findings. Where the audited artifact is a spec or a plan, that
  "correctness" prong means the artifact's factual accuracy and the
  completeness of its impact enumeration; where the audited artifact is a
  code deliverable, the prong keeps its existing meaning — the deliverable's
  behavior, and the defects that affect correctness or the stated
  requirements.
- **The finding bar is class-determined.** A defect this page enumerates —
  any of its defect classes or analysis families, whether or not it misstates
  fact — is a finding, and within that bucket a factual defect (a statement
  that misstates fact) is a finding regardless of how small its effect is. A
  preference — style, phrasing taste, a hypothetical improvement — is never a
  finding. No third category exists: a substantive observation is reported as
  a finding, and nothing is recorded as an observation without being a
  finding. The same defect class is classified the same way in every round of
  a loop — the validation record's per-round classification of each
  adjudicated class is what makes that checkable.

## Defect classes

A criterion is defective when it exhibits any of the following:

1. **Invented requirement.** The criterion cannot be traced to a developer
   statement or an observed failure recorded in the spec's provenance — it
   encodes something nobody asked for. A criterion that is the direct
   remediation of the stated problem or observed failure is traceable; a
   property of the solution with no bearing on the stated problem is not.
   This is scope creep stated as a criterion.
2. **Untestable criterion.** No check exists that could show the criterion
   satisfied or violated: the criterion states a goal without any stated or
   derivable verification instrument, so completion would be asserted rather
   than demonstrated.
3. **Either/or criterion.** An alternative is presented as one requirement —
   the criterion is satisfied by A or by B, so a deliverable satisfying only
   one branch passes. A requirement that offers the implementer a choice
   between materially different outcomes is two criteria or an undecided
   design question, not one criterion.
4. **Ambiguous criterion.** Two reasonable readers produce two different
   understandings of what satisfies it, and the spec itself resolves neither.
5. **Incapable instrument.** The criterion's verification instrument could
   not in principle detect the criterion's failure: an instrument that
   answers a weaker question than the criterion asks produces no evidence
   for it. Checking that a thing exists cannot verify what the thing says;
   matching a pattern cannot verify that meaning was conveyed; reading an
   artifact cannot verify behavior that only exists at runtime. The
   instrument must be able to observe the failure the criterion guards
   against, or the criterion is unverified regardless of how the check
   comes out. Shapes of this class (`.opencode#2713`), each judged in
   context: **the toolchain-guarantee criterion** — the instrument observes
   the build system or toolchain (compilation, packaging, a tool succeeding
   at its own job), not the deliverable, so the criterion verifies the
   toolchain's obligations and none of the deliverable's; **the
   reduction-threshold target** — the instrument answers "how many" (a
   count, byte, or percentage reduction threshold) when the requirement asks
   whether the content is right; **the manufactured RED** — a RED produced
   by mutating the input the check reads and then un-mutating it evidences
   the check's sensitivity, never the criterion.
6. **Self-containment violation.** The spec does not read standalone:
   required content lives only in comments or discussion, superseded text
   survives alongside its replacement, or the body carries process or
   tracking content outside the footer allowlist.
7. **Trivially-true restatement.** The criterion restates existing behavior
   or a tautology, so it can never fail and verifies nothing. Shapes of this
   class (`.opencode#2713`), each judged in context: **the
   scope-restatement byte guard** — a byte-identical requirement over files
   the change never touches, where the change's scoped diff already states
   the fact; **byte-equality asserted as drift control** — a byte-exact
   match demanded where a content check or link check answers the criterion's
   question, so the byte form restates rather than verifies. Byte-exactness
   itself stays legitimate where identity or preservation is the stated
   requirement — preserved passages, archive content preservation, same-file
   section guards, point-in-time records — and such criteria are not flagged
   under this class.
8. **State-undecidable criterion.** The criterion's verdict cannot be decided
   from the current state of the deliverable and its evidence — for example a
   trigger on an append-only record of historical events with no rule mapping
   the record to an implemented-or-not answer. A criterion must be decidable:
   the evidence either shows the requirement in force and holding, or it does
   not. Where the requirement is conduct, the record's post-remediation
   continuation is the compliance evidence: a violation window whose
   cause-level fix has landed in the deliverable, whose record discloses the
   window, and whose subsequent supervised cycles demonstrate the requirement
   holding resolves the criterion as implemented — the disclosed history is
   the remediation record, never a permanent FAIL and never a developer gate.
   A violation recurring after the cause-fix without remediation resolves not
   implemented, and the remediate loop continues. The anti-rationalization
   intent such criteria carry is preserved by full disclosure and by the
   post-fix continuation evidence — never by permanence, never by injecting
   the developer into verdict resolution (merge remains the human gate).
9. **Layout non-conformance.** The spec's section structure does not conform
   to [the spec structure standards](spec-structure-standards.md): a required
   section is absent, the section's mandatory content is missing, or
   normative content lives in a section the standard assigns elsewhere. The
   reviewer reads the standard and verifies conformance — the checker never
   hard-codes a section list; the standard is the single criteria source for
   layout, and a conformance failure is a finding under the class-determined
   finding bar. Adoption is the standard's own posture clause: artifacts
   authored before the standard are not retro-converted, and a revision's
   conversion scope follows [the structure standard's §11 adoption
   posture](spec-structure-standards.md#11-adoption-posture)'s recorded
   scoping verdict — a `whole-artifact` verdict converts the whole
   artifact's layout, a `targeted-delta` verdict converts the touched
   passages and their enumerated consumers with the remainder preserved
   as-is.
10. **Mis-scoped revision.** The issue's validation record carries a
    `targeted-delta` scoping verdict (spec card rule 6) and the artifact's
    own content contradicts it: a stale reference to a superseded literal
    survives in a passage outside the delta, a within-artifact consumer of
    the touched content is missing from the enumerated consumer set, or a
    touched passage itself fails to conform to the standard. The reviewer
    verifies the scoping verdict against the artifact's own content, never
    against the record's assertion alone — a mis-scoped verdict is a finding.
11. **Determination-class authorship (`.opencode#2885`).** The spec authors
    its own determination-class analysis — reasoning, verdicts, or
    deliverable-defined dossiers that decide a determination rather than
    citing it — in a class a rule-of-record surface owns; the authoring-side
    mandate is the spec card's rule 1 (`.opencode#2885`). The boundary is
    keyed to the spec card's phrase: a cited rule-of-record surface owns the
    class — citing the surface is conforming, carrying the determination's
    own content (the deciding analysis, a verdict stated in the spec, or a
    deliverable defined as a dossier of the determination) is the finding.
    Where the consuming project names no rule surface for the class, a spec
    that substitutes its own analysis instead of recording the class as
    unowned is the same finding. Judged by reviewer judgment like every
    sibling class — no keyword or topic list decides membership; rephrasing
    evades no check because no check is lexical.
12. **Dangling deferral (`.opencode#2928`).** The spec — or the spec set it
    belongs to — carries a deferral marker: work named as deferred,
    scheduled outside the current spec's own scope — and the deferral
    resolves to none of the three routes: (a) a named implementer, being an
    existing store/tracker record in any pipeline state (including
    pending), named by qualified `{owner}/{repo}#N`-form reference and
    carrying the deferred item at the review's time; (b) the item
    explicitly excluded under the spec structure standard's Not Included
    section; or (c) the item inside the current spec's own scope. A
    deferral resolving to none is a finding. Marker recognition and route
    resolution are reviewer judgment, like every sibling class — never a
    keyword or trigger-word scan. The class re-applies at every review of
    the spec: the implementer's existence is verified at the review's time
    — a record that closed or was emptied without delivering the deferred
    item is no implementer at that review.

## Analysis families

Beyond the per-criterion classes above, the reviewer judges the spec as a
whole against these failure shapes. A spec can satisfy every criterion
individually and still be defective at one of these levels; each family is a
judgment call about the artifact's substance, not a pattern to scan for.

- **Traceability, both directions.** Every success criterion traces to a
  stated requirement or an observed failure, and every stated root cause is
  covered by at least one criterion. An orphan criterion — one answering to
  nothing the developer said — is a finding; so is a root cause the criteria
  never test.
- **Causal sufficiency of the solution.** The spec's chosen approach follows
  from its stated root causes: every element of the fix answers to at least
  one cause the spec states, and the stated causes collectively call for
  the approach taken. A solution element no stated cause accounts for is
  scope creep arriving by another route; a stated cause the approach
  silently ignores breaks the chain between problem and fix.
- **Problem fit.** The spec solves the problem it states: the intent
  statement and the criteria describe the same defect, the stated root
  cause and the chosen fix aim at the same thing, and a reader who
  implemented every criterion as written would find the stated problem
  actually solved. An intent section that promises one thing while the
  criteria deliver another, or a diagnosis and a fix that point in
  different directions, is a finding even when every individual criterion
  is well-formed. The same family bounds what evidence can show: a
  deliverable that passes every criterion demonstrates code-matches-spec,
  never spec-matches-problem — spec correctness is judged by review
  against the problem, not by implementation success.
- **Fabricated claims.** A claim asserted without a cited source behind it:
  a current-state assertion with no source cited for it. A claim the writer
  could not have verified at write time is a finding regardless of whether
  it happens to be true.
- **Internal contradiction.** Two sections of the spec disagree — explicitly
  stated requirements that conflict, requirements that contradict each other
  in effect though not in words, or a scope statement that excludes what the
  criteria include (or the reverse).
- **Escape hatches.** Language that licenses the implementer to short-circuit
  the requirements: a qualifier that makes a hard requirement evadable, an
  "as appropriate" that hands the decision to the party being constrained,
  or a criterion written so that any outcome satisfies it.
- **Gap analysis.** Implicit preconditions the spec relies on without
  stating, and boundary conditions the criteria never exercise. The change
  may be correct on the stated path and still fail on the unstated one the
  spec silently assumes. The same family covers absence: the negative-space
  check above owns the exclusion, negation, and preservation questions —
  this family's frame judges the boundary conditions and silent
  preconditions their findings expose, so a fix ships with no silent
  regression.
- **Scope narrowness.** The spec fixes a symptom where its own analysis
  points at a cause, demands more than the minimum viable fix for the stated
  problem, or leaves a systemic implication of the change unaddressed when
  the problem statement covers it.
- **Cross-reference sufficiency.** A claim cites a source the source does
  not actually support, or a load-bearing claim — one the spec's conclusions
  depend on — is left uncited.
- **Decomposition.** Judged at the criteria-set level: each criterion is
  atomic (one requirement, not several bundled so partial satisfaction
  passes), delivers a single deliverable, is binary verifiable (its
  satisfaction or violation is decidable from a check's outcome, not a
  reader's interpretation), is viable as a PR-gate item, carries no more
  ceremony than the change needs, and is not already covered by a prior
  criterion.
- **Safety.** Failure modes that could cause irreversible harm are
  accounted for: destructive operations without rollback paths, data-loss
  scenarios, irreversible operations without safeguards. A spec whose
  change can destroy state and says nothing about recovering from that
  destruction is defective here.

The Feasibility, Research adequacy, and Blast radius questions, and the
negation-claim exhaustiveness question, are now stated in the plan stage's
criteria source — [the plan validation standards](../plan/references/plan-validation-standards.md),
whose Feasibility defect class and analysis families carry them; this source
no longer asks them of a spec review.

## Negative-space check (.opencode#2829)

A proactive check applied at every fresh-context spec validation dispatch —
beside repo-boundary containment, not only when a defect surfaces. The
reviewer examines the two question classes as own separate checks, each
answered yes or no in the report:

- **Negation** — does every must-not-happen the stated problem implies
  appear as a criterion, phrased per the spec structure standard's §3
  negation enumeration?
- **Preservation** — does every unchanged behavior the change puts at risk
  carry a preservation criterion?

A class the reviewer cannot resolve affirmatively produces a finding
directing the amendment. Families below that touch the same material —
gap analysis's absence clause — point
here and own their framing, never a second copy of the questions.

Beside it the same dispatch applies the audit-side omission question as an
own enumerated check: **what is this spec not including that should be
included** — bounded by the invented-requirement class, so completeness
covers the stated problem's implications (anything the developer asked
for, any stated root cause, any consumer the impact enumeration surfaces)
and never invents; a candidate the developer neither stated nor an
observed failure grounds is not the check's material.

## Extraction-completeness walk (.opencode#2829)

The writer's authoring-side half of the omission duty, applied to the
completed draft at the spec card's existing pre-dispatch duty-of-care pass
(the card's rule 7 text applies this reference unchanged — this is that
pass's reference, the writer's home for it). The writer walks the
inventory classes — per class enumerating what the artifact should
contain, then checking each class for unlanded material:

- requirements implied by each developer statement;
- root causes;
- affected consumers;
- edge categories;
- prohibitions;
- dependencies;
- verification instruments.

Per-class depth follows the change's nature — the classes are an
inventory, never a fixed mandatory artifact set — and the walk stays
bounded by the invented-requirement class exactly as the omission question
above: completeness over the stated problem's implications, never
invention. A class the walk finds unlanded either lands in the artifact
or is recorded as a deliberate exclusion with its ground.

## Repo-boundary containment (.opencode#2712)

A proactive check applied at every fresh-context spec validation dispatch —
not only when a defect surfaces. The reviewer examines both prongs:

- **Scope containment** — the spec's requirements touch exactly one
  repository's files, resolved via the session-init `path`-prefix routing.
- **Home containment** — the spec is filed in that same repository's issue
  store (scope repo and filing home coincide).

Where the requirements span more than one repo's `path` prefix — a
fact-decidable determination from the paths — the reviewer reports a finding
directing the per-repo split per the spec card's single-repo scope rule: one
spec per repository, each filed in its own store, siblings named by
qualified `owner/repo#N` reference. This check runs proactively at every
dispatch; the reactive structural re-evaluation trigger below (non-convergence
judgment, count trigger) is retained alongside it, not replaced.

The validation dispatch's reviewer charter carries the bound by reference to
the `verify` card's charter: the review's scope, the checks the reviewer
runs against the audited artifact, the point at which the reviewer returns
its verdict rather than continuing to verify, and the incomplete-review
disposition for a check the reviewer cannot correctly execute inside its
contract (Read
[the verify skill](../verify/SKILL.md)). the bound is not restated here —
the three review dispatches the deck owns share one charter; the loop-owned
recovery clause below stands unchanged.

One review verdict stands per audit: where the audited artifact's criteria
set spans analysis families too large for one reviewer's honest
single-context pass, the families split into per-family dispatched
check-units whose findings feed that single fresh-context verdict — the
decomposition never multiplies verdicts, and the per-family units dispatch
serially under the floor's one-in-flight bound.

## Loop

FAIL → revise the named findings in the artifact in place → re-validate. The
revise → re-validate cycle repeats until a verdict with zero findings.
Findings are never negotiated away — each revision genuinely fixes every
named finding.

Each cycle, the agent running the loop judges — never a script — whether the
loop is spinning: findings recurring or reshuffling without genuine resolution
relative to the remediation performed. On spin, the revision step moves up a
level: diagnose the cause and attempt higher-level fixing of it —
artifact-level structural revision such as breaking up a composite success
criterion, splitting an over-fat spec, resolving a spec conflict,
restructuring into atomic work units, or re-evaluating the approach — and the
loop continues on the revised artifact. These cause classes are judgment
examples — exemplary and open, never a closed checklist.

Escalation to the developer fires when spin persists after genuine
higher-level fixing attempts, or when the validation cannot reach a
zero-finding verdict by revision. The escalation carries the specific
findings, the suspected cause class(es), the root cause, what was tried, and
what is needed to resolve them. Escalation and the clean PASS are the loop's
only exits.

A loop-internal dispatch that terminates without producing a verdict —
returning empty, failing, or abandoned as hung — is recovered by the agent
running the loop under the loop's own judgment, with no developer token: the
dispatch is re-dispatched, and recovery never produces two in-flight
dispatches (the re-dispatch re-uses the slot the terminated dispatch freed).
The recovery is recorded in the owning issue's validation record: the
completing cycle's entry carries the recovery event, and the re-run produces
the cycle's verdict. A failed or empty dispatch is not a finding, is not spin
evidence, and is not a higher-level-fixing attempt — the loop's exits stand
unchanged: a failed or empty dispatch never manufactures an escalation.
Escalation still fires only on the terms the paragraph above names.

Beside the spin judgment sit two further triggers. Both are judgments stated
as such — never a script — and both open the same structural re-evaluation
of the artifact before any further in-place revision:

- **The non-convergence judgment.** When the loop's rounds are incrementally
  progressing — each cycle remediating its findings yet producing genuinely
  new ones, with no obvious convergence — the agent running the loop stops
  in-place revision and runs the structural re-evaluation.
- **The count trigger.** The trigger counts loop cycles — the dispatches of
  the review unit — with no reset: the count is never reset by a structural
  re-evaluation, and the re-evaluation re-fires at every cycle four
  thereafter. The count mandates the examination and never decides its
  outcome — the re-evaluation's verdict is the judgment, and a re-evaluation
  may conclude that the artifact stands. The findings-are-fixed requirement
  and criteria invariance are never satisfied by a revision count. A defect
  class recurring across rounds is classified as reshuffle regardless of the
  individual findings' novelty — a "new" finding of a class already seen is
  the class, not a fresh finding — and after a structural re-evaluation
  resolves, exactly one further remediation cycle per defect-class family
  runs before escalation fires.

The full re-evaluation of the agent's own work is standing authority, never
a gated action: whenever the loop's evidence shows the artifact's shape
defective, the agent running the loop splits the ticket, re-analyzes its
scope, and reassigns the atomic work units on its own initiative, without
waiting for developer direction — a work stoppage caused by waiting for
direction instead of re-evaluating is the defect this standing authority
removes. The authority reaches the agent's own work cycles only; the loop's
escalation exits and the platform's human gates stand unchanged.

The structural re-evaluation examines, at minimum: repo boundaries;
separation of concerns; atomic work-unit decomposition; fatness; and intent
wording/reachability. Beside those factors, the examination enumerates the
artifact's distinct concerns and atomic work units as its evidence — the
enumerated concern set is what the verdict cites — and the enumeration is
judgment, never a numeric threshold. The factors are the minimum the
examination covers — exemplary and open, never a closed checklist — and the
examination and its verdict are judgment. It resolves to one of three
outcomes, each recorded in the owning issue's validation record, from which
the loop resumes or redirects:

- **Sound** — the artifact's structure stands: the findings are recorded and
  the loop resumes on the unchanged artifact. Sound requires the artifact's
  shape to be right, not merely its content fixable: findings across rounds
  spanning the artifact's distinct concerns resolve Recompose however
  remediable each individual finding is — the loop's own history evidences
  the over-fat shape — while findings whose concern enumeration shows a
  single concern leave Sound admissible.
- **Recompose** — the artifact's shape is the defect: the split is performed
  per the recomposition protocol the issues card carries, and in-place
  revision of the pre-split artifact is superseded. The examination resolves
  Recompose when the artifact's stated problem spans multiple independent
  concerns, each capable of standing as its own spec/plan/delivery.
- **Intent-unreachable** — the intent statement is the defect: it is
  rewritten, and the loop continues on the revised artifact.

A re-evaluation is one of the higher-level fixing attempts the escalation
rule counts; escalation still fires when convergence remains unreachable
after it.

Beside the split, the remedy record is the work-stoppage guard: the agent
creates a roadmap or governing document — or a governing spec — as needed
whenever one prevents this work-stoppage class, recording the decomposition
and the sequencing of the work units so the split is durable and subsequent
work routes through it. A recomposition's umbrella record is one such
governing doc; a roadmap spec spanning tickets is another. A tracked
roadmap file — a file maintained in the repository recording the work units
and their sequencing, committed through normal repo commits — is the
sanctioned file form of that remedy when the decomposition spans tickets;
its name is chosen so it does not collide with roadmap files of other work
— scoped or qualified naming per the work it records, never a single
unqualified name shared across works.

Every completed validation cycle — one fresh-context review of the artifact
as it then stood, its verdict, its findings, and the remediation or loop
state they produced — appends one entry to the owning issue's validation
record (YAML) at `.issues/{N}/audit/validation.yaml`. One record file per
issue — the owning issue being the issue whose artifact the loop validates —
with one top-level section per artifact under validation (spec, plan,
implementation). Each entry carries the round's findings; every defect class
the round adjudicated, with its classification — a finding or a preference —
and, for a finding, the remediation performed or the outcome reached,
including the terminal cycle; and, when a cycle ran the structural
re-evaluation, the re-evaluation's outcome and its grounds. The recorded
class is the criteria source's enumerated defect class or analysis family
wherever one applies; the recorded factual kinds (a stale citation, a wrong
count, a mis-scoped claim) are the entry's detail — exemplars of the class,
not a closed list; an adjudicated preference records the class or family it
was adjudicated under with its classification; and the same defect carries
the same label in every round, so that two rounds' entries for one defect
compare. A round whose entry lists no finding is a zero-finding round. The
record lives beside the artifact in the issue store and never inside the
spec or plan body, and it is never a second copy of the verdict — the
verdict is recorded once per the verify card's recording rule, and the
record is the loop's history. A cycle whose artifact belongs to no issue in
a store records its verdict per the verify card's own recording rule and
appends no store record. A cycle's judgment cites the record. When a cycle
ran the structural re-evaluation, the outcome's entry carries the enumerated
concern set it was judged against — so a mis-judged Sound is detectable on
review of the validation record. Emission constraint: prose scalars
carrying embedded `key:`-pattern text are emitted as quoted or folded
scalars, never plain — a plain scalar whose prose contains a `key:`-pattern
sequence makes the emitted record unparseable — so every validation record
emits in a shape the store's own validator (`local-issues validate-yaml`)
parses clean.

## Criteria invariance

This page is the deck's single validation criteria source. On-demand audits
of prior specs restate these criteria verbatim from this reference — an audit
never runs on a different or locally-authored bar. Changing the criteria set
is deck governance, never a dispatch-time edit.
