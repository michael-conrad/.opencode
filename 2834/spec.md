<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->

# Spec: pre-implementation baseline gate — deck-side timing bound (never before read-only stages)

## 1. Intent and Executive Summary

**Problem Statement.** `skills/implement/references/implementation-workflow.md`
owns the pre-implementation baseline gate's semantics but carries no timing
bound — no statement of *when* the gate fires. Consuming-repo AGENTS.md gate
copies therefore re-scope it without any upstream normative text being
violated on its face: a verified copy (hermes-ingest-pubmed AGENTS.md:259,
observed 2026-12-16) applies the gate "Before ANY work begins" and blocks
"Analysis, Spec creation, Investigation, Debugging, Implementation" on a red
full-suite run — a read-only stage can never change a test outcome, so the
block only delays or kills work for a pre-existing failure the stage did not
cause, and it mandates the full suite the deck's own tier model says is
"never the default".

**Root Cause / Motivation.** The deck's rule of record scopes the
pre-implementation table to "at implementation start and before every
mid-cycle change" only implicitly — as a consult-time note — never as an
explicit, citable timing statement. Consuming repos shipping independently
divergent gate wording have no deck-side normative sentence to remediate
against under deck governance.

**Approach Chosen.** State the gate's timing explicitly in
`skills/implement/references/implementation-workflow.md`: the baseline fires
at implementation boundaries — implementation start, before every mid-cycle
change, and the post-implementation/PR boundary — and never before read-only
stages (brainstorm/explore, spec creation, investigation, artifact reading);
a baseline surfaced during a read-only stage is diagnostic context recorded
with that stage's artifacts, not a work block. Existing deck tier statements
("the full suite is never the default"; baseline row = smoke tier plus
target-area regression) are unchanged and now anchor the timing statement.

**Alternatives Considered & Why Discarded.**
- *Consume-side remediation only* (fix the consuming repo's AGENTS.md copy) —
  rejected: every future repo can ship fresh divergent wording; the defect is
  the missing upstream bound, not one downstream copy.
- *Extend the gate to all stages with a relaxed tier* — rejected: inverted
  bound; a read-only stage cannot affect the suite result, so no verification
  value exists at stage entry, and #2819 already owns the opposite bound
  (wider structural gate coverage at implementation boundaries).
- *Leave timing implicit and rely on copy discipline* — rejected: this is the
  observed failure; implicit wording is precisely what permitted the
  re-scope.

**Key Design Decisions.**
- *Timing statement over enforcement mechanism* — the deliverable is normative
  text, not a new runtime gate; tradeoff: conformance stays audit-verifiable
  rather than mechanically enforced, matching how the deck governs reference
  documents.
- *Read-only-stage baseline = recorded diagnostic, not a block* — preserves
  the diagnostic value of an observed red baseline without blocking work that
  cannot change the outcome; tradeoff: a red baseline found at spec stage
  must still be recorded with the stage's artifacts, not ignored.
- *Scope confined to the timing bound* — tier scoping text already exists and
  is cited, not restated or widened (#2819's complementary bound is a
  separate record); tradeoff: smaller diff, narrower remediation surface.

**User Intent / Original Prompt.**
- Remote report .opencode#2834 (filed 2026-12-16), observed-behavior section,
  grep-verified: the consumer's AGENTS.md carries "Before ANY work begins…"
  with an all-stages blocklist on a red suite; the deck's
  implementation-workflow.md consult-time wording ("at implementation start
  and before every mid-cycle change") and tier statements ("the full suite is
  never the default") were read live that session.
- The report's deck-side ask, verbatim: "state the gate's timing explicitly
  in `implementation-workflow.md` (e.g. the pre-implementation baseline fires
  at implementation start / mid-cycle entry / the PR boundary, and read-only
  stages record a red baseline as observed state without blocking)".

## 2. Not Included

- Tier-scoping changes to the baseline row (smoke + target-area regression) —
  existing text is cited, not altered; #2819 owns the coverage dimension.
- Changes to any consuming-repo AGENTS.md copy — each repo remediates against
  the new deck statement under its own governance.
- Any runtime gate or tooling change — the deliverable is documentation
  content in the deck's reference document.

## 3. Requirements

- **R-1** — `skills/implement/references/implementation-workflow.md` SHALL
  state the pre-implementation baseline gate's firing moments explicitly:
  implementation start, before every mid-cycle change, and the
  post-implementation/PR boundary.
- **R-2** — The document SHALL state that a baseline surfaced during a
  read-only stage (brainstorm/explore, spec creation, investigation, artifact
  reading) is diagnostic context recorded with that stage's artifacts, and
  MUST NOT block that stage's work.
- **R-3** — The document MUST NOT leave the pre-implementation section
  without an explicit timing bound. *(absence criterion: no passable reading
  of the section re-scopes the gate to all pipeline stages or to
  "before ANY work begins")*
- **R-4** — Existing behaviors preserved: the document's test-tiers
  statement ("the full suite is never the default"), the baseline row's tier
  scoping (smoke tier plus target-area regression), #2819's complementary
  coverage statement, and all other pre-implementation table content SHALL
  remain unchanged by the timing statement.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | The pre-implementation section names all three firing moments (implementation start, mid-cycle change, post-implementation/PR boundary) | structural | `grep` the file for the timing sentence and confirm the three named moments appear in it |
| SC-2 | A sentence in the pre-implementation section states that read-only-stage baselines are recorded diagnostic context and do not block the stage | structural | `grep` the file for the read-only-stage sentence; read the sentence and confirm it states record-diagnostic-context without blocking |
| SC-3 | The timing statement is located in the pre-implementation section and no sentence in the document supports an all-stages or "before ANY work begins" reading | structural | read the full pre-implementation section plus the baseline and test-tiers rows; assert no sentence contradicts or dilutes the timing bound |
| SC-4 | Test-tiers statement, baseline-row tier scoping, #2819-complementary coverage content, and the rest of the pre-implementation table hold unchanged | structural | byte-exact diff of the edited file against the pre-edit capture shows changes only in the passages SC-1/SC-2/SC-3 govern |

## 5. Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| `skills/implement/references/implementation-workflow.md` | the file the timing statement is added to | satisfied |
| .opencode#2819 (closed) | complementary bound; the timing statement must not alter its coverage statements | satisfied |
| Deck governance card | edits under `skills/` route through deck governance and its PR process | satisfied (this record is the deck-repo artifact) |

## 6. Traceability

| Requirement | Success criteria |
|-------------|------------------|
| R-1 | SC-1 |
| R-2 | SC-2 |
| R-3 | SC-3 |
| R-4 | SC-4 |

## 7. Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| skill document, deck | code/doc | `skills/implement/references/implementation-workflow.md` | read live 2026-12-16 (report filing session) |
| consuming-repo gate copy | doc | hermes-ingest-pubmed `AGENTS.md:259` | grep-verified on disk 2026-12-16 (filing session's observation, quoted in #2834) |
| complementary report | issue record | .opencode#2819 | remote tracker read 2026-12-16 this session |

## 8. Cost Frame

- **SC-1..SC-3:** acting — minutes of grep/read on one file; skipping —
  consumer copies keep an unverifiable re-scope, and the next brainstorm/spec
  session in a gated repo can be blocked by a pre-existing red suite again.
- **SC-4:** acting — one diff assertion; skipping — the timing fix could
  silently rewrite tier semantics and collide with #2819's coverage text.

## 9. Edge Cases

| Condition | Expected behavior |
|-----------|-------------------|
| Red baseline discovered while a read-only stage is already running | recorded with the stage's artifacts as observed context; the stage is not blocked (SC-2) |
| Consumer copy wording "Before ANY work begins" | remediatable against the new explicit timing statement under deck governance (R-1/R-3) |
| Mid-cycle change inside an implementation phase | gate still fires before the change — timing statement widens nothing already covered (SC-1, R-4) |
| #2819 coverage statement in the same document | preserved unchanged (SC-4) |

## 10. Completion gate

All success criteria (SC-1 through SC-4) pass before the deliverable is
complete; partial implementation is not permitted.

<!-- 🤖 OpenCode (ollama-cloud/glm-5.3-flash) -->
