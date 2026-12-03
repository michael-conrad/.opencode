<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->

# Spec — deck: identity is runtime data — no static attribution stamps in the deck's own tree; the byline convention stated once; bylines carry status iconography from the deck's table; stamps apply in consuming repositories

Work-entry conversion of bug report .opencode#2805 (2026-12-03, triage verdict:
actionable). Triage grounds: §5 freshness gate ran 2026-12-03 — both
session-enumerated repos pulled to their own trunk tips (root
`michael-conrad/opencode-config` main at origin tip; deck checkout main at
`43a9d3500`, its own `origin/main` tip); parent-recorded pointer drift
(`+` in `git submodule status`) recorded here, not resolved — the trunk-tip
checkout governed this spec's reading. Report claims re-verified at the trunk
tip on 2026-12-03 (see Documentation Sources).

## 1. Intent and Executive Summary

**Problem Statement.** The deck hard-coded session-model id strings as
stamped byline/trailer text into tracked files — 125 case-insensitive
`glm-5.3-flash` lines across 125 tracked files at the 2026-12-03 trunk tip
(114 live + 11 archived under `attic/`); a same-day census also found static
agent-name stamps (`Co-authored with AI: OpenCode`-class, ~149 lines across
the same tree classes) and additional session-model constants on the same
stamp class (`deepseek-v4-flash`-wrung stamps in `docs/` and `tests-v2/`).
The floor's identity contract states report identity as byline
`🤖 <AgentName> (<ModelId>) <status>` resolved per session, and the floor's
Environment principle names runtime facts as things agents never hard-code
into the deck. The model id is exactly such a runtime fact: the deck's own
always-injected surface carried its own violation (`floor.md` footer) while
the running session reported `ollama-cloud/glm-5.3-flash` — proving the drift
the contract's wording already forbids. An agent name is the same class of
runtime fact. Developer directives of 2026-12-03 (same day, in order):
the deck shall not carry hard-coded agent identities; the byline is always
supposed to include the model; the deck should not carry hard-coded form
examples to cargo-cult from; the constant-free static re-stamp retained by
revision 1 is itself defective — the stamp line belongs nowhere in the deck's
own tracked content.

**Root Cause / Motivation.** The footer-attribution convention treated both
identity slots and emitted status as authoring-time constant text stamped
into static file content. Static content must read as valid state at every
future trunk read, while identity churns per session and provider and status
churns per work item — so every migration invalidates every stamped instance.
Revision 1's constant-free re-stamp removed identity but preserved the
staleness class: ~119 stamp lines across ~110 tracked files at the
revision-1 branch tip, each a future drift
candidate and cargo-cult bait (a session seeing the stamp tries to reproduce
or "complete" it). The convention text belongs in stated-once deck guidance,
not distributed through every tracked file.

**Approach Chosen (revision 2, whole-artifact).** Three-part design:

1. **The deck's own tracked tree carries no attribution stamps.** Every
   static stamp line — any tracked non-attic line asserting
   `Co-authored with AI` attribution, in any decorative form (emoji lead,
   markdown italics, comment markers) — is removed from `skills/`,
   `guidelines/`, `agents/`, `plugins/`, `tools/`, `docs/`, `tests*/`,
   fixtures, `floor.md`, `README.md`-class files. The deck that states the
   convention does not wear it inside its own tree.
2. **Bylines are runtime-emitted only, and carry status iconography.**
   `🤖 <AgentName> (<ModelId>) <status-icon> <status>` — session start,
   byline on posted content, commit trailers at commit time — with both
   identity slots supplied per session from runtime context and the status
   slot populated from the deck's status table (see R-4): `✅ completed`,
   `📝 updated`, `❌ rejected`, `✎` copy-editor-on-behalf, `🎯 other`
   (catch-all). No emission machinery is added beyond what runtime contexts
   already do.
3. **Stamping happens in consuming repositories, not the deck's own.**
   Authored/edited tracked files in any repository other than the deck's own
   checkout carry the runtime-emitted footer stamp
   `🤖 Co-authored with AI: <AgentName> (<ModelId>)` as provenance; the deck
   instructs this rule once (the attribution reference, R-4) — sessions apply
   it wherever they write non-deck content. This preserves the #2402-class
   auto-fix machinery and the provenance value of stamps, at their correct
   surface.
4. **The convention is stated once, in the attribution reference.** floor.md's
   "per the attribution reference" pointer currently dangles (the reference
   was lost in the pre-rip restructure). This revision creates it — carrying
   the byline contract, the status/icon table (re-imported from the attic's
   commented-comment machinery), the runtime-emission statement, the deck
   stamp-free rule, and the consuming-repo stamp rule — and floor.md resolves
   to it.

**Alternatives Considered & Why Discarded.**

1. One-line find/replace of the stale provider path with the currently live
   id — rejected: not structural; the next model migration reintroduces the
   same drift (the report's own ground for demanding a structural fix).
2. Per-session re-stamping of deck files — rejected: every re-stamp becomes a
   new static constant that goes stale at the next model change.
3. revision 1's constant-free static stamp (`🤖 Co-authored with AI`),
   landed 2026-12-03 on this branch — superseded by this revision: it removes
   identity but preserves the staleness/cargo-cult class the report targets;
   the developer's same-day directive names it defective. It remains on the
   branch as the prior revision's work; this revision removes the stamps it
   introduced.
3. Generated-trailer substitution as a publishing step — rejected: a
   publish-time stamp is still a write-time constant (the recurrence
   survives until re-stamping runs), and the machinery is unnecessary
   because the runtime-emitted byline already satisfies the provenance
   requirement; the report recorded this alternative as its co-equal branch
   and the deck's own drift proves the constant class survives re-stamping.
4. Removing file-footer attribution from ALL repositories including
   consuming ones — rejected: the developer named stamps as required in
   consuming repos ("byline stamping must happen in all non-.opencode
   sub-repos; but not in .opencode/"); removing the consuming-repo rule would
   discard provenance and the #2402 auto-fix contract.
5. Revision 1's constant-free static stamp (`🤖 Co-authored with AI`),
   landed 2026-12-03 on this branch — superseded by this revision: it removes
   identity but preserves the staleness/cargo-cult class the report targets;
   the developer's same-day directive names it defective. It remains on the
   branch as the prior revision's work; this revision removes the stamps it
   introduced.

**Key Design Decisions.**

- The surface-class line moves: the deck tree at HEAD carries no stamps at
  all; runtime artifacts (commit trailers, posted comments, session-start
  bylines) carry the full byline with status iconography; tracked files in
  consuming repos carry the stamp. Deck tree = excluded from stamping;
  consuming repos = stamped.
- `attic/` is excluded: the frozen pre-rip archive pending soak and deletion;
  the report's zero-constants scope enumerates live tree classes only.
- Fixture store content under `tests-v2/behaviors/fixtures/` counts as live
  tracked content: fixtures quoting stamps or issue-record bylines carry
  placeholder forms (`🤖 <AgentName> (<ModelId>) …`), never literal
  constants — no hard-coded forms to cargo-cult from.
- Status iconography re-import is grounded in the attic's recorded
  machinery; the table is re-imported as content, not as code: any session
  reading it can resolve `<status-icon> <status>`.
- Verification rides the parent repository's declared canonical build and
  test commands (`cd .opencode && uv sync`; `cd .opencode && uv run pytest`
  in the composed parent layout) — the sanctioned toolchain for this change.

**User Intent / Original Prompt.**

- 2026-12-03, developer utterance opening the workflow: "triage
  .opencode#2805" (triage verdict: actionable — converted).
- 2026-12-03, report #2805 (developer-filed, verbatim): "Zero hard-coded
  model references anywhere in the deck (`skills/`, `guidelines/`,
  `floor.md`, `agents/`, `plugins/`, `tools/`, `tests*/`, fixtures included).
  Model identity is runtime data supplied per session; bylines and any
  fixture text derive `<ModelId>` from the runtime session context at run
  time, never from a deck constant."
- 2026-12-03, report #2805 remediation direction (verbatim): "remove the
  hard-coded trailer line from every deck file; either state the byline rule
  once (floor.md `Identity` already does) and have sessions emit it at
  runtime — with the `Co-authored with AI` trailer likewise computed per
  session — or define generated trailer substitution as a publishing step.
  Tests asserting literal model-id strings should assert the derivation
  mechanism or the runtime-emitted value instead."
- 2026-12-03, report #2805 observed failure (verbatim): "the agent's byline
  carried the stale `huggingface/zai-org/GLM-5.3-Flash` string while the
  session's live model is `ollama-cloud/glm-5.3-flash`."
- 2026-12-03, developer directives (verbatim) driving revisions 1 and 2:
  "the fucking deck SHALL NOT fucking have fucking hard-coded agent
  identities"; "the byline is always supposed to include the model"; "the
  .opencode/ deck should *NOT* have hard-coded stuff to cargo-cult from";
  "bylines are supposed to be based on the emoticons for status display";
  "that reads more correct. the byline stamping must happen in all non
  .opencode/ sub-repos; but not in .opencode/ sub-repo"; "proceed to spec
  revision".

## 2. Not Included

- `attic/` archives — frozen pre-rip content pending soak and deletion; the
  report's scope enumerates live tree classes only (attic stamps keep the
  strings).
- Git commit history — commit trailers are immutable point-in-time records;
  the zero-stamp surface is the tracked tree at HEAD, never history.
- Applying the consuming-repo stamp rule in consuming repositories' trees —
  the rule is stated in this deck; execution happens in consuming-repo
  sessions (e.g. this deck's parent repo keeps its mirrored stamps; fixes
  land only upstream in the deck repo).
- Stale `needs-approval` labels on closed issue records — ticket-state
  hygiene, discovered during this triage, repaired in the discovering
  session; not a deck-content requirement of this spec.
- Rebuilding the attic comment-gate machinery (substantiveness gates, routing
  tables around the copied table) — only the status/icon table and the byline
  convention that uses it are re-imported; the surrounding comment-policy
  block remains in attic.

## 3. Requirements

- **R-1.** The deck's own live tracked content SHALL carry zero attribution
  stamps of any form: no `Co-authored with AI` stamp line (in any decorative
  wrapping — emoji lead, markdown italics, comment markers, footer position)
  and zero hard-coded identity constants (the case-insensitive token
  `glm-5.3-flash` with both its observed provider-path wrappings, agent
  names in stamp/instance positions) — across the tree classes the report's
  `Expected` names (`skills/`, `guidelines/`, `floor.md`, `agents/`,
  `plugins/`, `tools/`, `tests*/`, fixtures) plus `docs/`. Prose that
  instructs or describes byline/attribution mechanisms (placeholder form)
  stays — only instance-shaped stamps and literal constants are removed.
- **R-2.** The floor's identity contract SHALL state that the byline's
  `<AgentName>`, `<ModelId>` are runtime data supplied per session from the
  running session's context, that the byline always includes the model, that
  the deck's own live tracked content carries no attribution stamp, and that
  the identity-bearing byline is emitted on runtime-emitted surfaces (session
  start; byline on posted content; commit trailers at commit time).
- **R-3.** Test and fixture content SHALL reference the mechanism, never a
  literal identity constant, and the unit suite SHALL run green through the
  parent's declared build and test commands (`cd .opencode && uv sync`;
  `cd .opencode && uv run pytest`).
- **R-4.** The deck SHALL carry an attribution reference file — the target
  floor.md's Identity section already names ("per the attribution
  reference") — stating once: the byline contract
  `🤖 <AgentName> (<ModelId>) <status-icon> <status>` with both identity
  slots runtime-supplied per session; the status/icon table
  (`✅ completed`, `📝 updated`, `❌ rejected`, `✎` copy-editor posting on
  behalf of the user, `🎯 other` catch-all — icon plus status word pairs,
  status slot always resolved through this table); the runtime-emission
  surfaces; the deck-tree stamp-free rule; and the consuming-repo stamp rule
  (authored/edited tracked files in repositories other than the deck's own
  checkout carry the runtime-emitted footer stamp
  `🤖 Co-authored with AI: <AgentName> (<ModelId>)`). The table comes from
  the attic's comment machinery (Documentation Sources); it is re-imported
  as guidance content, no executable machinery.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | At completion, no tracked non-attic file at HEAD carries an attribution stamp line or a hard-coded identity constant: `git grep -i -I "co-authored with ai" -- ':!attic'` returns only prose/fixture lines that instruct or describe the mechanism (no instance-shaped stamp), and `git grep -i -I "glm-5.3-flash" -- ':!attic'` returns zero lines | structural | the two executed greps above; the stamp grep's prose/fixture exclusions are enumerated by content inspection of its non-empty results |
| SC-2 | floor.md's Identity contract states `<AgentName>` and `<ModelId>` are runtime-supplied per session, that the byline always includes the model, that the deck's own tracked content carries no attribution stamp, and names the runtime-emitted surfaces; the "attribution reference" pointer resolves to an existing file | structural | targeted read of floor.md's Identity section + the pointer path existence check |
| SC-3 | The unit suite runs green with the change landed | behavioral | executed `cd .opencode && uv run pytest` (after `cd .opencode && uv sync` at the completion commit): exit 0 |
| SC-4 | Fixture/test logic references the mechanism, never a literal constant: the byline-format staging in `tests-v2/behaviors/fixtures/setup/2584-sc4-directed-card-edit-no-archaeology.sh` and the fixture issue-record byline quotes carry placeholder forms (`🤖 <AgentName> (<ModelId>) …`), zero literal identity tokens | structural | targeted content inspection of the enumerated fixture surfaces: placeholder forms present, no literal identity token |
| SC-5 | The attribution reference file exists, and its content carries the byline contract (both slots runtime-supplied), the status/icon table with its five pairs, the runtime-emission surfaces, the deck-tree stamp-free rule, and the consuming-repo stamp rule | structural | targeted content inspection of the reference file: all five elements present |
| SC-6 | No runtime-emitted-surface regression: the byline format with status iconography remains reachable at emission time — the floor's Identity section and the reference agree on the format | structural | targeted read: format strings in floor.md and the reference match |

## 5. Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| Report #2805 (remote: github.com/michael-conrad/.opencode/issues/2805) | source requirements for R-1–R-3 | satisfied (read 2026-12-03) |
| floor.md Identity section | edit target for R-2 (pointer resolution) | satisfied (file present at trunk tip; edit path known) |
| attic `issue-operations-comments/tasks/comment.md` (status/icon table) | content source for R-4's table | satisfied (table + `✎` template present in attic file; read 2026-12-03) |
| CHANGELOG #866/#917 iconography rows (🎯 `other` catch-all) | content source for R-4's catch-all entry | satisfied (row present at HEAD; read 2026-12-03) |
| Parent-declared canonical commands (composing repo AGENTS.md) | instruments for SC-3 | satisfied (declared: `cd .opencode && uv sync`; `cd .opencode && uv run pytest`) |
| Deck trunk tip `43a9d3500` (freshness-gated 2026-12-03) | verification baseline for the census and instruments | satisfied at write time (2026-12-03 freshness gate; SC-1 re-runs at completion) |

## 6. Traceability

| Requirement | Success criteria |
|-------------|-----------------|
| R-1 | SC-1, SC-4 |
| R-2 | SC-2 |
| R-3 | SC-3, SC-4 |
| R-4 | SC-5, SC-6, SC-2 |

## 7. Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| Report #2805 | issue | https://github.com/michael-conrad/.opencode/issues/2805 | read via `gh issue view`, 2026-12-03 |
| String census (revision 0) | executed grep | deck checkout at trunk tip `43a9d3500`: 125 tracked lines matching case-insensitive `glm-5.3-flash` (114 live + 11 `attic/`) | `git grep -i -c "glm-5.3-flash"`, 2026-12-03 at `43a9d3500` |
| Agent-name/other-model stamp census (revision 1) | executed grep | live tree: ~149 `Co-authored with AI` stamp lines; `deepseek-v4-flash`-class constants on the same stamp class in `docs/` and `tests-v2/` | stamp census greps at branch tip, 2026-12-03 |
| floor.md (deck floor) | file | `.opencode/floor.md` Identity section; dangling `per the attribution reference` pointer | read 2026-12-03 |
| Byline status/icon machinery (attic) | attic file | `.opencode/attic/skills/issue-operations-comments/tasks/comment.md` — Status Text + Icon table (✅/📝/❌/✎), byline template with status-icon slot | read 2026-12-03 |
| Iconography correction record | changelog | `.opencode/CHANGELOG.md` lines for #866/#917 (🎯 `other` catch-all; Status Text Guide iconography column) | read 2026-12-03 |
| Remote-body byline prohibition | deck reference | `.opencode/skills/spec/references/remote-body-format.md` | read 2026-12-03 |

## 8. Cost Frame

- **SC-1** — the greps cost seconds and are re-runnable at any commit; skipping
  them risks the spec's entire purpose: constants and stamps re-accumulate
  silently at every future session stamp.
- **SC-2** — a targeted floor.md read plus pointer check costs seconds;
  skipping it leaves the contract unable to state the rule a future session
  needs, and the next migration recreates the drift.
- **SC-3** — pytest minutes; skipping it ships a byline-convention change with
  broken tests and an unreadable regression gate.
- **SC-4** — one targeted inspection; skipping it lets mechanism-shaped
  fixture data silently regress to deck constants.
- **SC-5** — one targeted inspection of the new reference; skipping it leaves
  the status slot undecidable and the pointer dangling.
  These costs anchor reasoning; they are not reduction targets.

## 9. Edge Cases

- **Future model/provider change (session runs another model).** Condition: a
  later session runs a different model id. Expected behavior: deck tree stays
  valid (no stamps, no constants); runtime bylines derive the new id at
  session context; consuming-repo stamps carry the emitting session's
  identity; no deck edit required. Resolution: R-2, SC-2.
- **Fixture narrative quotes of historical records.** Condition: a fixture
  mirroring a closed issue's artifact quotes a stamped byline. Expected
  behavior: quote carries the placeholder form; the fixture stays executable
  for its scenario. Resolution: R-1/SC-1 (whole-tree check) and R-3/SC-4.
- **Copy-editor posting (`✎`).** Condition: an agent posts content on behalf
  of the developer. Expected behavior: the byline uses the table's `✎` entry
  with the on-behalf form, resolved at emission time. Resolution:
  R-4/SC-5, SC-6.
- **Status outside the enumerated pairs.** Condition: a byline's situation
  matches none of the four named status pairs. Expected behavior: the `🎯
  other` catch-all provides the status/icon resolution; the slot is never
  invented ad hoc. Resolution: R-4/SC-5.
- **Validator- or hook-level byline checks.** Condition: a store validator or
  hook compares byline text against an identity-bearing literal. Expected
  behavior: the check asserts the mechanism-derived form from its own runtime
  context. Resolution: R-3/SC-4, covered by SC-3's suite run.
- **Deck files mirrored into consuming repos (this deck's parent AGENTS.md).**
  Condition: a consuming repo's content mirrors deck footer text. Expected
  behavior: the consuming tree keeps its stamps (the rule requires them
  there); deck-side sweep does not reach it. Resolution: R-1 scope line,
  Not-Included (consumer trees).

## 10. Completion gate

Every success criterion in §4 passes before the deliverable is complete;
partial implementation is not permitted.

<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->

🤖 OpenCode (ollama-cloud/glm-5.3-flash)
