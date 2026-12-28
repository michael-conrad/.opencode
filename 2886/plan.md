<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->

# Plan — Bounded shell launches (spec `.opencode/.issues/2886/spec.md`)

## 1. Goal

Implements [SPEC] Bounded shell launches (`.opencode/.issues/2886/`): a new,
additive always-injected floor rule mandating a stated kill bound — an
interior `timeout <N>` bound in the command string (universal form), or the
tool's explicit `background: true` + explicit `timeout` parameter for direct
background-mode launches — at every shell launch, plus the R-2 statement of
the tool's `timeout` parameter's operative meaning in the auto-backgrounding
mode. Touches exactly one artifact surface: the deck's
`floor.md` Safety (irreducible) section. Two items; each SC
(SC-3, SC-4 are absence/preservation criteria) is verified by the instrument
of the item whose change creates the lines the criterion checks.

## 2. Execution surface

- Repository: the `.opencode` deck repository (working copy at the parent
  checkout's `.opencode/` submodule path, origin `github.com:michael-conrad/.opencode`).
- Branch: `2886-bounded-shell-launches`, created from the verified trunk tip
  (the deck's `main` at its remote tip — verified at the freshness pass:
  local `main` = `origin/main` = `e3d521f7f`).
- Content is always-injected prose; no build, no test runner, no runtime
  surface — all instruments are content reads and diff reads.

**Boundary exclusions (ground):**

- No `opencode.jsonc` change — R-4; the live config schema exposes no
  governing key (spec §7).
- No skill, guideline, or tooling file change — R-4.
- No modification of any existing `floor.md` provision — R-4; the rule
  lands as a new bullet appended to the Safety (irreducible) list.
- No polling/liveness/wait-state doctrine — R-3 negation; the added text is
  audited for these absences rather than authored around them.
- No platform tool or parameter change — spec §2 exclusion; the added text
  records the platform's existing documented behaviors only.

## 3. Items

### Item 1 — SC-1 (+ SC-3 audit): the R-1 bounded-launch mandate in `floor.md`

- **Deliverable:** one new bullet in `floor.md`'s Safety (irreducible)
  section stating: the agent makes no unbounded shell launch — every shell
  command carries a stated kill bound sized at launch; the interior kill
  bound in the command string itself (`timeout <N> …`) as the universal
  form (it survives the auto-backgrounding event and bounds explicit-
  background launches identically); for a launch made directly with the
  tool's background mode, the tool's explicit `background: true` with an
  explicit `timeout` parameter (the mode's documented stop-at-expiracy
  contract) is the stated bound; the launch-time estimate sizes the bound
  (conservatively where duration is uncertain) and never releases a launch
  from bounding; backgrounded work so bounded self-terminates, and bound
  expiry surfaces through the background completion notification. The
  bullet is drafted to avoid the three R-3-prohibited constructs, so the
  mandate's landing is also SC-3's subject matter.
- **RED:** reading `floor.md` finds no bounded-launch mandate — no rule
  requires a kill bound at shell launch (verified absent 2026-12-28 in the
  spec's §7 table), and the R-1 criterion fails against the current file.
- **GREEN:** append the new bullet to the Safety (irreducible) list; touch
  no other floor provision.
- **Tier marks:** no authored tests — the deliverable is prose; instrument
  class is a content read.
- **Instrument:** (a) content read of the added bullet verifying each named
  SC-1 element is stated: every-launch trigger, sizing discipline
  (estimate sizes, never releases from bounding), interior `timeout` bound
  as universal form, background-mode explicit-`timeout` parameter bound,
  backgrounded work self-terminating, completion notification as the
  expiry-reporting surface. (b) SC-3's absence audit on the same added
  lines: bounded read verifying each of the three R-3 absences — no
  output-polling instruction, no background-liveness loop construct, no
  wait-state instruction contradicting the platform's per-backgrounding
  no-polling notice.
- **Guard:** the pre-change `floor.md` content (R-4 baseline, read
  2026-12-28); guard is Item 2's diff instrument confirming no other
  passage changed.

### Item 2 — SC-2 (+ SC-4 audit): the R-2 `timeout`-parameter-mode statement; the branch's full-diff shape

- **Deliverable:** within the same added bullet (or its contiguous
  follow-on sentence), the statement that the tool's `timeout` parameter,
  in the auto-backgrounding mode (a foreground launch whose wait expires),
  is a foreground-wait/backgrounding trigger whose documented contract ends
  at the backgrounding event — never treated there as a runtime kill bound
  — and the stated reason the interior bound exists: in that mode the
  parameter provides none. Committing this item completes the branch's
  change set, making the branch's diff shape (exactly one file,
  additive-only) concrete and checkable at this item's instrument.
- **RED:** reading `floor.md` with Item 1's bullet in place finds no
  mode-scoped statement of the `timeout` parameter's auto-backgrounding
  semantics — the R-2 criterion fails against the Item 1 state.
- **GREEN:** include the mode-scoped statement and the enabler link in the
  added lines; no change elsewhere.
- **Tier marks:** no authored tests — content-read and diff-read
  instruments.
- **Instrument:** (a) content read of the added lines verifying both halves
  of the SC-2 statement (backgrounding-trigger characterization within the
  auto-backgrounding mode; never a runtime kill bound in that mode) plus
  the stated reason the interior bound exists. (b) SC-4's absence +
  preservation check: `git status` / `git diff main..HEAD` on the
  implementing branch verified to name exactly `floor.md` — no
  `opencode.jsonc` change, no new files, no skill or guideline edits —
  plus a bounded read of the unchanged floor passages (the section list
  and the provisions preceding the added bullet) against the pre-change
  baseline.
- **Guard:** R-4's preservation clause — the diff instrument in (b) is the
  guard; a second guard on SC-2's own content is the instrument's
  element-by-element read against the spec's R-2 wording.

## 4. Dependency order

Item 1 → Item 2. Each item lands its own commit: Item 1's commit is the
mandate bullet; Item 2's commit adds the R-2 statement and completes the
branch's change set, which is what makes Item 2's whole-diff instrument
(`main..HEAD`) checkable at its own execution point. No cycles: neither
item's RED or GREEN depends on a later item.

## 5. Deferrals

- Launch-time bound sizing and the escalating signal form for TERM-ignoring
  work: runtime judgment under R-1's self-termination test, per the spec's
  §9 edge-case resolutions — owned by the mandate's landed text, not by this
  plan.
- No deferred decisions requiring implementation-time choices remain: the
  spec fixes the placement (always-injected surface), the bound forms, and
  the exclusions.

## 6. Traceability

| Item | SC |
|------|----|
| Item 1 | SC-1, SC-3 |
| Item 2 | SC-2, SC-4 |

Every SC is covered by exactly one item's instrument; the two items are
independently committable and revertable content items. No orphan in either
direction.

## 7. Verification summary

- Both items verify through fact checks (content reads and diff reads) run
  at cycle time; SC-3 and SC-4 verify through the absence audits riding
  their creating item's instrument. No authored tests exist anywhere in
  this plan; the deliverable is always-injected prose with no runtime
  surface.
- Cycle-time runs: the four instruments above against the implementing
  branch. PR-check-time runs: none beyond re-reads of the same instruments
  at the review surface.
- Failure modes the instruments do not observe: (a) drafting drift — prose
  that satisfies the named elements while reading poorly or contradicting an
  adjacent floor provision — caught by reviewer judgment at the fresh-context
  verify dispatch; (b) a semantic leak of the R-3 prohibitions through
  paraphrase — caught by the same dispatch reading the added lines against
  SC-3's three absences; (c) a mechanical reformat or accidental edit to an
  untouched floor sentence — caught by Item 2's diff instrument plus the
  dispatch's preservation read.

## 8. Status boundary

No STATUS fields or completion markers in this body; implementation state
lives in the pipeline.
