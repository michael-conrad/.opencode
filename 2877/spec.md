<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->

# Spec — local-issues emitted-YAML integrity gate: mutations block commits on unparseable records

**Issue:** michael-conrad/.opencode#2877

## 1. Intent and Executive Summary

**Problem Statement.** The deck's validation-record emission guidance
(`skills/spec/references/validation-standards.md`, paired with the
issues card §7 artifact-content-defect trigger) is prose-only, and the
`local-issues` tool's mutation and sync paths commit store artifacts with no
emitted-YAML integrity gate. A writing session that follows the guidance can
still emit a plain scalar carrying an embedded `key:`-pattern
(a verdict line with `word:` followed by a space), and the record —
unparseable YAML — is committed into `issues-data` history by the mutation's
auto-commit. Field reproduction (consuming repo `NewsRx/hermes-ingest-pubmed`,
ticket #370, December 2026): the same defect was committed twice across
validation rounds, each round re-creating the unparseable
`validation.yaml` and pushing it to the store. The store's discovery-side
repair trigger (the validator sweep) catches the artifact only after the
commit; it does not prevent the write.

**Root Cause / Motivation.** The #2755 deliverable bound two halves: a
discovery-side repair trigger (validator findings repaired on discovery) and
an emission-side quoting guidance (prose scalars carrying `key:`-patterns
emitted quoted or folded). Neither half is mechanical at the write moment:
guidance is instruction the writer may still silently violate, and the
validator runs only on explicit sweep. The defect now has two dated field
recurrences on one record, so the next layer is a mechanical gate in the
write path itself: an emitted record that does not parse must not commit.

**Approach Chosen.** Gate the `local-issues` mutation path: before a
mutation's auto-commit lands an emitted YAML artifact (frontmatter, spec,
plan, audit/validation records), the flow parse-validates the record's YAML
(safe-load, the same scanner the store's own validator uses) and, on scanner
error, refuses the commit — reporting the violating file and the scanner
error — leaving the artifact in the working tree for the authoring session to
repair and retry. The sync path carries the same gate: a sync whose staged
store diff introduces an unparseable artifact commits nothing and reports.
The prose emission guidance stays unchanged; the gate is its mechanical
backstop.

**Alternatives Considered & Why Discarded.**
- *Mechanical fold-only constraint (report's option b): every record-writing
  flow always block-folds plain scalars unless proven colon-free.* Discarded:
  it relocates the check into each writing flow's authoring behavior —
  precisely the surface that already failed twice under prose guidance —
  instead of the one code path every record passes through; a scalar can also
  be malformed in ways folding does not prevent.
- *Extending the validate-yaml sweep trigger to run on every session end.*
  Discarded: session-end timing still commits the defect first and repairs
  after; the gate must sit before the commit, not after it.
- *Amending the delivered #2755 spec in place.* Discarded under the issues
  card's delivered-target naming gate: the bug report names the failure and
  the desired gate, not the delivered record; the requirement defauls to the
  creation flow, and the converted record (#2877) is that flow's filing.

**Key Design Decisions.**
- Gate at the auto-commit boundary rather than inside each mutation command's
  authoring step: one choke point covers every mutation class
  (create, update, comment, close, sync-file, sync) and leaves the YAML's
  shape to the writing flow.
- Block, not auto-fix: the gate never rewrites the writer's content; it
  surfaces the scanner error so the authoring session repairs the artifact
  and retries — mechanical rewriting of record content by the tool would
  risk silently altering verdict prose.
- Refuse the commit, not the mutation's non-store side effects: the remote
  interaction (where a mutation class has one) is not fabricated — the gate
  scopes to what commits to `issues-data`, and the pre-commit state of the
  tool's existing behavior is otherwise unchanged.

**User Intent / Original Prompt.**
Developer triage directive: *"triage .opencode#2877"* (2026-12-22). The bug
report itself (.opencode#2877, filed 2026-12-22) states, verbatim: *"The
`.issues` store therefore carried a broken YAML artifact across a sync"* and
*"Expected behavior: the spec card rule 6 / validation-standards emission
guidance should mechanically prevent this: either (a) an emitted-record lint
step that validates the YAML at write time (e.g. `local-issues validate-yaml`
invoked on the record after each mutation by the same workflow that writes
it, gating the commit), or (b) the guidance states a mechanical constraint
the writer cannot violate silently."* Observed failures anchoring the
requirement: two commitments of the same unparseable-record class on
`NewsRx/hermes-ingest-pubmed` ticket #370 across validation rounds 7–9
(December 2026), with the store history carrying a repair commit named
"370: quote the trailing verdict scalar (embedded key: pattern was
unparseable)" before the defect was re-created.

## 2. Not Included

- The prose emission guidance in the validation-standards reference is not
  rewritten — it stays as the first line of defense; the gate adds the
  mechanical backstop (rationale: the guidance's content is the #2755
  delivered deliverable and its wording is not the defect).
- The discovery-side repair trigger (issues §7 artifact-content-defect class)
  is not changed — post-commit repair capability remains, it is simply no
  longer the only layer (rationale: the trigger works; the gap is
  prevention).
- No new YAML schema enforcement beyond safe-load parsability — the gate
  checks parse validity, not schema conformance, matching the validator's
  existing parse-validated surface (rationale: schema taxonomy is the
  validator's established scope, not the observed failure).

## 3. Requirements

- **R-1:** The `local-issues` mutation flow SHALL parse-validate every YAML
  artifact in the mutation's would-be-committed store diff (safe-load
  semantics, including the scanner's embedded-`key:`-pattern detection) and
  SHALL refuse the auto-commit when any staged artifact fails to load,
  reporting the file and the scanner error.
- **R-2:** The `local-issues` sync flow (including the `sync` and
  `sync-file` commands' commit step) SHALL carry the same gate on its staged
  store diff and SHALL commit nothing when an unparseable artifact is
  present.
- **R-3 (must-not-happen):** After the gate lands, the mutation/sync paths
  MUST NOT produce a state where an unparseable YAML artifact enters
  `issues-data` commit history through a successful `local-issues` mutation
  or sync command.
- **R-4 (unchanged behavior):** Mutations and syncs whose store diff contains
  only parseable artifacts SHALL proceed exactly as before the change — a
  well-formed record commit succeeds with no added step, prompt, or output
  beyond the gate's silent pass; the existing `validate-yaml` command, the
  discovery-side repair triggers, and the emission-side prose guidance are
  each unchanged.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | A `local-issues` mutation whose staged store diff contains a YAML artifact with an embedded `key:`-pattern plain scalar (scanner-error shape) fails the auto-commit: the command reports the offending file and scanner error, and `git -C <store>` history carries no new commit containing that artifact. | behavioral | Tier-2 tests-v2 behavioral scenario with a fixture store and a mutation seeding the field defect shape; the session flow's `session.yaml` shows the refused commit and the clean history read against the criterion. |
| SC-2 | A `local-issues sync` whose staged store diff introduces an unparseable artifact commits nothing and reports the gate failure; the `issues-data` branch tip is byte-identical before and after the refused sync. | behavioral | Tier-2 behavioral scenario running the `sync` command with the seeded artifact, comparing branch-tip hashes across the run. |
| SC-3 | A mutation of a parseable YAML artifact succeeds without added gate friction: the commit lands as before the change, with no gate output other than silent pass. | behavioral | Tier-2 behavioral scenario running the same mutation flow with a well-formed record; standard clean-room evaluator dispatch reads `session.yaml` — commit succeeds, history carries the record. |
| SC-4 | The store's existing `validate-yaml` command and the emission-side prose guidance (`validation-standards.md` L401-405) are content-unchanged by the fix. | structural | Diff check of the shipped change: no hunks touching `cmd_validate_yaml` or the guidance passage. |

## 5. Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| `NewsRx/hermes-ingest-pubmed` ticket #370 | Field reproduction the requirements derive from (two dated recurrences of the defect class) | satisfied |
| `.opencode/.issues/2755/spec.md` | Delivered governing spec for the emission guidance and repair trigger this gate backstops; establishes the deferral of prose-fix approaches | satisfied |
| `.opencode/tools/local-issues` | The tool the gate changes; existing `_auto_commit` (L1348-1366) and `cmd_validate_yaml` (L201) are the integration surfaces | satisfied — read 2026-12-22 at trunk tip `c67b12a81` |
| `skills/spec/references/validation-standards.md` | Emission guidance unchanged by this work, referenced as first-line defense | satisfied |

## 6. Traceability

| Requirement | SCs |
|-------------|-----|
| R-1 | SC-1 |
| R-2 | SC-2 |
| R-3 | SC-1, SC-2 |
| R-4 | SC-3, SC-4 |

## 7. Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| validation-standards emission guidance | card reference | `.opencode/skills/spec/references/validation-standards.md` L395-405 (`key:`-pattern emission constraint) | Bounded read 2026-12-22 at trunk tip `c67b12a81`: prose-only constraint present, no mechanical gate. |
| local-issues mutation/sync path | code | `.opencode/tools/local-issues` (`_auto_commit` L1348-1366, `_commit_issues_changes` L1253, `cmd_validate_yaml` L201) | Bounded read 2026-12-22 at trunk tip `c67b12a81`: mutation commits land with no emitted-YAML validation in the write path. |
| Bug report | remote issue | michael-conrad/.opencode#2877 body | Read 2026-12-22 via `gh issue view` (comment set: zero comments). Reproduction steps and expected-behavior statement quoted in the provenance anchor. |
| Delivered #2755 spec | store record | `.opencode/.issues/2755/spec.md` | Bounded read 2026-12-22: R-5/SC-5 bind prose emission guidance; no write-path gate in scope. |

## 8. Cost Frame

- SC-1/SC-2: acting on the instrument costs one harness scenario with a
  seeded fixture store; skipping it costs the gate shipping unverified — the
  exact defect re-enters store history silently on the next recurrence, as it
  did twice on #370.
- SC-3: acting costs one harness scenario with a well-formed record; skipping
  it costs a gate that blocks legitimate writes — a store-wide write outage
  after merge.
- SC-4: acting costs one diff read; skipping it risks silently reverting or
  duplicating the #2755 deliverable's surfaces.

## 9. Edge Cases

| Condition | Expected behavior | Resolution |
|-----------|-------------------|------------|
| Mutation diff contains multiple unparseable artifacts | The gate reports all failing files in one refusal — a single retry cycle must not leak them one per commit attempt | The gate collects all scanner failures in the diff before refusing |
| Gate invoked on a mutation whose diff touches no YAML file (e.g. markdown-only artifact change) | Gate passes silently; behavior identical to pre-change | Parse-validation applies only to YAML-suffixed staged paths |
| `sync` running mid-write by another session sees a partially written artifact | Refusal is the safe outcome — the gate commits nothing and the partial state is re-created by the writer; no history corruption | Same refusal path as SC-2; no lock acquisition is introduced |
| Non-YAML store content (markdown, conf files) staged by the mutation | Never parse-validated; commits as before | R-4's unchanged-behavior boundary |

## 10. Completion gate

Every success criterion in §4 passes before the deliverable is complete;
partial implementation is not permitted.
