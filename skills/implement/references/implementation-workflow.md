<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, .opencode#2490 (restructured from the pre-rip reference, tag pre-rip); #2557 build-verification row + language/toolchain row; submodule execution boundary, .opencode#2563; #2551 test-value gate at the RED step; test-quality rows, .opencode#2601; docs-currentness step, .opencode#2670; issues-data remediation-first clause in suite-green, .opencode#2681; verify-pass gloss retirement, .opencode#2660; build-tooling exclusivity restatement, .opencode#2654; pr-validation/heavy-regression rows + mark step + suite-green pr-validation surface, .opencode#2725; blocker-first re-evaluation ordering in Escalation, .opencode#2784; bounded three-part final-outputs bar + output-forensics prohibition in the build-verification row, .opencode#2786; modernization-disposition row (.opencode#2909 R-9), 2026-12-31 -->

# Implementation Workflow Reference

Consult at implementation start and before every mid-cycle change.
Work is performed in the agent's own context unless a scoped task genuinely
benefits from a clean-room dispatch — judgment, not ritual.

## Pre-implementation

The pre-implementation baseline gate fires at implementation boundaries only:
at implementation start, before every mid-cycle change, and at the
post-implementation/PR boundary — never before read-only stages. A baseline
surfaced during a read-only stage (brainstorm/explore, spec creation,
investigation, artifact reading) is diagnostic context recorded with that
stage's artifacts; it MUST NOT block that stage's work, because a read-only
stage cannot change a test outcome.

| Step | How | Purpose |
|------|-----|---------|
| baseline | run the smoke tier (plus regression for the target area); record results | confirm a green baseline — a failing baseline is a defect to report, not code around |
| language/toolchain | identify the languages and build tools of the files about to be modified; load their cards (where cards exist) and `programming-principles` | language standards shape the change before the first edit, not after the first defect |
| first-use interface read | before the first invocation in the session of any command-line tool, script, library API, or service interface: read that interface's current documented form — the tool's own `--help`, the owning card's reference, or the upstream documentation at the current version. A failed invocation whose cause is a guessed subcommand, flag, parameter, or signature is a defect under this step, and the interface is read before the next attempt | the interface is never invoked from memory, from a similar tool's shape, or from a prior session's recollection; the failed invocation is the defect, not a cost of discovery the agent may repeat |
| supplied-token fidelity | a token the developer supplies — a qualified issue reference, a path, a flag form, an option word — is used, classified, and routed as literally written: re-read the token verbatim before the first act that consumes it; a rule whose applicability is evaluated against the supplied input is checked against the input as written, never against a reformulated or recalled form; where a rule names a fallback route only for unqualified input, the fallback runs only after the verbatim re-read confirms the input is unqualified | no routing or classification decision runs on the agent's reconstruction of a supplied token (dated instance 2026-12-18: a qualified issue reference was misrouted when the agent classified its own re-typed form); this step runs under the implement card's rule 12 anti-skip binding, the same binding the table's other steps carry |
| authorization | check floor vocabulary + current session state | confirm the change's scope is authorized before modifying files |
| branch | `git-workflow-branch` conventions | feature branch exists before the first file modification |
| docs-currentness | for every surface the change implements against that is documented outside this repository — library APIs, language features, configuration formats, wire formats, dependency versions; the applicable set is the agent's judgment at cycle time — consult the surface's current authoritative documentation (official docs at the current version, the live package registry, or the consumed source and type hints) before the first code-write of that surface, per cycle (a mid-cycle change touching a new such surface re-triggers); state in chat what the current documentation established, briefly and discriminatingly; memory, training data, prior sessions' knowledge, similar-library analogy, and stale posts are not verification; a witnessed deprecation — Read [the deprecation encounter protocol](../../guidelines/deprecation-encounter-protocol.md); composes with the consumed-framework docs pass ([implement](../SKILL.md) item 6) | the change never rests on unverified knowledge of the externally-documented surfaces it implements against — memory and training data are not verification |

## Submodule execution boundary

In a parent repo with submodules, build, test, and verification runs through
the parent repo's own build framework. The agent does not execute a
submodule's own build tooling (its test runner, gates, or quality bars)
directly — foreign verification machinery enforces or silently skips
standards it does not own. The parent's own suite is the gate; the submodule
evolves its CI on its own tracker.

This exclusivity holds in the general work cycle, whichever repo shape the
change lands in — and for a change targeting a submodule of a parent
repository, the root toolchain is the parent repository's: build, test, and
verification run exclusively through the root (parent) repo's documented
wrapper/framework, and the submodule's own wrapper or toolchain is never the
exclusive build toolchain for that change. In every shape the root
repo's own framework is the exclusive build toolchain, and the framework's
own verified failure does not
open a foreign-toolchain route — no alternative distribution, sibling
wrapper, or ad-hoc binary invocation, for any reason, including making a
broken task work (the floor's Build-tooling exclusivity rule). The floor
also owns the instruction-precedence statement: a submodule's own
AGENTS.md build/test guidance is never a build instruction the agent
follows — the root mandate outranks it (see the floor's Build-tooling
exclusivity bullet; the floor owns the wording). A verified
failure of the sanctioned workflow is handled by report-with-evidence-and-halt
(a cannot-continue state) or routing to the owning ticket — never by invoking
a different build toolchain. This completes this reference's escalation rule
below rather than replacing it.

## RED-GREEN chain (per plan item / SC)

| Step | How | Purpose |
|------|-----|---------|
| red | write or run the failing assertion; confirm it fails for the stated reason | the defect is demonstrated, not assumed |
| mark | every test created in the cycle states its tier per the test-discipline card's mark-on-creation vocabulary; scratch observation (print-debug probes, intermediate-value checks — the `ephemeral` class) stays out of test files | unmarked tests are ungoverned tests; scratch probes committed as test files are the accumulation failure the discipline card names |
| test-value gate | the RED assertion targets application behavior — not source-content inspection of the agent's own files, not an environment/framework re-read tautology, not an assertion-shaped placeholder (implement card, Test value) | fabricated evidence never enters the chain |
| test-quality gate | the item's tests cover the edge cases and error conditions relevant to the item's behavior; where the change crosses a module boundary at least one assertion crosses it; no assertion's expected value changes without the asserted behavior changing (implement card, Test value) | a green suite that never exercised the failure shapes or crossed the boundary is not evidence for the item |
| green | minimal change that turns it green | no speculative additions |
| post-regression | re-run the affected tiers (smoke + changed-area regression) | nothing previously working broke |
| verify-inline | the executed check's output is the evidence | never assert success without a run |
| commit | stage the item's files; atomic, descriptive message | one item, one commit — the next item's RED follows this commit, never a later batch RED |

## Test tiers

Default per implementation cycle and per PR: smoke + regression. The full
suite is never the default — running everything every cycle leaves no
capacity for the work itself.

| Tier | Contents | When |
|------|----------|------|
| smoke | fastest end-to-end signals: the system builds/boots and the touched path basically works | every cycle, before commit |
| regression | tests covering the changed area and its direct dependents | every cycle, before commit and PR |
| pr-validation | this PR's ticket-validation tests: prove this PR fixes this ticket | PR-check time only (the suite-green gate's pr-validation surface), never in per-cycle runs; dispositioned at merge (promote / consolidate / retire) |
| heavy-regression | heavyweight regression content (broad e2e, benchmarks, mutation testing) | on-demand or scheduled only — opt-in, never a default run |
| full | the entire suite | release boundaries, explicit developer request, or when tiered runs cannot isolate a failure |

Choosing tiers for a given change is judgment — what changed decides what
regression covers. No script decides scope. Tier definitions and the
mark-on-creation vocabulary are owned by the test-discipline card —
Read [the test-discipline skill](../test-discipline/SKILL.md); this table owns
the run placements.

## Post-implementation

| Step | How | Purpose |
|------|-----|---------|
| test-contract currency | a behavior change updates its dependent tests in the same cycle — when behavior is spec-removed, the stale tests are removed/updated on the same branch | tests contract on behavior; a merged behavior change that leaves its old tests behind re-breaks the suite for every later PR |
| structural | project-local lint/typecheck commands | cheap mechanical facts first |
| build verification | when the change affects build configuration or packaging (or the deliverable is a build artifact): a shallow temp-copy checkout (`git clone --depth 1`) of the tree; the repo's canonical build command sourced from the repo's declared build manifest (ask rather than guess when the manifest does not declare one, and record the confirmed command); the final-outputs assertion is satisfied by exactly three forms — (a) the canonical build's executed result (exit 0, with the project's failure semantics honored as the project defines them: a project whose build emits per-document FAIL attribution lines names zero); (b) provenance freshness — the outputs the deliverable's commit carries are the outputs that build produced over the final sources, established by the build-then-recommit sequencing itself, never by comparing a new build against committed outputs or an earlier build's; (c) the criteria the spec states, verified through the instruments the plan names — content extraction, entry listing, the stated checker. The agent never validates and never debugs the byte values of build-generated outputs: no comparison of a rebuilt output against the committed output or an earlier build's, no hash or hex inspection, no format deep-walk — the sources are the authoritative repository; generated outputs are derived artifacts whose byte values answer no verification question the sources and the stated instruments do not; a build-failure diagnosis reads the build's own error output and the sources — the prohibition covers diagnosis as well as verification. Where the spec or plan states identity, preservation, determinism, or reproducibility as a criterion of a generated surface, the stated instrument runs and exactly it: the agent extends no stated instrument to other outputs, and a project's reproducibility capability (for example a content-derived `SOURCE_DATE_EPOCH` export) is never an invitation to exercise it where no criterion states it | "lint passed" is not "build works" — the built artifact is the deliverable, verified in a pristine checkout, never asserted from the working tree alone |
| suite-green | run the affected tiers (smoke + regression), and the branch's `pr-validation` tests as their PR-check execution surface; every failure is remediated or dispositioned via a filed fix — never passed through as "pre-existing" (#2553). A failure whose remedy is issue-store hygiene (workspace-local repair of issue-store data on the store's `issues-data` branch — YAML validity, record fields, store metadata; agent-owned and authorization-free per the store's workspace guide) routes remediate-in-place: the producing agent repairs the store in the same working session via the store's own tooling, and the gate proceeds on that repair. The filed-fix route stays for failures whose remedy requires implementation authorization — any change outside the issue stores. Full suite only at release boundaries or explicit developer request | a red suite at the PR boundary ships the regression forward |
| verify pass | dispatch the `verify` card's single fresh-context reviewer | zero-finding verdict under the verify card's FAIL path; churn rule applies |
| modernization disposition | per [the programming-principles card's principle 7](../programming-principles/SKILL.md): state each directly-touched unit's disposition — modern form applied, tier-accepted mixed form, or dead-ended with the follow-up `[BITROT]`/modernization-needed filing made — and make the R-6 follow-up filing at this moment; Read [Modernization dead-end filing: the operative record duty](../../../guidelines/deprecation-encounter-protocol.md) before deciding a disposition statement is complete. Un-skippable operative decision, in order: (1) reopen any modernization disposition stated earlier in this change without its record — an assessment, audit list, or report finding — and re-decide it here; (2) a unit this change rewrites or adds an invocation to is directly-touched — the modern route of that invocation is the unit's route wherever its implementation lives, the task's own file-boundary scoping never narrows it; (3) where that route is dead-ended or blocked, file the `[BITROT]`/modernization-needed record in this statement with the five fields (the directly-touched unit; the blocker name and source; the blocked modern route; the decision date; the disposition-statement reference) — a constraint or support document is never the record. A disposition statement that dead-ends a route without the filed record is incomplete; the routing is to the owning card, none restated | the mandate never drifts silently — the decision is stated and the dead end filed |
| PR prep | `git-workflow-pr` conventions | review context for the human gate |

Escalation: any step that cannot complete honestly stops the cycle — first
the re-evaluation pass the implement card's rule 4 mandates (the governing
spec and plan re-adjudicated in place against the blocker's evidence; the
discovery, the amendment or the reasoned no-revision verdict recorded), then
the report: the state, the blocker, and what is needed, carrying the pass's
outcome; never fabricate a pass, and never escalate an open disposition
question the re-evaluation pass settles.
