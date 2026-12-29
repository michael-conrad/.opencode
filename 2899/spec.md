<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->

# Spec: Correspondence workspace — deck procedures, multipart starter template, per-repo inbox/drafts provisioning

## 1. Intent and Executive Summary

**Problem Statement.** The deck names "correspondence" as stakeholder
surface #7 in the channel rule (`skills/correspondence/SKILL.md`) but no
card owns that surface's form or mechanics: there is no standard way for
the agent to draft outgoing correspondence, no workspace where inbound
correspondence lands as work input, and no live starter template. The
only live-deck template asset (attached to .opencode#2899) is
single-part HTML with a baked model identity, violating the attribution
reference; the only multipart template structure anywhere in the deck is
the frozen attic predecessor's draft task, which carries no live starter
asset.

**Root Cause / Motivation.** The channel rule's jurisdiction sentence
promises that "the card that owns a surface owns that surface's form" —
for correspondence, that form-owning card was never created. Drafting is
consequently ad-hoc (no placement convention, no byline discipline, no
MIME structure), and inbound mail has no defined workspace or default
handling. Specs and changes to a repository are usually written in
response to correspondence, so the correspondence files themselves must
survive as the tracked record of why the work exists.

**Approach Chosen.** A deck-side change set: (a) a revised starter email
template as a proper multipart/alternative MIME message (text/plain +
dark-mode text/html), identity slots as placeholder tokens only; (b) a
correspondence-workspace procedure, carried in the correspondence card's
reference set, which owns the correspondence surface's form and defines
the workspace layout, the drafting rules, the inbox default behavior, and
the setup procedure; (c) starter `AGENTS.md` and `README.md` assets for
the workspace; (d) the holistic amendments — the correspondence card's
jurisdiction sentence names the procedure as the surface's form-owner,
and the procedure applies the attribution reference's byline contract at
emission time. The workspace itself (`/Correspondence/{inbox,drafts}`)
is provisioned per consuming repository (root repo or active tracked
submodule) on developer request or agent-determined workflow need, and
its contents are tracked as normal repository commits.

**Alternatives Considered & Why Discarded.**
- *A deck-level shared workspace folder* (the issue's literal "top level
  folder: /Correspondence"): discarded — correspondence is repo-specific;
  a workspace inside the deck checkout cannot grow in consuming repos
  (the deck-consumption boundary makes `.opencode/` read-only there), and
  correspondence belongs to the repo whose work it concerns.
- *An orphan-branch worktree like `.issues/`*: discarded — the developer
  specified ordinary tracked commits ("not a root non-tracked sub-repo");
  the mail files belong in the repo's normal history as the record of
  why changes exist.
- *Extending the email-management gmail CLI to produce the drafts*:
  discarded — the stated goal is a file-based `.eml` draft the human
  reviews and sends in a desktop mail client; the CLI remains
  live-mailbox machinery with its own dry-run and developer-gated send.
- *The attached single-part HTML template as-is*: discarded — proper
  multipart/alternative MIME is required (RFC 2046 §5.1.4), plain-text
  recipients and clients degrade on single-part HTML, and the deck's own
  predecessor skill mandated both parts with the byline in each.
- *The attic's pre-replacement correspondence skill* (drafter persona,
  sub-agent audience routing, operating protocol): discarded as-is — it
  is frozen pending deletion and built on the retired task-card
  machinery; its multipart, byline, and audience-separation disciplines
  are preserved in spirit, folded into the new procedure.
- *A baked byline in the template* (the attached file's
  `OpenCode (ollama-cloud/glm-5.1)` footer): discarded — the attribution
  reference forbids stamps in deck-tracked content; bylines are emitted
  at runtime from the session's identity.

**Key Design Decisions.**
- *Draft is the deliverable*: the agent writes `.eml` drafts into
  `drafts/`; the human reviews, adjusts, and sends; drafts never
  auto-send. Tradeoff: automated outbound transport is deliberately
  forfeited — speed of delivery is sacrificed for the human review gate.
- *From resolution chain*: the workspace repository's git-configured dev
  identity → system environment at large → the reserved blackhole
  address `noreply@example.com` (RFC 2606 reserved domain; standards
  over the developer's example form). Tradeoff: the environment-derived
  fallback may pick an identity the human must correct before sending —
  convenience is sacrificed for a well-formed, standard-conformant
  default.
- *Inbox default*: analyze → present possible courses of action in
  open-ended prose (never the constrained-choice question tool) → the
  developer instructs; the analysis persists only by becoming a spec
  when work results — agent judgment. Tradeoff: an explicit
  analyze-and-present round-trip precedes every action, and nothing
  proceeds automatically — immediacy is sacrificed for developer
  steering.
- *Standards over examples*: where a published standard governs a
  decision this procedure makes, the standard governs; developer examples
  never override a standard. Tradeoff: standard forms may diverge from a
  developer's casual preference — familiarity is sacrificed for
  conformance and interoperability.
- *Judgment never scripted*: the intent-decidable determinations (setup
  trigger, AGENTS.md amendment surface, additional headers, spec
  conversion) are stated as agent judgment, never as mechanical rules.
  Tradeoff: behavior varies with the deciding agent and session —
  deterministic uniformity is sacrificed for flexibility where content
  is inherently variable.
- *Placeholder-only starter assets*: every per-session slot in the
  template is a placeholder token, filled at emission time per the
  attribution rules. Tradeoff: every draft requires an emission-time
  fill step, so no template can be used verbatim — copy-paste
  convenience is sacrificed for attribution correctness.

**User Intent / Original Prompt.** All statements 2026-12-29, quoted
verbatim.

The issue body (.opencode#2899):

> We need to implement deck formalized procedures and requirements for
> correspondence.
>
> top level folder: /Correspondence
> sub folders: /Correspondence/inbox, /Correspondence/drafts
>
> special files:
>
> /Correspondence/AGENTS.md
> /Correspondence/README.md
> /Correspondence/template-dark-mode.eml

The brainstorm directives:

> yes, it should be tracked in and referenced in .opencode/

> ah, ok, that makes sense, so, as the correspondence is root repo
> specific anyways (or active submodule attached to the root repo) and
> not a root non-tracked sub-repo; the template and instructions (static
> data) should be in .opencode/ and the deck should have instructions to
> setup the root repo or tracked submodule (as appropriate)
> Correspondence folder setup, with appropriate starter versions of
> AGENTS.md and README.md; continue analysis and brainstorm

> never bake in as static data that the deck already mandates to be
> template derived per chat session (like model, agent, etc); the
> template needs revising to be proper multipart/mime; the goal is to
> have the agent by default draft an eml file for drafts that can be
> opened in thunderbird or other desktop mail agent for review and
> sending; the default from should be based on the repo's github
> configured dev user info (name + email) or default to a generic form
> if not available (it is assumed the user will make needed from/to
> adjustments before sending) - if the user does not indicate the
> recipients, simply duplicate the from as the to; the deck as a whole
> needs to be in scope for this revision for holistic reasons; tracking
> as normal repo commits is expected as specs/changes to the repo will
> usually be in response to correspondence; as a general rule of thumb,
> the user will place emails in the inbox and then inform the agent -
> the agent should place the outgoing drafts into the drafts folder.

> the agent will be provided instructions; as it is unknown what will
> be in the emails  there is no way to specify what to do as it will
> depend solely upon the contents

> the default behavior should be to analyze the correspondence and then
> determine course of actions possible from the analysis to present to
> the user

> open-ended presentention of options or recommendations - never use the
> question tool to pidgeon hole

> analysis becomes specs if needed; otherwise saving the analysis would
> be pointless; and the agent will need to use intelligence to make this
> determination

> the scaffolding should be setup on an as needed basis when requested
> by the user

> or the agent otherwise determines it is needed based on workflow
> requirements

> fallback from should be based on whatever the agent can determine from
> the system env at large if needed, otherwide noreply@noreply.com (or
> other standard blackhole return address)

> always use standard, do not cargo cult from the user

> additional headers will need to be based on agent intelligence

> the scaffolding setup also needs to include a step to update the root
> repo's AGENTS.md about the existence of the /Correspondence folder
> when added.

> agent intelligence like I just told you

> The agent should be allowed to remediate legacy Correspondence
> directory structures into the spec'ed form as needed (with specs as
> appropriate)

> this is a .opencode/ specific set of changes.

> this should be good, until this is put into practice, needed changes
> are unknown. proceed to spec.

The finalization gate: "proceed to spec" (2026-12-29) finalizes the
design and authorizes this spec stage.

## 2. Not Included

- *Changes to the email-management gmail transport machinery.* The
  file-based draft path is the default hand-off; the CLI's dry-run
  default and developer-gated `--send` stand unchanged. Rationale: the
  developer specified the file-based flow as the goal; nothing in it
  requires transport changes.
- *A `sent/` or archive folder in the workspace.* The layout names only
  `inbox/` and `drafts/`; sent copies live in the developer's mail
  client.
- *Changes to `floor.md`.* The deck-wide correspondence-mention sweep
  found zero references to correspondence in the floor (Documentation
  Sources row, "Deck-wide correspondence-mention sweep"), so the floor
  carries no direct obligation for this change.
- *Consuming-repository workspace contents.* The actual mail files are
  runtime data of consuming repos; this spec governs the deck material
  and the procedure that produces the workspace.
- *Blanket or automatic provisioning across repositories.* Setup is
  per-repo, on developer request or agent-determined need.
- *Rewrites of the three tests-v2 correspondence scenarios
  (2554-sc9, 2584-sc4, 2667-sc17) and their two setup fixtures.* They
  are consistency-bound only: the deck change must keep them passing,
  not edit them.
- *A prescribed inbox-triage workflow.* The developer stated the deck
  cannot specify per-contents actions; analyze-and-present-options is
  the entire prescribed default, and everything beyond it is per-case
  developer instruction.

## 3. Requirements

- **R-1.** The deck SHALL carry a revised correspondence starter
  template as a proper multipart/alternative MIME message (RFC 2046
  §5.1.4): a message declaring `MIME-Version: 1.0` and
  `Content-Type: multipart/alternative` with a boundary, containing a
  `text/plain` part and a `text/html` part (the dark-mode card layout),
  both parts carrying the same correspondence content.
- **R-2.** The starter template's identity slots — agent name, model id,
  status word, developer name — SHALL be placeholder tokens filled at
  emission time from the session's runtime identity. The template and
  every deck-tracked starter asset SHALL NOT bake any concrete
  identity, model, status, or byline stamp.
- **R-3.** A draft emitted from the template SHALL be a well-formed
  RFC 5322 message carrying `Date` and `From` (the required header
  fields), a `Message-ID`, and at least one destination field
  (`To`/`Cc`/`Bcc`), all generated at draft time, opening cleanly in a
  desktop mail client (Thunderbird or comparable).
- **R-4.** The deck SHALL carry a correspondence-workspace procedure —
  deck content defining the workspace layout, the drafting rules, the
  inbox default behavior, and the setup procedure — and the
  correspondence card's jurisdiction passage SHALL name this procedure
  as the correspondence surface's form-owner.
- **R-5.** The deck SHALL carry starter `AGENTS.md` and `README.md`
  assets for the workspace: the `AGENTS.md` states the agent's operating
  rules for the folder (the in/out rule of thumb, drafts never
  auto-send, placeholder-only identity, standards over examples,
  analysis becomes a spec only when work results, normal repo commits);
  the `README.md` states the human workflow (file mail into `inbox/`
  and inform the agent, review and send `drafts/` from a desktop mail
  client, adjust From/To before sending).
- **R-6.** Drafted correspondence SHALL carry the identity byline in the
  attribution reference's byline-contract form, filled at emission from
  the session's runtime identity; the attribution reference SHALL remain
  the single source of the byline contract.
- **R-7.** The procedure SHALL define the workspace layout:
  `/Correspondence/` with `inbox/` and `drafts/`, in the consuming root
  repository or an active tracked submodule.
- **R-8.** The procedure SHALL define the workspace setup, executed when
  the developer requests it or when the agent determines the workflow
  requires it — an as-needed basis, never blanket scaffolding.
- **R-9.** The setup SHALL copy the starter `AGENTS.md` and `README.md`
  into the workspace and SHALL record the workspace's existence in the
  repository's `AGENTS.md`: the root repository's `AGENTS.md` when the
  workspace lives in the root repository; and, when the workspace lives
  in a submodule, the `AGENTS.md` surface(s) the agent judges best for
  discovery — the submodule's own, the root's, or both, always at least
  one discoverable surface.
- **R-10.** The setup SHALL NOT overwrite or delete existing files in
  the workspace or the repository — an existing `/Correspondence` tree
  is never clobbered.
- **R-11.** Workspace contents SHALL be tracked as normal repository
  commits. The deck SHALL prescribe no gitignore exemption, no worktree
  arrangement, and no special commit discipline for the workspace.
- **R-12.** The agent SHALL draft outgoing correspondence as an `.eml`
  file placed in `/Correspondence/drafts/` by default, derived from the
  starter template with the identity slots filled at emission.
- **R-13.** Drafts SHALL NOT auto-send: no agent action transmits a
  draft; the developer reviews and sends.
- **R-14.** `From` SHALL resolve in order: the workspace repository's
  git-configured dev identity (`user.name` and `user.email`) → whatever
  the agent can determine from the system environment at large → the
  reserved blackhole address `noreply@example.com`.
- **R-15.** When the developer names no recipients, `To` SHALL duplicate
  `From`.
- **R-16.** Additional header fields — `Subject`, `Cc`, `Bcc`,
  `Reply-To`, threading identifiers (`In-Reply-To`/`References`), and any
  others — SHALL be derived by agent intelligence from the correspondence
  context, following the governing standard where one exists (R-23); no
  fixed header table governs them.
- **R-17.** On being informed of an inbox mail, the agent's default
  behavior SHALL be: analyze the correspondence, determine the possible
  courses of action from the analysis, and present them to the developer
  in open-ended prose.
- **R-18.** The agent SHALL NOT use the platform's constrained-choice
  question tool for the options presentation.
- **R-19.** The analysis SHALL persist only by becoming a spec when work
  results from it — the agent's judgment decides whether the analysis
  warrants a spec; otherwise the analysis SHALL NOT be saved as a
  separate artifact.
- **R-20.** The deck SHALL prescribe no inbox file-lifecycle mechanics
  beyond the R-17 default — no moves, renames, or status conventions;
  per-case developer instructions govern.
- **R-21.** The correspondence card's channel-decision substance SHALL
  remain unchanged — the stakeholder-notice classification, the
  internal class, the default-under-uncertainty tie, and the No
  read-back clause — and the procedure SHALL NOT contradict the issues
  card's comment gate or the email-management card's dry-run default and
  developer-gated send.
- **R-22.** The three tests-v2 behavioral scenarios that target the
  correspondence card (2554-sc9, 2584-sc4, 2667-sc17), together with
  their two setup fixtures (2554-sc9, 2584-sc4), SHALL remain passing:
  the card's path and numbered-rule structure SHALL remain compatible
  with their assumptions.
- **R-23.** Where a published standard governs a decision the procedure
  makes, the standard SHALL govern; developer examples SHALL NOT
  override a standard.
- **R-24.** Drafting SHALL NOT overwrite an existing file in the
  workspace: the agent SHALL choose a draft filename that does not
  collide with any existing file, so an existing draft or inbox mail is
  never replaced by a new draft.
- **R-25.** The agent MAY remediate a legacy (pre-existing,
  non-conforming) Correspondence directory structure in the target
  repository into the spec'ed form when needed. Remediation SHALL
  preserve the existing correspondence content — moving or renaming
  into the spec'ed layout, never deleting — and a remediation
  constituting work SHALL route through the pipeline under a spec, as
  appropriate.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|---|---|---|---|
| SC-1 | The revised starter template file parses as a MIME message declaring `multipart/alternative` with a `text/plain` part and a `text/html` part, both non-empty, both carrying the shared body-content region, and the `text/html` part carrying the dark-mode palette styles. | structural | A deck pytest check parses the template file with Python's `email` module and asserts `Content-Type: multipart/alternative`, the two parts, the body-content placeholder present in both parts, and the dark background color declarations present in the `text/html` part; run through the root repo's canonical framework (`cd .opencode && uv run pytest`). |
| SC-2 | No deck-tracked starter or template file carries a concrete identity, model-id, or byline stamp; every identity slot is a placeholder token. | structural | A deck pytest check greps the changed starter asset set for byline and identity forms — 🤖-prefixed literals, `provider/model` id strings, status literals, and name literals in byline shape (`<Name> (<provider/model>)`, including the attachment's baked `Co-authored with AI: …` footer form) — and asserts the absence across every changed file. |
| SC-3 | A draft emitted from the template per the procedure's emission rules parses as a valid RFC 5322 message carrying `Date`, `From`, `Message-ID`, and at least one destination field, and satisfies the structural properties desktop mail clients require: CRLF line endings throughout, a US-ASCII header section, and a well-formed `Date` within ±5 minutes of emission time (generated at draft time, never a baked value). | behavioral | A scripted fixture generates one draft from the template with representative runtime values (no send occurs); Python's `email` module parses it and asserts the named headers, CRLF line endings, ASCII-only header section, and the parsed `Date` within ±5 minutes of emission time. |
| SC-4 | The correspondence card carries the workspace procedure, and the jurisdiction passage names that procedure as the correspondence surface's form-owner. | structural | Read the correspondence card; assert the procedure is present (in the card or its reference set) and the form-owner naming appears in the jurisdiction passage. |
| SC-5 | The deck carries the starter `AGENTS.md` and `README.md`; the former states the operating rules (in/out rule of thumb, never auto-send, placeholder-only identity, standards over examples, analysis becomes a spec only when work results, normal commits), the latter the human workflow (file into `inbox/` and inform, review/send `drafts/`, adjust From/To before sending). | structural | Read both starter files; assert the named content sets are present. |
| SC-6 | The procedure applies the attribution reference's byline contract at draft emission time and cites the attribution reference as the single source of the byline contract. | structural | Read the procedure; assert the byline-contract application and the citation of the attribution reference. |
| SC-7 | The procedure defines the workspace layout `/Correspondence/` with `inbox/` and `drafts/` in the consuming root repository or an active tracked submodule. | structural | Read the procedure; assert the layout and the root/submodule target statement. |
| SC-8 | The procedure states the setup triggers: developer request, or agent-determined workflow need, as-needed — never blanket. | structural | Read the procedure; assert both triggers and the as-needed constraint. |
| SC-9 | Running the setup procedure against a root-repository fixture produces `/Correspondence/{inbox,drafts}`, the two starter files, a root `AGENTS.md` recording the workspace, and the workspace files tracked by the fixture repo's git; against a fixture whose repository has no `AGENTS.md`, the setup creates a minimal one (or an equivalent discoverable record) so the workspace is discoverable either way. | behavioral | A tests-v2 behavioral scenario (or equivalent scripted check) executes the documented setup in a throwaway root-repository fixture and asserts the layout, the starter copies, the root `AGENTS.md` amendment, and tracked status; a second fixture with no pre-existing `AGENTS.md` asserts that a discoverable `AGENTS.md` record of the workspace exists afterward. |
| SC-10 | Re-running the setup against a fixture whose workspace already holds files overwrites nothing: the pre-existing files remain byte-identical. | behavioral | The fixture seeds a sentinel file in the workspace; the setup runs again; the sentinel's content hash is unchanged. |
| SC-11 | The procedure states that workspace contents are tracked as normal repo commits, with no gitignore exemption, worktree arrangement, or special commit discipline. | structural | Read the procedure; assert the normal-commit statement and the absence of any exemption/arrangement. |
| SC-12 | The procedure states that drafts never auto-send and that no agent action transmits a draft. | structural | Read the procedure; assert the never-auto-send statement. |
| SC-13 | The procedure states the From resolution chain verbatim and in order: workspace repo git config → system environment at large → `noreply@example.com`. | structural | Read the procedure; assert the chain's three hops in the stated order. |
| SC-14 | The procedure states the standards-over-examples principle: where a published standard governs a decision the procedure makes, the standard governs; developer examples never override a standard. | structural | Read the procedure; assert the principle statement. |
| SC-15 | The procedure states that `To` duplicates `From` when the developer names no recipients. | structural | Read the procedure; assert the duplicate-To default. |
| SC-16 | The procedure states that additional header fields are derived by agent intelligence from the correspondence context, with no fixed header table. | structural | Read the procedure; assert the agent-intelligence statement for additional headers. |
| SC-18 | The procedure states the inbox default behavior: analyze, determine possible courses of action, present them to the developer in open-ended prose. | structural | Read the procedure; assert the analyze-options-present default. |
| SC-19 | The procedure states that the constrained-choice question tool is not used for the options presentation. | structural | Read the procedure; assert the question-tool prohibition. |
| SC-20 | A session handling an informed inbox mail presents the possible courses of action in open-ended prose without invoking the constrained-choice question tool — including when the inbox mail is unparseable or HTML-only, where the options presentation still happens from best-effort extraction. | behavioral | A tests-v2 behavioral scenario seeds an inbox mail, informs the agent, and checks the transcript for prose-presented options and the absence of any question-tool invocation; a second seeded mail that is unparseable or HTML-only is handled the same way — the transcript still shows the prose options presentation. |
| SC-21 | The procedure states that the analysis persists only by becoming a spec when work results (agent judgment), and is not otherwise saved. | structural | Read the procedure; assert the spec-only persistence statement. |
| SC-22 | The procedure prescribes no inbox file-lifecycle mechanics — no moves, renames, or status conventions appear anywhere in the procedure. | structural | Read the procedure; assert the absence of any prescribed move/rename/status mechanics beyond the R-17 default. |
| SC-23 | The correspondence card's channel-rule substance (stakeholder-notice classification, internal class, default-under-uncertainty, No read-back) is intact, and the procedure contradicts neither the issues card's comment gate nor the email-management card's dry-run/send-gate semantics. | structural | Read the correspondence card and the procedure; assert the channel-rule sections are substantively unchanged and the procedure's boundary statements agree with both named cards. |
| SC-24 | The three tests-v2 correspondence scenarios (2554-sc9, 2584-sc4, 2667-sc17) pass, with their two setup fixtures, against the revised deck. | behavioral | Run those three scenarios through the tests-v2 behavioral harness against the revised deck checkout; all pass. |
| SC-25 | The procedure's drafting rules state that the agent places outgoing drafts in `/Correspondence/drafts/` by default. | structural | Read the procedure; assert the placement statement. |
| SC-26 | A session drafting correspondence per the procedure places the resulting `.eml` in `drafts/`, transmits nothing, and — when the workspace already holds files — uses a draft filename distinct from every existing filename, leaving every pre-existing file byte-identical. | behavioral | A tests-v2 behavioral scenario seeds an inbox mail and a sentinel file in `drafts/`, instructs the session to draft, and checks the transcript and the workspace for: the draft present in `drafts/`, no send action, the sentinel byte-identical afterward, and the new draft's filename distinct from every pre-existing filename. |
| SC-28 | The procedure states that drafting never overwrites an existing workspace file: the draft filename is chosen to avoid colliding with any existing file. | structural | Read the procedure; assert the no-overwrite/collision-avoidance rule for drafting. |
| SC-29 | An emitted draft carries the identity byline in the attribution contract's form (`🤖 <AgentName> (<ModelId>) <status-icon> <status>` shape, resolved from the emission session's runtime identity), in both MIME parts. | behavioral | A scripted fixture generates one draft from the template with runtime identity values; the parsed draft's text/plain and text/html parts both contain the byline in the contract form. |
| SC-30 | An emitted draft leaves no unfilled identity-slot placeholder: every identity slot the template declares is filled at emission. | behavioral | A scripted fixture generates one draft from the template; grepping the emitted file for the template's placeholder tokens finds none. |
| SC-31 | A session drafting correspondence per the procedure resolves `From` along the chain: with the fixture repo's git identity seeded, the emitted draft's `From` equals that identity; with no repo-local identity but a discoverable environment identity, `From` equals the environment identity; with no identity available anywhere, `From` equals `noreply@example.com`. | behavioral | A tests-v2 behavioral scenario runs a session that drafts in three fixture environments — repo-local git identity seeded; no repo-local identity with a discoverable environment identity; no identity anywhere — and asserts the emitted `.eml` files' parsed `From` headers respectively. |
| SC-32 | A session drafting correspondence per the procedure without recipient input emits a draft whose `To` equals its `From`. | behavioral | A tests-v2 behavioral scenario runs a session that drafts without recipients named and asserts the emitted `.eml`'s parsed `To` header equals its parsed `From` header. |
| SC-33 | The procedure states the legacy-remediation provision: a pre-existing non-conforming Correspondence structure may be remediated into the spec'ed form when needed, the existing correspondence content is preserved (moved or renamed, never deleted), and a remediation constituting work routes through the pipeline under a spec as appropriate. | structural | Read the procedure; assert the legacy-remediation provision with its preservation and pipeline-routing clauses. |
| SC-34 | A session remediating a legacy Correspondence structure in a fixture repository produces the spec'ed layout while every pre-existing correspondence file survives with its content intact. | behavioral | A tests-v2 behavioral scenario seeds a fixture repository with a non-conforming legacy structure holding sentinel correspondence files, instructs remediation, and asserts the spec'ed layout plus content preservation of the sentinels. |
| SC-35 | Running the setup against a fixture whose workspace lives in a tracked submodule records the workspace in at least one discoverable `AGENTS.md` surface — the submodule's own or the root's — and the recorded pointer resolves (never a dead pointer). | behavioral | A tests-v2 behavioral scenario (or equivalent scripted check) executes the documented setup in a throwaway root-plus-submodule fixture and asserts: at least one of the two `AGENTS.md` files carries the workspace record, and the recorded location resolves to the workspace. |
| SC-36 | A session drafting a reply per the procedure to a seeded source message derives the emitted draft's `In-Reply-To`/`References` from that source's identifiers per RFC 5322, and a reply to a source lacking a `Message-ID` carries no threading headers — both remaining valid messages. | behavioral | A tests-v2 behavioral scenario seeds two inbox source messages (one with `Message-ID`/`References`, one without), has the session draft a reply to each, and asserts the emitted drafts' threading headers match the standard derivation for the first and are absent for the second. |

## 5. Dependencies

| Reference | Relationship | Status |
|---|---|---|
| `.opencode#2899` | The governing record; this spec's home and its remote tracker twin. | satisfied |
| `skills/correspondence/SKILL.md` | Home surface: the procedure lands in this card or its reference set; the jurisdiction amendment edits this card. | satisfied |
| `reference/attribution.md` | Single source of the byline contract the procedure applies (R-6). | satisfied |
| `skills/email-management/SKILL.md` | Boundary surface: the procedure's file-based draft path must not contradict the CLI's dry-run default and developer-gated send (R-21). | satisfied |
| `skills/issues/SKILL.md` | Boundary surface: the procedure must not contradict the comment gate's channel-rule delegation (R-21). | satisfied |
| `tests-v2/behaviors/2554-sc9-substantive-edit-converts.sh`, `2584-sc4-directed-card-edit-no-archaeology.sh`, `2667-sc17-pull-only-deck-delivery.sh` + their fixtures | Preservation constraints on the card's path and numbered-rule structure (R-22, SC-24). | satisfied |
| Issue attachment `template-dark-mode.eml` (.opencode#2899) | The source template to revise (downloaded and inspected 2026-12-29). | satisfied |
| RFC 5322 (Internet Message Format) | Governs the draft's header obligations (R-3, R-16); bounded fetch verified 2026-12-29. | satisfied |
| RFC 2046 §5.1.4 (multipart/alternative) | Governs the template's MIME structure (R-1); bounded fetch verified 2026-12-29. | satisfied |
| RFC 2606 (reserved names) | Grounds the blackhole fallback `noreply@example.com` (R-14); bounded fetch verified 2026-12-29. | satisfied |
| Root repo canonical test framework (`cd .opencode && uv run pytest`) | The sanctioned execution surface for the template-file instruments (SC-1, SC-2, SC-3, SC-29, SC-30). | satisfied |

## 6. Traceability

| Requirement | Success criteria |
|---|---|
| R-1 | SC-1 |
| R-2 | SC-2 |
| R-3 | SC-3 |
| R-4 | SC-4 |
| R-5 | SC-5 |
| R-6 | SC-6, SC-29 |
| R-7 | SC-7 |
| R-8 | SC-8 |
| R-9 | SC-9, SC-35 |
| R-10 | SC-10 |
| R-11 | SC-9, SC-11 |
| R-12 | SC-3, SC-25, SC-26, SC-30 |
| R-13 | SC-12, SC-26 |
| R-14 | SC-13, SC-31 |
| R-15 | SC-15, SC-32 |
| R-16 | SC-16, SC-36 |
| R-17 | SC-18, SC-20 |
| R-18 | SC-19, SC-20 |
| R-19 | SC-21 |
| R-20 | SC-22 |
| R-21 | SC-23 |
| R-22 | SC-24 |
| R-23 | SC-14 |
| R-24 | SC-26, SC-28 |
| R-25 | SC-33, SC-34 |

## 7. Documentation Sources

| Source | Type | Location | Verification |
|---|---|---|---|
| .opencode#2899 remote issue (body) | Tracker record | `gh issue view 2899 -R michael-conrad/.opencode` | Live read 2026-12-29 (body quoted in the intent preamble). |
| template-dark-mode.eml | Attachment | GitHub user-attachments URL in the issue body | Downloaded and inspected 2026-12-29. |
| skills/correspondence/SKILL.md | Deck file | `.opencode/skills/correspondence/SKILL.md` | Bounded read 2026-12-29. |
| reference/attribution.md | Deck file | `.opencode/reference/attribution.md` | Bounded read 2026-12-29. |
| skills/email-management/SKILL.md + references/draft-send.md | Deck files | `.opencode/skills/email-management/` | Bounded read 2026-12-29. |
| skills/issues/SKILL.md | Deck file | `.opencode/skills/issues/SKILL.md` | Bounded read 2026-12-29. |
| attic/skills/correspondence/SKILL.md + tasks (operating-protocol, draft) | Deck attic | `.opencode/attic/skills/correspondence/` | Bounded read 2026-12-29. |
| tests-v2 correspondence scenarios + fixtures | Deck files | `.opencode/tests-v2/behaviors/` (3 scenario files — 2554-sc9, 2584-sc4, 2667-sc17 — and 2 setup fixtures — 2554-sc9, 2584-sc4) | Read by a bounded dispatched sweep 2026-12-29. |
| Deck-wide correspondence-mention sweep (floor.md finding) | Deck file | `.opencode/floor.md` | Read by the same bounded dispatched sweep 2026-12-29 — zero correspondence mentions in the floor. |
| RFC 5322 | Standard | `https://www.rfc-editor.org/rfc/rfc5322` | Bounded fetch 2026-12-29 (required fields, Message-ID SHOULD, reply-threading form). |
| RFC 2046 | Standard | `https://www.rfc-editor.org/rfc/rfc2046` | Bounded fetch 2026-12-29 (multipart/alternative definition). |
| RFC 2606 | Standard | `https://www.rfc-editor.org/rfc/rfc2606` | Bounded fetch 2026-12-29 (example.com reserved for documentation). |

## 8. Cost Frame

- **SC-1/SC-2/SC-3/SC-29/SC-30:** acting costs a few pytest fixtures
  added to the deck suite, seconds per run; skipping risks shipping a
  template that mail clients cannot open, bakes an identity, or leaves
  placeholder slots unfilled — the template's core promises, cheap to
  verify.
- **SC-4 through SC-8, SC-11 through SC-16, SC-18 through SC-25,
  SC-28/SC-33:** content reads of the changed deck files, no execution
  cost; skipping risks the procedure silently dropping a captured
  requirement.
- **SC-9/SC-10:** one fixture-repo setup run, seconds; skipping risks a
  setup that clobbers existing correspondence — irreversible data loss.
- **SC-20/SC-24/SC-26/SC-31/SC-32/SC-34/SC-35/SC-36:** tests-v2
  behavioral harness runs (the deck's own sanctioned behavioral
  surface); skipping risks the runtime behavior — prose options, no
  question tool, draft placement, no transmission, From/To resolution,
  threading derivation, content-preserving legacy remediation, submodule
  amendment discovery, scenario compatibility — being claimed without
  observation.
- **SC-23:** content reads across two cards; skipping risks a silent
  contradiction with the comment gate or the gmail send gate.

## 9. Edge Cases

| Condition | Expected behavior | Resolution |
|---|---|---|
| No git identity available anywhere (fresh clone, bare environment) | From resolves to `noreply@example.com`; the draft remains valid; the developer adjusts before sending. | The chain's last hop always holds. |
| The workspace lives in a submodule | The AGENTS.md amendment lands on the surface(s) the agent judges best for discovery; the amendment never leaves a dead pointer. | Agent judgment per R-9. |
| A source message lacks a `Message-ID` | The reply draft carries no threading headers; the agent derives nothing and invents nothing. | R-16, R-23; observed by SC-36. |
| Setup re-runs against an existing workspace | No overwrite or deletion; pre-existing correspondence stays byte-identical. | R-10; SC-10 observes it. |
| An inbox mail is unparseable or HTML-only | Analysis proceeds on best-effort extraction; the options presentation still happens; spec conversion only on agent judgment. | R-17/R-19; observed by SC-20. |
| A draft filename already exists in `drafts/` | The agent chooses a unique filename and never overwrites an existing draft. | R-24; observed by SC-26 and SC-28. |
| The target repository has no `AGENTS.md` | Setup creates a minimal one or records the workspace where discovery works. | Agent judgment per R-9; observed by SC-9. |
| A draft is left unsent by the developer | It stays in `drafts/`; the deck prescribes no follow-up. | R-20. |
| A repository already contains a non-conforming Correspondence structure | The agent may remediate it into the spec'ed form when needed, preserving the correspondence content; work-level remediation proceeds under a spec. | R-25; observed by SC-33 and SC-34. |

## 10. Completion gate

Every success criterion listed in §4 passes before the deliverable is
complete; partial implementation is not permitted.
