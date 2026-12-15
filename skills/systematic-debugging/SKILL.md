---
name: systematic-debugging
description: "Load when encountering a bug, error, unexpected behavior, or failing test — or before changing any code to fix an issue. Root cause comes from evidence, not guesses: reproduce first, form hypotheses, test them, and fix the cause rather than the symptom. Also load when a fix \"works\" but the cause is unexplained. Evidence gathering that would flood the debugging session — multi-hypothesis sweeps, log archaeology, dependency or source archaeology — dispatches in atomic units per the dispatch-allocation card; the session keeps hypotheses, verdicts, and the fix. Also load before bulk evidence work in a debugging cycle: log sweeps, dependency archaeology, or multi-source archaeology ahead of a verdict."
license: MIT
provenance: AI-authored, .opencode#2490; tier-scoped #5 rewrite, .opencode#2725; context-economy dispatch rule + description trigger, .opencode#2832
---

<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, .opencode#2490; tier-scoped #5 rewrite, .opencode#2725; context-economy dispatch rule + description trigger, .opencode#2832 -->

# systematic-debugging

1. **Reproduce.** Establish a reliable reproduction before theorizing — an
   unreproducible bug cannot be verified fixed.
2. **Evidence over hypothesis.** Read the actual error, logs, and state;
   trace the failure to its origin. Never claim a root cause without evidence
   pointing at it.
3. **Hypothesis → test.** One hypothesis at a time, each with a test that
   could falsify it. Instrument when observation is cheaper than inference.
4. **Fix the cause.** Symptom patches are defects wearing a fix's clothes.
   The fix explains why the symptom existed.
5. **Regression-proof.** Add the failing case as a behavioral test, stating
   its tier per [the test-discipline skill](../test-discipline/SKILL.md)'s
   mark-on-creation vocabulary —
   `regression` by default, `pr-validation` when the work scope is the
   ticket's PR. Verify the fix with tier-scoped verification per the
   discipline card's run placements: the changed-area tiers the work ran
   (smoke + changed-area regression), not just the repro — never a
   standing full-suite mandate; full-suite runs remain release-boundary or
   explicit-request work. (Scratch observation is `ephemeral` — it is kept
   out of test files, not committed.)
6. **Deprecation encounters in the failure path.** A deprecation warning or
   notice surfaced while debugging (compiler, linter, runtime, logs) is an
   encounter under [the deprecation encounter protocol](../guidelines/deprecation-encounter-protocol.md):
   the fix does not lean further on the deprecated surface, and dependent
   usage found during debugging is ticketed, never silently absorbed.
7. **Dispatch the flood.** Evidence gathering that would flood the debugging
   session — multi-hypothesis sweeps, log archaeology, dependency and source
   archaeology — dispatches in atomic units per the allocation card;
   the debugging session keeps the hypotheses, the verdicts, and the fix.
   Read [Dispatch allocation](../dispatch-allocation/SKILL.md) —
   it owns the allocation and the unit sizing this rule applies.

