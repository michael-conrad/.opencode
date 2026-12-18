# Spec: .opencode#2858 — Playwright posture doctrine correction, browser-routing trigger, upstream sync (SC set)

## 1. Intent and Executive Summary

**Problem Statement.** The deck's playwright doctrine misapplies the
developer-in-the-loop browser setup as a blanket default.
`.opencode/skills/playwright-cli/SKILL.md` states the msedge + `--headed` +
durable-profile pairing as "the default launch for interactive web
surfaces" and declares headless "a non-default fallback for clean, API-shape
checks only — not research defaults" (echoed in
`references/install.md` §5, whose phrasing reads "the default posture for
interactive web surfaces"). Agent-solo browsing is thereby left without a
sanctioned posture on sessions lacking a usable display; Xvfb is mentioned
nowhere in the card or runbook; and the trigger fires only reactively (after
a fetch returns shell HTML), so searches and remote pages route to snippet
trust and raw fetches even when a full browser is called for.

**Root Cause / Motivation.** The msedge + headed + desktop shape originated
as the *developer-involved* flow — the login-once planting and interactive
verification steps where a human must see or act in the window. The card
generalized that shape into the blanket default. Observed consequence:
agent sessions under-use Playwright for any searching or remote site
needing a full browser, the exact surfaces the persistent profile exists to
clear.

**Approach Chosen.** Amend the playwright-cli card's posture doctrine,
description trigger, and provisioning duty in place; add Xvfb mechanics to
its install runbook; add one routing cross-reference sentence to the
research card; add the agent-managed placement principle to the
skill-creator card; then run one last upstream-mechanics verification pass.

**Alternatives Considered & Why Discarded.**
- *New standalone browser-routing card* — rejected: the doctrine is already
  owned by the playwright-cli card; a second card fragments the
  single-statement rule the floor's rule structure favors.
- *session-init reporting `$DISPLAY`/headless status* — rejected this
  round: runtime-data plumbing is a larger change than the doctrine fix
  requires; the display check belongs to the session's shell posture check
  (`[ -n "$DISPLAY" ]`) in the runbook.
- *Platform `browser` MCP precedence statement* — rejected: the developer
  scoped the round to the deck's playwright surfaces; the in-app browser
  boundary stays unnamed until a need is witnessed.
- *Editing the delivered `#2746` / `#2460` artifacts* — prohibited by the
  spec card's delivered-record gate (neither record named by the
  developer); supersession is recorded here instead.

**Key Design Decisions.**
- Posture matrix entry keys on *session display availability and
  participation class* (user-interacting vs agent-solo); within the
  agent-solo branch, which non-headed posture serves is decided by
  observation, matching the card's existing per-site exception — tradeoff:
  a two-part entry condition over a single key, in exchange for a
  deterministic, checkably-decidable matrix.
- The durable saved profile, not the channel/window pairing, is stated as
  the load-bearing blanket requirement — tradeoff: one sentence of
  duplicated emphasis in install.md to keep the login-bearing path
  statement adjacent to the mechanics that touch it.
- Upstream-mechanics sync executes last, diffing settled text — tradeoff:
  sequencing cost over rework risk.

**User Intent / Original Prompt.** Verbatim, dated 2026-12-17:

> "analyze the deck and determine whey the agent doesn't resort to
> playwright for any searching or remote sites that need a full browser
> (run under xvfb or headliess or if the user needs to interact on the main
> desktop. brainstorm a fix spec to target the appropriate skill cards."

> "in scope, if needed you may add an SC to update the playwright skill
> from the original microsoft source."

> "the deck's doctrine appears to be an incorrect application of where the
> agent was instructed to use the msedge + desktop setup for when the user
> needs to be involved. this is not a proper blanket requirement. the
> biggest thing is keeping a persistent profile for many sites that need it
> to prevent bot defenses or other access issues. adjust this with an
> additional SC. also add an SC, as a general rule, the dev usually never
> knows where in the deck things go or the best application of skill card
> changes, it is an agent managed deck."

> "the use of playwright is in scope for any searching or remote sites that
> needs a full browser (run under xvfb or headliess or if the user needs to
> interact on the main desktop)."

Stage advance: "proceed to spec." (2026-12-17).

## 2. Not Included

- Platform `browser` MCP precedence ruling — the in-app browser surface is
  left unnamed this round; no witnessed need.
- session-init reporting of `$DISPLAY`/headless session status as runtime
  data — plumbing scope, see Alternatives.
- Any change to the vendored `.tools/node/` toolchain pattern, the
  login-once flow's mechanics, `.counter`/store plumbing, or the tests-v2
  harness Xvfb machinery (a different concern owned by the harness).

## 3. Requirements

- **R-1 (SHALL):** The card presents msedge + `--headed` + durable-profile
  + desktop as the **developer-in-the-loop posture** — login-once flows and
  interactive verification where a human participates in the window — never
  as the blanket default launch for all browsing, and the runbook's matching
  §5 blanket-posture phrasing ("the default posture for interactive web
  surfaces") is rewritten to the same developer-in-the-loop scoping. The
  `#2746` blanket wording is superseded by this spec's text.
- **R-2 (SHALL):** The durable saved profile is the posture-independent
  blanket requirement for bot-walled and login-gated sites: it is served
  under any sanctioned launch posture (headed with the user on the main
  desktop, virtual display, headless). The card states the profile — not
  the channel/window pairing — as the doctrine's load-bearing element.
- **R-3 (SHALL):** The card defines a posture matrix whose entry condition
  is session display availability and participation class — never a fixed
  purpose table: display available and the user must interact in the window
  → headed with the durable profile (developer-in-the-loop posture); agent
  solo → headless with the durable profile is the default attempt for any
  searching or remote site needing a full browser, with the Xvfb
  virtual-display run as the observation-backed escalation where a headless
  is defeated (wall clearance headless cannot pass, display-bound
  capability), and one implied state explicitly resolved: a
  developer-interaction need arising with no display available is not a
  developer-in-the-loop posture — the non-headed branch serves the browsing,
  and the interaction need (e.g. a login-once or interactive step) is
  reported back for the developer to perform when a display is available.
  As with the card's existing per-site channel exception,
  which posture serves is decided by observed result per site. The
  purpose-restricted "not research defaults" prohibition and the "clean,
  API-shape checks only" restriction on headless are deleted from the card
  and the runbook.
- **R-4 (SHALL):** The card's description trigger loads the skill
  **proactively** for any searching task that needs a full browser
  (search-result surfaces included, whether JS-heavy, bot-walled, or
  login-gated) and any remote site needing a full browser; the reactive
  shell-HTML clause is retained as escalation, not entry point — the
  amended description keeps the existing reactive clause and frames it
  behind the proactive trigger.
- **R-5 (SHALL):** The research card's browser-first paragraph names
  search-result pages and wall-encountered fetches as routing triggers in
  ordinary (non-research-classified) sessions too, by cross-reference to
  the posture matrix — one added sentence, no doctrine restatement — and
  the sentence's existing parenthetical framing ("the msedge +
  durable-saved-profile default and its per-site channel exception") is
  reconciled to the amended doctrine, re-pointing at the
  developer-in-the-loop pattern of record and the observation-driven
  per-site selection the amended card actually states, so the research
  card never cites a default the card no longer carries.
- **R-6 (SHALL):** First browser need triggers the provisioning runbook;
  cold start (`<project-root>/.tools/node/` absent) never justifies
  dropping to curl or raw fetches. Stated in the card as one rule.
- **R-7 (MUST NOT):** No doctrine downgrade by upstream sync — the
  upstream-source alignment (R-8) MAY align mechanics (option names, flags,
  config surface, version claims) to Microsoft's `@playwright/cli` source
  docs but MUST NOT overwrite deck-authored policy (channel default, the
  durable-profile requirement, the per-site exception) with upstream
  defaults.
- **R-8 (SHALL):** Mechanics claims in the card and runbook are
  live-verified against the upstream source and corrected where divergent,
  with the verification dated in the amended artifacts' provenance lines
  (the card's and, where the runbook's mechanics change, the runbook's).
- **R-9 (MUST NOT):** Unchanged behaviors preserved: the login-once flow
  and its durable-profile path
  (`~/.cache/ms-playwright/daemon/ud-bl-persist`), the per-site channel
  exception, the vendored `.tools/node/` toolchain pattern and PATH-prefix
  hazard, and the research card's dispatch/scope text outside the one
  added sentence and the one reconciled parenthetical (R-5's named
  deltas).
- **R-10 (SHALL):** The skill-creator card states the placement principle:
  when a change is agent-proposed — the developer states intent and
  constraints without naming a destination — the agent owns where the
  change lives in the deck and how skill cards are structured. The card's
  existing directed-edit carve-out is retained and unaffected: when the
  developer directs an edit whose content leaves a material open choice,
  the agent still asks the one open-ended question about that choice. The
  two govern different cases — agent-proposed work's placement versus a
  directed edit's content choice — and the card text states the boundary
  so the governance card does not self-contradict. Stated once, in the
  governance card, never duplicated into consumer cards.
- **R-11 (SHALL):** The runbook carries the Xvfb escalation mechanics: a
  `$DISPLAY` presence check stated as one leg of R-3's two-part entry
  condition — the headed posture selects only when a display is present
  **and** the developer-in-the-loop participation class holds; agent-solo
  sessions follow the non-headed flow regardless of display presence
  (headless attempt with the durable profile first, the Xvfb recipe only
  after a headless defeat is observed); the recipe itself (`xvfb-run` or
  manual `Xvfb :N` + `DISPLAY`) wrapping the durable-profile launch command;
  and the Xvfb availability condition the escalation presupposes stated in
  the same section — a presence check for the host's `xvfb` package and a
  named provisioning route for its absence (mirroring the runbook's existing
  check-then-provision pattern, §4 → §7), so the route the matrix mandates
  never fails silently on a machine without the package.
- **R-12 (SHALL):** Agent-solo browsing carries no blanket channel default:
  the channel is selected per site (or site class) by observed result — the
  per-site exception's shape extended to the whole agent-solo branch. The
  msedge + durable-profile pairing remains the developer-in-the-loop pattern
  of record, and the per-site exception text stands unchanged (its "default"
  anchor reads, after R-1's scoping, as that developer-in-the-loop pairing;
  the durable profile continues to serve whichever channel clears the site,
  per R-2).

### Behavior-space negations (§3 duty)

*Must-not-happen:* the card MUST NOT present any purpose-based prohibition
on headless or Xvfb browsing for agent-solo work — the prior "clean,
API-shape checks only — not research defaults" doctrine is superseded
(R-3's deletion is the named instance); the sync MUST NOT rewrite deck
policy (R-7); nothing in the change must orphan the login-bearing profile
path statement (R-9).

*Preservation:* the login-once flow, profile path, per-site exception,
vendored-toolchain pattern, PATH-prefix hazard, and research dispatch text
hold unchanged except the one amended sentence (R-9).

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | Card text scopes the msedge+headed+desktop pairing to developer-in-the-loop flows; the blanket "default launch for interactive web surfaces" wording is absent from the card, and the runbook's §5 blanket-posture phrasings ("the default posture for interactive web surfaces") are absent — each artifact carries the developer-in-the-loop scoping instead | structural | grep the card for the blanket phrase (expect 0), grep install.md for "default posture for interactive web surfaces" (expect 0), and grep each for the developer-in-the-loop scoping (expect ≥1 in each) |
| SC-2 | Card states the durable profile as posture-independent, usable under headed, virtual-display, and headless postures; both deleted restrictions — "not research defaults" and "clean, API-shape checks only" — are absent from card and runbook | structural | grep card + install.md for the posture-independent profile statement; grep both for "research defaults" (expect 0) and for "API-shape" (expect 0) |
| SC-3 | Card defines the posture matrix with the display-availability and participation-class entry condition, headless-with-durable-profile as the agent-solo default attempt, Xvfb as the observation-backed escalation, and the no-display-with-interaction-need state explicitly resolved; runbook carries the matching Xvfb mechanics | structural | grep card for the matrix's entry-condition text and the no-display interaction-need resolution; read install.md's Xvfb section and verify it contains the `$DISPLAY` presence check conditioned on both entry-condition legs, the xvfb-run/durable-profile recipe, the headless-defeat route, and the stated availability condition — the `xvfb` package presence check plus a named provisioning route for its absence — content verified, not mere presence |
| SC-4 | Description trigger names any searching task that needs a full browser (search-result surfaces included) and any remote site needing a full browser, proactively, while the reactive shell-HTML clause is retained and framed as escalation rather than entry point | structural | grep frontmatter `description` for the proactive trigger clause with its full-browser qualifier and for the retained shell-HTML clause; read the amended card text and confirm the clause sits behind the proactive trigger |
| SC-5 | Research card carries the one-sentence routing cross-reference (no doctrine restatement), and the browser-first parenthetical is reconciled: the stale "msedge + durable-saved-profile default" framing is gone and the re-pointed developer-in-the-loop / observation-driven selection wording is present | structural | read the amended paragraph — confirm the added cross-reference sentence retains single-sentence form; grep the research card for "durable-saved-profile default" (expect 0); grep for the reconciled framing (expect ≥1) |
| SC-6 | Card carries the provisioning-duty rule and no cold-start curl/raw-fetch-drop exception exists anywhere in the card | structural | grep card for: the duty clause (expect ≥1); cold-start curl/raw-fetch exception language (expect 0) |
| SC-7 | Mechanics claims match upstream `@playwright/cli` docs as of the dated live verification, and both amended artifacts' provenance lines carry that dated verification | behavioral | executed live fetch of the upstream README/docs; diff of mechanics claims against the live source; grep both provenance lines for the dated verification entry |
| SC-8 | Login-once flow, profile path, per-site exception, vendored-toolchain pattern, PATH-prefix hazard, and research dispatch text unchanged except the named deltas (the added routing sentence and the reconciled browser-first parenthetical) | structural | compare against pre-change captured text: only the named deltas differ — the pre-change capture is taken before the first file edit, stored at `.opencode/.issues/2858/audit/captures/pre-change/` |
| SC-9 | skill-creator card carries the placement principle for agent-proposed changes and retains the directed-edit carve-out, with the boundary between the two stated | structural | grep skill-creator SKILL.md for both the principle and the retained carve-out clause, and confirm the boundary statement holds |
| SC-10 | Deck-policy passages — channel default, durable-profile requirement, per-site exception — are byte-unchanged relative to the post-doctrine-amendment, pre-sync captured state | structural | captured-text comparison of those passages: pre-sync capture (taken after the R-1–R-6 and R-9–R-11 amendments, before the R-8 upstream-sync edits, stored beside the pre-change capture) vs final state, zero deltas |
| SC-11 | Card text states the agent-solo channel doctrine — no blanket channel default, per-site observation-backed channel selection, developer-in-the-loop pairing of record | structural | grep the amended card for the channel doctrine statement |
| SC-12 | The amended frontmatter `description` conforms to the constraints the delivered `.opencode#2460` record establishes for the field: length within the 1–1024-character schema limit and free of the prohibited meta-instruction pattern forms | structural | measure the description's character length (≤1024); grep it against the three prohibited forms that record names verbatim — `Load via skill() when`, `Also load when`, `User phrases:` — carried into this instrument directly, with no dependence on any unretained validator script |

## 5. Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| `.opencode#2746` (delivered) | Superseded in part: its operative blanket-posture passages are replaced by this spec's R-1/R-3 | satisfied (supersession recorded here) |
| `.opencode#2460` (delivered) | Extended: R-4 broadens its R-4 trigger class | satisfied |
| `.opencode/skills/playwright-cli/SKILL.md` | Amended in place | exists |
| `.opencode/skills/playwright-cli/references/install.md` | Amended in place; §5 rewritten; Xvfb section added | exists |
| `.opencode/skills/research/SKILL.md` | One-sentence amendment, §2 | exists |
| `.opencode/skills/skill-creator/SKILL.md` | Placement principle added | exists |
| `skill-creator` card's governance gate | The implementation of this spec's file edits enters through it (deck-governance boundary) | pending (implementation stage) |
| Microsoft `@playwright/cli` source docs | Verification target of R-8/SC-7 | pending (live fetch at implementation) |

## 6. Traceability

| Requirement | SC(s) |
|-------------|-------|
| R-1 | SC-1 |
| R-2 | SC-2 |
| R-3 | SC-2, SC-3 |
| R-4 | SC-4, SC-12 |
| R-5 | SC-5 |
| R-6 | SC-6 |
| R-7 | SC-7, SC-10 |
| R-8 | SC-7 |
| R-9 | SC-8 |
| R-10 | SC-9 |
| R-11 | SC-3 |
| R-12 | SC-11 |

No orphan rows in either direction: SC-2 verifies R-2 and R-3's
posture-independence; SC-3 verifies R-3's matrix and R-11's mechanics; SC-12
verifies the amended description against the delivered #2460 regime's
constraints; all twelve SCs map to requirements.

## 7. Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| playwright-cli card | skill file | `.opencode/skills/playwright-cli/SKILL.md` | read, 2026-12-17 |
| playwright-cli provisioning runbook | skill reference | `.opencode/skills/playwright-cli/references/install.md` | read, 2026-12-17 |
| research card | skill file | `.opencode/skills/research/SKILL.md` | read, 2026-12-17 |
| Superseding-record precedent (#2746) | store spec | `.opencode/.issues/2746/spec.md` | read, 2026-12-17 |
| Description-standards precedent (#2460) | store spec | `.opencode/.issues/2460/spec.md` — carries verbatim: the 1–1024-character description limit and three prohibited pattern forms (`Load via skill() when`, `Also load when`, `User phrases:`), the forms SC-12 instruments; the validator script enforcing the fuller regime is unretained (attic-only) and is not depended on | read, 2026-12-17 |
| Microsoft `@playwright/cli` source | upstream docs | npm/github.com/microsoft `@playwright/cli` | pending live fetch at implementation (per R-8's sequencing) |
| tests-v2 Xvfb machinery | harness files | `.opencode/tests-v2/docker/` | read (grep), 2026-12-17 — confirms Xvfb absence from skill-card surfaces, presence only in harness |

## 8. Cost Frame

- **SC-1…6, SC-8, SC-9:** greps and one paragraph read — minutes; skipping
  risks publishing doctrine with a contradictory leftover clause (the exact
  defect this spec corrects), which costs a full re-education of
  dispatching agents every session until fixed.
- **SC-7:** one live docs fetch plus a claim diff — a few minutes; skipping
  risks the card teaching divergent CLI flags, whose cost lands as repeated
  failed browser launches in future sessions (the observed
  `Chrome distribution 'chrome' is not found` failure recorded on
  #2746).
- **SC-10, SC-11, SC-12:** one capture-diff (pre-sync vs final, zero
  deltas), two greps, and the description's length measurement plus
  pattern-form checks — minutes; skipping risks the sync silently
  rewriting deck policy (the defect SC-10 fences), the card omitting the
  channel doctrine the trigger regime presupposes, or the amended
  description breaching the delivered #2460 constraints — each a silent
  dispatch failure until a later audit finds it.

## 9. Edge Cases

| Condition | Expected behavior | Resolution |
|-----------|-------------------|------------|
| Headed launch attempted where no display exists (DISPLAY unset) | The runbook's `$DISPLAY` check does not route to Xvfb on mere absence of a display: the non-headed flow applies — headless attempt with the durable profile first; the Xvfb recipe serves only after a headless defeat is observed (R-11's ordering, R-3's escalation) | SC-3 instrument |
| Agent-solo session on a machine with a display present | The display presence alone never routes to the headed posture: R-11's check conditions on both entry-condition legs — headed only when the developer-in-the-loop class holds; agent-solo follows the non-headed flow (headless attempt, Xvfb on observed defeat) | SC-3 instrument |
| Host machine without the `xvfb` package when escalation fires | The runbook's Xvfb section states the availability precondition: a package presence check plus a named provisioning route — the escalation is never left silently failing on absence | SC-3 instrument |
| Site works under Chromium default headless with a throwaway profile | Headless-throwaway is a sanctioned attempt under the matrix; the durable profile serves where the site needs it | R-3 text; SC-2 absence check |
| Upstream renames an option the card teaches (e.g. `--persistent` → new flag) | Mechanics sync amends the flag; deck policy (channel, profile, per-site exception) untouched | R-7 boundary; SC-7 diff |
| Session classified as research dispatches web work | Research card's cross-reference routes to the same matrix; no second doctrine | R-5; SC-5 |
| Fresh checkout, no `.tools/node/` | Provisioning duty fires; browser work is not dropped to curl | R-6; SC-6 |
| Developer later names #2746 for revision | The delivered-record gate then permits in-place amendment of that artifact; this spec's supersession text remains the operative truth reference | Not Included scope boundary |

## 10. Completion gate

Every success criterion (SC-1 through SC-12) passes before this deliverable
is complete; partial implementation is not permitted.

<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, .opencode#2858 -->
