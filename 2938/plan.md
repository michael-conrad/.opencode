# PLAN — Godot capability upgrade: skills family, specialist agent, docs import, VCS doctrine, currency mechanics

Spec consumed: `2938/spec.md` (validation record round 9: PASS). Every item
traces to §4's SC table; no item authors new criteria.

## Goal

Implement `.opencode#2938`'s 11 requirements in the deck repository only:
the five-card Godot skill family displacing the legacy godot card, one Godot
specialist agent card in `agents/`, a deck-owned docs-import tool and its
vendored godot-docs store, the Godot VCS doctrine added to the git-workflow
cards, the root-agnostic tooling doctrine, the #2935 supersession
verification, and preservation of all out-of-scope deck content. Landing
this plan opens the PR against `michael-conrad/.opencode` closing
`.opencode#2938`.

## Execution surface

- Repository: the deck checkout (`.opencode/`, origin
  `git@github.com:michael-conrad/.opencode`), branch
  `feature/2938-godot-capability-family` off the fetched `main` tip; one
  squashed commit per issue at PR time over this branch.
- Environment: `uv sync` / `uv run pytest` for the deck's tool suite; the
  deck behavioral harness (`tests-v2/`) for the SC-9 scenario; a sandbox
  checkout of `godotengine/godot-docs` at the pinned branch for the SC-7
  instrument.
- Store artifacts (checksum baseline, dispatch outputs) live under
  `2938/` in the deck issue store, never in the repo tree.

**Boundary exclusions:**
- Sibling repos (`mukunum-akisuwok-mayuk`, `inform7-godot-dev`) — read-only
  content sources; no branch, commit, or push (R-11/§2).
- Per-project Godot tooling (gdmcp, gdUnit4, engine binaries) — doctrine
  only, no installation beyond each instrument's sandbox need (R-9).
- Consuming-repo trees (any root repo's AGENTS.md, `.gitignore`) — outside
  the deck-repo scope (§2); the pointing convention is documented as deck
  guidance, not executed anywhere (SC-6).
- Upstream godotengine surfaces — external; cited only (§2).
- Non-Godot skill cards and existing agent cards — byte-identical
  preservation (SC-13), no opportunistic edits.
- Root-repo config (`opencode.jsonc`) — no Godot agent registration, no
  per-agent skill-permission surface invention (R-6).

## Items — one per success criterion

**Item 1 — SC-13 baseline (pre-change capture).**
- **Deliverable:** a pre-change checksum manifest (`2938/audit/`) covering
  every file under `.opencode/skills/`, `.opencode/agents/`,
  `opencode.jsonc`, and every `git-workflow-*` card, plus recorded sibling
  clean state.
- **RED:** no baseline exists; byte-identity preservation (SC-13) is
  assertable against nothing.
- **GREEN:** capture manifest via `sha256sum` at the verified `main` tip
  before Item 2 branches further content.
- **Tier marks:** no authored tests; instrument class = fact check
  (recorded manifest + diff).
- **Instrument:** `sha256sum -c` manifest re-run after the final item; tree
  diffs (`git diff --stat` scoped to out-of-scope paths) asserted empty
  except the doctrine block and the in-scope additions; sibling `git status`
  re-checked.
- **Guard:** capture records the true pre-change state of every surface the
  later items touch — that record itself is the guard; no existing behavior
  put at risk by capture (read-only).

**Item 2 — SC-8: Godot VCS doctrine in the git-workflow cards.**
- **Deliverable:** the doctrine block (exclusion-list default; `.uid`
  commit-and-ride rule with the 2025-01-15 article, exclusion-list page,
  class-reference citations; convention-split correction as a recorded
  defect state; judgment-exception clause with recorded grounds, never
  rote/never scripted; version-triggered exclusion re-read; explicit no
  `*.uid`-in-`.gitignore` statement) added to `git-workflow-commit`
  (commit-content home); `git-workflow-pr`/`git-workflow-branch` receive
  doctrine only if that judgment places a ride-rule clause there at
  authoring time (decision made at authoring under the card layout
  conventions; recorded in the item's commit message).
- **RED:** the deck's git-workflow cards carry no Godot VCS content; a
  Godot delivery commit has no deck-side rule committing `.gd.uid` sidecars
  with their sources (the #2935 observed failure is reproducible under
  current guidance).
- **GREEN:** one doctrine block added per item above; pre-existing card
  content untouched (item-1 manifest diff proves block-only deltas).
- **Tier marks:** no authored tests; instrument class = fact check.
- **Instrument:** SC-8's own content check (elements present, premise grep
  zero hits outside the rule's negative-space statement, `*.uid` gitignore
  grep zero hits, per-card diff = added block only) — run at cycle time.
- **Guard:** item 1's manifest — every non-doctrine byte of the touched
  cards proven unchanged.

**Item 3 — SC-1: the five Godot skill cards.**
- **Deliverable:** `skills/godot/` upgraded + `skills/godot-gdscript/`,
  `skills/godot-csharp/`, `skills/godot-cpp/`, `skills/godot-shaders/`
  created (each `SKILL.md` + referenced files), authored under the
  skill-creator admission gate; legacy godot card deferral clauses
  displaced.
- **RED:** the deck carries one thin godot card with "await a dedicated
  card" deferrals and no language cards; the five-card family is absent.
- **GREEN:** author the family; every card operational (frontmatter
  name/description/provenance, consumer, trigger, complete references);
  the godot card covers build, run, import, export.
- **Tier marks:** no authored tests; instrument class = fact check.
- **Instrument:** SC-1's read+grep assertion (five cards, frontmatter
  fields, four named surfaces on the godot card, reference paths resolve,
  zero deferral phrasing).
- **Guard:** items 1–2 verified first; card authoring under skill-creator
  keeps the vendor boundary and admission gate — the guard is the
  discipline, checked by SC-1's reference-resolution assertion.

**Item 4 — SC-2: dated live-verification provenance + refresh triggers.**
- **Deliverable:** each family card's load-bearing claims carry a
  verification date + method and an engine-version-evidence refresh clause
  (vendored binary, `project.godot` features, declared pin).
- **RED:** the legacy card carries a dated header and a reliance-keyed
  refresh clause, but the deck's Godot surfaces contain zero refresh
  triggers keyed to engine-version evidence (no trigger text naming
  `project.godot` features, a vendored binary, or a declared pin exists in
  any Godot card or reference — grep-asserted) and no provenance
  statement pairing a verification date with a named live-verification
  method per load-bearing claim group; both SC-2 elements are absent.
- **GREEN:** add SC-2-conformant provenance statements and
  engine-version-evidence refresh clauses to each card (part of the same
  authoring pass as item 3; verified separately).
- **Tier marks:** no authored tests; instrument class = fact check.
- **Instrument:** SC-2's per-card read (date + method present; trigger
  names engine-version evidence).
- **Guard:** item 3's cards must not regress — SC-2 run after SC-1
  instrument; item-1 manifest covers untouched cards.

**Item 5 — SC-3: multi-language correctness facts.**
- **Deliverable:** C# card states .NET 10.0 + VS 2026 floor and
  no-web-export; C++ card uses the "C++ / godot-cpp" GDExtension framing;
  GDScript and shader cards cite the official style guides; bounded
  other-bindings note with live-check duty.
- **RED:** none of those facts exists in the deck today.
- **GREEN:** author the facts into the language cards (same authoring
  pass; verified separately against the evidence base's live-verified
  facts).
- **Tier marks:** no authored tests; instrument class = fact check.
- **Instrument:** SC-3's grep/content check (".NET", "web export",
  "godot-cpp", style-guide citations, bounded note).
- **Guard:** evidence base `2938/research/evidence-base.md` is the fact
  source — invented facts are caught by SC-5's citation audit.

**Item 6 — SC-4: zero-legacy sweep.**
- **Deliverable:** the Godot surfaces swept clean of 3.x-era habits,
  pre-4.1 VCS doctrine, stale version pins ("4.5–4.7 stable" wording).
- **RED:** the legacy godot card carries a stale era assertion.
- **GREEN:** remove/replace stale statements during the family authoring;
  sweep asserts zero.
- **Tier marks:** no authored tests; instrument class = fact check.
- **Instrument:** SC-4's enumerate-and-grep sweep, zero hits.
- **Guard:** deferral displacement (item 3) is the GREEN; sweep confirms
  nothing survived in sibling Godot surfaces (evidence base is the
  record-local source).

**Item 7 — SC-5: normative-rule citation audit.**
- **Deliverable:** every normative Godot rule in the family carries its
  cited source (observed-failure issue number or fetched primary source,
  dated).
- **RED:** the legacy card's normative rules (the run/import/export CLI
  claims, the scene-reference/UID structure claim, the
  canonical-command sourcing rule) carry no per-rule cited source — no
  rule traces to a fetched primary source (URL or docs page, dated) or an
  observed-failure record; the deck's only Godot card is a
  collectively-header-cited surface whose individual claims are
  untraceable, so SC-5's per-rule audit zero-fails today.
- **GREEN:** citations added; no rule sources sibling-repo precedent alone.
- **Tier marks:** no authored tests; instrument class = fact check.
- **Instrument:** SC-5's per-card audit (source class asserted: record or
  fetched primary, dated).
- **Guard:** citation presence only is insufficient (spec round-6 F2) — the
  audit asserts the source class, not just existence.

**Item 8 — SC-6: Godot specialist agent + routing.**
- **Deliverable:** `agents/godot-specialist.*` agent card (deck agent-card
  frontmatter: description / mode subagent / permissions) with a
  Godot-work dispatch-trigger description; each Godot card's description
  names the specialist; the consuming-repo AGENTS.md pointing convention
  documented as deck guidance; zero entries in `opencode.jsonc`.
- **RED:** no Godot agent exists in `agents/`; Godot skill cards route to
  nothing.
- **GREEN:** author the agent card + per-card description updates +
  pointing-convention note.
- **Tier marks:** no authored tests; instrument class = fact check.
- **Instrument:** SC-6's reads + greps (frontmatter fields, dispatch-trigger
  content, specialist named in every card description, zero config hits).
- **Guard:** the email-management→email-ops precedent is the routing
  mechanism — no new registration surface is invented (R-6); item-1
  manifest covers `opencode.jsonc`.

**Item 9 — SC-12: root-agnostic tooling doctrine.**
- **Deliverable:** gdmcp-exclusive edits, gdUnit4-class headless harness,
  sha256-verified vendored binaries, isolated XDG homes — carried as
  root-agnostic deck guidance (placement: guideline or card, chosen at
  authoring under the skill-creator admission gate; recorded in the item's
  commit message).
- **RED:** the deck carries no Godot tooling doctrine (no headless-harness
  guidance, no sha256 rule, no XDG isolation guidance for Godot work).
- **GREEN:** author the doctrine surface; zero repo names/absolute paths.
- **Tier marks:** no authored tests; instrument class = fact check.
- **Instrument:** SC-12's read+grep (each element present; zero repo
  names/paths).
- **Guard:** no tool installation rides with this item (R-9); sibling-repo
  doctrine text is input content, never cited as the rule's source (SC-5
  audit runs over it too).

**Item 10 — SC-7: docs-import tool + vendored store (with SC-10's
license/unowned record).**
- **Deliverable:** a deck-owned docs-import tool (`tools/`, Python, tested
  in the deck's pytest suite) syncing the pinned godot-docs branch's
  complete rendered page inventory (pin = master, developer-named 2027-01-01) (committed pages AND `classes/*`) into
  the deck-local store, one self-contained file per page; license text
  verbatim at store root; tool contract names the binary-asset policy and
  the pin-move re-run rule; store records both; unowned compatibility
  determination recorded. First run executes in this item; the store is
  committed vendor-generated content.
- **RED:** no tool and no store exist; the assertion "a tool regenerating
  the complete page inventory produces the store" fails by absence.
- **GREEN:** author the tool, run it in a sandbox checkout of the pinned
  branch, commit the generated store + tool + unit tests.
- **Tier marks:** authored tool unit tests — `smoke` tier (store layout,
  pin/asset-policy records, tool contract shape) in the default pytest
  gate; the SC-7 full-campaign instrument (sandbox path-set equality +
  fidelity verification + regeneration diff) is `pr-validation` tier,
  per-spec tag `pr-validation-opencode2938`, run at PR-check time only.
- **Instrument:** SC-7's full behavioral instrument (page-set equality vs
  the pinned build's inventory; fidelity zero-failure; self-contained
  pages; regeneration equals the committed store; contract read) — the
  sandbox campaign runs as the ticket's PR-check work.
- **Guard:** no hand-edit authority over the store (R-7) — the
  regeneration diff is the guard itself; store additions must not leak
  beyond the Godot store path (item-1 manifest diff).

**Item 11 — SC-10: license text verbatim + unowned determination.**
- **Deliverable:** (part of item 10's store and contract, verified
  separately) the `LICENSE` text verbatim at the store root, the unowned
  compatibility determination recorded, zero legal-verdict language
  anywhere in deck Godot content.
- **RED:** no license text in the store root; no unowned-class record.
- **GREEN:** land with item 10's generation; verify SC-10's read+grep
  independently (spec round-7 F3's correction: content-check class).
- **Tier marks:** no authored tests; instrument class = fact check.
- **Instrument:** SC-10's read (verbatim text, unowned record) + grep
  (zero legal-verdict language).
- **Guard:** the unowned class is never "upgraded" to a deck-authored
  verdict — SC-10's grep is the guard.

**Item 12 — SC-11: #2935 supersession reconciliation.**
- **Deliverable:** the remaining SC-11 elements reconciled on both
  surfaces (the dated grounds element already passes locally:
  `2935/comments.yaml` carries the timestamped routing-supersession
  grounds, dated 2027-01-01 — verified; this item does not duplicate
  them): (a) the sub-issue linkage — locally, #2935's `links.yaml` gains
  the parent link (#2938's side already lists it); remotely, the GitHub
  sub-issue relationship between #2938 and #2935 is created (live state
  2027-01-02: `subIssues` empty, `parent` null); (b) the remote grounds
  surface — the closed record's remote twin carries the dated grounds
  (zero remote comments today), posted through the surface the
  correspondence/comment gate qualifies at implementation.
- **RED:** live-verified 2027-01-02 — GitHub `subIssues` of #2938 is
  empty, #2935's `parent` is null, #2935's local `links.yaml` is `[]`,
  and #2935's remote twin carries zero comments (no grounds surface);
  SC-11 fails on the link (both surfaces) and the remote-grounds
  elements.
- **GREEN:** perform the reconciliation above; no tree change (store +
  tracker surfaces only, agent-owned store hygiene).
- **Tier marks:** no authored tests; instrument class = fact check.
- **Instrument:** SC-11's `local-issues` read (link, state, labels,
  grounds) cross-checked against the GraphQL/REST twin read (parent and
  sub-issue relations, label, state, grounds presence).
- **Guard:** closure state stays closed `superseded`/`completed`; the
  item never re-opens or re-closes, never duplicates or amends the local
  grounds — the work is linkage-and-remote-grounds reconciliation to the
  already-rendered verdict, nothing else.

**Item 13 — SC-9: behavioral doctrine scenario.**
- **Deliverable:** a deck behavioral-harness test scenario
  (`tests-v2/`) in which a scoped agent session in a Godot fixture repo,
  git-workflow cards loaded, performs a delivery commit; asserts the
  `.gd.uid` sidecar rides with the source, no ignore rule excludes
  `*.uid`, and the session record cites the doctrine.
- **RED:** no scenario exists; the doctrine (item 2) has never been
  executed by a real agent session.
- **GREEN:** author + run the scenario under the behavioral harness;
  capture the executed evidence artifact in the store record.
- **Tier marks:** authored scenario is `pr-validation` tier, per-spec tag
  `pr-validation-opencode2938`, on the PR-check path; never a default run
  (heavy sandbox).
- **Instrument:** SC-9's declared instrument — the harness scenario's
  executed output (commit contents, ignore rules, session citation).
- **Guard:** the scenario consumes item 2's doctrine and item 3's cards —
  a RED-then-GREEN chain ordering; scenario scope stays one fixture
  commit (no bulk backfill anywhere).

## Dependency order

1 → (2, 3, 8, 9, 10, 12 are independent of each other once 1 lands; 2
precedes 13; 3 precedes 4, 5, 6 which ride the same authoring pass and
verify after it; 10 precedes 11 (11 lands with 10 but verifies after) and
10 precedes 13 only via the sandbox (13 needs fixtures, not the docs
tool); 13 last because it executes the composed state end-to-end; the
final item-1 manifest re-run closes preservation over everything.)

Execution chain: 2 → 3 → 4 → 5 → 6 → 7 → 8 → 9 → 10 → 11 → 12 → 13 →
manifest re-run → full default pytest suite green → fresh-context verify →
PR. Structural items verify within the chain; the two behavioral
campaigns (10's sandbox, 13's scenario) run as PR-check work per their
tier marks.

## Deferrals

- Exact doctrine wording and card placement inside the git-workflow cards →
  authoring-time judgment under the card layout conventions (route:
  skill-creator admission gate + item-2 commit message record).
- Docs store path and tool naming → deck layout conventions at
  authoring (route: item 10's commit; the contract records it).
- Docs pin branch identity → developer-named 2027-01-01 (master tree URL): the
  tool ships `--branch master` as its default; a pin move re-runs the tool
  (the tool contract records this). The evidence base's 4.8 branch remains
  the verification source for the cards' 4.8-stable claim dating.
- Platform/scenario mechanics of the SC-9 harness fixture → the behavioral
  harness's own card discipline (route: behavioral-testing card at
  implementation).
- License-compatibility determination → stays unowned (route: R-10; deck
  authors no verdict).
- Any new engine release mid-work (4.9) → R-2's refresh trigger (route:
  decision-time re-verification per spec §9).

## Traceability

| Item | SC(s) |
|------|-------|
| 1 | SC-13 |
| 2 | SC-8 |
| 3 | SC-1 |
| 4 | SC-2 |
| 5 | SC-3 |
| 6 | SC-4 |
| 7 | SC-5 |
| 8 | SC-6 |
| 9 | SC-12 |
| 10 | SC-7 |
| 11 | SC-10 |
| 12 | SC-11 |
| 13 | SC-9 |

Every SC appears exactly once; no orphans either direction.

## Verification summary

- **Fact checks (cycle time):** items 1–12's instruments — structural
  content checks executed inline; item 1's checksum manifest re-run is the
  closure instrument at chain end.
- **Authored tests:** item 10's tool unit tests, `smoke` tier, in the
  default `uv run pytest` gate; items 10/13's full campaigns, `pr-validation`
  tier with tag `pr-validation-opencode2938`, run at PR-check time only.
- **Recorded dispatch evidence:** the SC-7 sandbox campaign and the SC-9
  harness scenario, each captured under `2938/`.
- **Default gate at PR time:** `uv run pytest` green (deck tool suite),
  structural checks (all fact-check instruments) re-asserted at the
  branch's final state.
- **Failure modes the instruments do not observe** (closed set): prose
  quality/coherence of the new cards — caught by the fresh-context
  verify reviewer's judgment and the skill-creator admission gate, not by
  any scripted instrument; deck-wide side effects of doctrine wording on
  non-Godot git flows — caught by review of item 2's diffs against the
  item-1 baseline (SC-8's block-only diff check); uncommitted workspace
  leakage — caught by the PR-creation checklist's clean-tree check.

## Status boundary

No status fields in this plan; implementation state lives in the pipeline
and the store's validation record. The spec's completion gate (§10) owns
the pass bar.
