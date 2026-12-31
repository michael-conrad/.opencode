---
name: implement
description: "Load when executing an approved plan or making any change during the implementation work cycle — before starting work and before every mid-cycle change. Loads the implementation-workflow reference first (pre-implementation checklist, RED/GREEN chain, post-implementation gates). Run tests and show real output as evidence; use the project's connectors, libraries, and test frameworks from the floor inventory — bespoke reimplementation of what a library provides is a defect. Also load when implementation effort balloons into deep verification of a consumed framework's internals, verification tests of what the build system already guarantees, or methodology-only narration."
license: MIT
provenance: AI-authored, .opencode#2490; short-path inline default, .opencode#2645; deferred-without-follow-up ≡ discarded ≡ lost, .opencode#2845; docs-currentness pointer, .opencode#2670; mid-cycle spec/plan revision duty, developer directive 2026-10-30; blocker-first re-evaluation ordering, .opencode#2784; pr-validation + heavy-regression tier classes + mark-on-creation citation, .opencode#2725; performative-artifact class in Test value, .opencode#2786; full-path complement + allocation-card citation, .opencode#2832; agent-authored amend-and-continue carve-out + fact-based reserve + bounded narration, .opencode#2897; outside-cycle premise-invalidation trigger + report-not-halt disposition, .opencode#2912
---

<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, .opencode#2490; #582 yaml-contract-format convention; #2550 SC-fidelity mandate; #2557 language/tool call out; #2551 consumables effort bound, fabricated-tests offender classes, narration-to-deliverable bound; test-quality + reverse drift, .opencode#2601; short-path inline default, .opencode#2645; docs-currentness pointer, .opencode#2670; blocker-first spec/plan re-evaluation ordering, .opencode#2784; producer-side behavioral-evidence scope-match, .opencode#2793; full-path complement + allocation-card citation, .opencode#2832; outside-cycle premise-invalidation trigger + report-not-halt disposition, .opencode#2912 -->

# implement — executing the work

1. **Read [the implementation-workflow reference](references/implementation-workflow.md)
   first** — at cycle start and again before any mid-cycle change.
2. **Load the cards in scope before any code is written.** Identify the
   languages and build tools the files about to be modified belong to and load
   their cards (where cards exist), and load `programming-principles` for the
   engineering-principles layer — the load happens before the first code
   modification, not after the first defect. The docs-currentness step in
   [the implementation-workflow reference](references/implementation-workflow.md)
   is part of this pre-implementation work.
3. **Per item: RED → GREEN → verify → commit.** Each RED is confirmed
   failing for the stated reason before its GREEN begins, and multi-item
   work runs per-item cycles — never batch RED then batch GREEN, which
   severs the failing state each GREEN is measured against. The cycle runs
   per discrete work unit: multi-part work is decomposed into discrete units
   — each independently completable and verifiable, carrying its own
   completion check decided at unit definition — and this per-item cycle
   runs once per unit, every provision above applying to each unit
   unchanged (.opencode#2911).
   - RED: write or run the failing assertion; confirm it fails for the stated
     reason.
   - GREEN: the minimal change that turns it green — no speculative additions.
   - Verify: run the check; the output itself is the evidence. Never assert
     success without an executed check.
   - Test tiers: smoke + regression are the default for every cycle and PR —
     never the full suite (tier definitions in the implementation-workflow
     reference). Full-suite runs are for release boundaries or explicit
     developer request. Two further classes ride the cycle: `pr-validation`
     (this PR's ticket-validation tests — run at PR-check time only, at the
     suite-green gate's pr-validation surface, dispositioned at merge) and
     `heavy-regression` (opt-in only — on-demand or scheduled, never in a
     default run). Test classification is mark-on-creation per the
     test-discipline card — Read [the test-discipline skill](../test-discipline/SKILL.md)
     when the cycle creates or classifies tests.
4. **Mid-cycle changes and blockers.** Re-consult the workflow reference
   first. A change beyond the current plan item's scope stops the cycle:
   report and get direction rather than expand silently. A discovered flaw
   in the spec or plan itself — a criterion the implementation cannot meet
   as written, an ordering the deck's or the harness's own behavior makes
   unobservable, an instrument capability the evidence layer lacks — is
   never absorbed silently and never skipped at escalation time.
   **Every implementation blocker — before any escalation or
   report-and-halt — runs the re-evaluation pass:** the governing spec and
   plan are re-adjudicated in place against the discovery's evidence (the
   owning cards' revision rules: the spec card holds the spec's revision
   rules, the plan card the plan's; an instrument/environment capability
   gap the evidence layer lacks is an explicit trigger of this pass, not
   only a self-evident artifact flaw), the discovery and the amendment —
   or the reasoned no-revision verdict — are recorded, and the cycle
   continues against the re-evaluated artifacts. An escalation then reports
   the adjudicated state, never an open disposition question the re-evaluation
   settled (developer directive, 2026-10-30: agents were skipping needed
   spec and plan revisions during implementation cycles; recurrence
   2026-11-29, .opencode#2784).
   **Outside-cycle trigger (premise invalidation at cycle entry):** the
   re-evaluation pass also runs before any halt when the discovery happens
   outside an implementation cycle — at cycle entry, including at
   implementation-entry after a terminal-stage approval — as an
   artifact-premise invalidation: the governing spec's or plan's load-bearing
   premise invalidated by external facts observed in the target state (an
   upstream repository change, a relocated dependency, an advanced pinned
   revision). The trigger enters the same re-evaluation → revision →
   continue path — the agent re-adjudicates the spec and plan in place
   under the owning cards' revision rules, records the discovery and the
   amendment (or the reasoned no-revision verdict), and continues against
   the amended artifacts; it never treats the invalidated premise as
   voiding the standing token. **Report-not-halt:** when the invalidation's
   remedy is an amendment to an agent-authored or agent-managed artifact,
   the disposition is report-not-halt — the agent amends the artifact in
   place, continues, and reports the amended artifact; the machinery never
   halts with an open-ended clarification and never re-asks a stage the
   terminal-stage token already authorized (an already-issued approval is
   not voided by the discovery — Read [the spec skill](../spec/SKILL.md)
   rule 8). The fact-based reserve and the developer-authored boundary are
   unchanged under this trigger: a remedy touching developer-owned content
   or scope proceeds only under the existing authorization gates, and a
   fact-based blocker no existing card procedure covers keeps
   report-and-wait (observed defect, .opencode#2912: an agent halted an
   approved-for-implementation cycle entry on a fabricated
   re-authorization gate the deck does not contain).
   **Agent-authored artifact carve-out (amend-and-continue default):** the
   re-evaluation pass distinguishes process artifacts the agent authored or
   manages within the current work's surface — the work's own spec content
   including its Not-Included section, the work's plan, the work's
   verification record — from developer-authored or externally-set scope.
   When the blocker's remedy is an amendment to an agent-authored or
   agent-managed artifact, the agent amends that artifact in place under
   the owning cards' revision rules, records the amendment, and continues
   the cycle; the machinery never converts that agent-owned amendment into
   an escalation or a report-and-halt round-trip. The hard boundary holds:
   developer-authored specs, developer-authored plans, and externally-set
   scope are not carved out — a remedy touching developer content or a
   surface beyond the current work's own artifacts proceeds only under the
   existing authorization gates. **Fact-based reserve:** report-and-wait
   remains the disposition for the fact-based blocker classes, and the
   carve-out never extends to them — obtainable-tooling or environment
   defects the evidence layer lacks, genuine scope ambiguity in
   developer-set scope, and authorization genuinely absent.
   **Bounded narration:** the re-evaluation pass runs once per distinct
   blocker state and records its amendment or its reasoned no-revision
   verdict; an unchanged blocker state does not re-run re-evaluation
   narration rounds. A first-occurrence report-and-halt or mid-report halt
   posture is unchanged (observed round-trip cost of agent-owned remedies,
   .opencode#2897).
5. **Library-first.** Check the floor's external-access inventory and the
   project's own frameworks before writing anything bespoke — connectors,
   official clients, and built-in credential handling replace hand-rolled
   equivalents.
6. **Consumables bound.** A consumed framework or dependency — anything the
   build tool bundles and provides — is implemented against its documented
   API at the declared version: one docs pass, and the resolved version is
   recorded. Deeper internals verification — bytecode disassembly,
   source-JAR extraction, dependency-internal tracing, API-migration
   archaeology beyond the migration docs — requires per-occurrence developer
   instruction; never self-directed diligence.
7. **Test value.** Tests assert behavior, are insensitive to internal
   structure, and cost less to write than the code under test warrants.
   Never test an artifact the build system already guarantees. The tests
   written for an item cover the edge cases and error conditions relevant
   to that item's behavior — the failure shapes the item's own analysis
   points at — and where the change crosses a module boundary, at least one
   assertion crosses that boundary rather than testing both sides in
   isolation. An assertion's expected value never changes without the
   asserted behavior changing: a test edited to expect the new output while
   the behavior it named did not change is a weakened assertion, not a
   passing one. Offender
   classes — each reads as verification while asserting nothing the
   application owns: (a) source-content inspection of the agent's own files
   ("does this file contain this string"); (b) environment/framework re-read
   tautologies (re-reading a pinned property, re-running a tool to confirm
   the tool does what it says); (c) assertion-shaped placeholders (assertion
   syntax over a body with no behavior under test). RED/GREEN evidence drawn
   from these classes is fabricated — replace it with a behavioral assertion.
   A test or instrument authored outside the plan's item list — including a
   test asserting byte-value identity over build outputs — is the
   performative-artifact class: the reviewer flags it under the finding bar,
   and it is retired or refused, never credited as diligence.
8. **Narration-to-deliverable bound.** When a work cycle accumulates
   methodology-only turns — visible scaffolding, dumps, hypothesis chains
   producing zero deliverable code — beyond a small handful, stop: surface
   the narration-to-deliverable ratio and halt for direction with an
   open-ended clarification request per the floor's standing formula.
   Unbounded self-directed exploration is not diligence.
9. **Sub-agents are judgment, not ritual.** Dispatch one when a scoped task
   genuinely benefits; work inline when that is simply better. Dispatched work
   gets a clean-room prompt and a result back (YAML) — no chain theater.
   **Short-path inline default.** For a change on the short path — the path
   [the change gate](../work/SKILL.md) defines — the default is working
   inline in the agent's own context; a sub-agent dispatch for that work
   carries the scoped reason in the dispatch prompt itself — the reason
   travels with the work it justifies, never parked in a record file.
   **Full-path complement.** On the full path, plan-item evidence
   gathering, bulk reads, and framework-internals passes dispatch scoped
   per the allocation card, while the implementing session holds the
   plan, the RED/GREEN verdicts, the test evidence, and integration.

   Read [Dispatch allocation](../dispatch-allocation/SKILL.md) —
   it owns where work runs and how large a dispatch's unit is; the
   complement above applies that principle to the full-path implementation
   work classes.
10. **SC fidelity.** Implementation satisfies each criterion as written — no
    weakening, skipping, deferring, or reinterpreting a criterion to make it
    passable. Fidelity runs in both directions: the implementation adds no
    deliverable the spec or plan does not state, leaves no spec-required
    surface missing, and matches every interface contract the spec or plan
    states as written — a signature, command shape, flag, or other declared
    contract that is present but diverges from what was stated is a finding.
    Drift in any direction is reported — BLOCKED or a reported defect —
    never silently absorbed or silently added. An unimplementable criterion
    produces BLOCKED with the root
    cause; the criterion itself is never modified to admit the implementation.
    Work deferred without a follow-up spec is the
    same as discarded — lost.
11. **Behavioral evidence goes through the harness.** Evidence for a behavioral
   SC is produced only by the `tests-v2` behavioral harness when the
   deliverable lives in the deck repository — load the
   `behavioral-testing` card first and read
   `.opencode/tests-v2/AGENTS.md` as its step 1 requires (`with-test-home` +
   `behavior_run`, artifact + clean-room evaluation, 60-second supervision
   cycle). An ad-hoc `opencode run` is not behavioral
   evidence. When the deliverable lives in a consuming repository, the
   harness route is scope-excluded and behavioral evidence is produced by
   the sanctioned instrument class the `tests-v2/AGENTS.md` Scope Anchor
   declares — Read [the Scope Anchor's sanctioned consuming-repo route](../../tests-v2/AGENTS.md) —
   and importing harness-run machinery (`opencode run` model sessions,
   per-target test homes, the harness's poll-run supervision loop) into
   consuming-repo behavioral verification is prohibited.
12. **Workflow fidelity.** Every step of the pre-implementation checklist, the
    RED/GREEN chain, and the post-implementation gates — including steps
    defined in the implementation-workflow reference — runs in order. A step
    that appears redundant or unnecessary is not grounds to skip, compress,
    reorder, or defer it; the cost of an extra step is negligible against the
    cost of a skipped one. A step that cannot complete stops the cycle per the
    reference's escalation rule — never silently omitted.
    **Adapt and report (the uncovered situation, paired with item 15 and the
    floor's routing clause):** where the governing card's procedure does not
    cover the situation at hand, the agent proceeds under that card's
    governing principle and records the gap — in the deliverable or the
    session's own record, carried into the deliverable where the work has
    one — naming the situation and the principle applied. A procedure that
    does not cover the situation is never treated as covering it, the absence
    of a matching card is never treated as the absence of a duty, and the
    workflow's steps still run as this item states: the report is the added
    disposition, never a licence to skip and never a substitute for a step.

13. **Deprecation encounters.** A deprecation witnessed in the current
    environment (annotation, doc notice, changelog entry, compiler/linter
    warning, live research with sources) is an encounter, not ignorable noise.
    New code never builds on deprecated surface; a drop-in replacement inside
    code the change is already rewriting swaps in-passing — no ceremony; a
    load-bearing deprecation with no route around takes the temporary-use
    exception path (ticket + spec carve-out + escalation); everything else
    files or appends to a `[BITROT]` ticket via a sub-agent. Full protocol:
    [the deprecation encounter protocol](../guidelines/deprecation-encounter-protocol.md).

14. **Database-migration discipline.** When the change touches a database
    schema or its migrations, never modify a schema update after a persistent
    database has applied it, and never execute a schema update against a
    persistent database from content not recorded in any commit — the
    compliant route is new, additive migration content applied from committed
    state. Full guidance (toolkit-agnostic prohibitions, failure-class
    rationale, persistence boundary, uncertainty defaults):
    [the applied-state discipline for database migrations](../guidelines/database-migrations.md).

15. **Derivation, not transplant.** Every element the work adds — code,
    configuration, artifact text, a field, a path, a link form, a structure, a
    claim — traces to a named requirement, a named consumer, or a stated fact
    of the situation, recorded in the deliverable or the session record. The
    agent runs this check element by element, at the moment the element is
    added:
    1. Name the trace: the requirement, consumer, or stated fact the element
       exists for. Does the element have one? (yes / no)
    2. Is the named trace the element's own reason, with the precedent merely
       a reminder where to look — not the reason itself? (yes / no)
    - Both yes: the element stands.
    - Any no: the element is transplanted — remove it, or derive it first
      (the trace comes first, never after adoption). Where the only trace
      offered is the precedent itself — an earlier deliverable, another
      module, a template carried over because it is there — the element is
      transplanted, and transplanting is a defect: the element is derived or
      removed.

16. **A verdict cites its instrument.** A statement that work is verified,
    passing, tested, reproducible, or complete cites the executed output that
    verifies it, in the same deliverable or the same session record. The agent
    runs this check before any verdict is stated:
    1. Was the instrument executed, with its output captured, in this
       session? (yes / no)
    2. Does the instrument's question match the claim's question — it answers
       what the verdict asserts, not a weaker question? (yes / no)
    - Both yes: state the verdict, citing the executed output it stands on.
    - Any no: the verdict is not stated — a verdict satisfied by a label, a
      template token, a file's mere presence, or a plan's assertion is not a
      verdict, and an instrument that answers a weaker question does not
      support the claim. Where the instrument exists but is expensive to run,
      state the cost; the verdict waits for the executed run or is not
      stated.

17. **A quality claim carries its evidence.** A statement that the work is
    robust, idiomatic, complete, well-tested, current, production-ready, or
    otherwise good on some axis carries the check, the cited source, or the
    stated basis that supports it. The agent runs this check before the claim
    is stated:
    1. What check, source, or basis supports the claim on the stated axis?
       (named / not named)
    2. Does the evidence's scope match the claim's scope — the claim asserts
       no more than what was checked? (yes / no)
    - Both satisfied: state the claim with its evidence, scoped as checked.
    - Any no: scope the claim down to the checked evidence, or do not state
      it — a claim asserted from inspection alone, or a one-axis claim stated
      as a general one, is a defect.

18. **An absence claim carries its search scope.** A statement that something
    does not exist, is absent, is unimplemented, is not applicable, or is
    already fixed states the scope of the search that supports it — the
    paths, branches, or sources swept. The agent runs this check before the
    absence claim is stated:
    1. What was swept, by path, branch, or source? (named / not named)
    2. Would the sweep have contained the subject were it present — is the
       stated scope one that would find it? (yes / no)
    - Both yes: state the claim with its scope, naming any excluded path.
    - Any no: do not state the absence as established — widen the search, or
      scope the claim to what was actually swept. A single shallow query, a
      default-branch read, or a recollection of an earlier session is not the
      basis of an absence claim.

**Agent-to-agent format:** structured data one agent creates for another — or
ingests from another — defaults to YAML, marked by the bare `(YAML)` token at
each reference; tool I/O, CLI output, and external configuration keep their
native format; chat prose carries no token.

