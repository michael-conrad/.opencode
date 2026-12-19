---
name: programming-principles
description: "Load when designing or writing code — before creating a module, service, or abstraction; choosing between alternative approaches; deciding whether to reuse, extend, or replace existing code; or when reviewing or auditing code — and whenever industry-standard engineering expectations come into question: versioning discipline, compatibility and deprecation, how code is structured and evolved. Owns the working design principles, the cross-language dependency-injection mandate, and general programming practices; language-specific conventions belong to the language cards."
license: MIT
provenance: AI-authored, .opencode#2490
---

<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, .opencode#2490; widened to the general engineering space, .opencode#2557 -->

# programming-principles

Load this card before creating a module, service, or abstraction; when choosing
between alternative approaches; when deciding whether to reuse, extend, or
replace existing code; and when reviewing code.

## Working design principles

1. **Minimal change.** Solve the stated problem; no unrelated refactoring, no
   speculative generality. Targeted improvements only where they serve the
   current goal.
2. **Follow the codebase — fit test first.** Before adopting an existing
   pattern, convention, naming, or structure — from the codebase, a neighbouring
   artifact, or a prior deliverable — the agent runs this fit test:
   1. State the requirement or consumer the adopted element serves. Does the
      element have one? (yes / no)
   2. State the specific fact of the current situation that makes the adopted
      form fit that requirement or consumer. Does such a fact exist?
      (yes / no)
   - Both yes: adopt the form, recording (a) and (b) in the deliverable or the
     session record.
   - Any no: do not adopt the form; record the deviation and its reason
     instead.
   *"The codebase does it this way"*, *"the other module does it this way"*, and
   *"the template has a field for it"* do not count as the fitting fact. The
   deference default stands as this test's qualifier: consistency with the
   surrounding code remains the default a stated fact confirms, never a
   sufficient reason on its own; a consistent codebase still outperforms a
   clever one.
3. **Composition over cleverness.** Small focused units with clear contracts;
   prefer the straightforward version until measurement says otherwise.
4. **Delete dead code.** Unused code is liability; removal is part of the
   change that orphans it.
5. **Tradeoffs are explicit.** When principles conflict (DRY vs clarity,
   abstraction vs directness), state the conflict and choose with a reason —
   silently optimizing for one is how architecture drifts.
6. **Design before code** when the change shapes interfaces or module
   boundaries; the design is stated briefly, then built.

## Dependency injection — mandatory read

**Read [the dependency-injection mandate and tier table](references/dependency-injection.md)
before writing or unit-testing service-style code in any language.** The
enforceable rule is "use a DI approach," not "use framework X": approach problem
solving and unit tests from the point of view of having an available DI approach
of some worth, and use it rather than hand-rolled manual wiring where such an
approach exists. The detail card carries the cross-language recommended-packages
tier table and selection guidance — including cardless languages, which it
covers because the mandate rides this card, not a language card.

## Industry-standard expectations

Two expectations are visible at this level; the depth is one hop away:

- **Versioning discipline** — released artifacts carry version numbers that
  mean something (semver discipline: breaking changes bump the major, features
  the minor, fixes the patch); version operations belong to `version-manager`
  and release-notes artifacts to `changelog-generator` — this card owns the
  expectation, not the operations.
- **Compatibility and deprecation** — internal refactors take clean breaks;
  public APIs with external consumers take deprecation cycles per standard
  practice.

Both expectations carry a dated currency state (verified against the live
semver specification and current platform deprecation guidance, 2026-12-18).
Refresh trigger: before work relies on or extends either expectation after
that date, re-verify against its current source — the detail rows in
[industry-standard practices](references/practices.md) carry each expectation's
source and re-verification wording; a reliance without the re-verification
states the relied-on claim's staleness in the deliverable.

On the consuming side of that expectation: a witnessed deprecation is an
encounter — new code never builds on deprecated surface; a drop-in swap inside
already-rewritten code is compliance, not scope expansion; everything else
tickets. [The deprecation encounter protocol](../guidelines/deprecation-encounter-protocol.md)
owns the encounter side. The same expectations layer applies to database
schema evolution: agent-facing guidance prohibits modifying an already-applied
schema migration and prohibits running schema updates from uncommitted working-tree
content — expectations the
[applied-state discipline for database migrations](../guidelines/database-migrations.md)
owns (full prohibitions, rationale, and boundary).

Read [industry-standard practices](references/practices.md) when versioning,
compatibility, deprecation, or industry-standard practice questions arise in
design or review.

