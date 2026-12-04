<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: authored from the #2788 bug-report record via the issues card's work-entry conversion (.opencode#2707); triage freshness gate ran 2026-12-03 — both session-enumerated repos synced to their remote trunk tips (root 906a2cd, submodule .opencode 7e3670f0); submodule pointer-drift state recorded: parent gitlink 81ac6934 lags the trunk-tip checkout, trunk tip governs this reading. Search-before-filing mandate (.opencode#2756): the store and tracker were searched for an existing open spec covering the pointer-convention requirement class — none found; the closest records (.opencode#2622, .opencode#1323) are closed and the delivered-record naming gate keeps the conversion in this record. -->

# [SPEC-FIX] deck: remote-body-format's AI-facing artifacts pointer is branch-relative `{N}/` on the issues-data branch — the mount-path form produced 404 bodies

## 1. Intent and Executive Summary

**Problem Statement** — The remote-body mandate's AI-facing relative-path artifacts pointer (`.opencode/skills/spec/references/remote-body-format.md`, blockquote-convention section, lines 65–70 at trunk tip 7e3670f0) instructs the writer to name `{issues_prefix}{N}/` — resolved from the repo entry's `issues:` field — but the `issues:` field is the store's working-tree mount path, and the `issues-data` branch tree does not carry that path: the branch is orphan-rooted at the store root and carries `{N}/` directly. A pointer following the mandate therefore names a 404 path on the remote. Witnessed 2026-11-30: two mandate-conformant filings in NewsRx/hermes-ingest-pubmed (#327, #328) each carried `> Agent artifacts: .issues/328/`-class pointers and each required in-place reconciliation to the branch-relative form after the developer reported "link to spec is 404". Verified against this deck's own store 2026-12-03: the `.opencode` `issues-data` tree carries `{N}/` at its root and `issues-data:.issues` is absent.

**Root Cause / Motivation** — The convention conflates two path classes: the store's working-tree mount path (`{issues_prefix}{N}/` — correct for locating store content inside a checkout) and the branch-relative path (`{N}/` — correct for remote-body references, which must resolve on the issues-data tree; `local-issues url --number repo#N --artifacts` already emits the branch-relative form, `tree/issues-data/{N}/`). Both bullets in the mandate's blockquote-convention section — the pointer-line bullet and the no-hardcoded-file-lists bullet — name the mount form as the emitted pointer, so every convention-following filing embeds the defective value, and the read-side repair class then corrects bodies one ticket at a time. The failure recurs per filing until the mandate names the resolving form.

**Approach Chosen** — Amend the blockquote-convention section in place, keeping the mandate single-sourced in the reference card: the pointer-line bullet states the pointer names the branch-relative `{N}/` directory of the `issues-data` branch (the form the tool's URL carries), notes the working-tree mount parenthetically, and the no-hardcoded-file-lists bullet scopes the `{issues_prefix}{N}/` glob to the store-checkout discovery context — never the emitted pointer value.

**Alternatives Considered & Why Discarded** — (1) Tool-backed pointer emission, a `local-issues url` pointer mode carrying the AI-facing line (the report's option (a)): discarded — the URL is already tool-derived and the pointer is a mandated text form whose correctness is a card concern; both reconciled bodies (#327, #328) were fixed by correcting card-directed text, not tool output, and expanding tool surface for a two-word mandate has no observed need. (2) Redefining `{issues_prefix}` itself as branch-relative store root: discarded — the mount-path need is real (checkout-side globbing — the no-hardcoded-file-lists rule's own purpose — and the read-side divergence anchor in the same file); eliminating the term removes correct uses rather than separating the two contexts. (3) No card change, patch each filed body ad hoc through the read-side repair class: discarded — that class repairs divergence, it is not a recurring correction loop for a convention the deck itself mandates defectively; two reconciliations are already on record.

**Key Design Decisions** — (1) The pointer bullet states both forms but binds each to its context (branch-relative = emitted pointer; mount = checkout-side discovery) — tradeoff: one extra clause, and the ambiguity that produced the defect is named rather than left to inference. (2) The fix stays inside the reference card the `issues` card already defers to — verified 2026-12-03 that the `issues` card's §2 carries no restated pointer convention, so no second surface needs syncing — tradeoff: none material.

**User Intent / Original Prompt** — The #2788 record's filed bug-report state on the issues-data store branch is the checkable source; this 2026-12-03 conversion rewrote the record in place (title, labels, body) into this spec, superseding the filed report text. Verbatim, dated:

- 2026-11-30, observed failure, developer: "link to spec is 404" — following a mandate-conformant pointer on the remote.
- The filed report's expected behavior: "the pointer-line mandate should resolve branch-relative paths the way `local-issues url --number repo#N --artifacts` does (that tool emits the correct `tree/issues-data/{N}/` URL), or state explicitly that the pointer names the `{N}/` directory of the `issues-data` branch with the working-tree mount noted parenthetically."
- The filed report's component pointer: `.opencode/skills/spec/references/remote-body-format.md` (blockquote-convention section); adjacent: the `issues` card's §2 creation flow (verified 2026-12-03 — carries no restated pointer convention; no amendment needed there).
- The triage session's directive: "triage .opencode#2788" (2026-12-03, stated in the triage conversation — not part of the record body), the directive opening this triage. Its executed triage verdict: actionable deck work (documentation-class defect in the blockquote-convention section, verified against the deck's own store branch), converted in place per the issues card's work-entry conversion (freshness gate ran before the verdict; grounds recorded in the provenance comment above).

## 2. Not Included

- Tool changes to `local-issues` — a pointer-emission mode names no defect in the tool: it already emits the correct branch-relative URL form; the mandate is the defective artifact. (Alt. 1.)
- Changes to the `issues` card or the floor — no consuming text outside the reference card restates the pointer convention (verified 2026-12-03); the single-sourcing rule keeps the convention in its owning card.
- Reconciliation of past remote bodies carrying mount-form pointers — the read-side repair classes handle those on discovery per their existing trigger; this spec fixes the convention, not past filings. Sole in-flow exception: this record's own remote body, reconciled at conversion toward the corrected form — this record is the deliverable the spec governs.
- Rebranding or removal of `{issues_prefix}` elsewhere in the file — the sizing-doctrine locator, the read-side divergence anchor, and the local record-set section describe store-checkout content and remain correct as written (R-4).

## 3. Requirements

- **R-1 (Pointer-line, SHALL).** The AI-facing relative-path artifacts pointer line mandated in the blockquote-convention section SHALL state the pointer names the **branch-relative `{N}/` directory of the `issues-data` branch** — the path that resolves on the remote (the `tree/issues-data/{N}/` form `local-issues url --number repo#N --artifacts` emits) — and SHALL NOT instruct the writer to name the `{issues_prefix}`-mounted working-tree path as the emitted pointer value.
- **R-2 (Mount note, SHALL).** The pointer-line bullet SHALL note the working-tree mount parenthetically — the same `{N}/` directory is mounted at `{issues_prefix}{N}/` in a store checkout, where `{issues_prefix}` is the repo entry's `issues:` field — so a reader resolving the pointer from a checkout finds the same store folder.
- **R-3 (Glob scoping, SHALL).** The no-hardcoded-file-lists bullet SHALL scope the `{issues_prefix}{N}/` glob directive to the store-checkout discovery context.
- **R-4 (Local uses preserved, SHALL).** The file's mentions of the working-tree mount as a local-content locator — the sizing-doctrine locator, the read-side divergence anchor in the edit-side/read-side trigger section, and the local record-set section — SHALL remain describing local store-checkout content unchanged by this amendment.
- **R-5 (Pointer-value exclusion, SHALL).** The no-hardcoded-file-lists bullet SHALL state explicitly that the `{issues_prefix}`-mounted form is not the remote-body pointer value.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|---|---|---|---|
| SC-1 | The blockquote-convention section's pointer-line bullet states the branch-relative `{N}/` directory of the `issues-data` branch as the pointer's value and carries the parenthetical `{issues_prefix}`-mount note. | structural | Read the file's blockquote-convention section at the implementation commit: the bullet names branch-relative `{N}/` as the pointer value (no longer `{issues_prefix}{N}/` alone) and the mount parenthetical is present. Fail if the bullet names the mount path as the pointer value or lacks the parenthetical. |
| SC-2 | Zero instructions in the file name `{issues_prefix}{N}/` as the remote-body pointer value; every `issues_prefix` mention is a local-content locator, a read-side divergence anchor, or a checkout-scoped glob directive. | structural | Grep the file for `issues_prefix` and for `.issues/{N}/`: classify every hit against R-1/R-3/R-4/R-5's named contexts; zero hits serve as the emitted pointer value in the blockquote-convention section. |
| SC-3 | The non-pointer mount-path mentions (sizing-doctrine locator, read-side divergence anchor, record-set section) survive the amendment byte-exactly. | structural | Byte-exact assertion: capture those passages before the amendment, diff after — only whitespace normalization through untouched regions is absent; the passages' text is identical. |
| SC-4 | The no-hardcoded-file-lists bullet carries an affirmative statement naming the `{issues_prefix}`-mounted form as not the remote-body pointer value. | structural | Read the file's no-hardcoded-file-lists bullet at the implementation commit: the bullet contains the explicit exclusion statement beside the checkout-scoped glob. Fail if the bullet scopes the glob while omitting the exclusion statement. |

## 5. Dependencies

| Reference | Relationship | Status |
|---|---|---|
| `.opencode/skills/spec/references/remote-body-format.md` | the artifact this fix amends (blockquote-convention section; R-4's preserved passages live alongside) | satisfied — read at triage, trunk tip 7e3670f0, 2026-12-03 |
| `.opencode/skills/issues` SKILL.md §2 | consumes the reference for every remote-body filing; must carry no conflicting pointer text | satisfied — read 2026-12-03; defers wholly to the reference |
| `local-issues url --number repo#N --artifacts` | the emitting authority whose URL form the corrected pointer text matches | satisfied — executed 2026-12-03, emits `https://github.com/michael-conrad/.opencode/tree/issues-data/2788/` |
| `.opencode#2622` (closed) | established the remote-body mandates this spec amends — provenance chain for the convention | satisfied — closed; the amendment proceeds in place under this spec |

## 6. Traceability

| Requirement | Success criteria |
|---|---|
| R-1 | SC-1, SC-2 |
| R-2 | SC-1 |
| R-3 | SC-2 |
| R-4 | SC-3 |
| R-5 | SC-4 |

## 7. Documentation Sources

| Source | Type | Location | Verification |
|---|---|---|---|
| remote-body-format.md, blockquote convention | deck reference | `.opencode/skills/spec/references/remote-body-format.md` lines 51–70 at trunk tip 7e3670f0 | read 2026-12-03 |
| remote-body-format.md, sizing doctrine | deck reference | same file, lines 19–26 — the `.issues/{N}/` store-content locator at line 26 (R-4's first preserved passage) | read 2026-12-03 |
| remote-body-format.md, triggers and record set | deck reference | same file, lines 74–110 | read 2026-12-03 |
| `local-issues url` output | tool run | `./.opencode/tools/local-issues url --number .opencode#2788 --artifacts` | executed 2026-12-03 → `https://github.com/michael-conrad/.opencode/tree/issues-data/2788/` |
| issues-data branch tree shape | git state | `git -C .opencode ls-tree --name-only issues-data`; `git -C .opencode cat-file -t 'issues-data:.issues'` | executed 2026-12-03 — `{N}/` at branch root (`2788` present, spec artifacts confirmed); `issues-data:.issues` absent ("path exists on disk, but not in branch") |
| filed 404 evidence + reconciliations | observed failure | NewsRx/hermes-ingest-pubmed issue #328's `.issues/328/`-class pointer and its in-place reconciliation; same class recorded for #327 (from the #2788 report body) | read from the #2788 remote body, 2026-12-03 |
| issues card creation flow | deck card | `.opencode/skills/issues` SKILL.md §2 (remote follows the reference; blockquoted artifacts link named) | read 2026-12-03 — no restated pointer convention |

## 8. Cost Frame

- SC-1, SC-2 — action costs one targeted Read and grep pass over a single reference file (minutes); skipping risks an amended mandate that still names the mount form in one of its bullets — the defect surviving inside the very artifact that fixes it.
- SC-3 — action costs a pre-amendment capture and one diff pass over the preserved passages; skipping risks the amendment silently rewriting a correctly-mount-referencing passage — the byte-preservation the criterion guards.
- SC-4 — action costs one Read of the no-hardcoded-file-lists bullet; skipping risks the glob being scoped while the explicit exclusion the defect's ambiguity class demands stays unstated — R-5 closing unimplemented under a passing gate.

## 9. Edge Cases

- Condition — a repo entry's `issues:` field differs by context (workspace-root prefix vs checkout-relative mount; the parent repo's `.issues/` vs the .opencode entry's `.opencode/.issues/`). Expected behavior — the branch-relative `{N}/` form is identical regardless of mount prefix; one emitted form serves root-repo stores and submodule stores alike (R-1's context-free binding).
- Condition — an agent writing a remote body from inside a store checkout needs to verify the pointer locally. Expected behavior — the R-2 mount parenthetical resolves the same `{N}/` directory inside the checkout as `{issues_prefix}{N}/`; both paths agree on the directory.
- Condition — a read-side session meets a previously filed body still carrying the mount-form pointer. Expected behavior — the read-side repair classes (unchanged per R-4) route the correction to the branch-relative form; the recurring-generation defect does not recur once the mandate is amended.
- Condition — a repo without a store or `issues:` field. Expected behavior — the mandate binds only folder-backed filings (the trigger rule, unchanged); no pointer is generated for a storeless repo, so the convention change adds no case there.

## 10. Completion gate

Every success criterion in this spec passes before the deliverable is complete; partial implementation is not permitted.

🤖 OpenCode (ollama-cloud/glm-5.3-flash) ✅ completed
