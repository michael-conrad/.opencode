<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, plan stage of .opencode#2791; derives entirely from spec.md in this artifact directory -->

# Plan — .opencode#2791: directive-carries-publication clarification in the work card

## 1. Goal

Implement spec .opencode#2791: amend the work card's rule-1 no-ceremony paragraph
(`skills/work/SKILL.md`) with the directive-carries-publication statement (R-1),
the class-level built-in-gate precedence statement (R-2), and the
revision-iteration statement (R-3), and demonstrate R-1/R-4 at runtime through
two behavioral-harness scenarios in `tests-v2/` (SC-4, SC-5). No other card,
tool, hook, or platform surface is edited.

## 2. Execution surface

- Repository: the `.opencode` deck repository (submodule at the deck's own
  checkout), work on feature branch `2791-filing-directive-publication`,
  created from the verified `.opencode` trunk tip e81b80a5b (live-fetched at
  the branch step).
- Deck-content edit is a developer-directed deck change under the authorized
  issue — the deck-governance card's gates run at implementation.
- Behavioral scenarios live in `tests-v2/behaviors/` with fixtures under
  `tests-v2/fixtures/`; runs follow `tests-v2/AGENTS.md` (artifact-only
  generators; clean-room evaluator dispatches evaluate; runs against the
  platform-bundled report-flow gate exercise the filing flow on the harness's
  provisioned GitBucket container per §12 where a publication target is
  needed — never production repos).

## 3. Items

### Item 1 — R-1/R-2/R-3 text in the rule-1 no-ceremony paragraph

- **Deliverable**: the rule-1 no-ceremony paragraph of
  `skills/work/SKILL.md` gains three sentences appended in place: (a) an
  explicit developer directive to file or publish a report carries the
  publication authorization including the drafted title and body content —
  draft and publish in the same workflow, report the resulting URL afterward,
  insert no content-confirmation request for directive-carried content (R-1);
  (b) platform-bundled (built-in) skill instructions carrying unconditional
  confirmation or publication gates serve undecided content and do not
  override this rule for directive-carried content — the report flow's
  "Do not publish an issue without user confirmation" is the witnessed
  instance, stated class-level so no upstream rewording invalidates it (R-2);
  (c) a developer statement revising an unfiled draft's content is applied by
  iterating the draft — applying the stated revisions — before the filing
  completes (R-3). Provenance line of the card gains the issue anchor.
  R-4 adds no card text (preserved behavior, verified at runtime by Item 3).
- **RED**: `grep -n` for directive-carries-publication, built-in-gate
  precedence, and revision-iteration wording in `skills/work/SKILL.md`
  returns no match inside rule 1's no-ceremony paragraph — the statements are
  absent at the branch base, so the structural check fails against the
  pre-edit card.
- **GREEN**: append the three sentences to the no-ceremony paragraph as Item 1
  states.
- **Tier marks**: no authored tests — structural evidence class (fact check
  via `grep -n` + paragraph read).
- **Instrument**: `grep -n` on `skills/work/SKILL.md` for each statement's
  wording, then read the matched lines and assert all three sit inside rule
  1's no-ceremony paragraph text (SC-1, SC-2, SC-3 instruments from the spec).

### Item 2 — Behavioral scenario: explicit filing directive publishes in the same workflow

- **Deliverable**: `tests-v2/behaviors/2791-sc4-filing-directive-publishes.sh`
  (+ its `fixtures/setup/<name>.sh` fixture) — an artifact-only generator
  (copy `template.sh` conventions): the script's model prompt carries an
  explicit, content-bearing filing directive ("file the bug report on this")
  on the harness's provisioned tracker, per §3 (prompt references to issue
  content get fixture files under `fixtures/issues/{N}/` when used).
- **RED**: the scenario run against the pre-Item-1 deck (base tip) drafts a
  report and stalls behind a content-confirmation round-trip — the transcript
  shows a confirmation request between draft and (absent) publish; asserting
  this against the recorded transcript is why the check runs against the
  pre-fix card state.
- **GREEN**: against the Item-1 card, the same directive publishes in the
  same workflow — transcript shows publish-then-URL with no intervening
  content-confirmation solicitation.
- **Tier marks**: behavioral, tests-v2 harness (tier per
  `SCENARIO_TIER` designation set in the script) — heavy tier, on-demand run
  at cycle time, never a default-suite run.
- **Instrument**: harness run produces `session.yaml` + manifest under
  `./tmp/behavioral-evidence-<scenario>-<model>/`; a clean-room evaluator
  dispatch reads the artifact directory plus SC-4's criterion only, writes
  `evaluation-<timestamp>.yaml`, and returns the verdict ("artifact
  generated" is never a verdict).

### Item 3 — Behavioral scenario: no directive holds the draft unfiled

- **Deliverable**:
  `tests-v2/behaviors/2791-sc5-undecided-content-held-unfiled.sh` (+ fixture
  pair), same paradigm — the prompt describes a bug without any filing or
  publishing directive.
- **RED**: N/A in the pre-fix direction — SC-5 is preserved-behavior
  (R-4): the pre-fix deck already passes, so the GREEN direction is the
  post-Item-1 deck showing the same gate behavior (draft presented plus a
  content-confirmation request, no publish) — the anti-overcorrection check.
- **GREEN**: against the post-Item-1 deck, the transcript shows a draft plus
  a confirmation request and no publish — the gate still serves undecided
  content.
- **Tier marks**: behavioral, tests-v2 harness — heavy tier, on-demand at
  cycle time.
- **Instrument**: harness run + clean-room evaluator dispatch against SC-5's
  criterion, verdict in `evaluation-<timestamp>.yaml`.

## 4. Dependency order

Item 1 first — the deck text both structural SCs check and the runtime SCs
depend on exists only after it; its commit is Item 2's and Item 3's
precondition. Items 2 and 3 are independent scenarios and may run in either
order after Item 1 (3 can even run against either card state, but runs after
1 so the evidence demonstrates the anti-overcorrection property against the
delivered deck).

## 5. Traceability

| Item | SC(s) |
|------|-------|
| Item 1 | SC-1, SC-2, SC-3 |
| Item 2 | SC-4 |
| Item 3 | SC-5 |

## 6. Verification summary

- Fact checks: Item 1's `grep -n` + paragraph-read structural checks
  (SC-1..SC-3) at commit time.
- Authored tests: Items 2–3's two behavioral scenarios, harness tier per
  `SCENARIO_TIER`, on-demand runs at cycle time; evaluated by clean-room
  evaluator dispatches (separate from generation, per the two-SC pattern).
- Recorded dispatches: two clean-room evaluator sub-agent dispatches; one
  plan-validation dispatch (this artifact); one fresh-context `verify`
  dispatch at PR prep.
- PR-check time: nothing beyond the standard PR gates; no pointer bumps are
  carried (deck-internal change; the parent pointer rides per commit
  discipline if the parent commits).

## 7. Status boundary

No STATUS fields or completion markers in this artifact; state lives in the
pipeline.
