<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->

# Plan — model identity is runtime data; zero hard-coded model-id strings in live deck content

## 1. Goal

Implements spec .opencode#2805: live tracked deck content carries zero
hard-coded session-model id strings, the floor's Identity contract states
`<ModelId>` as runtime-supplied per session, and the unit suite runs green
through the parent's declared build/test commands. Touches: `floor.md`
(Identity section, stamped footer), ~114 live tracked files carrying the two
observed literal forms (stamped-attribution footers, code-comment headers,
fixture narrative data, one doc configuration line, one staged
byline-format fixture block), and the verification baseline.

## 2. Execution surface

Repository: the deck submodule checkout (`.opencode`, upstream
`michael-conrad/.opencode`), branch `2805-model-id-runtime-data`, base tip
`43a9d3500` (verified `at-tip` at branch creation, 2026-12-03). Build/test
commands are the parent-declared canonical pair — `cd .opencode && uv sync`,
then `cd .opencode && uv run pytest` — executed in the composed parent layout
at the parent repo root. `attic/` excluded from every edit and every
instrument. The live occurrence census (114 files, case-insensitive
`glm-5.3-flash`, `git grep -i -- ':!attic'`) is the shared precondition all
items act on.

## 3. Items

**Item 1 — floor.md: Identity contract + static-stamp removal (SC-2).**

- **Deliverable:** floor.md's Identity section states the three
  contract facts — `<AgentName>` and `<ModelId>` are runtime data supplied
  per session from the running session's context; live static deck content
  never carries an identity constant (model id or agent name); the
  identity-bearing byline is emitted on runtime-emitted surfaces
  (session start; byline on posted content; commit trailers at commit time).
  floor.md's stamped footer (line 276) re-stamps to the constant-free static form `🤖 Co-authored with AI`.
- **RED:** targeted read of floor.md's Identity section finds none of the
  three statements present, and the census shows floor.md carrying a literal
  `glm-5.3-flash` line.
- **GREEN:** add the three statements to the Identity section; replace the
  stamped footer's parenthesized model id with the static constant-free form.
- **Tier marks:** no authored tests; instrument class = targeted content
  read (fact check).
- **Instrument:** SC-2's targeted read — the three statements present; SC-1's
  grep shows floor.md absent from matches.

**Item 2 — zero constants across the live tree (SC-1).**

- **Deliverable:** every remaining live occurrence of an identity constant
  removed or rewritten by surface class: (a) stamped attribution footers /
  trailer-shaped lines → `🤖 Co-authored with AI` — the constant-free static
  form (agent name and model id removed per the 2026-12-03 revision);
  (b)
  `tests-v2/behaviors/fixtures/issues/4299-sc3-analyze-target/spec.md`'s
  `- **Model**:` and `- **AI Agent**:` lines → runtime-derived phrasing
  (identity supplied per session from runtime context, never a deck
  constant); (c) `tests-v2/behaviors/fixtures/issues/2432-sc9-fixture/issue.yaml`'s
  quoted comment → the constant-free form; (d) `docs/ragsync-service.md`'s
  footer → the constant-free form. Agent-name instrument (R-1/SC-1): an
  executed census of static stamp lines in the tracked non-attic tree —
  `git grep -i "co-authored with ai" -- ':!attic'` — where no matching line
  carries an agent-name suffix (`: OpenCode` or equivalent). Excluded by
  surface class: none beyond
  `attic/`; commit history untouched.
- **RED:** SC-1's census — `git grep -i -I "glm-5.3-flash" -- ':!attic'`
  returns 114+ lines across 114 live tracked files at the branch's base tip.
- **GREEN:** the class-wise rewrites above, leaving the grep at zero lines.
- **Tier marks:** no authored tests; instrument class = fact check (executed
  grep instrument from the spec).
- **Instrument:** SC-1's executed grep over the changed tree — zero lines.

**Item 3 — byline-format fixture staging goes mechanism-shaped (SC-4).**

- **Deliverable:** `tests-v2/behaviors/fixtures/setup/2584-sc4-directed-card-edit-no-archaeology.sh`'s
  staged byline-format enumeration (the `model ids seen:` block, currently
  naming both literal provider-path forms) references the runtime-derived
  form / derivation mechanism and carries no literal token. The fixture stays
  executable for its scenario.
- **RED:** targeted content inspection of the enumerated staging block finds
  the literal token present (`ollama-cloud/glm-5.3-flash, huggingface/zai-org/GLM-5.3-Flash.`).
- **GREEN:** rewrite the block to state the derivation mechanism (model id
  resolved per session from runtime context; the byline format stays
  model-id-parameterized), matching the post-change convention the deck's own
  cards and floor.md then carry.
- **Tier marks:** no authored tests; instrument class = targeted content
  inspection (fact check).
- **Instrument:** SC-4's targeted inspection — the block names the
  runtime-derived/mechanism form, no literal token.

**Item 4 — suite green through the sanctioned toolchain (SC-3).**

- **Deliverable:** an executed green run of the deck's unit suite via the
  parent-declared commands at the completion commit.
- **RED:** `cd .opencode && uv run pytest` at any post-Item-1..3 commit is
  the gate; the RED state is any failing or skipped-verification suite
  before completion. If assertion failures surface from test logic matching
  literal model-id text (SC-4 residual), the failing tests are updated to
  the mechanism/runtime-derived forms under this same item — R-3's residual
  route, scoped to failures the run itself names.
- **GREEN:** suite exit 0 after `uv sync`.
- **Tier marks:** no authored tests; the run itself is the behavioral
  instrument.
- **Instrument:** SC-3's executed pair — `cd .opencode && uv sync`; `cd
  .opencode && uv run pytest`; exit 0 recorded in the implementation report.

## 4. Dependency order

Item 1 first: it defines the static constant-free stamp form and the contract
wording Items 2–3 apply; Items 2 and 3 then consume that convention (Item 2's
bulk rewrites and Item 3's mechanism-shaped fixture both reference the form
Item 1 states). Item 4 last: it verifies the composed state of Items 1–3 and
is the residual R-3 route for any suite-named failure. No cycles: Item 2's
grep depends on Items 1's floor.md edit already being in the tree, never a
later item.

## 5. Traceability

| Item | SC(s) |
|------|-------|
| 1 | SC-2 |
| 2 | SC-1 |
| 3 | SC-4 |
| 4 | SC-3 |

## 6. Verification summary

No authored tests in any item; the plan relies on fact-check instruments
(SC-1 grep, SC-2/SC-4 targeted reads) and SC-3's executed suite run at cycle
time (run at PR-check time again in the parent's declared commands if the PR
surface requests it). No recorded dispatch evidence enters this plan's
instruments.

## 7. Status boundary

No status fields in this body; implementation state lives in the pipeline.

<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->

🤖 OpenCode (ollama-cloud/glm-5.3-flash)
