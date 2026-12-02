<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored; plan for spec .opencode#2793 under the deck-governance path, 2026-12-02 -->

🤖 Co-authored with AI: OpenCode (huggingface/zai-org/GLM-5.3-Flash)

# Plan — Scope-match behavioral-SC evidence routing (.opencode#2793)

## 1. Goal

Implement spec `.opencode#2793`: amend four rule-text surfaces in the
`.opencode` deck repository so behavioral-SC evidence routing is
scope-matched — harness-only acceptance and production stand unchanged for
`.opencode`-targeted work; consuming-repo work gains a closed, named
sanctioned instrument class (engine-resolution outputs, recorded clean-room
sub-agent dispatches, recorded direct executions) with an explicit import
prohibition against harness-run machinery. The canonical two-sided statement
lands on the `tests-v2/AGENTS.md` Scope Anchor; the cards Read-link it.

## 2. Execution surface

- Repository: the `.opencode` deck repository (upstream of the consuming
  parent checkout; its own trunk `main`).
- Branch: `2793-behavioral-scope-match`, base tip `22cc1f1aba0412afdbabaa0b0ca63fcb245c3336` (verified trunk tip of `.opencode` remote `main`, 2026-12-02).
- All SCs are structural content checks on rule text; no build tooling, no
  authored tests. Each check runs live against this branch's working tree.

## 3. Items

### Item 1 — Canonical two-sided statement on the Scope Anchor

- **Deliverable** — `tests-v2/AGENTS.md` Scope Anchor gains the two-sided
  statement after its existing exclusion paragraph: the harness stays scoped
  to `.opencode`-targeted work (unchanged wording stays), and a new paragraph
  names the sanctioned consuming-repo route with the three closed instrument
  forms and the import prohibition (`opencode run` model sessions, per-target
  test homes, the harness's poll-run supervision loop — never imported into
  consuming-repo behavioral verification). Provenance comment carries
  `.opencode#2793`.
- **RED** — The Scope Anchor states only the exclusion; no paragraph in
  `tests-v2/AGENTS.md` names the sanctioned consuming-repo instrument route.
- **GREEN** — Append the two-sided paragraph naming the route and the
  prohibition beneath the existing exclusion paragraph.
- **Tier marks** — No authored test; instrument class: fact check (grep + read).
- **Instrument** — Grep `tests-v2/AGENTS.md` for the three instrument forms
  and the import-prohibition wording; live read of the anchor section.

### Item 2 — verify §12 scope-match acceptance gate

- **Deliverable** — `skills/verify/SKILL.md` rule 12 rewritten as the
  scope-match acceptance gate: harness-only acceptance for deck-repo
  deliverables (unchanged bar, same wording preserved in meaning); for
  consuming-repo deliverables acceptance of the sanctioned class of the
  anchor with a `Read [...](../../tests-v2/AGENTS.md)` load directive in
  canonical form pointing at the anchor. The three instrument forms named in
  the gate text; the ad-hoc-run exclusion retained and stated as binding on
  both scopes (the sanctioned class never re-admits ad-hoc `opencode run`
  sessions). Provenance comment carries `.opencode#2793`.
- **RED** — Rule 12 states acceptance for a behavioral SC comes only from
  the `tests-v2` harness unconditionally, so a consuming-repo deliverable's
  sanctioned-class evidence is rejectable by rule while the harness route is
  excluded by the Scope Anchor.
- **GREEN** — Replace the unconditional gate text with the two-sided gate;
  keep the ad-hoc-run sentence reworded to the both-scope form.
- **Tier marks** — No authored test; instrument class: fact check (grep + read).
- **Instrument** — Grep rule 12 for both scope statements and all three
  instrument forms.

### Item 3 — verify §11 consistency wording

- **Deliverable** — `skills/verify/SKILL.md` rule 11's behavioral-provenance
  instance sentence gains a consistency clause so the instrument-capability
  rule does not reject a sanctioned-class instrument in a scope whose harness
  route is excluded. Static reads stay excluded in both scopes (the
  reading-cannot-verify-runtime-effect statement is retained verbatim).
- **RED** — Rule 11's instance sentence grounds ad-hoc-run exclusion without
  the scope-match, so a reviewer reading §11 against a consuming-repo SC
  still rejects engine-resolution or dispatch evidence by rule.
- **GREEN** — Add one sentence to rule 11: for behavioral SCs on
  consuming-repo deliverables, the sanctioned-class instruments named by the
  Scope Anchor exercise runtime resolution or behavior and are not excluded
  by this rule in that scope; static reads remain excluded in every scope.
- **Tier marks** — No authored test; instrument class: fact check (read).
- **Instrument** — End-to-end read of rules 11 + 12 exercising the two scope
  scenarios (the spec's recorded reading exercise for SC-3).

### Item 4 — behavioral-testing description + §1 applicability posture

- **Deliverable** — `skills/behavioral-testing/SKILL.md`: the front-matter
  description gains an applicability clause naming that the harness routes
  bind `.opencode`-targeted work and consuming-repo work follows the
  sanctioned route in the tests-v2 Scope Anchor (same Read-link target);
  §1 gains an applicability-posture paragraph stating (a) the harness
  routes/supervision bind `.opencode`-targeted work (unchanged for tier
  designations), (b) the sanctioned instrument class for consuming-repo work
  (the anchor's closed class), (c) the import prohibition. Provenance
  comment carries `.opencode#2793`.
- **RED** — The description and §1 route every behavioral-SC need to
  `tests-v2/` unconditionally, pushing a consuming-repo session toward
  harness-shaped machinery.
- **GREEN** — Append the scope-match sentence to the description string and
  the posture paragraph to §1 after the tier-1 paragraph.
- **Tier marks** — No authored test; instrument class: fact check (grep + read).
- **Instrument** — Grep of the description line and §1 for posture clauses.

### Item 5 — implement §11 producer-side scope-match

- **Deliverable** — `skills/implement/SKILL.md` rule 11 rewritten
  two-sidedly: for deck-repo deliverables the harness-production mandate
  stands unchanged (`with-test-home` + `behavior_run` + 60-second supervision
  wording preserved); for consuming-repo deliverables evidence produced by
  the sanctioned class is accepted, and importing harness-run machinery is
  explicitly prohibited, reading consistently with the anchor. Provenance
  comment carries `.opencode#2793`.
- **RED** — Rule 11 mandates harness-only production unconditionally, so a
  consuming-repo implementation session loads an unsatisfiable mandate —
  the incident mechanism surviving on the producing side.
- **GREEN** — Rewrite rule 11 keeping the deck-repo mandate verbatim and
  appending the consuming-repo clause.
- **Tier marks** — No authored test; instrument class: fact check (grep + read).
- **Instrument** — Grep rule 11 for both scope statements and the prohibition.

### Item 6 — Cross-surface consistency and link resolution

- **Deliverable** — A verification pass across the four amended surfaces
  (no new file edits unless a finding in items 1–5 needs remediation):
  every `Read [...](...)` link added by items 1–5 resolves to
  `tests-v2/AGENTS.md`'s anchor section; no two surfaces carry conflicting
  scope semantics; `./.opencode/tools/reference-integrity` reports clean
  for touched files.
- **RED** — Before items 1–5, the four surfaces carry no scope-match
  semantics; a cross-read contradicts itself only in the unconditional
  gates (already covered by items 2–5); this item's check runs after them.
- **GREEN** — The cross-read runs on the post-item-5 working tree;
  any semantic divergence found is remediated in the offending surface's
  item, not as a separate edit.
- **Tier marks** — No authored test; instrument class: fact check + tool run.
- **Instrument** — Live read of all four files; reference-integrity run;
  semantic comparison against the anchor's two-sided statement.

## 4. Dependency order

Item 1 first — the anchor is the canonical statement; every card-side
Read-link in items 2, 4 targets it, so the link target must exist before the
links are authored. Items 2 and 4 next — the acceptance-gate and routing
surfaces — in either mutual order but only after item 1. Item 3 rides the
same file as item 2 and reads best after §12 is settled (consistency is
checked across the two sections of one file). Item 5 is independent of 2–4
but sequenced after item 1 for the same link-target reason. Item 6 runs
last — cross-surface comparison presupposes all five amended surfaces.
No cycles.

## 5. Traceability

| Item | SC(s) |
|------|-------|
| 1 | SC-5, SC-6 |
| 2 | SC-1, SC-2, SC-6 |
| 3 | SC-3 |
| 4 | SC-4, SC-6 |
| 5 | SC-7, SC-6 |
| 6 | SC-6 |

## 6. Verification summary

All seven SCs are structural. Items 1–5 verify through fact checks (live
greps and reads on the branch's working tree). Item 6 adds the
reference-integrity tool run and the whole-canvas semantic read. No authored
tests exist in this plan; nothing routes to cycle-time versus PR-check test
runs — the only cycle-time verification is the SC instrument pass and the
fresh-context verify dispatch, whose evidence (grep output, file reads) is
captured verbatim in the PR body.
