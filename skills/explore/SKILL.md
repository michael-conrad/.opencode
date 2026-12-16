---
name: explore
description: "Load when requirements are being explored, decomposed, or brainstormed before a spec exists — open-ended discussion of what to build, problem decomposition, design tradeoffs. One topic at a time, no constrained-choice prompts, research dispatches continue during discussion. Design approval is NOT finalization: only the developer's explicit final statement moves this to spec creation. Codebase investigation inside the discussion — blast radius, concern maps, code-path traces, multi-file sweeps — dispatches scoped codebase-exploration sub-agents in atomic units and works from returned findings instead of bulk in-session reads. Also load before repo archaeology ahead of authoring: multi-file sweeps, dependency archaeology, or code-path trace work during requirements work."
license: MIT
provenance: AI-authored, .opencode#2490; context-economy dispatch rule + description trigger, .opencode#2832
---

<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, .opencode#2490; context-economy dispatch rule + description trigger, .opencode#2832 -->

# explore — requirements exploration

- One question per message, highest importance first, phrased open-ended so
  the developer can answer in their own words; follow-ups derive from the
  developer's words; dimensions are an internal checklist, never output
  sections. The `question` tool's forced picklist is prohibited here — the
  ruling is stated in the floor:
  Read [the floor's authorization vocabulary](../../floor.md).
- Discuss deeply: challenge assumptions, edge cases, counterarguments,
  trade-offs — stated explicitly.
- Research during discussion is normal: dispatch research sub-agents without
  halting the conversation. Every finding gets a live tool call behind it.
- Codebase investigation during requirements discussion — blast radius,
  concern maps, code-path traces, multi-file sweeps — dispatches to a
  codebase-exploration sub-agent in atomic units per the allocation
  card: the discussion session keeps the returned findings and
  trade-offs, never raw file dumps.
  Read [Dispatch allocation](../dispatch-allocation/SKILL.md) —
  it owns the dispatch/inline allocation and the unit sizing this bullet
  applies.
- Analytical artifacts (blast radius, concern map, code paths) are produced
  **when the change actually touches those surfaces** — not as a fixed set.
- **Finalization gate:** design approval is raw input to `spec`. Only an
  explicit, unforgeable developer statement that the design is final ends this
  stage. Never infer it from silence, agreement with sections, or momentum.
  Refinements and clarifications are not finalization. A terminal-stage
  approval (`approved for pr`, …) — Read [the floor's authorization vocabulary](../../floor.md) —
  is such a
  statement — it finalizes the design and carries the item onward.

