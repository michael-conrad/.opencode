# SPEC — Godot capability upgrade: skills, specialist agent, complete documentation import, VCS doctrine, currency mechanics

## 1. Intent and Executive Summary

**Problem Statement** — The deck's Godot surface is one thin build/run card
(`skills/godot/SKILL.md`) whose currency is a human-asserted date ("4.7 era,
2026-10-07") while the sibling Godot repos already vendored 4.8-stable
(released 2026-12-10). The card explicitly defers language coverage ("broader
language conventions await a dedicated card on evidence"). The deck carries
no Godot agent roles, no Godot documentation beyond that card, and no VCS
doctrine for Godot-generated files — the observed failure is .opencode#2935:
repos committed zero `.uid` sidecar files for years under an "untracked by
convention" premise, while the official exclusion-list doctrine commits
them. Agents treat stale training data as current for Godot instead of
checking live docs. The impacted consumers are every Godot-family project
the deck governs (multi-language: C#, C++, GDScript, shaders) and every
session working in one: wrong VCS content in deliveries, stale engine
knowledge in guidance, no specialist to dispatch Godot work to.

**Root Cause / Motivation** — (1) The Godot surface was authored as a
build/run concern only, and its currency is a dated human assertion with no
mechanism forcing re-verification — nothing keys the deck to live docs or to
the consuming project's actual engine version. (2) Sibling repos
(mukunum-akisuwok-mayuk, inform7-godot-dev) hold proven Godot doctrine,
specialist roles, and tooling that the deck never pulled. (3) The official
documentation is live and versioned, but agents have no local copy — the
stale-training failure mode is structural, not incidental. (4) The VCS
convention split (#2935's premise) exists because no deck surface owns the
rule.

**Approach Chosen** — A five-surface upgrade in the deck repo alone:
(1) a Godot skill-card family (godot upgraded, plus godot-gdscript,
godot-csharp, godot-cpp, godot-shaders), each operational and
live-verified, displacing the legacy card's deferrals; (2) one Godot
specialist agent defined in the deck's `agents/` folder (the deck's own
agent surface — root-repo config files are per-root and cannot register
deck agents), reached via the deck's description-routing mechanism: the
specialist's description is the dispatch trigger and the Godot cards'
descriptions route to it, so the main agent does not load Godot content
inline; (3) a deck-owned docs import tool (vendor-generated content class)
syncing the complete official godot-docs tree at a pinned branch into a
deck-local store, one page per file, license text verbatim; (4) the Godot
VCS doctrine placed in the git-workflow cards (VCS content is not
programming content): exclusion-list default, `.uid` ride rule, intelligent
as-needed exceptions with recorded grounds, version-triggered exclusion
re-read — absorbing .opencode#2935's requirements; (5) a standing
currency mechanism: engine-version evidence triggers live-doc
re-verification, so the deck cannot drift stale again. Tooling doctrine
(gdmcp-exclusive edits, gdUnit4 harness, sha256-verified provisioning,
isolated XDG homes) rides as root-agnostic deck guidance; the tools stay
per-project.

**Alternatives Considered & Why Discarded** —
(1) Five-page docs slice: discarded — the developer requires the complete
documentation import ("I already stated *ALL* docs."). (2) Agent
registration in opencode.jsonc-style root config (the mukunum pattern):
discarded — root-repo-specific; a deck imported by multiple root repos
cannot depend on each root's config, so deck agents ship in the deck's own
`agents/` folder (developer-stated). (3) Per-language specialist agents
(four roles): discarded — one specialist with the card family enabled
suffices; skills inside the specialist still load on demand, and the repos
need no per-language permission separation. (4) VCS doctrine in a Godot
card or a repo-AGENTS.md template: discarded — the developer placed VCS
content in the VCS skill cards; the git-workflow cards load at every
commit/PR moment, which is exactly when the rule must bind. (5) Hand-
vendoring docs text without a tool: discarded — the vendor-content boundary
requires tool-owned regeneration, never hand-edited vendor prose.
(6) Keeping #2935 as a parallel workstream: discarded — the developer
stated the new work supersedes all prior Godot work.

**Key Design Decisions** —
(1) Godot work routes to one specialist agent via the deck's
description-routing mechanism; the main agent does not load Godot content
inline — tradeoff: every Godot-touching session routes through a
dispatch, in exchange for main-agent context economy and a specialist
whose whole context is Godot. (2) The docs import is a vendor-generated tool-owned
store, not deck-authored cards — tradeoff: one admission-gate pass for the
tool instead of 1,638, and regeneration (never hand-editing) as the
authority model. (3) The VCS doctrine splits fact-decidable default
(commit unless officially excluded) from intent-decidable exceptions
(judgment at decision time, grounds recorded) — the deck's own
fact/intent rule applied to the doctrine — tradeoff: the default is
mechanically checkable at commit time, but the exception path costs a
recorded judgment per case; the split exists so neither side becomes
rote. (4) Licensing: the license text
is cited verbatim; the compatibility determination is recorded as an
unowned class — the deck authors no legal verdict — tradeoff: the deck
carries the license text and attribution but stops at the factual
boundary, so any legal question defers to the developer instead of being
resolved by the deck.

**User Intent / Original Prompt** — developer statements, verbatim and dated
2027-01-01:
- "The agent uses stale training data and refuses to check modern docs for
  Godot 4.8/4.9 and so forth for proper VCS requirements. Review
  .opencode#2935; and check the live online docs." (2027-01-01)
- "Godot is used for multiple projects so C#, C++, and GDscript (and so
  forth) must be represented correctly." (2027-01-01)
- "I want a fully operation set of skills and agents and modern
  documentation that clearly embodies modern Godot development. No cargo
  culting. No legacy. No script kiddie trash." (2027-01-01)
- "this should supersede all prior work" / "for Godot stuff" (2027-01-01)
- "anything VCS related goes into the VCS skill cards, they aren't
  directly programming" (2027-01-01)
- "you need to enshrine the if it isn't exclude it probably should be
  committed doctrine for Godot" (2027-01-01)
- "there shall be exceptions, but that determination must be made as
  needed using intelligence, not blind cargo cult rote work" (2027-01-01)
- "I already stated *ALL* docs." (2027-01-01)
- "agents go into the agents folder like all the other agents, not into
  the config file, as that is a root repo specific thing as it can't be
  done any other way for root repos that import the deck" (2027-01-01)
- "use playwright when necessary" (2027-01-01)
- "you are not a lawyer" (2027-01-01)
- Observed failure: .opencode#2935 (zero `.uid` sidecars committed across
  Godot-family history; "untracked by convention" premise in delivery
  records).

## 2. Not Included

- Sibling-repo source changes: mukunum-akisuwok-mayuk and
  inform7-godot-dev are read-only content sources; their records and trees
  are not modified (single-repo scope: this spec covers the deck repo
  only).
- Per-project Godot tooling installation: gdmcp, godot_mcp, gdUnit4,
  engine binaries stay per-project; the deck carries doctrine only.
- Repo-local adoption mechanics: each Godot-family repo's own
  `.gitignore`, AGENTS.md facts, and historical sidecar backfill are
  repo-owned adoption cycles (as #2935 already scoped); this spec
  mandates no bulk backfill anywhere.
- Upstream engine behavior and unmerged proposals (godotengine PRs
  #100973/#100994, proposals #11464/#11465/#11571) — external surfaces.
- Binary-asset policy specifics for the docs import: the tool contract
  names the policy; the page-text completeness is mandated here (R-7).
- Legal determination of license compatibility: recorded unowned (R-10).
- Community language bindings beyond the official listed set: covered by
  a bounded note with a live-check duty (R-3), not full cards.
- Per-agent skill gating on the platform's config schema: the deck
  carries no per-agent skill-permission surface (verified 2027-01-01);
  R-6 uses the deck's description-routing mechanism. Any platform-schema
  support for per-agent skill lists is a platform determination outside
  this spec.

## 3. Requirements

Scope: this spec's requirements touch deck files only —
`.opencode/skills/`, `.opencode/agents/`, the deck's docs-import tooling
surface, and the git-workflow cards. All Godot content SHALL reflect the
live official state at write time (stable 4.8, released 2026-12-10; 4.9 in
development).

- **R-1 (SHALL):** The deck SHALL carry a Godot skill-card family —
  `godot` (build/run/import/export), `godot-gdscript`, `godot-csharp`,
  `godot-cpp`, `godot-shaders` — each operational: frontmatter
  (name/description/provenance), a consumer, a trigger, and complete
  references. No card SHALL defer language coverage ("await a dedicated
  card" clauses); the legacy godot card's deferral is displaced by the
  family, not kept alongside.
- **R-2 (SHALL):** Every Godot card's load-bearing content SHALL carry
  dated live-verification provenance, and each card SHALL carry a refresh
  trigger keyed to the consuming project's engine-version evidence
  (vendored binary, `project.godot` features, or declared pin) — a new
  engine version in the project or in the wild (4.9 dev today) triggers
  re-verification against the live docs at that version. The deck SHALL
  NOT state Godot facts as unversioned or as human-dated-forever
  assertions.
- **R-3 (SHALL):** Multi-language representation SHALL be correct and
  current: `godot-csharp` SHALL state the .NET floor (10.0 + Visual
  Studio 2026 for 4.8, live-verified 2027-01-01) and the no-web-export
  fact; `godot-cpp` SHALL use the current official framing ("C++ /
  godot-cpp", GDExtension bindings); `godot-gdscript` and
  `godot-shaders` SHALL carry the official style guides' conventions.
  Bindings beyond these ("and so forth") SHALL be covered by a bounded
  note pointing at the official other-languages listing with a live-check
  duty.
- **R-4 (SHALL):** No legacy: no deck-owned Godot content SHALL state
  pre-4.1 VCS doctrine, Godot 3.x-era habits, or engine-version claims
  stale relative to the live release state at write time.
- **R-5 (SHALL):** No cargo culting: every normative Godot rule in the
  deck SHALL trace to an observed failure or a fetched primary source
  cited in the card; no rule SHALL be adopted "because another repo does
  it" without that trace.
- **R-6 (SHALL):** A Godot specialist agent SHALL be defined in the
  deck's `agents/` folder as an agent card following the existing deck
  agent-card format (frontmatter `description`, `mode: subagent`,
  `permissions`), with a description that names Godot work as its
  dispatch trigger. The Godot skill cards' descriptions SHALL name the
  specialist as the routing surface for Godot work — the deck's
  description-routing mechanism (the `email-management`→`email-ops`
  precedent) — so the main agent routes Godot work to the specialist
  instead of loading the cards inline. The registration SHALL NOT use
  any root-repo config file (root-specific; the deck registers agents
  only as agent cards), and no deck file SHALL invent a per-agent
  skill-permission surface the deck does not carry. The consuming-repo
  AGENTS.md pointing convention SHALL be documented as deck guidance.
- **R-7 (SHALL):** A deck-owned docs import tool SHALL sync the complete
  rendered page inventory of the pinned branch of the official
  godot-docs tree into a deck-local docs store: every committed docs
  page (tutorials, best practices, getting-started, engine details,
  community) AND the class-reference pages the pinned branch's docs
  build serves (`classes/*`), one file per page, progressive-disclosure
  loadable. The store SHALL carry the license text verbatim at its root.
  The store is vendor-generated content: the tool regenerates it, and it
  SHALL NOT be hand-edited. The pin SHALL be recorded, and moving the pin
  (4.9 when stable) SHALL re-run the tool. Binary assets SHALL NOT be
  silently dropped: the tool contract SHALL name the asset policy
  (included or excluded) and the store SHALL record it.
- **R-8 (SHALL):** The Godot VCS doctrine SHALL live in the git-workflow
  cards and SHALL state: (a) the exclusion-list default — everything the
  engine or editor generates into a Godot-family project is committed
  unless the official exclusion surfaces exclude it (docs list:
  `.godot/`, `*.translation`; engine-generated ignore: `/android/`,
  `~*.dll`); (b) the `.uid` instance rule — `.uid` sidecar files SHALL be
  committed to version control, SHALL NOT be added to `.gitignore`, and
  SHALL ride with the source files they accompany in the same delivery
  cycle (absorbing .opencode#2935 R-1/R-2); (c) the convention-split
  correction — deck-owned content SHALL NOT state the "untracked by
  convention" premise for `.uid` files, and the workspace-convention
  split SHALL be recorded as a defect state where deck guidance
  discusses sidecar conventions (absorbing .opencode#2935 R-3); (d) the
  exception path — exclusions beyond the official surfaces SHALL be made
  as needed, at decision time, by judgment with recorded grounds, never
  by rote, never scripted, never as standing precedent; (e) the exclusion
  list SHALL be re-read from the official sources on engine version
  change. The
  doctrine SHALL cite the 2025-01-15 Foundation article, the
  exclusion-list page, and the class-reference generation fact.
- **R-9 (SHALL):** Godot tooling doctrine SHALL be carried as
  root-agnostic deck guidance: engine-file edits route through gdmcp (the
  gdmcp→godot_mcp path) — never hand-edits of scenes/project files; test
  runs use a headless harness (gdUnit4-class); vendored engine binaries
  SHALL be sha256-verified; editor runs SHALL use isolated XDG homes.
  The tools themselves SHALL NOT be deck-owned (per-project only), and no
  repo name or path SHALL appear in the doctrine.
- **R-10 (SHALL):** The license-compatibility determination for the docs
  import SHALL be recorded as an unowned determination class; the deck
  SHALL cite the license text verbatim at point of use and SHALL NOT
  author a legal verdict or dossier.
- **R-11 (SHALL):** Supersession: the prior Godot work routes into this
  spec — .opencode#2935 SHALL be linked as a sub-issue of this record and
  SHALL close at routing under the routing-supersession verdict (its
  R-1/R-2/R-3 covered by R-8), with dated grounds recorded and the
  `superseded` label applied to the closed record on both surfaces. The
  legacy godot card content SHALL be displaced by the family — the
  deck SHALL NOT carry the old card's deferral statements alongside the
  new cards.

Negation enumeration (§3 duty) — must-not-happen, phrased as criteria
below: no stale unversioned Godot pins (SC-4); no uncited normative rules
(SC-5); no hand-edited vendor docs content (SC-7); no silently dropped
binary assets (SC-7); no root-repo config registration for the agent
(SC-6); no `.uid` gitignore exclusion (SC-8); no "untracked by
convention" premise for `.uid` files (SC-8); no parallel legacy godot
deferral content (SC-1); no deck-authored legal verdict (SC-10).
Unchanged behaviors at risk, carrying preservation
criteria: non-Godot deck cards and the existing agent cards' content
untouched (SC-13); the git-workflow cards' pre-existing content
preserved except the added doctrine block (SC-8, SC-13); sibling-repo
trees untouched (SC-13). Consuming repos' per-repo facts are outside
this change's touch surface by construction — the deck change writes
deck files only (scope containment, §2) — so they need no preservation
criterion.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | The deck carries the five Godot cards, each with frontmatter and complete references, the godot card covering build/run/import/export, and zero "await a dedicated card" deferral clauses anywhere in the deck's Godot surfaces. | structural | After the change lands: list `.opencode/skills/godot*/`; assert five cards; read each card and assert the frontmatter carries `name`, `description`, and `provenance`, the body names the card's consumer and load trigger, and every reference path the card cites resolves to an existing file; assert the godot card's body covers building, running, importing, and exporting (all four named surfaces); grep the deck Godot content for the deferral phrasing; assert zero hits. |
| SC-2 | Each Godot card's load-bearing content carries dated live-verification provenance and a refresh trigger keyed to engine-version evidence. | structural | Read each card; assert the provenance statement carries a verification date and names the verification method (a live-fetched/read source); assert the refresh clause names engine-version evidence — vendored binary, `project.godot` features, or declared pin — as its trigger. |
| SC-3 | The C# card states the .NET 10.0/VS 2026 floor and no-web-export; the C++ card uses the godot-cpp framing; the GDScript and shader cards cite the official style guides; a bounded other-bindings note with live-check duty exists. | structural | Content check against the named facts; grep for the specific strings (".NET", "web export", "godot-cpp", style-guide citations). |
| SC-4 | Zero legacy statements: no pre-4.1 VCS doctrine, no 3.x-era habits, no engine-version pins stale relative to 4.8-stable-current at write time. | structural | Sweep the deck Godot content for the enumerated legacy markers (3.x-era phrasing, pre-4.1 exclusion doctrine, "4.5–4.7 stable" pins); assert zero hits. |
| SC-5 | Every normative Godot rule in the deck traces to an observed failure or a cited fetched primary source. | structural | Per-card citation audit: for each normative Godot rule, assert its cited source is either an observed-failure record (issue number) or a fetched primary source (URL/docs page, dated); assert no normative rule cites sibling-repo precedent alone as its source; assert no uncited normative Godot claim. |
| SC-6 | A Godot specialist agent card exists in the deck's `agents/` folder with the deck agent-card frontmatter and a dispatch-trigger description; each Godot card's description names the specialist; the consuming-repo AGENTS.md pointing convention is documented as deck guidance; the deck config registers no Godot agent and invents no per-agent skill-permission surface. | structural | Read the agents/ entry; assert frontmatter fields (description, mode: subagent, permissions); assert the specialist card's `description` names Godot work as its dispatch trigger (the text identifies Godot work and routes it to the specialist — not a generic-helper phrasing); read each Godot card's description; assert the specialist is named; assert the specialist card or its deck guidance documents the consuming-repo AGENTS.md pointing convention; grep `opencode.jsonc` and the deck config for Godot agent registration or per-agent skill keys; assert zero. |
| SC-7 | Running the docs import tool against the pinned branch produces the local docs store with the complete rendered page inventory (committed docs pages AND the `classes/*` reference pages — none omitted), source-faithful page text (the tool's fidelity verification over the full imported page set reports zero failures), one self-contained file per page (progressive-disclosure loadable), the license text at the root, and no hand-edits (a fresh regeneration reproduces the committed store); the tool contract names the binary-asset policy, states the pin-move re-run rule (a pin change re-runs the tool), and the store records both. | behavioral | In a sandbox checkout: run the tool at the pinned branch; assert the imported page set equals the pinned branch's rendered page inventory by path-set comparison (every committed docs page and every `classes/*` reference page the pinned docs build serves is present, and no page of either set is omitted); run the tool's fidelity verification over the full imported page set and assert zero failures (imported page text matches upstream source text under the tool's declared normalization); assert the store layout is one file per page and each page file is self-contained (no unresolved cross-file transclusion); assert the license text present; run a fresh generation in a temp dir and assert its output equals the committed store's page files (a hand-edit in the committed store fails this diff); read the tool contract and assert it names the asset policy (included or excluded) and states that a pin change re-runs the tool; assert the store records the policy and the pin. |
| SC-8 | The git-workflow cards carry the Godot VCS doctrine: exclusion-list default, `.uid` commit-and-ride rule with the three citations, the convention-split correction (no "untracked by convention" premise outside the rule's negative-space statement, AND the doctrine records the split-convention state — a repo committing some sidecars but excluding others — as a defect state under the rule), the judgment-exception clause with recorded grounds, and the version-triggered exclusion re-read; the doctrine states no `*.uid` gitignore exclusion; the git-workflow cards' pre-existing content is unchanged except the added doctrine block. | structural | Content check of the git-workflow cards against the named elements, including the positive defect-state recording statement; grep the deck for any `*.uid` gitignore exclusion instruction and for the "untracked by convention" premise phrasing; assert zero hits outside the rule's own negative-space statement; diff each git-workflow card against its pre-change capture; assert the diff is the added doctrine block only. |
| SC-9 | The Godot VCS doctrine, when followed in a Godot-family fixture repo, produces delivery commits that carry their `.uid` sidecars alongside the source files, with nothing excluding `*.uid`. | behavioral | Behavioral test scenario (deck behavioral test harness): a scoped agent session in a Godot fixture repo with the git-workflow cards loaded performs a delivery commit of a script change; assert the commit includes the `.gd.uid` sidecar, no ignore rule excludes `*.uid`, and the session record cites the doctrine. |
| SC-10 | The docs store root carries the license text verbatim; the deck records the compatibility determination as unowned; no deck content states a legal verdict. | structural | Read the store root and the tool contract; assert the verbatim license text and the unowned-class record; grep deck Godot content for legal-verdict language; assert zero. |
| SC-11 | `.opencode#2935` is linked as a sub-issue of this record and closed with the `superseded` label and dated routing grounds on both surfaces. | structural | `local-issues` read of the record (links, state, labels, grounds) and `gh issue view` of the remote twin; assert sub-issue link, closed state, `superseded` label, dated grounds. |
| SC-12 | Godot tooling doctrine (gdmcp-exclusive edits, headless test harness, sha256-verified vendored binaries, isolated XDG homes) is present in the deck as root-agnostic guidance with no repo names or paths. | structural | Read the doctrine's home; assert each element; grep the doctrine text for repo names/absolute paths; assert zero. |
| SC-13 | Non-Godot deck cards and the existing deck agent cards' content are unchanged; the git-workflow cards' pre-existing content is unchanged except the named additions; the sibling repos' trees are unchanged. | structural | Capture pre-change checksums of every file under `.opencode/skills/` outside the in-scope Godot surfaces, every existing file under `.opencode/agents/`, and every existing git-workflow card; after the change, assert the non-Godot skill cards and the existing agent cards are byte-identical, each git-workflow card's diff is the added doctrine block only, and the deck-tree diff outside the named in-scope surfaces is empty; assert sibling repos' git status clean. |

## 5. Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| .opencode#2935 | Prior `.uid` spec; routes in as sub-issue; its R-1/R-2/R-3 absorbed by R-8; closes at routing | pending (closes in this workflow) |
| Record-local evidence base `2938/research/evidence-base.md` (this record's copy of the research-cards catalogue entry: live versions, exclusion list, docs coverage, blog sweep, licensing facts, sibling inventory) | Evidence base for the load-bearing claims | satisfied |
| `skills/skill-creator/SKILL.md` | Admission gate governs the card authoring and the vendor-content classification at implementation | satisfied (governing card) |
| `skills/git-workflow-*/SKILL.md` | Home of the VCS doctrine (R-8); edited at implementation | satisfied |
| Sibling repos `mukunum-akisuwok-mayuk`, `inform7-godot-dev` | Read-only content sources (specialist roles, `.uid` rule file, gdmcp/tooling doctrine) | satisfied (read-only) |
| godotengine/godot-docs pinned branch (master; developer-named 2027-01-01, tree URL https://github.com/godotengine/godot-docs/tree/master — the 4.8 branch remains the cards' verification source) | The docs import source tree (R-7) | satisfied (live-verified 2027-01-01) |
| Deck `agents/` folder format | The agent-registration mechanism R-6 names (agent cards: description/mode/permissions; no per-agent skill surface exists — verified) | satisfied (bounded read, 2027-01-01) |

## 6. Traceability

| Requirement | Success criteria |
|-------------|-----------------|
| R-1 | SC-1 |
| R-2 | SC-2, SC-4 |
| R-3 | SC-3 |
| R-4 | SC-4 |
| R-5 | SC-5 |
| R-6 | SC-6 |
| R-7 | SC-7, SC-10 |
| R-8 | SC-8, SC-9 |
| R-9 | SC-12 |
| R-10 | SC-10 |
| R-11 | SC-11, SC-1 |
| negation/preservation | SC-1, SC-4, SC-5, SC-6, SC-7, SC-8, SC-10, SC-13 |

## 7. Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| Godot 4.8 stable docs — VCS tutorial | document | https://docs.godotengine.org/en/stable/tutorials/best_practices/version_control_systems.html | bounded research dispatch, fetched and read 2027-01-01 |
| Godot 4.8 docs class reference (`class_resourceformatloader.rst`, `class_resourceuid.rst`) | document | docs.godotengine.org/en/stable/classes/ | fetched and read 2027-01-01 (incl. raw 4.8-branch contents via gh api) |
| "UID changes coming to Godot 4.4" (2025-01-15) | document | https://godotengine.org/article/uid-changes-coming-to-godot-4-4/ | fetched and read 2027-01-01 |
| Godot release pages 4.4–4.8 + 4.9 dev 1 | document | godotengine.org/releases/<version>/ | bounded blog-sweep dispatch, all fetched and read 2027-01-01 |
| Godot 4.8 migration guide (incl. .NET 10/VS 2026 floor GH-123738; LSP stub removal GH-114533; write_object_variants GH-92102) | document | docs.godotengine.org/en/stable/tutorials/migrating/upgrading_to_godot_4.8.html | bounded blog-sweep dispatch, fetched and read 2027-01-01 |
| godotengine/godot-docs repo (license, layout, branches) | code/repo | github.com/godotengine/godot-docs | read 2027-01-01 (LICENSE.txt, trees API, branches API) |
| godotengine/godot-docs tree size (1,638 .rst files on master) | repo state | github.com/godotengine/godot-docs (git trees recursive API) | bounded research dispatch, counted via gh api 2027-01-01 |
| godotengine/godot engine source (`editor_vcs_interface.cpp`) | code | github.com/godotengine/godot (master) | bounded dispatch read 2027-01-01 |
| Sibling repo inventories | repo state | ~/git/mukunum-akisuwok-mayuk, ~/git/inform7-godot-dev | bounded exploration dispatch, read 2027-01-01 |
| .opencode#2935 spec body | issue record | .opencode/.issues/2935/ + github tracker | read 2027-01-01 |
| Deck agents/ folder format | repo state | .opencode/agents/ | bounded dispatch, read 2027-01-01 |
| Description-routing mechanism (the `email-management`→`email-ops` dispatch precedent) | deck content | .opencode/skills/email-management/SKILL.md | bounded read 2027-01-01 (description routes gmail tool work to the email-ops subagent) |
| Legacy godot card content (the deferral clause this spec displaces) | deck content | .opencode/skills/godot/SKILL.md | read 2027-01-01 |
| Skill-creator admission gate and vendor-card boundary | deck content | .opencode/skills/skill-creator/SKILL.md | read 2027-01-01 (vendor-origin taxonomy line) |
| Floor fact-decidable/intent-decidable split | deck content | .opencode/floor.md | read 2027-01-01 |

## 8. Cost Frame

Content checks (SC-1…SC-6, SC-8, SC-10, SC-11, SC-12, SC-13) are cheap
greps, reads, and record-state checks — acting costs minutes, skipping
them ships uncited or stale doctrine, which is the failure this spec
exists to end. The behavioral fixtures cost a sandbox checkout each —
SC-7 a checkout of the pinned godot-docs branch (docs tooling only, no
Godot engine), SC-9 a Godot fixture repo with one headless run — acting
costs one bounded environment setup each, skipping them asserts an
import tool and a VCS convention that have never been executed.
SC-11's record-state verification (store reads plus the remote
twin check) is part of the cheap content-check class, not the fixture
class. No criterion's economics price the deliverable's own execution;
none of these frames is a reduction target.

## 9. Edge Cases

- **Condition:** a new stable engine release (4.9) ships between write
  and verification. **Expected:** R-2's refresh trigger re-verifies the
  affected claims at decision time; the docs pin moves per R-7.
- **Condition:** a docs page is renamed or removed at the next docs
  branch. **Expected:** the import tool's pin records the branch; the
  regeneration re-syncs the tree — the store never preserves deleted
  pages as authority.
- **Condition:** a consuming repo already carries per-repo Godot facts
  (version pins, gdmcp mandates). **Expected:** unchanged — preservation
  (SC-13); the deck adds doctrine, it does not rewrite repo-local facts.
- **Condition:** a project uses a community binding outside the official
  listed set. **Expected:** R-3's bounded note points at the official
  listing with a live-check duty; no card is fabricated for it.
- **Condition:** an exclusion proposed for a Godot-generated file not on
  the official surfaces. **Expected:** R-8(c) — judgment at decision
  time with recorded grounds; never rote.
- **Condition:** a session hand-edits the vendored docs store.
  **Expected:** regeneration clobbers the edit — vendor-content
  authority model (R-7); the edit was never sanctioned content.

## 10. Completion gate

Every success criterion passes before the deliverable is complete;
partial implementation is not permitted.
