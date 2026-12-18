<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, .opencode#2744; adapted from the pre-rip reference/spec-structure-standards.md (tag pre-rip) under the #2744 reconciliation register; rewritten to current-generation doctrine; negative-space coverage — behavior-space negation enumeration in §3, RFC 2119 negation forms, absence-criteria admission in §4, prohibited states/transitions in §9, .opencode#2829 -->

# Spec Structure Standards

Canonical reference defining the mandatory section structure of a local
`spec.md` artifact. Both producers (the spec card's authoring flow) and
validators (the spec card's fresh-context validation dispatch) read this
document via `Read [Text](path)` directives: the writer produces this
structure; the reviewer reads it when verifying conformance — no section list
is ever hard-coded into the checker.

This standard owns structure only. Content prohibitions (invented
requirements, status language, reduction-threshold targets, tracking markers)
are the validation standards' property and are not restated here.

## 1. Intent and Executive Summary

Every spec opens with a preamble carrying exactly these six fields, in this
order, each labeled in bold:

1. **Problem Statement** — what is wrong or missing, stated specifically
   enough that the requirements can aim at it.
2. **Root Cause / Motivation** — why the problem exists and why it must be
   solved now; distinguishes symptom from cause.
3. **Approach Chosen** — the selected solution path at a level concrete
   enough to evaluate.
4. **Alternatives Considered & Why Discarded** — each alternative weighed
   with its rejection ground; "not applicable" is not an entry. This field
   is the research-adequacy record.
5. **Key Design Decisions** — the choices that constrain implementation, each
   naming its tradeoff.
6. **User Intent / Original Prompt** — the developer statements and observed
   failures the spec derives from, quoted verbatim and dated. This field is
   the provenance anchor: the validation dispatch's traceability check reads
   it.

## 2. Not Included

The spec names every exclusion with a one-line rationale. When nothing is
excluded the section states "Nothing is explicitly excluded" — it is never
omitted. The intent preamble's scope claims and this section agree.

## 3. Requirements

Numbered `R-1, R-2, …` statements using RFC 2119 vocabulary: SHALL for
mandates, SHOULD for recommendations, MAY for options, and the negation
forms SHALL NOT and MUST NOT for mandates and impermissible states the
deliverable must not do or must not enter, stated with the same
testability discipline as their affirmative counterparts. Each requirement is
testable independently, and every requirement traces to the developer
statement or observed failure it derives from — the scope-creep guard the
spec card rule 1 states.

At authoring time the requirements enumerate the deliverable's
behavior-space negations as their own duty, owned separately from §2's
Not Included: (1) what the deliverable must not do — every must-not-happen
the stated problem implies carries a criterion, phrased with the negation
forms above where it is a mandate; and (2) which existing behaviors must
remain unchanged — every unchanged behavior the change puts at risk carries
a preservation criterion. §2 excludes scope; this enumeration governs
behavior — the two questions are distinct and neither substitutes for the
other.

## 4. Success criteria

A table with exactly these columns: **ID / Criterion / Class / Instrument**.
Class vocabulary is the spec card rule 4's: `behavioral` or `structural` —
every SC asserts the deliverable's behavior or its content, never what the
toolchain already guarantees. Each instrument names the shape of the check — the Class column's own
vocabulary: `behavioral` for a runtime effect, `structural` for a
fact-decidable or content check — and the subject it observes; each
instrument is a check the agent can run — never prose recall — and observes
the failure the criterion guards against. No instrument executes the
deliverable under specification.
Absence criteria are first-class success criteria: where the requirement is
that something must not exist, must not happen, or must not change, the
criterion states the absence and its instrument observes the absence — the
forbidden state's persistence, the surface's removal, or the unchanged
content holding — never mere existence elsewhere, which cannot verify that
nothing happened.
Each criterion is atomic: one requirement, binary verifiable, no bundling.

## 5. Dependencies

Prerequisites the work needs before it can proceed. Each entry carries
**Reference** (issue number, file path, or skill name), **Relationship** (how
the work depends on it), and **Status** (satisfied or pending, decided at
write time).

## 6. Traceability

A table mapping every requirement to the success criteria that verify it.
Every requirement traces to at least one SC; every SC traces to at least one
requirement — orphan rows in either direction are findings. The
plan-to-SC mapping lives in the plan artifact; this table never carries
implementation state.

## 7. Documentation Sources

Every external source a load-bearing claim cites — document, code, API,
dataset — carries a row: **Source / Type / Location / Verification** (how the
claim was verified: a bounded read of the source the row names, or a bounded
dispatch that read it, dated). No row's verification requires a write-time
search beyond the sources the spec's own requirements and Dependencies name.
A claim the writer could not verify within that bound is recorded as
unverified rather than asserted.

## 8. Cost Frame

Per-SC statement of the verification economics: acting on the verification
costs what, skipping it costs what. The economics a criterion's instrument
carries never price the execution of the deliverable under specification.
Cost frames anchor reasoning; they never become reduction targets — a
numeric threshold is never a pass condition.

## 9. Edge Cases

Boundary conditions and failure modes the criteria must exercise, in the gap
analysis family's shape. Categories follow the change's nature (input
boundaries, state transitions, failure and recovery, concurrency where the
deliverable owns concurrency, prohibited states and transitions); each entry states **Condition**,
**Expected behavior**, and, where applicable, **Resolution**. Categories are
exemplary — the stated problem decides which apply.

## 10. Completion gate

The spec closes with the all-or-nothing statement: every success criterion
passes before the deliverable is complete; partial implementation is not
permitted. The statement is spec content, not a tracking marker; the issue's
validation record (`.issues/{N}/audit/validation.yaml`) owns the loop
history and no other section carries it.

## 11. Adoption posture

The standard binds new authoring wholly and unchanged, and binds revisions
through the spec card rule 6's recorded scoping verdict (whole-artifact-on-touch,
verdict-scoped: a revision whose recorded scoping verdict is `whole-artifact`
converts the entire artifact's layout, not just the touched passages; a
revision whose recorded verdict is `targeted-delta` converts only the touched
passages and their enumerated consumers to the standard and preserves the
remainder of the artifact's existing layout as-is). Existing store artifacts
are not retroactively converted. The body footer allowlist and the
self-containment rule are the spec card rule 6's property — this standard
adds layout, never exceptions: the recorded verdict scopes where the layout
conversion applies, and it is never an exemption from the standard's reach.

<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->

