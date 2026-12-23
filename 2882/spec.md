# [SPEC] Research-class dispatch prompts carry the browser-first posture: prompt-carried playwright-cli naming

## 1. Intent and Executive Summary

**Problem Statement.** Research-class dispatches do not carry the deck's browser-first posture into the dispatch prompt, so dispatched research defaults to bot-wall-hostile fetching and the developer must repeatedly insist on the browser tool. Live incident evidence (2026-12-22, Demeo Battlemarked research, this session's records): two research dispatch prompts instructed "fetch pages before citing" but named no governing card; both children free-chose DuckDuckGo scraping, Reddit, Nexus Mods, and SteamDB fetches, hit Cloudflare and block walls (Reddit 403, SteamDB Cloudflare-walled, Nexus JS-walled), left those pages unread, and filed the misses as "gaps" in their returns. The same miss recurred within one session.

**Root Cause / Motivation.** The deck already owns both halves of the needed behavior: the playwright-cli card owns the browser posture ("load proactively whenever the web work needs a full browser; a search/fetch response returning shell HTML is escalation evidence, not the entry point") and the research card's browser-first paragraph owns the research-fetch posture; the dispatch-allocation card's routing transfer owns prompt-carried card naming. Neither reached the authoring moment of the failing prompts. The orchestrating session authored the dispatches without loading dispatch-allocation at the dispatch moment, so the routing-transfer rule never entered the prompt-authoring context; and the research card states its browser-first posture in session-own terms without binding it to the card's own dispatched units, so a research dispatch is compliant even when its prompt carries no browse posture at all. The failure shapes are: (a) posture stated, transfer lost to an unloaded card; (b) research card's own dispatch doctrine silent on browser posture, making a prompt that omits it internally conforming.

**Approach Chosen.** Two targeted card amendments, forward-only conversion on touch: (1) the research card's browser-first paragraph gains the dispatch binding — a research-class dispatch prompt names the research card and the playwright-cli card as the child's loaded research-surface discipline, in Read form, with browser-first as the fetch posture and raw fetching reserved for clean JSON endpoints; (2) the dispatch-allocation routing-transfer rule gains the posture-set extension — where the owning card (or the dispatched work's shape) names a mandated posture, the prompt's named-card set includes that posture's owning card, the browser-first case as the standing example.

**Alternatives Considered & Why Discarded.**
- Floor-level mandate: rejected — always-loaded surface discipline admits only content needed before any card dispatch; this is card-scoped dispatch doctrine (skill-creator admission gate §8). It would fatten every session to fix a transfer defect two cards already own.
- Scripted/mechanism enforcement of the naming: rejected — the naming decision is intent-decidable; static checks on intent are the deck's founding defect (skill-creator admission gate §4).
- Amending the delivered records this behavior builds on (#2746 browser-first posture, #2873 routing transfer): rejected — both are delivered-closed, and the developer's statement does not name either as the revision target (issues card §5 delivered-record naming gate / spec card rule 6 delivered-record gate). New record, citing both as dependencies.
- Research card rewrite beyond the touched paragraph: rejected — body leanness; the defensible fix is the binding sentence, not a doctrine rewrite.

**Key Design Decisions.**
- **Two touchpoints, both kept to one or two sentences.** The research-card binding makes the card's own dispatch path self-sufficient — the exact failure chain (dispatch-allocation unloaded at dispatch time → transfer lost) can no longer drop the posture from a research dispatch. The routing-transfer extension fixes the general rule for every other card whose dispatched work carries a mandated posture, so the fix is not one-card-wide. Net effect on prompt size: one Read-reference line.
- **Prompt-carried naming, never prompt restatement.** The child must load both cards at full fidelity; the prompt carries run-specific targets and bounds only. This composes with the existing charter rules (deliverable shape, completion checks, scope boundary) and adds no dispatch-gate boilerplate (R-4's exclusion is also the standards' own).
- **Negation stated on the prompt content, not the child's behavior.** The defect form R-3 eliminates is a prompt that carries fetch instructions with no named browse posture — the form the incident prompts took. This keeps the criterion on the surface this change owns (the prompt), where it is decidable by read.

**User Intent / Original Prompt.** Developer, 2026-12-22: "how many fucking different fucking ways do you need the fucking deck fucking changed to fucking actually fucking use playwright as fucking tool without me having to insist on it over and fucking over?" — subsequently directed: "file a change spec to have the needed dispatch prompt changes done" (2026-12-23, this session). The developer's complaint is the observed-failure evidence: repeated manual insistence substituting for deck-carried enforcement; the directing statement scopes the change to dispatch-prompt changes (no always-injected content, no tooling).

## 2. Not Included

- **Always-injected floor content** — the binding is card-scoped dispatch doctrine; the floor admits only pre-dispatch decision content (admission gate §8).
- **Description/frontmatter trigger changes on either card** — the router already catches both loading classes, per this spec's dated reads of both current card descriptions (§7 rows 2–3); the incident failure was prompt-carried transfer, not description undertriggering.
- **Scripted/keyword enforcement of the naming decision** — intent-decidable; static checks on intent prohibited.
- **Research card rewrites beyond the browser-first paragraph; dispatch-allocation rewrites beyond the routing-transfer rule.**
- **Behavioral change to the playwright-cli card itself** — its posture matrix is not the defect target and stays untouched.

## 3. Requirements

- **R-1**: The research card's browser-first paragraph SHALL state the dispatch binding: a research-class dispatch prompt names the research card and the playwright-cli card as the child's loaded research-surface discipline, in the Read form, stating browser-first as the fetch posture, with raw/page fetching reserved for clean JSON endpoints the paragraph's existing carve-out already permits.
- **R-2**: The dispatch-allocation card's routing-transfer rule SHALL state that the prompt's named-card set includes the owning card of any mandated posture the dispatched work carries — the browser-first work → playwright-cli pairing stated as the standing example.
- **R-3 (negation)**: A research-class dispatch prompt MUST NOT carry a fetch posture — instructions to fetch pages, consult search-result pages, or scrape rendered content — without the browser-first naming of R-1. A prompt carrying fetch instructions with no named browse posture is the defect class this spec eliminates.
- **R-4 (negation)**: The change MUST NOT introduce always-injected floor content, dispatch-gate boilerplate, completion-economy additions, or static/scripted enforcement of the naming decision.
- **R-5 (preservation)**: Every other provision of the two amended files SHALL remain unchanged — including the research card's clean-JSON-endpoint carve-out and dispatch classes; the dispatch-allocation card's decision order, charter, completion-economy rules, chains, and bounds; and the routing-transfer rule's intent-decidable classification. Outside the passages R-1/R-2 name, both files are unchanged.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | The research card's browser-first paragraph contains the R-1 binding sentence: the research-class dispatch prompt carries the research card and the playwright-cli card as the child's loaded research-surface discipline, via Read-form references, over a browser-first posture with raw fetching reserved for clean JSON endpoints | structural | Content check: read the paragraph in `skills/research/SKILL.md`, verify the two named-card Read-form references and the binding language are present |
| SC-2 | The routing-transfer rule contains the R-2 extension: the named-card set includes the owning card of any mandated posture the dispatched work carries, with the browser-first → playwright-cli pairing as the stated example | structural | Content check: read the routing-transfer section of `skills/dispatch-allocation/SKILL.md`, verify the named-card-set extension and the standing example |
| SC-3 | Neither amended passage instructs fetching without the browse-posture naming; the only raw-fetch content remaining in them is the clean-JSON-endpoint carve-out (absence criterion) | structural | Bounded read of both touched passages verifying the absence |
| SC-4 | The implementing branch changes exactly the two named files and no other deck file; outside the passages R-1/R-2 name both files are unchanged; and the added content within the named passages is exactly the content R-1/R-2 specify — no always-injected floor content, no new files, no scripts, no dispatch-gate boilerplate, no completion-economy language, no mechanism-enforcement wording (the absence evidence for R-4 and R-5) | structural | Repo-wide `git status`/`git diff` of the implementing branch, verified to name exactly the two files and touch only the named passages; bounded read of the added passage content checking it against R-1/R-2's specified binding/extension sentences for the three content-side R-4 conjuncts |

Every SC is content/structural: the deliverable is deck prose; class vocabulary's behavioral side has no runtime surface here. No instrument executes a deliverable under modification beyond the reads and diff stated.

## 5. Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| `.opencode#2746` (delivered) — playwright browser-session defaults; research browser-first | Provides the posture the transfer carries; its research-card paragraph is the passage R-1 amends | satisfied |
| `.opencode#2873` (delivered) — routing transfer: prompts name governing cards | Provides the rule R-2 extends | satisfied |
| `skills/playwright-cli/SKILL.md` | The posture's owning card; named (not amended) by R-1/R-2 | satisfied (exists) |

## 6. Traceability

| Requirement | Success criteria |
|-------------|------------------|
| R-1 | SC-1 |
| R-2 | SC-2 |
| R-3 | SC-3 |
| R-4 | SC-4 |
| R-5 | SC-4 |

## 7. Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| playwright-cli card (posture matrix, shell-HTML escalation evidence) | deck skill | `.opencode/skills/playwright-cli/SKILL.md` | Read this session, 2026-12-23 |
| research card (browser-first paragraph, dispatch doctrine) | deck skill | `.opencode/skills/research/SKILL.md` | Loaded in session, 2026-12-22; Read 2026-12-23 |
| dispatch-allocation card (routing transfer, charter) | deck skill | `.opencode/skills/dispatch-allocation/SKILL.md` | Read this session, 2026-12-23 |
| Incident evidence: Demeo research dispatch returns (bot-wall gaps) | session record | this session's research reports (2026-12-22) | In-session records; the developer's complaint quotes the recurrence ground |
| Delivered precedent records | issue store | `.opencode/.issues/2746/`, `.opencode/.issues/2873/` (closed) | Found via store search 2026-12-23; not read for content — cited as titles from search results |

## 8. Cost Frame

- **SC-1/SC-2/SC-3** — acting on the check costs one bounded read of two passages (~one screen each); skipping it costs the recurrence the developer already experienced twice: browser-first dropped from research dispatches, bot-walled gaps in returns, repeated manual insistence.
- **SC-4** — acting costs a `git diff` review of two files in the implementing branch; skipping it costs silent collateral edits to two load-bearing dispatch cards (the exact class of ungoverned drift the deck's governance exists to prevent).
- No cost frame element prices the execution of the deliverable's authoring; the checks observe prose content only.

## 9. Edge Cases

- **Condition**: a research dispatch whose work genuinely needs no browser (clean JSON APIs only). **Expected behavior**: the prompt still carries the R-1 naming (the cards define the carve-out; naming does not force a browser session); the child applies the carve-out legitimately. **Resolution**: R-1's wording binds naming, never a browser launch — no posture change for API-only work.
- **Condition**: a posture-carrying card other than research dispatches work (e.g. a card with a login-once mandate). **Expected behavior**: R-2's general sentence reaches it via routing transfer without any further amendment. **Resolution**: the standing example is illustrative; the rule is stated generically.
- **Condition**: the orchestrating session loads neither owning card before dispatching. **Expected behavior**: the floor's standing formula governs the session's own compliance gap; the spec does not attempt to make card-loading scriptable. **Resolution**: out of mechanism's reach by classification (intent-decidable); R-4's exclusions hold.

## 10. Completion gate

Every success criterion in §4 passes before this deliverable is complete; partial implementation is not permitted.

---

🤖 OpenCode (glm-5.3-flash) — spec authored in-session, 2026-12-23
