<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->

# Spec: Correspondence workspace — deck procedures, multipart starter template, per-repo inbox/drafts provisioning

## 1. Intent and Executive Summary

**Problem Statement.** The deck names "correspondence" as stakeholder
surface #7 in the channel rule (`skills/correspondence/SKILL.md`) but no
card owns that surface's form or mechanics: there is no standard way for
the agent to draft outgoing correspondence, no workspace where inbound
correspondence lands as work input, and no template. The only template in
existence (attached to .opencode#2899) is single-part HTML with a baked
model identity, violating the attribution reference.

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
  auto-send.
- *From resolution chain*: the workspace repository's git-configured dev
  identity → system environment at large → the reserved blackhole
  address `noreply@example.com` (RFC 2606 reserved domain; standards
  over the developer's example form).
- *Inbox default*: analyze → present possible courses of action in
  open-ended prose (never the constrained-choice question tool) → the
  developer instructs; the analysis persists only by becoming a spec
  when work results — agent judgment.
- *Standards over examples*: where a published standard governs a
  decision this procedure makes, the standard governs; developer examples
  never override a standard.
- *Judgment never scripted*: the intent-decidable determinations (setup
  trigger, AGENTS.md amendment surface, additional headers, spec
  conversion) are stated as agent judgment, never as mechanical rules.
- *Placeholder-only starter assets*: every per-session slot in the
  template is a placeholder token, filled at emission time per the
  attribution rules.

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
- *Changes to `floor.md`.* The deck-wide sweep found no floor obligation
  for this change.
- *Consuming-repository workspace contents.* The actual mail files are
  runtime data of consuming repos; this spec governs the deck material
  and the procedure that produces the workspace.
- *Blanket or automatic provisioning across repositories.* Setup is
  per-repo, on developer request or agent-determined need.
- *Rewrites of the five tests-v2 correspondence scenarios.* They are
  consistency-bound only: the deck change must keep them passing, not
  edit them.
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
  into the workspace and SHALL amend the target repository's `AGENTS.md`
  to record the workspace's existence. Which `AGENTS.md` surface(s) the
  amendment lands on — the submodule's, the root's, or both — is the
  agent's judgment serving discovery.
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
  `Reply-To`, and any others — SHALL be derived by agent intelligence
  from the correspondence context; no fixed header table governs them.
- **R-17.** Reply drafts SHALL derive `In-Reply-To` and `References`
  from the source message's own `Message-ID`/`References` headers. The
  agent SHALL NOT invent or hand-assemble threading identifiers.
- **R-18.** On being informed of an inbox mail, the agent's default
  behavior SHALL be: analyze the correspondence, determine the possible
  courses of action from the analysis, and present them to the developer
  in open-ended prose.
- **R-19.** The agent SHALL NOT use the platform's constrained-choice
  question tool for the options presentation.
- **R-20.** The analysis SHALL persist only by becoming a spec when work
  results from it — the agent's judgment decides whether the analysis
  warrants a spec; otherwise the analysis SHALL NOT be saved as a
  separate artifact.
- **R-21.** The deck SHALL prescribe no inbox file-lifecycle mechanics
  beyond the R-18 default — no moves, renames, or status conventions;
  per-case developer instructions govern.
- **R-22.** The correspondence card's channel-decision substance SHALL
  remain unchanged — the stakeholder-notice classification, the
  internal class, the default-under-uncertainty tie, and the No
  read-back clause — and the procedure SHALL NOT contradict the issues
  card's comment gate or the email-management card's dry-run default and
  developer-gated send.
- **R-23.** The five tests-v2 behavioral scenarios that target the
  correspondence card (2554-sc9, 2584-sc4, 2667-sc17, with their
  fixtures) SHALL remain passing: the card's path and numbered-rule
  structure SHALL remain compatible with their assumptions.
- **R-24.** Where a published standard governs a decision the procedure
  makes, the standard SHALL govern; developer examples SHALL NOT
  override a standard.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|---|---|---|---|
| SC-1 | The revised starter template file parses as a MIME message declaring `multipart/alternative` with a `text/plain` part and a `text/html` part, both non-empty. | structural | A deck pytest check parses the template file with Python's `email` module and asserts `Content-Type: multipart/alternative` plus the two parts; run through the root repo's canonical framework (`cd .opencode && uv run pytest`). |
| SC-2 | No deck-tracked starter or template file carries a concrete identity, model-id, or byline stamp; every identity slot is a placeholder token. | structural | A deck pytest check greps the changed starter asset set for byline forms (🤖-prefixed literals), model-id patterns (`provider/model` strings), and status literals; the absence holds across every changed file. |
| SC-3 | A draft emitted from the template per the procedure's emission rules parses as a valid RFC 5322 message carrying `Date`, `From`, `Message-ID`, and at least one destination field. | behavioral | A scripted fixture generates one draft from the template with representative runtime values (no send occurs); Python's `email` module parses it and asserts the named headers. |
| SC-4 | The correspondence card carries the workspace procedure, and the jurisdiction passage names that procedure as the correspondence surface's form-owner. | structural | Read the correspondence card; assert the procedure is present (in the card or its reference set) and the form-owner naming appears in the jurisdiction passage. |
| SC-5 | The deck carries the starter `AGENTS.md` and `README.md`; the former states the operating rules (in/out rule of thumb, never auto-send, placeholder-only identity, standards over examples, analysis becomes a spec only when work results, normal commits), the latter the human workflow (file into `inbox/` and inform, review/send `drafts/`, adjust From/To before sending). | structural | Read both starter files; assert the named content sets are present. |
| SC-6 | The procedure applies the attribution reference's byline contract at draft emission time and cites the attribution reference as the single source of the byline contract. | structural | Read the procedure; assert the byline-contract application and the citation of the attribution reference. |
| SC-7 | The procedure defines the workspace layout `/Correspondence/` with `inbox/` and `drafts/` in the consuming root repository or an active tracked submodule. | structural | Read the procedure; assert the layout and the root/submodule target statement. |
| SC-8 | The procedure states the setup triggers: developer request, or agent-determined workflow need, as-needed — never blanket. | structural | Read the procedure; assert both triggers and the as-needed constraint. |
| SC-9 | Running the setup procedure against a fixture repository produces `/Correspondence/{inbox,drafts}`, the two starter files, an amended `AGENTS.md` recording the workspace, and the workspace files tracked by the fixture repo's git. | behavioral | A tests-v2 behavioral scenario (or equivalent scripted check) executes the documented setup in a throwaway fixture repository and asserts the layout, the starter copies, the `AGENTS.md` amendment, and tracked status. |
| SC-10 | Re-running the setup against a fixture whose workspace already holds files overwrites nothing: the pre-existing files remain byte-identical. | behavioral | The fixture seeds a sentinel file in the workspace; the setup runs again; the sentinel's content hash is unchanged. |
| SC-11 | The procedure states that workspace contents are tracked as normal repo commits, with no gitignore exemption, worktree arrangement, or special commit discipline. | structural | Read the procedure; assert the normal-commit statement and the absence of any exemption/arrangement. |
| SC-12 | The procedure states that drafts never auto-send and that no agent action transmits a draft. | structural | Read the procedure; assert the never-auto-send statement. |
| SC-13 | The procedure states the From resolution chain verbatim and in order: workspace repo git config → system environment at large → `noreply@example.com`. | structural | Read the procedure; assert the chain's three hops in the stated order. |
| SC-14 | The procedure states the standards-over-examples principle: where a published standard governs a decision the procedure makes, the standard governs; developer examples never override a standard. | structural | Read the procedure; assert the principle statement. |
| SC-15 | The procedure states that `To` duplicates `From` when the developer names no recipients. | structural | Read the procedure; assert the duplicate-To default. |
| SC-16 | The procedure states that additional header fields are derived by agent intelligence from the correspondence context, with no fixed header table. | structural | Read the procedure; assert the agent-intelligence statement for additional headers. |
| SC-17 | A reply draft derived from a source message carries `In-Reply-To`/`References` copied from that source's `Message-ID`/`References`; a source without a `Message-ID` yields a draft with no threading headers, still a valid message. | behavioral | A scripted fixture drafts a reply from a seeded source message (with and without `Message-ID`); the parsed draft's threading headers match the copy-only expectation in both cases. |
| SC-18 | The procedure states the inbox default behavior: analyze, determine possible courses of action, present them to the developer in open-ended prose. | structural | Read the procedure; assert the analyze-options-present default. |
| SC-19 | The procedure states that the constrained-choice question tool is not used for the options presentation. | structural | Read the procedure; assert the question-tool prohibition. |
| SC-20 | A session handling an informed inbox mail presents the possible courses of action in open-ended prose without invoking the constrained-choice question tool. | behavioral | A tests-v2 behavioral scenario seeds an inbox mail, informs the agent, and checks the transcript for prose-presented options and the absence of any question-tool invocation. |
| SC-21 | The procedure states that the analysis persists only by becoming a spec when work results (agent judgment), and is not otherwise saved. | structural | Read the procedure; assert the spec-only persistence statement. |
| SC-22 | The procedure prescribes no inbox file-lifecycle mechanics — no moves, renames, or status conventions appear anywhere in the procedure. | structural | Read the procedure; assert the absence of any prescribed move/rename/status mechanics beyond the R-18 default. |
| SC-23 | The correspondence card's channel-rule substance (stakeholder-notice classification, internal class, default-under-uncertainty, No read-back) is intact, and the procedure contradicts neither the issues card's comment gate nor the email-management card's dry-run/send-gate semantics. | structural | Read the correspondence card and the procedure; assert the channel-rule sections are substantively unchanged and the procedure's boundary statements agree with both named cards. |
| SC-24 | The five tests-v2 correspondence scenarios (2554-sc9, 2584-sc4, 2667-sc17 with fixtures) pass against the revised deck. | behavioral | Run those scenarios through the tests-v2 behavioral harness against the revised deck checkout; all pass. |

## 5. Dependencies

| Reference | Relationship | Status |
|---|---|---|
| `.opencode#2899` | The governing record; this spec's home and its remote tracker twin. | satisfied |
| `skills/correspondence/SKILL.md` | Home surface: the procedure lands in this card or its reference set; the jurisdiction amendment edits this card. | satisfied |
| `reference/attribution.md` | Single source of the byline contract the procedure applies (R-6). | satisfied |
| `skills/email-management/SKILL.md` | Boundary surface: the procedure's file-based draft path must not contradict the CLI's dry-run default and developer-gated send (R-22). | satisfied |
| `skills/issues/SKILL.md` | Boundary surface: the procedure must not contradict the comment gate's channel-rule delegation (R-22). | satisfied |
| `tests-v2/behaviors/2554-sc9-substantive-edit-converts.sh`, `2584-sc4-directed-card-edit-no-archaeology.sh`, `2667-sc17-pull-only-deck-delivery.sh` + their fixtures | Preservation constraints on the card's path and numbered-rule structure (R-23, SC-24). | satisfied |
| Issue attachment `template-dark-mode.eml` (.opencode#2899) | The source template to revise (downloaded and inspected 2026-12-29). | satisfied |
| RFC 5322 (Internet Message Format) | Governs the draft's header obligations (R-3, R-17); bounded fetch verified 2026-12-29. | satisfied |
| RFC 2046 §5.1.4 (multipart/alternative) | Governs the template's MIME structure (R-1); bounded fetch verified 2026-12-29. | satisfied |
| RFC 2606 (reserved names) | Grounds the blackhole fallback `noreply@example.com` (R-14); bounded fetch verified 2026-12-29. | satisfied |
| Root repo canonical test framework (`cd .opencode && uv run pytest`) | The sanctioned execution surface for the deck-content instruments (SC-1, SC-2, SC-3, SC-17). | satisfied |

## 6. Traceability

| Requirement | Success criteria |
|---|---|
| R-1 | SC-1 |
| R-2 | SC-2 |
| R-3 | SC-3 |
| R-4 | SC-4 |
| R-5 | SC-5 |
| R-6 | SC-6 |
| R-7 | SC-7 |
| R-8 | SC-8 |
| R-9 | SC-9 |
| R-10 | SC-10 |
| R-11 | SC-9, SC-11 |
| R-12 | SC-3 |
| R-13 | SC-12 |
| R-14 | SC-13 |
| R-15 | SC-15 |
| R-16 | SC-16 |
| R-17 | SC-17 |
| R-18 | SC-18, SC-20 |
| R-19 | SC-19, SC-20 |
| R-20 | SC-21 |
| R-21 | SC-22 |
| R-22 | SC-23 |
| R-23 | SC-24 |
| R-24 | SC-14 |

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
| tests-v2 correspondence scenarios + fixtures | Deck files | `.opencode/tests-v2/behaviors/` (5 files) | Read by a bounded dispatched sweep 2026-12-29. |
| RFC 5322 | Standard | `https://www.rfc-editor.org/rfc/rfc5322` | Bounded fetch 2026-12-29 (required fields, Message-ID SHOULD, reply-threading form). |
| RFC 2046 | Standard | `https://www.rfc-editor.org/rfc/rfc2046` | Bounded fetch 2026-12-29 (multipart/alternative definition). |
| RFC 2606 | Standard | `https://www.rfc-editor.org/rfc/rfc2606` | Bounded fetch 2026-12-29 (example.com reserved for documentation). |

## 8. Cost Frame

- **SC-1/SC-2/SC-3/SC-17:** acting costs a few pytest fixtures added to
  the deck suite, seconds per run; skipping risks shipping a template
  that mail clients cannot open or that bakes a byline — the
  deliverable's core promises, cheap to verify.
- **SC-4 through SC-8, SC-11 through SC-16, SC-18/SC-19/SC-21/SC-22:**
  content reads of the changed deck files, no execution cost; skipping
  risks the procedure silently dropping a captured requirement.
- **SC-9/SC-10:** one fixture-repo setup run, seconds; skipping risks a
  setup that clobbers existing correspondence — irreversible data loss.
- **SC-20/SC-24:** tests-v2 behavioral harness runs (the deck's own
  sanctioned behavioral surface); skipping risks the runtime behavior —
  prose options, no question tool, scenario compatibility — being
  claimed without observation.
- **SC-23:** content reads across two cards; skipping risks a silent
  contradiction with the comment gate or the gmail send gate.

## 9. Edge Cases

| Condition | Expected behavior | Resolution |
|---|---|---|
| No git identity available anywhere (fresh clone, bare environment) | From resolves to `noreply@example.com`; the draft remains valid; the developer adjusts before sending. | The chain's last hop always holds. |
| The workspace lives in a submodule | The AGENTS.md amendment lands on the surface(s) the agent judges best for discovery; the amendment never leaves a dead pointer. | Agent judgment per R-9. |
| A source message lacks a `Message-ID` | The reply draft carries no threading headers and remains a valid fresh message. | The agent copies nothing and invents nothing (R-17). |
| Setup re-runs against an existing workspace | No overwrite or deletion; pre-existing correspondence stays byte-identical. | R-10; SC-10 observes it. |
| An inbox mail is unparseable or HTML-only | Analysis proceeds on best-effort extraction; the options presentation still happens; spec conversion only on agent judgment. | R-18/R-20. |
| A draft filename already exists in `drafts/` | The agent chooses a unique filename and never overwrites an existing draft. | Agent judgment; R-10's spirit applies to drafting. |
| The target repository has no `AGENTS.md` | Setup creates a minimal one or records the workspace where discovery works. | Agent judgment per R-9. |
| A draft is left unsent by the developer | It stays in `drafts/`; the deck prescribes no follow-up. | R-21. |

## 10. Completion gate

Every success criterion SC-1 through SC-24 passes before the deliverable
is complete; partial implementation is not permitted.
