<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->

# Plan — revision 2: deck tree stamp-free, attribution reference with status iconography, stamps scoped to consuming repos

## 1. Goal

Implements the revision-2 spec of .opencode#2805 (whole-artifact rewrite,
2026-12-03): the deck's own tracked tree carries no attribution stamps, the
byline convention (identity slots runtime-supplied, model always present,
status resolved through the re-imported status/icon table) is stated once in
a new attribution reference that floor.md's pointer resolves to, fixtures
carry placeholder forms only, and the unit suite runs green through the
parent's declared build/test commands. Supersedes revision 1's approach —
its landed constant-free stamps are this revision's removal surface.

## 2. Execution surface

Repository: the deck submodule checkout (`.opencode`, upstream
`michael-conrad/.opencode`), branch `2805-model-id-runtime-data`, base tip
`43a9d3500` (revision 1 and the fixture placeholder commits landed above it;
their stamp additions are revision 2's removal surface). Build/test are the
parent-declared canonical pair — `cd .opencode && uv sync`, then
`cd .opencode && uv run pytest` — executed in the composed parent layout at
the parent repo root. `attic/` excluded from every edit and every instrument
(instruments use `':!attic'` pathspecs). The revision-1-tip stamp census
(119 `Co-authored with AI` lines across ~110 tracked files) is the shared
precondition the sweep item acts on.

## 3. Items

**Item 1 — attribution reference created (SC-5).**

- **Deliverable:** a new file, `reference/attribution.md`, carrying five
  elements: (1) the byline contract
  `🤖 <AgentName> (<ModelId>) <status-icon> <status>` with both identity
  slots runtime-supplied per session; (2) the status/icon table — `✅`
  completed, `📝` updated, `❌` rejected, `✎` copy-editor posting on behalf
  of the user, `🎯` other (catch-all) — status always resolved through it;
  (3) the runtime-emission surfaces (session start; byline on posted
  content; commit trailers at commit time); (4) the deck-tree stamp-free
  rule (the deck's own tracked content carries no attribution stamp; the
  stamp text is emitted, never baked into the deck that states the rule);
  (5) the consuming-repo stamp rule (authored/edited tracked files in
  repositories other than the deck's own checkout carry the runtime-emitted
  footer stamp `🤖 Co-authored with AI: <AgentName> (<ModelId>)`). The table
  content transcribes the attic source (attic
  `skills/issue-operations-comments/tasks/comment.md`, Status Text + Icon
  table + `✎` template; `🎯 other` per the CHANGELOG #866/#917 rows).
  `reference/` is the attic's pre-rip directory convention for cross-card
  standard references — the file restores that convention rather than
  inventing a location.
- **RED:** targeted read — no attribution reference file exists anywhere in
  the live tree; `floor.md`'s "per the attribution reference" pointer
  resolves to nothing.
- **GREEN:** create `reference/attribution.md` with the five elements.
- **Tier marks:** no authored tests; instrument class = targeted content
  read (fact check).
- **Instrument:** SC-5's targeted content inspection — all five elements
  present.

**Item 2 — floor.md Identity contract + pointer resolution (SC-2, SC-6).**

- **Deliverable:** floor.md's Identity section states: `<AgentName>` and
  `<ModelId>` are runtime data supplied per session; the byline always
  includes the model; the deck's own tracked content carries no attribution
  stamp; the identity-bearing byline is emitted on the runtime-emitted
  surfaces. The superseded revision-1 sentence ("static attribution stamps
  and file footers take the constant-free form `🤖 Co-authored with AI`")
  is deleted in the same action — the deck-tree stamp-free rule replaces it.
  floor.md's footer stamp line is removed (the floor does not wear the stamp
  it states). The "per the attribution reference" pointer resolves to
  `reference/attribution.md`. floor's byline format strings and the
  reference's contract match (SC-6).
- **RED:** targeted read of floor.md's Identity section — the stamp-free
  statement absent, the revision-1 sentence present, the pointer dangling.
- **GREEN:** the Identity-section rewrite, footer-stamp removal, pointer
  resolution.
- **Tier marks:** no authored tests; instrument class = targeted content
  reads (fact checks).
- **Instrument:** SC-2's targeted read (the four statements + pointer
  existence check) and SC-6's cross-read (floor and reference format strings
  match).

**Item 3 — the sweep: zero stamps across the deck's tracked tree (SC-1,
SC-4 residual).**

- **Deliverable:** every revision-1 stamp line removed from tracked
  non-attic content — the ~119 decorative-form stamp lines (emoji lead,
  markdown italics, comment markers, footer position) across ~110 files,
  including floor.md's footer (Item 2 owns floor.md's other edits; its
  footer-removal instrument re-runs here against the composed tree).
  Mechanism-instruction prose and placeholder-form fixture data stay. The
  2584-sc4 staging block and the 4299-sc3 fixture already carry placeholder
  forms from the same-day fixture commit — SC-4's instrument re-runs against
  the composed tree as the item's residual check, not a rewrite.
- **RED:** the stamp census — `git grep -i -I "co-authored with ai"
  -- ':!attic'` returns 119 lines, ~110 being instance-shaped stamps.
- **GREEN:** remove instance-shaped stamp lines; leave mechanism prose and
  fixture placeholders; re-census to zero instance-shaped results.
- **Tier marks:** no authored tests; instrument class = fact check (executed
  greps).
- **Instrument:** SC-1's two executed greps — stamp grep returning only
  enumerated mechanism-prose/fixture lines (content-inspected), glm grep
  returning zero; SC-4's targeted fixture inspection (placeholder forms, no
  literal identity tokens).

**Item 4 — suite green through the sanctioned toolchain (SC-3).**

- **Deliverable:** an executed green run of the deck's unit suite via the
  parent-declared commands at the completion commit.
- **RED:** the gate is `cd .opencode && uv run pytest` (after `cd .opencode
  && uv sync`) at any post-Item-1..3 commit; any failing or erroring test
  before completion is the failing state. If assertion failures surface from
  suite logic matching removed stamp text, the failing tests are updated to
  the mechanism/runtime-derived forms under this item — R-3's residual
  route, scoped to failures the run itself names.
- **GREEN:** suite exit 0.
- **Tier marks:** no authored tests; the run itself is the behavioral
  instrument.
- **Instrument:** SC-3's executed pair — `cd .opencode && uv sync`; then
  `cd .opencode && uv run pytest`; exit 0 recorded in the implementation
  report.

## 4. Dependency order

Item 1 first: the reference file must exist before Item 2's pointer
resolution can land and before SC-6's cross-read has its second side. Item 2
next: the Identity rewrite consumes the reference (pointer target, format
match) and defines the deck-tree stamp-free rule Items 3's census instruments
expect. Item 3 next: the sweep acts on the composed state of Items 1–2 (its
red state is measured against them; floor.md's statement must not contradict
the tree being swept). Item 4 last: it verifies the composed state of Items
1–3. No cycles: each item's RED depends only on earlier items' commits.

## 5. Traceability

| Item | SC(s) |
|------|-------|
| 1 | SC-5 |
| 2 | SC-2, SC-6 |
| 3 | SC-1, SC-4 |
| 4 | SC-3 |

## 6. Verification summary

No authored tests in any item; the plan relies on fact-check instruments
(SC-1's greps, SC-2/SC-5/SC-6 targeted reads, SC-4's fixture inspection) and
SC-3's executed suite run at cycle time, repeatable at PR-check time. No
recorded dispatch evidence enters this plan's instruments.

## 7. Status boundary

No status fields in this body; implementation state lives in the pipeline.

<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->

🤖 OpenCode (ollama-cloud/glm-5.3-flash)
