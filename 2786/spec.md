<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored 2026-11-30; developer directive session 2026-11-30 (source-authority rule + byte-forensics prohibition, §1 field 6); practice-surface evidence from the sibling store snea-phonetics (#121, #222); composes with .opencode#2713 (SC-authoring layer) and bounds .opencode#2557's build-verification row. -->

# [SPEC] Source authority — bounded verification for generated outputs (no byte forensics)

## 1. Intent and Executive Summary

**Problem Statement:** In deck-driven verification cycles the agent byte-verifies build-generated outputs — rebuild-vs-committed byte comparisons over PDFs, epubs, and built binaries, hash/hex introspection, format deep-walks, and agent-authored tests asserting output byte-identity — and review accepts those assertions as grounds. The behavior surfaced live in the sibling project's store (snea-phonetics, read-only session 2026-11-30): verify rounds 1–2 of [snea-phonetics#222](../../222/audit/validation.yaml) cite "the binaries byte-identical to the canonical build's products" as PASS grounds over criteria whose stated instruments are content extractions, and the PR gate of [snea-phonetics#121](../../121/issue.yaml) logs "tracked PDF byte-identical to the build output" — a rebuild-and-diff freshness check. No stated criterion in either record asks for binary identity; across every recorded verify round (snea-phonetics#121 cycles 1–3, #222 rounds 1–7 or later) the byte comparison caught nothing any stated content instrument did not catch.

**Root Cause / Motivation:** The deck's byte-exactness discipline governs *authoring* surfaces only: `.opencode#2713` delivered the SC subject-matter rule into `skills/spec/` (card rule 4 + the validation standards' defect classes), and the implement card's Test value section already states the test-side rule ("Never test an artifact the build system already guarantees"). No live rule bounds the agent's own verification *practice* over generated outputs. Two surfaces stay unconstrained: (1) the build-verification row (from `.opencode#2557`) demands the final-outputs assertion "exist and are sound (e.g. the built artifact present, its contents inspected)" — wording with no ceiling, which a diligence-seeking agent satisfies by byte forensics; (2) the verify card's reviewer consumes evidence with no grounds-traceability rule, so a conclusive-sounding but unasked-for byte-identity assertion lands as grounds and ratchets subsequent rounds upward. The developer states the governing principle (2026-11-30, §1 field 6): the source file is the authoritative repository; there is no reason to validate and debug gradle, TeX compile byte values, and the like — checking outputs byte-wise is performative with no gain.

**Approach Chosen:** One principle delivered at its three operative surfaces inside two cards of this repository. The producer side (the implement card's build-verification row) is rewritten as a bounded three-part evidence bar — executed build result; provenance freshness; stated content instruments — carrying the output-forensics prohibition, its stated-requirement carve-out, and the source-authority rationale stated once. The reviewer side (the verify card) gains the grounds-traceability clause: grounds trace to the audited criteria set, an instrument answering an unasked question is not evidence, and beyond-the-bar demands are defects flagged — never demands honored. The implement card's Test value section names the performative-artifact class for review flagging. No surface outside the two cards gains a copy.

**Alternatives Considered & Why Discarded:**

1. **Anchor the rule in `floor.md`** — discarded: the always-loaded-surface discipline keeps card-level directives at card level (the ground `.opencode#2713` recorded for the same class of rule).
2. **Extend `.opencode#2713`'s spec-card rule further** — discarded: that rule governs SC authoring; the observed failure is practice beyond stated criteria. Extending the authoring rule duplicates rather than adds.
3. **A tests-v2 behavioral pickup scenario** — discarded: the verify dispatch reading the sharpened cards is the in-flow enforcement point; a scenario is heavier machinery than the observed failure requires (the ground `.opencode#2713` recorded for its own change).
4. **Amend the plan card or `plan-validation-standards.md` too** — discarded: plans derive from specs; the byte-identity practice entered through the two unconstrained surfaces bounded here, not through plan wording — the plan-sanctioned byte-identity entries (snea-phonetics#222 I-4's emitter determinism; the #32/#56 serialization SCs) are stated-requirement instances the carve-out keeps.
5. **Reconcile or annotate the observed-failure records in snea-phonetics** — discarded: those records are point-in-time evidence in another repository's store; the fix is deck-level so every future cycle inherits it, and no cross-repository file change belongs to this spec's scope.

**Key Design Decisions:**

- **Source authority as the stated rationale, stated once (producer side):** the sources are the authoritative repository; generated outputs are derived artifacts; the agent never validates and never debugs the byte values of a derived artifact — byte values carry no verification information the sources and stated instruments do not.
- **Two actors, two clauses, one rule family:** the producer-side bar and the reviewer-side bound each state the obligation of their own actor; neither card restates the other's instruments; no third copy anywhere (single-sourcing discipline).
- **Predicate classification:** the prohibition is intent-decidable — judgment decides; no keyword table, no scripted detection enters any card (the validation standards' no-keyword-tables constitution).
- **The stated-requirement carve-out preserved verbatim in kind:** where a spec or plan states identity, preservation, determinism, or reproducibility as a criterion of a generated surface, the stated instrument runs and exactly it — agent-initiated practice is the target, stated criteria are not.
- **The staleness discipline (`.opencode#2557`'s mechanism) stays;** its honest instrument is procedure — the outputs a commit carries are the outputs the final green build produced — never rebuild-and-diff.

**User Intent / Original Prompt** (verbatim, dated):

- "the agent is excessively pedantic for byte checking GENERATED output files, like PDFs from TEX sources. This is wasteful and useless and pedantic and performative all with no gain. brainstorm a fix spec." (2026-11-30)
- "example project that demonstrates this issue is sibling repo snea-phonetics" (2026-11-30)
- "how in the … hell would I … know the … answer to this question? The … agent keeps creating useless performative tests." (2026-11-30 — redactions: expletives; meaning intact: the developer does not author line-placement decisions; the design derives from evidence)
- "the agent should NOT be … byte verifying the … PDFs or other … outputs like this. it is … performative trash to check … *OUTPUTS* like this." (2026-11-30 — redaction: expletives)
- "I do not want performative tests checking bytes for outputs." (2026-11-30)
- "there is no … reason to … validate and debug gradle, tex compile byte values, etc. the *source* file is the … authoritative repository" (2026-11-30 — redaction: expletives)
- "file spec" (2026-11-30)

The observed failures come from the sibling store evidence read in the same session (§7 documents each).

## 2. Not Included

- `skills/spec/` (card rule 4 and `references/validation-standards.md`) — the SC-authoring layer is `.opencode#2713`'s delivered surface; this change composes with it and adds nothing there.
- `floor.md` — card-scoped directive stays card-level (see Alternatives 1).
- The plan card and `plan-validation-standards.md` — see Alternatives 4.
- The `release-promoter` card — its clean-room gate asserts source-tree identity (git-tree drift over sources), a tree-identity check, not byte forensics over generated outputs; untouched.
- Retroactive reconciliation of observed-failure records (snea-phonetics#121, #222) or of stated-requirement byte-identity criteria in any store (deterministic-serialization SCs; mirror byte-identity sha256 parity) — see Alternatives 5; stated criteria stay legitimate everywhere.
- A tests-v2 behavioral pickup scenario — see Alternatives 3.

## 3. Requirements

- **R-1 — Producer-side evidence bar.** The build-verification row of `skills/implement/references/implementation-workflow.md` SHALL state the final-outputs assertion's evidence as exactly three forms: (a) the canonical build's executed result — exit 0, with the project's failure semantics honored as the project defines them (a project whose build emits per-document FAIL attribution lines names zero); (b) provenance freshness — the outputs the deliverable's commit carries are the outputs that build produced over the final sources, established by the build-then-recommit sequencing itself, never by comparing a new build against committed or prior builds; (c) the criteria the spec states, verified through the instruments the plan names — content extraction, entry listing, the stated checker.
- **R-2 — The output-forensics prohibition.** The same row SHALL state that the agent never validates and never debugs the byte values of build-generated outputs: no comparison of a rebuilt output against the committed output or an earlier build's, no hash or hex inspection, no format deep-walk. The row states the rationale there, once: the sources are the authoritative repository; generated outputs are derived artifacts; a derived artifact's byte values answer no verification question the sources and the stated instruments do not. Diagnosis of a build failure reads the build's own error output and the sources; the prohibition covers diagnosis as well as verification.
- **R-3 — The stated-requirement carve-out.** The same row SHALL carry the carve-out: where the spec or plan states identity, preservation, determinism, or reproducibility as a criterion of a generated surface, the stated instrument runs and exactly it — the agent extends no stated instrument to other outputs, and a project's reproducibility capability (for example a content-derived `SOURCE_DATE_EPOCH` export) is never an invitation to exercise it where no criterion states it.
- **R-4 — Reviewer-side grounds traceability.** The `skills/verify/SKILL.md` evidence rules SHALL state that review grounds trace to the audited criteria set: an instrument answering a question no stated criterion asks is not evidence the reviewer cites (it observes nothing the deliverable owns — the instrument-capability rule's inverse); and that demanding evidence beyond the producer-side bar for build-affecting changes is a defect flagged under the finding bar — never a demand the implementor honors. The verify card gains no second statement of the producer-side instruments; it composes with the implement card's bar.
- **R-5 — Performative-test flagging.** The Test value section of `skills/implement/SKILL.md` SHALL name the flaggable class: a test or instrument authored outside the plan's item list — including a test asserting byte-value identity over build outputs — is the performative-artifact class; the reviewer flags it under the finding bar, and it is retired or refused, never credited as diligence. The section's existing rule ("Never test an artifact the build system already guarantees") is preserved, not restated.
- **R-6 — Single sourcing.** The operative prose of R-1…R-5 SHALL live in exactly the two owning files (`skills/implement/references/implementation-workflow.md`, `skills/implement/SKILL.md`, `skills/verify/SKILL.md`); no third copy enters `floor.md`, `guidelines/`, or any other card; no keyword table or scripted check enters any card.
- **R-7 — Whole-card conversion.** Each substantively edited file SHALL return its entire normative prose under the writing discipline (`.opencode/guidelines/ainglish-writing-discipline.md`) — the whole-card-on-touch rule.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | The build-verification row states the bounded three-part final-outputs bar — executed build result; provenance freshness via the build-then-recommit sequencing; stated-content instruments — with no rebuild-and-diff form listed | structural | Read the row; each part present and actor-bound |
| SC-2 | The row states the output-forensics prohibition (byte-value validation and debugging of build-generated outputs: comparisons, hashes, hex, format walks) with the source-authority rationale stated once, plus the diagnosis clause (failure diagnosis reads the build's own error output and the sources) | structural | Read the row |
| SC-3 | The row carries the stated-requirement carve-out — stated identity/preservation/determinism/reproducibility criteria run their stated instrument and exactly it; capability is never an invitation | structural | Read the row |
| SC-4 | The verify card states that grounds trace to the audited criteria set, that an instrument answering an unasked question is not evidence, and that a beyond-the-bar demand is a defect flagged under the finding bar; no second statement of the producer-side instruments appears | structural | Read the verify card's evidence and instrument-capability rules |
| SC-5 | Test value names the performative-artifact class — tests or instruments authored outside the plan's item list, including byte-identity assertions over build outputs — flagged and never credited as diligence; the existing never-test rule remains, unrestated | structural | Read the Test value section |
| SC-6 | Single sourcing holds: the operative clause phrasing appears only in the two owning files | structural | Search `skills/`, `guidelines/`, and `floor.md` for the operative clause stems ("byte values", "performative-artifact class", "grounds trace") — every match is in an owning file |
| SC-7 | Both substantively edited files' entire normative prose reads under the writing discipline | structural | End-to-end read of each edited file; the discipline's five ambiguity-rule families hold across the whole normative body (judgment recorded in the validation record) |
| SC-8 | Deck validation stays green after the edits | structural | `./.opencode/tools/skildeck lint` exits 0 |

### Per-SC RED/GREEN

- **SC-1/SC-2/SC-3** — RED: read the current build-verification row; it states "exist and are sound (e.g. the built artifact present, its contents inspected)" with no ceiling, no prohibition, no carve-out. GREEN: the row states the three-part bar, the prohibition with its once-stated rationale, and the carve-out. verify: read.
- **SC-4** — RED: the verify card's evidence rules name no grounds-traceability rule; the reviewer cites instruments the criteria set never asked for. GREEN: the clause is present, composed with the instrument-capability rule, and no producer-side restatement appears. verify: read.
- **SC-5** — RED: Test value names no performative-artifact class for beyond-plan authoring. GREEN: the class is named with its flag-and-refuse disposition; the existing rule reads intact. verify: read.
- **SC-6** — verify-only post-condition: post-edit search finds the operative phrasing only in the owning files (pre-change it exists nowhere; the criterion guards against duplication during implementation, and its RED is any third-file match).
- **SC-7** — verify-only: the whole-card conversion is part of each edit's obligation; verified by the end-to-end read.
- **SC-8** — verify-only regression guard: the deck's own validator stays green across the edits.

## 5. Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| `.opencode#2713` (SC subject-matter discipline) | composes — this change covers the practice surface its Not-Included list left out (the implement card); its delivered card text is read at implement | satisfied (live deck surface) |
| `.opencode#2557` (build-verification row and `verify` evidence bar) | ancestor of the amended rows — the three row elements (temp-copy checkout; manifest-sourced canonical build; final-outputs assertion) are preserved and bounded here, not removed | satisfied (row live) |
| The instrument-capability rule (`verify` rule 11, from `.opencode#2601`) | the reviewer clause composes with it as its inverse | satisfied (rule live) |
| `guidelines/ainglish-writing-discipline.md` | whole-card-on-touch conversion target for both edited files | satisfied (live guideline) |
| skill-creator admission gates | each substantively edited card passes them at implement — observed failure (§1), consumers and triggers (the pipeline surfaces named in R-1/R-4/R-5), predicate classification (§1 design decisions), domain match, root-agnostic content, net-zero disposition (Alternatives 2/4) | pending (runtime gate at implement) |

## 6. Traceability

| Requirement | Success criteria |
|-------------|------------------|
| R-1 | SC-1, SC-6 |
| R-2 | SC-2, SC-6 |
| R-3 | SC-3, SC-6 |
| R-4 | SC-4, SC-6 |
| R-5 | SC-5, SC-6 |
| R-6 | SC-6 |
| R-7 | SC-7 (SC-8 guards the whole edit set) |

## 7. Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| `skills/verify/SKILL.md` | edit target | rules 7 (build evidence), 11 (instrument capability) | full read 2026-11-30 |
| `skills/implement/SKILL.md` | edit target | Test value section | full read 2026-11-30 |
| `skills/implement/references/implementation-workflow.md` | edit target | build-verification row | full read 2026-11-30 |
| [`.opencode#2713` spec](../2713/spec.md) | precedent | scope boundary (Not Included), SC form, single-sourcing precedent | full read 2026-11-30 |
| `.opencode#2557` spec | precedent | row origin; staleness mechanism; admission-gate shape | read 2026-11-30 |
| [snea-phonetics#222 validation record](../../222/audit/validation.yaml) | observed failure | rounds 1–2 grounds carry byte-identity of built binaries | grep + read 2026-11-30 |
| [snea-phonetics#121 record](../../121/issue.yaml) | observed failure | PR-gate log "tracked PDF byte-identical to the build output" | read 2026-11-30 |
| [snea-phonetics#222 plan](../../222/plan.md) | evidence base | I-4 stated emitter determinism (carve-out instance); I-5 staleness discipline as procedure | read 2026-11-30 |
| snea-phonetics `paper/phonotactics/build.sh` + `README.md` | evidence base | content-derived `SOURCE_DATE_EPOCH` — stated reproducibility, capability of one build | grep 2026-11-30 |
| `.opencode#2601` provenance (verify card rule 11) | precedent | instrument-capability rule text | read in card 2026-11-30 |

## 8. Cost Frame

- **Action cost:** three prose edits inside two cards; each edit deterministic and individually verifiable; the whole-card conversion adds an end-to-end read-back per deck discipline.
- **Skipping cost:** every build-deliverable cycle re-imports the byte-diff pedantry — full-document rebuilds plus comparisons, cited as grounds across verify rounds, that caught nothing any stated content instrument caught in every recorded round (snea-phonetics#121 cycles 1–3; #222 rounds 1–7 or later), and the reviewer's demand ratchets the implementor's diligence upward against the stated bar.
- **Correctness is the only success metric** — no score for speed, brevity, or economy.

## 9. Edge Cases

1. **Stated determinism criteria.** Condition: a spec or plan states rerun identity as a criterion of a generator it changes (snea-phonetics#222 I-4 "reruns byte-identify"; the #32/#56 serialization SCs). Expected behavior: the stated instrument runs and exactly it; no flag; no extension of the instrument to the built binaries or other outputs. Resolution: the carve-out (R-3).
2. **Artifact-content claims.** Condition: a criterion asserts content of a built artifact ("the fat jar contains the service registration" — `.opencode#2713`'s edge 1). Expected behavior: the jar entry listing is a content extraction — content class, not the byte-forensic class. Resolution: R-1(c) and R-2's rationale distinguish content from byte values.
3. **Same-file section guards and point-in-time records.** Condition: a byte-exact criterion guards passages of a file the same change edits, or a point-in-time record. Expected behavior: legitimate under the spec card's reservation; not flagged. Resolution: the carve-out's preservation class (R-3).
4. **Byte-reproducible build capability.** Condition: a project's build exports a content-derived `SOURCE_DATE_EPOCH` so rebuilds reproduce byte-identically (snea-phonetics `paper/phonotactics/build.sh`). Expected behavior: the capability is never an invitation — exercising it as evidence reads from a stated criterion only. Resolution: R-3.
5. **Diagnosis of a build failure.** Condition: the canonical build fails and the agent seeks cause. Expected behavior: the diagnosis surface is the build's own error output (including emitted FAIL attribution lines) and the sources; byte forensics over a stale artifact stays prohibited. Resolution: R-2's diagnosis clause.
6. **A project without a staleness discipline.** Condition: the repo's build manifest names no output-recording convention. Expected behavior: absence is not an invitation for rebuild-and-diff either — freshness evidence defaults to whatever the plan states; provenance-only remains the producer-side bar. Resolution: R-1(b).

## 10. Completion gate

Every success criterion passes before the deliverable is complete; partial implementation is not permitted.

🤖 Co-authored with AI: OpenCode (ollama-cloud/glm-5.3-flash)
