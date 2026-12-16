---
name: implement
description: "Load when executing an approved plan or making any change during the implementation work cycle — before starting work and before every mid-cycle change. Loads the implementation-workflow reference first (pre-implementation checklist, RED/GREEN chain, post-implementation gates). Run tests and show real output as evidence; use the project's connectors, libraries, and test frameworks from the floor inventory — bespoke reimplementation of what a library provides is a defect. Also load when implementation effort balloons into deep verification of a consumed framework's internals, verification tests of what the build system already guarantees, or methodology-only narration."
license: MIT
provenance: AI-authored, .opencode#2490; short-path inline default, .opencode#2645; deferred-without-follow-up ≡ discarded ≡ lost, .opencode#2845; docs-currentness pointer, .opencode#2670; mid-cycle spec/plan revision duty, developer directive 2026-10-30; blocker-first re-evaluation ordering, .opencode#2784; pr-validation + heavy-regression tier classes + mark-on-creation citation, .opencode#2725; performative-artifact class in Test value, .opencode#2786; full-path complement + allocation-card citation, .opencode#2832
---

<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, .opencode#2490; #582 yaml-contract-format convention; #2550 SC-fidelity mandate; #2557 language/tool call out; #2551 consumables effort bound, fabricated-tests offender classes, narration-to-deliverable bound; test-quality + reverse drift, .opencode#2601; short-path inline default, .opencode#2645; docs-currentness pointer, .opencode#2670; blocker-first spec/plan re-evaluation ordering, .opencode#2784; producer-side behavioral-evidence scope-match, .opencode#2793; full-path complement + allocation-card citation, .opencode#2832 -->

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
   severs the failing state each GREEN is measured against.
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

**Agent-to-agent format:** structured data one agent creates for another — or
ingests from another — defaults to YAML, marked by the bare `(YAML)` token at
each reference; tool I/O, CLI output, and external configuration keep their
native format; chat prose carries no token.

