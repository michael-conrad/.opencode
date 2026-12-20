---
name: verify
description: "Load when checking a deliverable against its stated requirements before any completion or PR-readiness claim, or when auditing an existing artifact on demand — a spec, plan, or deliverable re-checked against the criteria set its producing card owns. Dispatches exactly ONE fresh-context reviewer — never the implementor — who reads the primary artifacts (spec/SCs, the diff, actual executed test output) and flags only gaps affecting correctness or stated requirements. FAIL → remediate → fresh re-review → repeat until a zero-finding verdict, with semantic spin detection; on spin, fix the diagnosed cause at a higher level; escalate when spin persists. Never proceed past an unremediated FAIL. One verdict record; no artifact chains."
license: MIT
provenance: AI-authored, .opencode#2490; #2518 criteria invariance; externally-documented-surface examination, .opencode#2670; receipts-fidelity clause, .opencode#2797
---

<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, .opencode#2490; #2518 criteria invariance; #582 yaml-contract-format convention; #2557 build evidence bar; behavioral-testing dispatch fix, .opencode#2578; artifact-presence gate, .opencode#2597; instrument-capability rule + criteria-set ownership, .opencode#2601; spin-bounded review loop, .opencode#2606; state-decidable verdict resolution, .opencode#2646; externally-documented-surface examination, .opencode#2670; finding bar, triggers, validation record, .opencode#2660; grounds-traceability clause over rule 11 + rule 7 consuming the bounded three-part bar by reference, .opencode#2786; receipts-fidelity clause, .opencode#2797; scope-matched behavioral-evidence acceptance gate, .opencode#2793; negative-space diff-examination own-checks + absence-instrument rule 11 instance, .opencode#2829 -->

# verify — the single verification pass

1. **Dispatch one reviewer.** Fresh context; the reviewer's dispatch states
   the review's contract — the review's scope (the artifacts the reviewer
   reads), the named checks whose correct execution is the review's stopping
   condition, and the point at which the reviewer returns its verdict rather
   than continuing to verify — sized so the whole review fits one reviewer's
   context honestly, with no completion-economy figure anywhere in it. Where
   the audited artifact's criteria set spans analysis families too large for
   one reviewer's honest single-context pass, the families split into
   per-family dispatched check-units whose findings feed this single
   fresh-context verdict — one verdict per audit, never one per family; the
   per-family units dispatch serially under the floor's one-in-flight bound.
   A check
   the reviewer cannot correctly execute inside the contract: the review
   returns incomplete — the unexecutable checks named with their grounds —
   and the loop re-scopes the review from that return. A check whose named
   observable the review's criteria and evidence scope cannot produce is
   one the reviewer cannot correctly execute — a probe that cannot produce
   the check's stated observable is not a correct execution, and an honest
   record of that failure grounds the incomplete status rather than
   completing the review. The return is a
   correct dispatch outcome, and a fabricated check result remains the
   failure form. The reviewer reads the primary artifacts directly — spec/SCs,
   the diff, the executed test output — not the implementor's summaries. On
   the short path, where no spec artifact exists, the scope statement is
   the primary artifact, and the dispatch includes it verbatim — supplied
   at dispatch time by the session that holds it — so the reviewer reads
   current scope, never a stored copy. The reviewer's charter carries one
   question beyond the criteria set (.opencode#2836): does the deliverable
   accomplish the developer's stated intent — not only the stated criteria —
   and the reviewer reports a gap where the criteria pass and the intent does
   not. The intent's carrier is the scope statement the `work` card requires
   the cycle to hold; where that statement does not carry the intent, the
   finding is against the scope statement, never a reviewer's guess, and
   where every criterion passes while the intent reads ambiguous, the
   reviewer reports the ambiguity rather than assuming either verdict.
   The reviewer's charter states the review's scope — the artifacts the
   charter directs the reviewer to read — and the checks the reviewer runs
   against the audited artifact, and states the point at which the reviewer
   returns its verdict rather than continuing to verify. A check the
   reviewer cannot correctly execute inside the contract: the review
   returns incomplete — the unexecutable checks named with their grounds —
   never silently omitting the check, never substituting a weaker check
   for the named one, and never reporting unexecuted work as a limitation
   beside findings.
2. **The churn rule (include verbatim in the reviewer prompt):** *Flag only
   gaps that affect correctness or the stated requirements. A reviewer
   prompted to find gaps will always report some — do not chase style,
   ceremony, or imagined requirements.*
3. **Verdict.** PASS / FAIL per SC, grounded in the reviewer's findings and
   the executed evidence. A PASS is a verdict with no findings — a verdict
   with any finding is a FAIL, and findings are never negotiated away. The
   finding bar is class-determined: a defect the audited artifact's criteria
   source enumerates — any of its enumerated defect classes or analysis
   families, whether or not it misstates fact — is a finding, and within that
   bucket a factual defect (a statement that misstates fact) is a finding
   regardless of how small its effect is; a preference — style, phrasing
   taste, a hypothetical improvement — is never a finding, and no third
   category exists: a substantive observation is reported as a finding. The
   same defect class is classified the same way in every round — the
   validation record's per-round classification of each adjudicated class is
   what makes that checkable. Where the audited artifact is a spec or a plan,
   the churn rule's "correctness" prong means the artifact's factual accuracy
   and the completeness of its impact enumeration; a code deliverable's prong
   keeps its existing meaning — the deliverable's behavior, and the defects
   that affect correctness or the stated requirements. On the short path the
   verdict unit is the scope statement's check — what "done" is verified
   against — rather than a spec criterion. Record it once — chat or PR
   description. No YAML artifact chains.
   **Receipts fidelity (.opencode#2797).** A verification summary must
   match the instrument output it cites: an executed receipt — a diff or
   other instrument output — showing removals (or any non-claimed change)
   is never summarized as appends-only or otherwise mischaracterized. The
   summary is evidence of the receipt, not a substitute for it; a
   contradiction between the two is reportable on its own, regardless of
   the underlying work's authorization state.
4. **FAIL path.** Remediate → fresh re-review → repeat until a zero-finding
   verdict. A finding whose ground is an append-only record — a recorded
   historical event in a supervision ledger, determination record, or audit
   log — resolves by state, not by developer disposition: the agent remediates
   the cause, completes the record's disclosure, and the criterion's verdict
   follows from the current evidence — the requirement in force and holding in
   the post-remediation continuation. Historical violation windows with landed
   cause-fixes and compliant continuation do not keep the criterion FAILED;
   recurrence without remediation does. The developer is never a verdict
   resolver — escalation is for spin, not for disposition (the spec card's
   validation standards carry the state-decidability rule). Never proceed past
   an unremediated FAIL: remediate and re-verify instead. Each cycle, the
   agent running the loop judges — never a script — whether the loop is
   spinning (findings recurring or reshuffling without genuine resolution
   relative to the remediation performed). On spin, the revision step moves up
   a level: diagnose the cause and attempt higher-level fixing of it —
   artifact-level structural revision such as breaking up a composite SC,
   splitting an over-fat spec, resolving a spec conflict, restructuring into
    atomic work units, or re-evaluating the approach — and the loop continues
    on the revised artifact. Escalation to the developer fires when spin
    persists after genuine higher-level fixing attempts, carrying the specific
    failing SCs, the suspected cause class(es), the root cause, what was
    tried, and what is needed.

    Beside the spin judgment sit two further triggers. Both are judgments
    stated as such — never a script — and both open the same structural
    re-evaluation of the artifact before any further in-place remediation:
    the **non-convergence judgment** — when the loop's rounds are
    incrementally progressing, each cycle remediating its findings yet
    producing genuinely new ones, with no obvious convergence, the agent
    running the loop stops in-place remediation and runs the re-evaluation —
    and the **count trigger** — the trigger counts loop cycles, the
    dispatches of the review unit, with no reset: the count is never reset
    by a structural re-evaluation, and the re-evaluation re-fires at every
    cycle four thereafter; the count mandates the examination and never
    decides its outcome, and the findings-are-fixed requirement and criteria
    invariance are never satisfied by a revision count. A defect class
    recurring across rounds is classified as reshuffle regardless of the
    individual findings' novelty — a "new" finding of a class already seen
    is the class, not a fresh finding — and after a structural re-evaluation
    resolves, exactly one further remediation cycle per defect-class family
    runs before escalation fires. The structural re-evaluation and its three
    recorded outcomes (Sound, Recompose, Intent-unreachable), and the
    per-cycle validation record `(YAML)` at `.issues/{N}/audit/validation.yaml`,
    are the spec card's validation standards' canonical statement — the
    canonical statement now carries a recovery rule beside it: a review
    loop's dispatch that terminates without producing a verdict — empty,
    failed, or abandoned as hung — is recovered by the agent running the
    loop, re-dispatched with no developer token, never manufacturing an
    escalation. Read
    [the validation standards' §Loop recovery rule](../spec/references/validation-standards.md):
    each review cycle appends its entry per that rule, never a second copy of
    this card's verdict and never inside the audited artifact — the verdict
    itself is recorded once, above; a cycle whose artifact belongs to no
    issue in a store records the verdict per this card's own recording rule
    and appends no store record. A re-evaluation is one of the higher-level
    fixing attempts this rule counts; escalation still fires when convergence
    remains unreachable after it.
5. **Own-test execution stays with the implementor.** Running tests and showing
   output is fact work, not review — it happens in `implement`, and the
   reviewer consumes its output.
6. **Test-value judgment lives here.** Whether a test asserts behavior the
   build tool already guarantees is intent-decidable — the reviewer judges it;
   no script decides it.
7. **Build evidence for build-affecting changes.** When the change affects
   build configuration or packaging (or the deliverable is a build artifact),
   the executed evidence is the three-part final-outputs bar the implement
   card's build-verification row states — the build's executed result,
   provenance freshness, and the stated content instruments — plus the build
   run's real output. The reviewer consumes these as executed evidence, not
   assertions; a review claiming build verification without the build's real
   output is an unverified claim.
8. **Criteria invariance.** Every audit and re-audit runs on the same declared
   criteria set: re-audit prompts restate it verbatim, and the pass condition
   is never re-authored at dispatch time. Post-verdict notes and directives
   feed the loop's revision step (fix the artifact), not a new bar. Changing
   the bar itself is deck governance — amend the criteria set so every audit
   runs on it. A directive that redefines the bar mid-stream is a
   halt-and-clarify trigger, not a re-dispatch trigger.
9. **Criteria-set ownership.** The audited artifact's producing card owns
   that artifact's audit criteria reference, and the reviewer reads the
   owning card's reference before judging — the artifact is measured against
   the bar its own producer card declares, not one invented at dispatch
   time. The spec card's
   [validation standards](../spec/references/validation-standards.md) are the
   criteria set for spec audits, and the plan card's
   [plan validation standards](../plan/references/plan-validation-standards.md)
   are the criteria set for plan audits. The `work` card's criteria reference
   — the scope statement's check — is the criteria set for a scope statement's
   audit. This composes with criteria
   invariance: ownership names which declared set applies; invariance binds
   re-audits to that same set.
10. **Artifact-presence gate.** An audit requires the audited artifact present
    at a verified local path, verified before the audit's substance begins.
    When the artifact is absent locally, the auditor performs the mirror-repair
    per the `issues` card and proceeds with the audit — absence of a local
    artifact is never a fail reason or halt ground by itself. When the
    audited issue has no local record, the auditor first registers one per
    the issues card's registration-on-demand rule — Read
    [the issues skill](../issues/SKILL.md) — then re-checks presence. When
    the audited artifact still does not exist
    after registration — no spec, plan, or deliverable in the store or the
    remote tracker — the audit resolves to a defined no-artifact outcome:
    the report names the missing artifact and the stage that produces it,
    and no verdict issues against a nonexistent artifact. This outcome is a
    defined result of the audit, never an ad-hoc halt.
11. **Instrument capability.** Evidence from an instrument that could not in
    principle detect the criterion's failure mode is not evidence the
    reviewer can consume: a check that answers a weaker question than the
    criterion asks verifies nothing, however cleanly it runs. Existence
    cannot verify content, pattern-match cannot verify meaning, and reading
    cannot verify runtime effect. The behavioral-provenance rule below is an
    instance of this rule applied to behavioral SCs — reading a session
    transcript cannot substitute for the harness's recorded runtime evidence,
    which is why ad-hoc runs produce nothing consumable. That instance reads
    consistently with rule 12 across scopes: for a behavioral SC on a
    deliverable in a consuming repository, the sanctioned-class instruments
    of the `tests-v2/AGENTS.md` Scope Anchor's sanctioned route exercise the
    deliverable's runtime resolution or behavior and are not excluded by this
    rule in that scope, while static reads remain excluded in every scope —
    a reading cannot verify runtime effect anywhere, and no sanctioned-class
    instrument is a static read. A third instance carries the
    absence-instrument shape, judged in context: existence cannot verify
    absence — where a criterion guards a must-not-exist or
    must-not-continue, the instrument must observe the forbidden state or
    its persistence (or the unchanged content holding); an instrument that
    finds something present elsewhere observes nothing about what was
    forbidden. The shape composes with this rule's weaker-question baseline
    and the spec structure standard's §4 admission, and a verdict grounded
    in an absence criterion is evidence only from an instrument meeting it.
    Review grounds
    trace to the audited criteria set: an instrument answering a question no
    stated criterion asks is not evidence the reviewer cites — it observes
    nothing the deliverable owns (this rule's inverse, over the reviewer). A
    demand for evidence beyond the producer-side bar for build-affecting
    changes — the three-part final-outputs bar above — is a defect flagged
    under the finding bar, never a demand the implementor honors.
12. **Behavioral evidence provenance.** Evidence for a behavioral SC is
    accepted only from the `tests-v2` harness when the deliverable lives in
    the deck repository — load the `behavioral-testing`
    card first and read `.opencode/tests-v2/AGENTS.md` as its step 1 requires
    (session.yaml from `behavior_run`, plus the clean-room evaluation). When
    the deliverable lives in a consuming repository, the harness route is
    scope-excluded and the gate accepts behavioral evidence produced by the
    sanctioned instrument class the `tests-v2/AGENTS.md` Scope Anchor
    declares — Read [the Scope Anchor's sanctioned consuming-repo route](../../tests-v2/AGENTS.md) —
    engine-resolution outputs, recorded clean-room sub-agent dispatches, and
    recorded direct executions of the deliverable. An ad-hoc `opencode run`
    produces no evidence the reviewer can consume in either scope.
13. **Externally-documented-surface usage.** The reviewer's diff examination
    includes the change's usage of surfaces documented outside the repository —
    library APIs, language features, configuration formats, wire formats,
    dependency versions — judged for adequacy against their current
    documentation. Usage the current documentation contradicts is a correctness
    finding, flagged under the churn rule: it affects correctness, and the
    anti-churn binding is unchanged.
    The examination also answers two negative questions as own checks, not
    incidental notices: what criteria-required change the diff leaves
    missing — a change the stated problem, the criteria set, or a
    preservation obligation implies that the diff does not land — and what
    diff change no criterion accounts for — a landed change no stated
    criterion covers. The spec-side negative-space check owns these
    questions' authoring and audit promotion; this rule owns the
    code-audit application, and unanswerable candidates are findings under
    the churn rule.
14. **Derivation, not transplant (review side).** The reviewer checks each
    element the diff adds against this procedure:
    1. Does the added element carry a named trace — the requirement, the
       consumer, or the stated fact of the situation it exists for?
       (yes / no)
    2. Is the trace the precedent itself — the element present because a
       prior artifact, another module, or a template has it? (yes / no)
    - Trace present and not precedent-alone: the element stands.
    - No trace, or the precedent offered as the trace: the element is
      transplanted — a finding under the churn rule; the finding states the
      disposition (derived or removed), and the element never stands because
      an earlier deliverable or a template carried it.
15. **Citation review (fetch-before-cite).** Where the diff or the report
    cites sources, the reviewer checks each cited claim against this
    procedure:
    1. Does the evidence name a page or primary source fetched and read in
       the producing session? (yes / no)
    2. Where it does not, does the deliverable state that limit — the
       primary named as unverified, confidence carrying the gap? (yes / no)
    - 1 yes: the citation stands, with its URL and date.
    - 1 no and 2 yes: the stated-limit disposition holds the claim scoped to
      the unread source.
    - 1 no and 2 no: a search-result snippet, a cached summary, a prior
      session's recollection, or a secondary description of a primary source
      is standing as the claim's evidence — a finding under the churn rule.
16. **Verdict review (instrument citation).** The reviewer checks each
    verification, test, reproducibility, or completeness verdict the change
    or its record states against this procedure:
    1. Does the verdict cite executed output — a command's run, a suite's
       result, a tool's record — captured in the same session? (yes / no)
    2. Does the cited instrument's question match the claim's question?
       (yes / no)
    - Both yes: the verdict stands.
    - Any no: a finding under the churn rule — no label, template token, file
      presence, or plan assertion stands in for the executed instrument, and
      an instrument answering a weaker question does not support the verdict.
17. **Claim review (the evidence and absence claims).** The reviewer checks
    the change's quality and absence claims against these procedures:
    1. Quality claim — does it name the check, source, or basis on the stated
       axis, and does the evidence's scope match the claim's scope?
       (yes / no)
    2. Absence claim — does it state the swept scope (paths, branches,
       sources), and would that scope have contained the subject were it
       present? (yes / no)
    - Both hold as stated: the claim stands.
    - Either fails: a finding under the churn rule — no inspection-alone
      quality claim, no one-axis claim stated as general, no absence
      established from a single shallow query, a default-branch read, or an
      earlier session's recollection; the finding names the claim's honest
      scope.

**Agent-to-agent format:** structured data one agent creates for another — or
ingests from another — defaults to YAML, marked by the bare `(YAML)` token at
each reference; tool I/O, CLI output, and external configuration keep their
native format; chat prose carries no token.

