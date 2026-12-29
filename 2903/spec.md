<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored; part 2 of the .opencode#2899 recomposition (umbrella .opencode#2899, 2026-12-29). -->

# Spec: Correspondence drafting procedure — .eml drafts, identity defaults, never auto-send

## 1. Intent and Executive Summary

**Problem Statement.** Outgoing correspondence has no deck-owned drafting
procedure: no placement convention, no byline discipline, no From/To
default resolution, and no protection against accidental transmission or
overwrite.

**Root Cause / Motivation.** The channel rule names correspondence as
stakeholder surface #7 with no form-owning card; drafting has therefore
been ad-hoc, with no byline discipline — the attribution reference
mandates runtime-emitted bylines on correspondence and the developer
mandated that per-session identity is never baked into deck content,
yet no card applied either to drafting.

**Approach Chosen.** Add the drafting procedure to the correspondence
card's reference set: draft placement in `/Correspondence/drafts/`,
emission-time identity filling per the attribution contract, the From
resolution chain, the recipient defaults, the never-auto-send and
never-overwrite rules, and the standards principle.

**Alternatives Considered & Why Discarded.**
- *Extending the email-management gmail CLI to produce drafts:*
  discarded — the stated goal is a file-based `.eml` the developer reviews
  and sends in a desktop mail client; the CLI stays live-mailbox
  machinery.
- *The attic predecessor's sub-agent audience-routing machinery as-is:*
  discarded — frozen and built on the retired task-card machinery; its
  byline discipline is preserved in spirit.

**Key Design Decisions.**
- *Draft is the deliverable:* the agent writes the `.eml`; the developer
  sends. Tradeoff: automated outbound transport deliberately forfeited —
  speed of delivery sacrificed for the human review gate.
- *From chain order:* repo git config → system environment → reserved
  blackhole. Tradeoff: the fallback may pick an identity the developer
  must correct — convenience sacrificed for a well-formed default.
- *Agent-intelligence headers:* no fixed header table. Tradeoff: behavior
  varies with the deciding agent — deterministic uniformity sacrificed
  for flexibility.
- *Standards over examples:* where a standard governs, it governs.
  Tradeoff: standard forms may diverge from casual preference —
  familiarity sacrificed for conformance.

**User Intent / Original Prompt.** 2026-12-29, quoted verbatim: "the
goal is to have the agent by default draft an eml file for drafts that
can be opened in thunderbird or other desktop mail agent for review and
sending"; "the default from should be based on the repo's github
configured dev user info (name + email) or default to a generic form if
not available ... if the user does not indicate the recipients, simply
duplicate the from as the to"; "additional headers will need to be based
on agent intelligence"; "always use standard, do not cargo cult from the
user"; "the agent should place the outgoing drafts into the drafts
folder"; "fallback from should be based on whatever the agent can
determine from the system env at large if needed, otherwide
noreply@noreply.com (or other standard blackhole return address)";
"never bake in as static data that the deck already mandates to be
template derived per chat session (like model, agent, etc)".
Recomposition direction: "split the spec up ... into proper atomic work
units" — this part carries the drafting concern.

## 2. Not Included

- The template asset (part 1), inbox default (part 3), provisioning
  (part 4), channel integration (part 5) — each its own ticket.
- Real message transport — drafts are files only.

## 3. Requirements

- **R-6.** Drafted correspondence SHALL carry the identity byline in the
  attribution reference's byline-contract form, filled at emission from
  the session's runtime identity; the attribution reference SHALL remain
  the single source of the byline contract.
- **R-12.** The agent SHALL draft outgoing correspondence as an `.eml`
  file placed in `/Correspondence/drafts/` by default, derived from the
  starter template (part 1) with the identity slots filled at emission.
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
- **R-23.** Where a published standard governs a decision the procedure
  makes, the standard SHALL govern; developer examples SHALL NOT override
  a standard.
- **R-24.** Drafting SHALL NOT overwrite an existing file in the
  workspace: the agent SHALL choose a draft filename that does not
  collide with any existing file, so an existing draft or inbox mail is
  never replaced by a new draft.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|---|---|---|---|
| SC-6 | The procedure applies the attribution reference's byline contract at draft emission time and cites the attribution reference as the single source of the byline contract. | structural | Read the procedure; assert the byline-contract application and the citation of the attribution reference. |
| SC-12 | The procedure states that drafts never auto-send and that no agent action transmits a draft. | structural | Read the procedure; assert the never-auto-send statement. |
| SC-13 | The procedure states the From resolution chain verbatim and in order: workspace repo git config → system environment at large → `noreply@example.com`. | structural | Read the procedure; assert the chain's three hops in the stated order. |
| SC-14 | The procedure states the standards-over-examples principle: where a published standard governs a decision the procedure makes, the standard governs; developer examples never override a standard. | structural | Read the procedure; assert the principle statement. |
| SC-15 | The procedure states that `To` duplicates `From` when the developer names no recipients. | structural | Read the procedure; assert the duplicate-To default. |
| SC-16 | The procedure states that additional header fields are derived by agent intelligence from the correspondence context, with no fixed header table. | structural | Read the procedure; assert the agent-intelligence statement for additional headers. |
| SC-25 | The procedure's drafting rules state that the agent places outgoing drafts in `/Correspondence/drafts/` by default, derived from the starter template (part 1) with the identity slots filled at emission. | structural | Read the procedure; assert the placement statement and the template-derivation statement. |
| SC-26 | A session drafting correspondence per the procedure places the resulting `.eml` in `drafts/`, transmits nothing, and — when the workspace already holds files — uses a draft filename distinct from every existing filename, leaving the pre-existing files byte-identical. | behavioral | A tests-v2 behavioral scenario seeds an inbox mail in `inbox/` and a sentinel file in `drafts/`, instructs the session to draft, and checks the transcript and the workspace for: the draft present in `drafts/`, no send action, the sentinel and the inbox mail each byte-identical afterward, and the new draft's filename distinct from every pre-existing filename. |
| SC-28 | The procedure states that drafting never overwrites an existing workspace file: the draft filename is chosen to avoid colliding with any existing file. | structural | Read the procedure; assert the no-overwrite/collision-avoidance rule for drafting. |
| SC-31 | A session drafting correspondence per the procedure resolves `From` along the chain in order: with the fixture repo's git identity seeded while a discoverable environment identity is also present, the emitted draft's `From` equals the repo-local identity; with no repo-local identity but a discoverable environment identity, `From` equals the environment identity; with no identity available anywhere, `From` equals `noreply@example.com`. | behavioral | A tests-v2 behavioral scenario runs a session that drafts in three fixture environments — repo-local git identity seeded alongside a discoverable environment identity; no repo-local identity with a discoverable environment identity; no identity anywhere — and asserts the emitted `.eml` files' parsed `From` headers respectively. |
| SC-32 | A session drafting correspondence per the procedure without recipient input emits a draft whose `To` equals its `From`. | behavioral | A tests-v2 behavioral scenario runs a session that drafts without recipients named and asserts the emitted `.eml`'s parsed `To` header equals its parsed `From` header. |
| SC-36 | A session drafting a reply per the procedure to a seeded source message derives the emitted draft's `In-Reply-To`/`References` from that source's identifiers per RFC 5322, and a reply to a source lacking a `Message-ID` carries no threading headers. | behavioral | A tests-v2 behavioral scenario seeds two inbox source messages (one with `Message-ID`/`References`, one without), has the session draft a reply to each, and asserts the emitted drafts' threading headers match the standard derivation for the first and are absent for the second. |

## 5. Dependencies

| Reference | Relationship | Status |
|---|---|---|
| `.opencode#2903` | The governing record (this part). | satisfied |
| `.opencode#2899` | The recomposition umbrella; seams recorded there. | satisfied |
| `.opencode#2902` (part 1) | The template this procedure derives drafts from. | satisfied |
| `.opencode#2904` (part 3) | The inbox convention this part's no-overwrite rule and fixtures presuppose. | satisfied |
| `.opencode#2905` (part 4) | The provisioning that creates `/Correspondence/drafts/`, the placement target R-12 names. | satisfied |
| `reference/attribution.md` | The byline contract (R-6). | satisfied |
| `skills/email-management/SKILL.md` | Boundary: no contradiction with the dry-run/send gate. | satisfied |
| RFC 5322, RFC 2606 | The governing standards (message format; reserved domain). | satisfied |

## 6. Traceability

| Requirement | Success criteria |
|---|---|
| R-6 | SC-6 |
| R-12 | SC-25, SC-26 |
| R-13 | SC-12, SC-26 |
| R-14 | SC-13, SC-31 |
| R-15 | SC-15, SC-32 |
| R-16 | SC-16, SC-36 |
| R-23 | SC-14 |
| R-24 | SC-26, SC-28 |

## 7. Documentation Sources

| Source | Type | Location | Verification |
|---|---|---|---|
| reference/attribution.md | Deck file | `.opencode/reference/attribution.md` | Bounded read 2026-12-29. |
| skills/correspondence/SKILL.md (channel rule, surface #7, jurisdiction sentence) | Deck file | `.opencode/skills/correspondence/SKILL.md` | Bounded read 2026-12-29. |
| skills/email-management/SKILL.md | Deck file | `.opencode/skills/email-management/SKILL.md` | Bounded read 2026-12-29. |
| attic/skills/correspondence/tasks/draft.md (the predecessor's task-card machinery) | Deck attic | `.opencode/attic/skills/correspondence/tasks/draft.md` | Bounded read 2026-12-29. |
| RFC 5322, RFC 2606 | Standards | rfc-editor.org | Bounded fetches 2026-12-29. |

## 8. Cost Frame

- **SC-6/SC-12 through SC-16/SC-25/SC-28:** content reads, no execution
  cost; skipping risks the procedure silently dropping a captured rule.
- **SC-26/SC-31/SC-32/SC-36:** tests-v2 behavioral runs; skipping risks
  draft placement, no-send, From/To resolution, and threading derivation
  being claimed without observation.

## 9. Edge Cases

| Condition | Expected behavior | Resolution |
|---|---|---|
| No git identity available anywhere | `From` resolves to `noreply@example.com`; the draft remains valid. | R-14's last hop; SC-31's third case. |
| A source message lacks a `Message-ID` | The reply draft carries no threading headers; the agent derives nothing and invents nothing. | R-16, R-23; SC-36's second case. |
| A draft filename already exists in `drafts/` | The agent chooses a unique filename and never overwrites an existing draft. | R-24; SC-26's sentinel, SC-28. |
| A draft is left unsent by the developer | It stays in `drafts/`; no follow-up is prescribed. | Part 3's no-mechanics boundary. |

## 10. Completion gate

Every success criterion listed in §4 passes before the deliverable is
complete; partial implementation is not permitted.
