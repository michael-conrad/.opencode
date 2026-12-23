# Spec — local-issues sync-remote-body: compose the mandate's Scope and Impact sections from the numbered spec vocabulary

## 1. Intent and Executive Summary

**Problem Statement** — `local-issues sync-remote-body --number repo#N` derives `{N}/remote.md` from `{N}/spec.md` but composes only three sections (`## 1. Intent and Executive Summary`, `## 3. Requirements`, `## 4. Success criteria`) plus the closing blockquote. The remote-body mandate's Universal minimum requires Problem, **Scope**, Requirements, and **Impact** in the body; the record's spec carries Scope and Impact content, yet neither reaches the mirror — a body written from the mirror verbatim would lose those sections and under-serve the self-sufficiency sizing doctrine.

**Root Cause / Motivation** — `_extract_exec_summary` in `.opencode/tools/local-issues` matches mandate keys (`problem`, `scope`, `requirements`, `impact`, …) against section headings by a fixed containment vocabulary. The spec structure standard's numbered heading vocabulary names the Scope-slot content `## 2. Not Included` and the Impact-slot content `## 8. Cost Frame` — neither heading contains the mandate key (`scope`, `impact`), so those sections drop out of the mirror. The bug was observed live on NewsRx/hermes-ingest-pubmed#370 (2026-12-22): the derived mirror carried the three sections above while its spec carried `## 2. Not Included` and Cost Frame content.

**Approach Chosen** — extend `_extract_exec_summary`'s mandate-key matching with the spec-vocabulary variants the deck's own standards define: the Scope slot matches `Not Included` and `Out of scope` headings in addition to `Scope`; the Impact slot matches `Cost Frame` in addition to `Impact`. Matching stays containment-based against the number-stripped normalized heading, so numbered and unnumbered vocabulary resolve identically.

**Alternatives Considered & Why Discarded** — (1) Rewriting spec headers to mirror the mandate names directly — rejected: the spec structure standard owns spec layout and is not keyed to this verb's matcher; (2) matching every heading loosely — rejected: over-broad containment (`key in normalized`) already risks false positives; the fix adds only the enumerated variants the standards' vocabulary contains, not a wildcard class.

**Key Design Decisions** — one variant list per mandate slot, first emitted match wins (an existing duplicate-emission guard `emitted` extends naturally because each mandate key is emitted at most once); `Cost Frame` maps to the Impact slot because the remote-body mandate's Impact bullet is "consumers, risk, blast radius" whose spec-side carrier is §8 Cost Frame, and the extension bullet list names `Cost Frame` among plan-shaped sections.

**User Intent / Original Prompt** — GitHub issue `.opencode#2880` (2026-12-22, OPEN, zero comments): "[BUG] sync-remote-body derives a mirror missing the Universal-minimum Scope and Impact sections" — Expected behavior: "The derivation composes the mandate's sections as the record's spec carries them: Problem (preamble Problem Statement), Scope (from the spec's Scope/Not Included content), Requirements, Impact (from the spec's Impact/Cost Frame content), the spec-filing extension sections when present, and the closing blockquote — for the record's actual heading vocabulary, numbered or not." Work order (2026-12-22): "use a worktree. implement .opencode#2880".

## 2. Not Included

- No change to `spec.md`-side tooling or the spec structure standard itself — the standard owns spec layout; this verb adapts to it.
- No change to the remote-body mandate (`remote-body-format.md`): the compose order and required sections are already correct in doctrine; only the matcher's vocabulary lags.
- No re-derivation sweep over other records' mirrors: the derivation is run per-record when its workflow touches it (lazy backfill, remote-body-format R-6).
- No behavior change for records whose specs already compose fully (e.g. unnumbered vocabulary with `Scope`/`Impact` headings).

## 3. Requirements

- R-1: `_extract_exec_summary` SHALL compose a `Not Included` section (numbered or not) into the mirror's Scope slot, before Requirements and after the preamble.
- R-2: `_extract_exec_summary` SHALL compose a `Cost Frame` section (numbered or not) into the mirror's Impact slot, in the mandate's order.
- R-3: Each mandate slot SHALL compose at most one section per derivation — where a spec carries both a `Not Included` and an `Out of scope` (or `Scope`) heading, the first in the mandate order wins; no duplicate Scope or Impact slot content.
- R-4: Existing composition SHALL remain byte-stable for records whose specs use the unnumbered vocabulary with headings that already match (`Scope`, `Impact`, `Out of scope`, `Success criteria`, `Approach`, …) — the fix only adds matches, never removes or reorders existing ones.
- R-5: The derivation SHALL remain a one-way extraction: no section is fabricated that the spec lacks, no content is rewritten, and the closing artifacts blockquote/pointer composition is unchanged.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | A numbered spec (`## 2. Not Included`, `## 8. Cost Frame`) yields a mirror whose section list is: exec-summary preamble, Not Included (Scope slot), Requirements, Cost Frame (Impact slot), Success criteria — each carried verbatim | behavioral | pytest unit on `_extract_exec_summary` with a numbered-vocabulary spec fixture; assert the composed section order and headings |
| SC-2 | A spec carrying both `Not Included` and `Out of scope` yields exactly one Scope-slot section (the first in mandate order) and no duplicate | behavioral | pytest unit asserting single Slot emission |
| SC-3 | An unnumbered spec using headings the current code already matches composes the identical output before and after the change | behavioral | pytest unit with an unnumbered fixture; assert output equals the pre-fix composition (captured expectation embedded in the test) |
| SC-4 | The mirror carries no fabricated sections: a spec with no Scope-slot and no Impact-slot material gains neither, and the closing blockquote composition is unchanged | behavioral | pytest unit asserting absence and blockquote bytes via `_compose_mirror_body` pass-through |
| SC-5 | `cd .opencode && uv run pytest` exits 0 on the parent-declared canonical suite | structural | executed `uv run pytest` in the `.opencode` worktree; exit code observed |

## 5. Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| .opencode#2874 (sync-remote-body verb, `_extract_exec_summary`) | the code under fix | satisfied |
| skills/spec/references/spec-structure-standards.md | owns the numbered heading vocabulary (`## 2. Not Included`, `## 8. Cost Frame`) | satisfied |
| skills/spec/references/remote-body-format.md | owns the mandate order and Universal minimum | satisfied |

## 6. Traceability

| Requirement | SCs |
|-------------|-----|
| R-1 | SC-1 |
| R-2 | SC-1 |
| R-3 | SC-2 |
| R-4 | SC-3 |
| R-5 | SC-4 |

## 7. Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| Bug report .opencode#2880 | remote tracker issue | github.com/michael-conrad/.opencode/issues/2880 | bounded read via gh issue view, 2026-12-22 |
| `_extract_exec_summary` | code | .opencode/tools/local-issues:2512–2578 | bounded read, 2026-12-22 |
| Spec structure standard | deck reference | skills/spec/references/spec-structure-standards.md | bounded read, 2026-12-22 (§2 Not Included at line 39, §8 Cost Frame at line 110) |
| Remote body mandate | deck reference | skills/spec/references/remote-body-format.md | bounded read, 2026-12-22 (Universal minimum, compose order) |

## 8. Cost Frame

- SC-1: running the unit costs one pytest invocation in the worktree; skipping it risks shipping a mirror that still drops Scope/Impact — the exact defect this issue reports, reproduced downstream.
- SC-5: the full suite costs minutes; skipping risks breaking #2874's existing extraction guarantees the fix sits on top of.

## 9. Edge Cases

- Spec carrying both `Not Included` and `Out of scope` — covered by SC-2 (single emission, mandate order).
- Spec with no preamble and only Not Included content — the fallback path (`parts` non-empty from any mandate section) already handles partial-composition specs; the fix must not regress that (covered by SC-3/SC-4 fixtures).
- Numbered nested headings (`## A.1 …`) — the number-strip regex already strips multi-level enumeration; unchanged.

## 10. Completion gate

Every success criterion passes before the deliverable is complete; partial implementation is not permitted.
