## 1. Intent and Executive Summary

**Problem Statement.** The deck carries no live starter correspondence
template. The only live template asset (attached to .opencode#2899) is
single-part HTML with a baked model identity, violating the attribution
reference; the only multipart template structure anywhere in the deck is
the frozen attic predecessor's draft task, which carries no live starter
asset.

**Root Cause / Motivation.** The channel rule names correspondence as
stakeholder surface #7 with no form-owning card, so no template asset
was ever created in the live deck; the attached template predates the
attribution rules and bakes a model identity.

**Approach Chosen.** Revise the attached `template-dark-mode.eml` into a
proper multipart/alternative MIME message (RFC 2046 §5.1.4) with
placeholder-only identity slots, shipped as a deck-tracked asset.

**Alternatives Considered & Why Discarded.**
- *The attached single-part HTML as-is:* discarded — single-part HTML
  degrades for plain-text recipients, and the baked byline violates the
  attribution reference.
- *A deck-level shared template directory outside the correspondence
  card's asset set:* discarded — the template belongs with the procedure
  that consumes it (part 2); the umbrella records the seam.

**Key Design Decisions.**
- *Placeholder-only identity slots:* filled at emission per the
  attribution rules. Tradeoff: no template is usable verbatim — copy-paste
  convenience sacrificed for attribution correctness.
- *Dark-mode card layout preserved in the HTML part:* the attached
  palette carried forward. Tradeoff: a fixed visual style — brand
  flexibility sacrificed for continuity.

**User Intent / Original Prompt.** 2026-12-29, quoted verbatim: "the
template needs revising to be proper multipart/mime"; "never bake in as
static data that the deck already mandates to be template derived per
chat session (like model, agent, etc)"; "always use standard, do not
cargo cult from the user"; "the goal is to have the agent by default
draft an eml file for drafts that can be opened in thunderbird or other
desktop mail agent for review and sending". Recomposition direction:
"split the spec up ... into proper atomic work units" — this part
carries the template concern of the recomposed `.opencode#2899`.

## 2. Not Included

- The drafting procedure (part 2), inbox default (part 3), provisioning
  (part 4), channel integration (part 5) — each its own ticket.
- Real message transport — drafts are files only; the developer sends.

## 3. Requirements

- **R-1.** The deck SHALL carry a revised correspondence starter template
  as a proper multipart/alternative MIME message (RFC 2046 §5.1.4): a
  message declaring `MIME-Version: 1.0` and
  `Content-Type: multipart/alternative` with a boundary, containing a
  `text/plain` part and a `text/html` part (the dark-mode card layout),
  both parts carrying the same correspondence content.
- **R-2.** The starter template's identity slots — agent name, model id,
  status word, developer name — SHALL be placeholder tokens filled at
  emission time from the session's runtime identity. The template SHALL
  NOT bake any concrete identity, model, status, or byline stamp.
- **R-3.** A draft emitted from the template SHALL be a well-formed
  RFC 5322 message carrying `Date` and `From` (the required header
  fields), a `Message-ID`, and at least one destination field
  (`To`/`Cc`/`Bcc`), all generated at draft time, opening cleanly in a
  desktop mail client (Thunderbird or comparable).

## 8. Cost Frame

- **SC-1/SC-2/SC-3/SC-29/SC-30:** a few pytest fixtures on the deck
  suite, seconds per run; skipping risks shipping a template mail clients
  cannot open or that bakes an identity — the part's entire deliverable,
  cheap to verify.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|---|---|---|---|
| SC-1 | The revised starter template file parses as a MIME message declaring `multipart/alternative` with a `text/plain` part and a `text/html` part, both non-empty, both carrying the shared body-content region, and the `text/html` part carrying the dark-mode palette styles. | structural | A deck pytest check parses the template file with Python's `email` module and asserts `Content-Type: multipart/alternative`, the two parts, the body-content placeholder present in both parts, and the dark background color declarations present in the `text/html` part; run through the root repo's canonical framework (`cd .opencode && uv run pytest`). |
| SC-2 | No deck-tracked starter or template file carries a concrete identity, model-id, or byline stamp; the template declares all four identity slots — agent name, model id, status word, developer name — as placeholder tokens. | structural | A deck pytest check greps the changed starter asset set for byline and identity forms — 🤖-prefixed literals, `provider/model` id strings, status literals, and name literals in byline shape (`<Name> (<provider/model>)`, including the attachment's baked `Co-authored with AI: …` footer form) — asserts their absence across every changed file, and asserts the four identity-slot placeholder tokens are declared in the template. |
| SC-3 | A draft emitted from the template with the identity slots filled with representative runtime values parses as a valid RFC 5322 message carrying `Date`, `From`, `Message-ID`, and at least one destination field, and satisfies the structural properties desktop mail clients require: CRLF line endings throughout, a US-ASCII header section, and a well-formed `Date` within ±5 minutes of emission time (generated at draft time, never a baked value). | behavioral | A scripted fixture generates one draft from the template with representative runtime values (no send occurs); Python's `email` module parses it and asserts the named headers, CRLF line endings, ASCII-only header section, and the parsed `Date` within ±5 minutes of emission time. |
| SC-29 | An emitted draft carries the identity byline in the attribution contract's form (`🤖 <AgentName> (<ModelId>) <status-icon> <status>` shape, resolved from the emission session's runtime identity), in both MIME parts. | behavioral | A scripted fixture generates one draft from the template with runtime identity values; the parsed draft's text/plain and text/html parts both contain the byline in the contract form. |
| SC-30 | An emitted draft leaves no unfilled identity-slot placeholder: every identity slot the template declares is filled at emission. | behavioral | A scripted fixture generates one draft from the template; grepping the emitted file for the template's placeholder tokens finds none. |

> Full spec and plan artifacts: https://github.com/michael-conrad/.opencode/tree/issues-data/2902/
> Artifacts pointer (AI-facing, branch-relative): `2902/` on the `issues-data` branch.
