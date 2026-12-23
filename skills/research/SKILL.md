---
name: research
description: "Load when information is needed beyond current context — web research on tools, APIs, models, or practices; codebase or document investigation; verifying a claim against live sources; gathering evidence for root-cause analysis. Dispatches scoped research sub-agents while conversation continues; findings carry source URLs and explicit gap reporting. Never answer factual questions from training data without a live check."
license: MIT
provenance: AI-authored, .opencode#2490; explore/general class mapping, .opencode#2832
---

<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, .opencode#2490; #582 yaml-contract-format convention; explore/general class mapping, .opencode#2832 -->

# research — information discovery

1. **Check the catalogue first.** `.issues/research-cards/` may already hold a
   confident answer (confidence ≥ 0.7, current) — reuse it before dispatching.
2. **Dispatch scoped sub-agents** for web/heavy research: one clear question
   per dispatch, primary sources preferred, snippets never trusted without
   fetching the page. **Class mapping:** the `explore` class dispatches
   codebase and document investigation; the `general` class dispatches
   multi-step research — the dispatch default for the heavy-research scope. **Browser-first posture:** playwright browser
   sessions per [the Browser-session defaults](../playwright-cli/SKILL.md)
   (observation-driven per-site selection, as the card's posture matrix
   directs; the msedge + `--persistent` + `--headed` window remains the
   developer-in-the-loop pattern of record) are used as needed for web research and assumed in preference
   to curl or raw page fetches for **most sites** — bot-walled,
   JS-rendered, and login-gated pages are the common case, not the
   exception; an undocumented, per-session discretionary browser choice is
   not permitted. The same routing applies in ordinary
   (non-research-classified) sessions: search-result pages and
   wall-encountered fetches route through the card's posture matrix, not
   around it. Direct API calls remain appropriate for clean JSON
   endpoints (search/metadata APIs responding without a wall). **Dispatch
   binding:** a research-class dispatch prompt names the research card and
   the playwright-cli card as the child's loaded research-surface
   discipline, in the Read form, stating browser-first as the fetch
   posture, with raw/page fetching reserved for the clean JSON endpoints
   the carve-out above permits — a prompt carrying fetch instructions
   without that naming is the defect form. **Routing
   transfer:** a dispatch whose work an existing card governs names that card
   as the child's loaded discipline rather than restating its mechanics — Read
   [the routing-transfer rule](../dispatch-allocation/SKILL.md).
3. **Every finding carries its source** (URL, date) and an honest confidence
   level. Gaps are stated, not papered over.
4. **Live verification.** Facts about the world, tools, or APIs are checked
   against current sources in this session — training data is a liability.
5. **Record back.** Write or update a research card so the next session
   inherits the finding instead of re-paying for it.
6. **Deprecation encounters are observed facts.** A deprecation surfaced
   during research (changelog entry, doc notice, migration guide) is witnessed
   evidence for [the deprecation encounter protocol](../guidelines/deprecation-encounter-protocol.md):
   carry the source into the encounter — the `[BITROT]` ticket cites it, and
   a research finding alone never licenses building new code on the
   deprecated surface.
7. **Fetch before cite.** A source the research cites is fetched and read in
   the session that cites it. The agent runs this check per claim:
   1. Which fetched page (or read primary source) in this session carries the
       claim? (named, / not fetched)
   2. If not fetched: is the primary source reachable now? (yes / no)
   - named: cite it, with the URL and date.
   - not fetched, reachable: fetch and read it before the citation stands;
     a search-result snippet, a cached summary, a prior session's
     recollection, or a secondary description of a primary source never
     serves as the evidence for the claim.
   - not fetched, unreachable (paywall, login, network): state that limit in
     the deliverable — the primary is named as unverified, and the claim's
     confidence carries the gap; the source is never cited as read.

**Agent-to-agent format:** structured data one agent creates for another — or
ingests from another — defaults to YAML, marked by the bare `(YAML)` token at
each reference; tool I/O, CLI output, and external configuration keep their
native format; chat prose carries no token.

