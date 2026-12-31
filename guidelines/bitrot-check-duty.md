<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, .opencode#2910 (spec: the .opencode issue store, record 2910; part 2 of the .opencode#2908 engineering-baseline umbrella) -->

# The standing bitrot-check duty

This document is the deck's canonical statement of the standing
bitrot-check duty — the proactive, check-on-touch counterpart of the deck's
reactive on-discovery machinery. It states the check's occasion once; the
preserved machinery keeps its own scope (see
[the deprecation encounter protocol](deprecation-encounter-protocol.md) and
[the reference-currency card](../skills/reference-currency/SKILL.md)).

## R-1 — The duty: check on touch

When the agent reads, uses, cites, or edits deck content, or a dependency
the work touches, the agent checks that content for bitrot in the same
workflow. The check covers the four finding classes:

1. **Staleness** — the content describes a state that is no longer the
   operative state (the card, record, or reference is behind what actually
   holds).
2. **Deprecated surface** — the content recommends, demonstrates, or builds
   on a surface that is deprecated (per the deprecation encounter protocol's
   evidence-based trigger, R-6 there).
3. **Superseded practice** — the content states a practice a newer current
   practice has replaced.
4. **Dead references** — the content points at a path, card, guideline,
   record, or reference that no longer exists or no longer resolves.

The check's occasion rides the work that touches content: coverage grows
with use, not on a schedule. Untouched content is never swept — the duty
states a check occasion, never a sweep obligation.

## R-2 — Resolution in the same workflow

A finding is resolved in the same workflow — never noted-and-waited. The
resolution's route is predicate-decidable on the finding itself:

- **Fact-decidable findings repair on discovery** under the deck's existing
  repair classes: a dead reference repairs to its live path (the content it
  names still exists elsewhere), and a stale citation repairs to its current
  form. The repair is the same-workflow disposition — the touched content
  leaves the touch correct.
- **Intent-decidable or scope-widening findings file the `[BITROT]` ticket**
  under the existing light-filing machinery — the encounter protocol's
  R-4/R-13 path (search before POST, ownership, ticket shape, promotion
  path). A finding whose repair would widen the work's scope is never
  absorbed into the task; a finding whose repair's rightness is a judgment
  call (not a mechanical update to the current truth) is filed, not guessed.
- **The finding's evaluation date travels with it** — the disposition
  records the current-modern-baseline the check evaluated against (the
  clause this document states under R-3), so a later reader can re-derive
  the verdict.

## R-3 — The evaluation baseline: current modern, at decision time

The check evaluates the touched content against the current modern baseline
— the modernization mandate's decision-time standard
([the programming-principles card's principle 7](../skills/programming-principles/SKILL.md),
its decision-time currency clause) — resolved at check time, never against a
recorded or stale baseline. "Current" is judged against what holds now, in
the environment the check runs in. Where part 1's R-6 dead-end situation
arises — the only modern route is dead-ended or would force an
out-of-scope ripple — the finding files through R-2's light-filing
disposition: one `[BITROT]` machinery, the mandate's filing and this
guideline's are the same, never a second parallel ticket.

## R-5 — No retroactive sweeps

The duty's occasion is check-on-touch only. It SHALL NOT be read as
authorizing retroactive mass sweeps of the deck or its repositories as a
standing obligation. The check rides the work that touches content; content
the current work does not touch is not swept. A sweep needs its own
governing spec — a later proposal for a mass sweep is a new scope, answered
there, not executed from this duty. The on-discovery repair classes (the
spec-staleness class) also stay on-discovery: discovering a defect repairs
or files it; discovering nothing calls for no sweep.
