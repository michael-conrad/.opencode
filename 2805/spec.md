<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->

# Spec — deck: model identity is runtime data; zero hard-coded model-id strings in deck content; bylines derive `<ModelId>` per session

Work-entry conversion of bug report .opencode#2805 (2026-12-03, triage verdict:
actionable). Triage grounds: §5 freshness gate ran 2026-12-03 — both
session-enumerated repos pulled to their own trunk tips (root
`michael-conrad/opencode-config` main at origin tip; deck checkout main at
`43a9d3500`, its own `origin/main` tip); parent-recorded pointer drift
(`+` in `git submodule status`) recorded here, not resolved — the trunk-tip
checkout governed this spec's reading. Report claims re-verified at the trunk
tip on 2026-12-03 (see Documentation Sources).

## 1. Intent and Executive Summary

**Problem Statement.** The deck hard-codes session-model id strings as
stamped byline/trailer text into tracked files — 125 case-insensitive
`glm-5.3-flash` lines across 125 tracked files at the 2026-12-03 trunk tip
(114 live + 11 archived under `attic/`). Two divergent forms coexist:
98 live occurrences of the stale provider path
`huggingface/zai-org/GLM-5.3-Flash` and 17 live occurrences of
`ollama-cloud/glm-5.3-flash` (one live file carries both). The floor's
identity contract states report identity as byline
`🤖 <AgentName> (<ModelId>) <status>` resolved per session, and the floor's
Environment principle names runtime facts as things agents never hard-code
into the deck. The model id is exactly such a runtime fact: the deck's own
always-injected surface carried its own violation (`floor.md:276`) while the
running session reported `ollama-cloud/glm-5.3-flash` — proving the drift the
contract's wording already forbids.

**Root Cause / Motivation.** The footer-attribution convention treats the
session model id as authoring-time constant text stamped into static file
content. Static content must read as valid state at every future trunk read,
while the session's model id churns per session and provider — so every model
migration invalidates every stamped instance. The two coexisting forms are two
migrations' worth of drift accumulated while the rule that should have
prevented it (Environment principle) already existed but never named model
identity. Runtime surfaces the identity contract already covers (session
start, posted content) derive the id per session; static content was left
carrying constants.

**Approach Chosen.** Identity split by surface class. Live static deck
content carries no identity constants at all — neither session-model ids nor
agent names: existing model-id occurrences are removed or rewritten, and the
static attribution stamp takes the constant-free form
`🤖 Co-authored with AI`, with the byline contract
`🤖 <AgentName> (<ModelId>) <status>` resolved entirely per session.
Runtime-emitted surfaces — the
session-start byline, the byline on posted content, and commit trailers
produced at commit time — carry `<AgentName>` and `<ModelId>` derived from the
running session's context; no emission machinery is added. floor.md's
identity contract gains the explicit statement that `<AgentName>` and
`<ModelId>` are runtime-supplied per session and that live static deck
content never carries an identity constant.

**Revision 2026-12-03 (developer directive, same day).** The developer
directed the deck shall not carry hard-coded agent identities — the
agent-name slot of the static stamp is subject to the same
static-content rule as the model-id slot. R-1, SC-1, SC-2, and SC-4 are
revised accordingly (zero hard-coded identity constants — agent names
included — in live static deck content); the runtime-emitted surfaces
retaining bylines are unchanged.

**Key Design Decisions.**

**Alternatives Considered & Why Discarded.**

1. One-line find/replace of the stale provider path with the currently live
   id — rejected: not structural; the next model migration reintroduces the
   same drift (the report's own ground for demanding a structural fix).
2. Per-session re-stamping — the trailer "computed per session" each time a
   file is authored or edited — rejected: every re-stamp becomes a new
   static constant that goes stale at the next model change; the staleness
   class cannot be eliminated while static content carries the id at all.
3. Generated-trailer substitution as a publishing step — rejected: a
   publish-time stamp is still a write-time constant (the recurrence
   survives until re-stamping runs), and the machinery is unnecessary because
   the model-id-free static form already satisfies the zero-constant
   requirement.
4. Removing file-footer attribution entirely — rejected: the report requires
   zero model-id constants, not zero attribution; removing footers would
   discard the deck's existing attribution convention (including the #2402
   agent-owned auto-fix rationale) without any requirement naming it.

**Key Design Decisions.**

- Surface-class line: the zero-constant surface is the tracked tree at HEAD
  `git grep`; point-in-time runtime artifacts (git commit trailers, posted
  comments, session-start bylines) may carry the model id because they are
  frozen at their emission moment and never re-read as current-state deck
  content. Tradeoff: a commit trailer names the model that produced its
  commit — correct provenance at that moment — while static content stays
  valid at any future trunk tip.
- `attic/` is excluded: the frozen pre-rip archive pending soak and deletion;
  the report's zero-constants scope enumerates live tree classes only.
- Fixture store content under `tests-v2/behaviors/fixtures/` counts as live
  tracked content for the zero-constant check; scenario data that names the
  literal forms updates to mechanism/runtime-shaped data in the same change.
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

## 2. Not Included

- `attic/` archives — frozen pre-rip content pending soak and deletion; the
  report's scope enumerates live tree classes only (11 attic files keep the
  strings).
- Git commit history — commit trailers are immutable point-in-time records;
  the zero-constant surface is the tracked tree at HEAD, never history.
- Consuming repositories' own trees — consuming checkouts (e.g. this deck's
  parent repo, whose AGENTS.md mirrors the stamp) carry deck-inherited
  strings; fixes land only upstream in this deck repo, per the report's own
  note that consuming repositories cannot patch the checkout.
- The dangling `per the attribution reference` pointer in floor.md:15 — a
  pointer-currency concern with no model-id content; not this change.
- Stale `needs-approval` labels on closed issue records — ticket-state
  hygiene, discovered during this triage, repaired in the discovering
  session; not a deck-content requirement of this spec.

## 3. Requirements

- **R-1.** Live tracked deck content SHALL carry zero hard-coded identity
  constants — session-model id strings (the case-insensitive token
  `glm-5.3-flash` and both its observed provider-path wrappings) and agent
  names — across the deck's live tracked
  content: the tree classes the report's `Expected` names (`skills/`,
  `guidelines/`, `floor.md`, `agents/`, `plugins/`, `tools/`, `tests*/`, and
  fixtures) plus `docs/`, which the report's own form table lists
  (`docs/ragsync-service.md`) and the census confirms.
- **R-2.** The floor's identity contract SHALL state that the byline's
  `<AgentName>` and `<ModelId>` are runtime data supplied per session from
  the running session's context, that live static deck content never carries
  an identity constant (model id or agent name), and that the
  identity-bearing byline is emitted on runtime-emitted surfaces (session
  start; byline on posted content; commit trailers at commit time).
- **R-3.** Test and fixture content referencing the literal strings SHALL be
  updated to the post-change mechanism — model-id-free attribution stamps and
  scenario data asserting the runtime-derived form instead of a deck
  constant — and the unit suite SHALL run green through the parent's declared
  build and test commands (`cd .opencode && uv sync`; `cd .opencode && uv run
  pytest`).

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | At completion, no tracked non-attic file at HEAD contains any hard-coded identity constant: the case-insensitive token `glm-5.3-flash` (both observed provider-path forms included), nor an agent name in a static attribution stamp — static stamps take the constant-free form `🤖 Co-authored with AI` | structural | executed grep `git grep -i -I "glm-5.3-flash" -- ':!attic'` returns zero lines, and a census of static stamp lines shows none carrying a parenthesized or suffixed agent name |
| SC-2 | floor.md's Identity contract states `<AgentName>` and `<ModelId>` are runtime-supplied per session, that live static deck content never carries an identity constant, and names the runtime-emitted surfaces | structural | targeted read of floor.md's Identity section: the three statements present, agent-name slot included |
| SC-3 | The unit suite runs green with the change landed | behavioral | executed `cd .opencode && uv run pytest` (after `cd .opencode && uv sync` at the completion commit): exit 0 |
| SC-4 | Fixture/test logic occurrences of the literal forms — the stamped-attribution footers are covered by SC-1; non-footer occurrences number one in the census, the staged byline-format enumeration in `tests-v2/behaviors/fixtures/setup/2584-sc4-directed-card-edit-no-archaeology.sh` — reference the runtime-derived form or the mechanism rather than a deck constant | structural | targeted content inspection of that enumerated staging block: it names the runtime-derived/mechanism form and carries no literal token (the census instrument: case-insensitive grep outside stamped footer positions) |

## 5. Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| Report #2805 (remote: github.com/michael-conrad/.opencode/issues/2805) | source requirements for R-1–R-3 | satisfied (read 2026-12-03) |
| floor.md Identity section | edit target for R-2 | satisfied (file present at trunk tip; edit path known) |
| Parent-declared canonical commands (composing repo AGENTS.md) | instruments for SC-3 | satisfied (declared: `cd .opencode && uv sync`; `cd .opencode && uv run pytest`) |
| Deck trunk tip `43a9d3500` (freshness-gated 2026-12-03) | verification baseline for the census and instruments | satisfied at write time (2026-12-03 freshness gate; SC-1 re-runs at completion) |

## 6. Traceability

| Requirement | Success criteria |
|-------------|-----------------|
| R-1 | SC-1 |
| R-2 | SC-2 |
| R-3 | SC-3, SC-4 |

## 7. Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| Report #2805 | issue | https://github.com/michael-conrad/.opencode/issues/2805 | read via `gh issue view`, 2026-12-03 |
| String census | executed grep | deck checkout at trunk tip `43a9d3500`: 125 tracked files/lines matching case-insensitive `glm-5.3-flash`; 114 live files + 11 `attic/`; 98 live stale-form (`zai-org`) lines; 17 live `ollama-cloud/…` lines; 1 live file carrying both; 33 test/fixture files carrying the stale form | `git grep -i -c "glm-5.3-flash"` and class greps, run 2026-12-03 at `43a9d3500` |
| floor.md (deck floor) | file | `.opencode/floor.md` lines 13–15 (Identity), 276 (stamped footer) | read at `43a9d3500`, 2026-12-03 |
| Byline-format fixture staging | file | `.opencode/tests-v2/behaviors/fixtures/setup/2584-sc4-directed-card-edit-no-archaeology.sh` | read at `43a9d3500`, 2026-12-03 |
| Remote-body byline prohibition | deck reference | `.opencode/skills/spec/references/remote-body-format.md` | read 2026-12-03 |

## 8. Cost Frame

- **SC-1** — the grep costs seconds and is re-runnable at any commit; skipping
  it risks the spec's entire purpose: 125 constants re-accumulate silently at
  every future session stamp.
- **SC-2** — a targeted floor.md read costs seconds; skipping it leaves the
  contract unable to state the rule a future session needs, and the next
  migration recreates the drift.
- **SC-3** — pytest minutes; skipping it ships a byline-convention change with
  broken tests and an unreadable regression gate.
- **SC-4** — one targeted inspection; skipping it lets mechanism-shaped
  fixture data silently regress to a deck constant.
  These costs anchor reasoning; they are not reduction targets.

## 9. Edge Cases

- **Future model/ provider change (session runs another model).** Condition:
  a later session runs a different model id. Expected behavior: static
  stamps stay valid (model-id-free); runtime bylines derive the new id at
  session context; no deck edit required. Resolution: the surface-class split
  (R-2, SC-2).
- **Fixture narrative quotes of historical records.** Condition: a fixture
  mirroring a closed issue's artifact quotes a stamped byline. Expected
  behavior: quote updated to the model-id-free form; the fixture stays
  executable for its scenario. Resolution: R-1/SC-1 (whole-tree check) and
  R-3 (scenario evidence re-run through SC-3).
- **`docs/ragsync-service.md` service configuration.** Condition: the doc's
  model id is a service-configuration value rather than a byline. Expected
  behavior: the doc states the configuration value as runtime/deployment
  data, derivable per deployment, not a constant. Resolution: R-1/SC-1.
- **Validator- or hook-level byline checks.** Condition: a store validator or
  hook compares byline text against a model-id-bearing literal. Expected
  behavior: the check asserts the mechanism-derived form from its own
  runtime context. Resolution: R-3/SC-4, covered by SC-3's suite run.

## 10. Completion gate

Every success criterion in §4 passes before the deliverable is complete;
partial implementation is not permitted.

<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->

🤖 OpenCode (ollama-cloud/glm-5.3-flash)
