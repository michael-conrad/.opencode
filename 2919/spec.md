# SPEC — floor.md: bind the card-loading obligation with an absent-channel fallback; route near-token utterances to clarify-first

## 1. Intent and Executive Summary

**Problem Statement**

The deck's model makes `floor.md` the entire always-injected instruction
surface; every other rule lives in cards loaded on demand. Two defects sit in
`floor.md` itself (deck repository `michael-conrad/.opencode`, file
`floor.md`). (a) The load-on-demand passage — "Everything else is loaded on
demand: match your current intent against the skill descriptions the platform
presents, then load only what matches." — describes a mechanism, never an
obligation: the always-injected surface nowhere states that an act whose
surface a deck card governs SHALL be preceded by loading that card, nor that
an act performed with its governing card unloaded is a violation regardless
of outcome. The same passage assumes the platform presents the deck's skill
descriptions, names no fallback for the state where the presented set
contains no matching description (the incident session's presented skill set
contained none of the deck's cards), and never names the deck checkout as the
cards' location. (b) The authorization vocabulary holds `approved for pr` and
`create a release pr` but no token matching the developer's `create a pr` /
`file the pr` form; under the closed-set rule such an utterance carries no
authorization, and nothing on the always-injected surface obliges the agent
to check an utterance against the token set, so the terse-message
clarify-first clause fails silently on near-token utterances.

**Root Cause / Motivation**

The load-on-demand sentence is written as mechanism documentation, not as a
binding rule; the platform's presented skill descriptions are treated as
guaranteed when they are not; and the closed token set's no-match routing
carries no detection obligation to make it fire. Materialized cost: the
`.opencode#2918` incident chain — governed acts (an out-of-order,
pointer-only parent PR, later rejected; a corrected report; developer
intervention) performed with the governing cards never loaded. The cost class
is general, not PR-specific: commits, issue operations, comments, and PRs can
all run card-free the same way.

**Approach Chosen**

Amend `floor.md` in place at exactly two rule passages (plus the deck's
provenance-header anchor for this record): (1) rewrite the load-on-demand
passage to state, on the always-injected surface itself, the loading
obligation as an always-bound rule (an act whose surface a deck card governs
SHALL be preceded by loading that card; an act performed with its governing
card unloaded is a violation regardless of outcome; loading the card is the
compliance act, citing the obligation never is) and the absent-channel
fallback (locate and read the governing card in the deck checkout's `skills/`
directory by name, or halt), naming the deck checkout as the cards' location;
(2) extend the Closed token set paragraph with a named detection obligation —
the agent SHALL check an utterance against the closed token set before acting
on an utterance that could plausibly authorize or touch a prohibited or
authorization-gated surface, and an utterance matching no token (near-token
imperative forms such as `create a pr` / `file the pr` included) is not
authorization and routes to the clarify-first clause — while the token set
itself gains no token. No card text, hook, or tooling changes.

**Alternatives Considered & Why Discarded**

- Adding a `create a pr` / `file the pr` token bound to `approved for pr`
  semantics: discarded — a bare imperative then self-authorizes the PR
  boundary, inverting the closed-set design under which default agent
  judgment never originates authorization; the vocabulary's existing tokens
  are approval forms, and binding imperatives to authorization widens the
  surface the terse-message clause exists to protect. The report's
  requirement admits either route; the detection-obligation route fixes the
  silent failure without widening the token set.
- Stating the loading obligation only in the cards: discarded — the
  obligation must bind when no card is loaded; a card-resident obligation is
  exactly the unbackstopped state the defect describes.
- A hook or mechanical check for near-token detection: discarded — the deck's
  safety line forbids scripting intent-decidable rules; detection stays
  judgment, the obligation is stated text.

**Key Design Decisions**

- D-1: The loading obligation is stated on the always-injected surface
  (`floor.md`), not in cards — it binds in the card-free state. Tradeoff:
  floor text grows versus the obligation remaining unsatisfiable exactly when
  it is needed.
- D-2: The near-token fix is a detection obligation plus clarify-first
  routing, not a new token. Tradeoff: terse `create a pr` utterances route to
  an open-ended clarification (a developer round-trip) versus self-authorizing
  PR filings; the clarification cost is the floor's own standing formula for
  terse messages.
- D-3: The fallback names the deck checkout's `skills/` directory as the
  cards' location and permits halting. Tradeoff: halting is the safe end for
  an agent that cannot locate the governing card.
- D-4: The detection obligation composes with the existing closed-set token
  precedence clause (an utterance matching a token in the closed vocabulary
  is that token and proceeds under it) — recognition is never re-routed to
  clarification.

**User Intent / Original Prompt**

- Session developer token, 2026-12-29, verbatim: "Approved for triage and
  spec: .opencode#2919".
- `.opencode#2919` report body (author michael-conrad, created
  2026-12-30T04:32:31Z), Scope section verbatim: "`floor.md` only: the
  load-on-demand passage (Identity-adjacent, top of file) and the
  authorization vocabulary's PR-boundary tokens. No card text, no hook, no
  tooling change, no other floor rule — per deck governance, floor changes
  are authored upstream and merged by humans."
- The report's Requirements section verbatim:
  - "R-1 (structural): the floor SHALL state the loading obligation as an
    always-bound rule — an act whose surface a deck card governs SHALL be
    preceded by loading that card; an act performed with its governing card
    unloaded is a violation regardless of outcome. Compliance is the act,
    never the citation."
  - "R-2 (structural): the floor SHALL state the fallback when the platform
    presents no matching skill description for a governed act — locate and
    read the governing card in the deck checkout's `skills/` by name, or halt
    — and SHALL name the deck checkout as the cards' location."
  - "R-3 (structural): the closed token set SHALL either gain a token
    matching the developer's `create a pr` / `file the pr` form, bound to the
    `approved for pr` semantics, or explicitly route near-token utterances to
    the clarify-first clause with a named detection obligation (the agent
    checks the utterance against the token set before acting on it)."
  - "R-4 (structural): the change SHALL NOT alter any other floor rule, any
    card's rule text, or any tooling; the incident evidence SHALL be retained
    in the tracker records, not baked into `floor.md`."
- The report's R-3 alternative is resolved here to the second branch (route
  near-token utterances to clarify-first with a named detection obligation;
  no new token) — Key Design Decision D-2 records the grounds.

## 2. Not Included

- Card text changes — no `SKILL.md` edit; the report's scope names `floor.md`
  only.
- Hook or tooling changes — near-token detection stays judgment, never
  scripted (safety line).
- A new authorization token — D-2.
- Mechanical enforcement of the loading obligation — intent-decidable rules
  are never scripted.
- Any other floor rule — the two named passages only (plus the provenance
  header anchor).
- Incident narrative or identifiers in `floor.md` — the evidence stays on the
  tracker records.
- Changes to the incident records themselves (`.opencode#2918`, the inform7
  tickets).

## 3. Requirements

- **R-1 (loading obligation, always-bound).** `floor.md` SHALL state, on the
  always-injected surface itself (the load-on-demand passage), the loading
  obligation as an always-bound rule: an act whose surface a deck card
  governs SHALL be preceded by loading that card, and an act performed with
  its governing card unloaded is a violation regardless of outcome. The
  stated rule SHALL carry the compliance-is-the-act clause — loading the card
  is the act; citing the obligation never stands as satisfaction of it. The
  obligation SHALL be stated in `floor.md`, not deferred to the cards.
- **R-2 (absent-channel fallback).** `floor.md` SHALL state the fallback for
  the state where the platform presents no skill description matching a
  governed act: locate and read the governing card in the deck checkout's
  `skills/` directory by name, or halt. The passage SHALL name the deck
  checkout (its `skills/` directory) as the cards' location.
- **R-3 (near-token detection).** The floor's Closed token set paragraph
  SHALL carry a named detection obligation: before acting on an utterance
  that could plausibly authorize or touch a prohibited or authorization-gated
  surface, the agent SHALL check the utterance against the closed token set;
  an utterance matching no token — the developer's `create a pr` /
  `file the pr` imperative form included — is not authorization and routes to
  the clarify-first clause. The token set SHALL NOT gain a new token, and the
  detection obligation SHALL NOT re-route an utterance that matches a
  closed-set token away from proceeding under that token (composition with
  the existing precedence clause).
- **R-4 (scope preservation and evidence retention).** The change SHALL NOT
  alter any floor rule outside the two named passages, any card's rule text,
  or any tooling; the change's diff SHALL touch no file other than
  `floor.md`; and the incident evidence SHALL remain cited on the tracker
  records — `floor.md` SHALL NOT gain incident-specific narrative or
  identifiers.

Behavior-space negation enumeration (standard §3 duty):
- must-not-happen: `floor.md` gains a new authorization token (R-3); an
  utterance matching a closed-set token is re-routed away from proceeding
  under it (R-3); `floor.md` gains incident narrative or incident identifiers
  (R-4); any floor rule outside the named passages, any card, or any tooling
  is altered (R-4).
- unchanged-behavior preservation: every floor rule outside the two named
  passages and the provenance header stays byte-identical (R-4); the
  closed-set token precedence clause keeps its effect (R-3).

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | `floor.md` at the change tip states the loading obligation on the always-injected surface: an act whose surface a deck card governs SHALL be preceded by loading that card; an act performed with its governing card unloaded is a violation regardless of outcome; the compliance-is-the-act clause accompanies it. | structural | Bounded read of `floor.md`'s load-on-demand passage (top of file): all three elements present in `floor.md` text itself — not merely in a `SKILL.md`. |
| SC-2 | `floor.md` states the absent-channel fallback — locate and read the governing card in the deck checkout's `skills/` directory by name, or halt — and names the deck checkout as the cards' location. | structural | Bounded read/grep of the load-on-demand passage: the fallback action (locate-by-name in `skills/` or halt) and the deck-checkout location naming both present. |
| SC-3 | `floor.md`'s Closed token set paragraph states the detection obligation — check the utterance against the token set before acting; no-match (near-token imperatives included) routes to clarify-first; the obligation re-routes only no-match utterances, so an utterance matching a closed-set token proceeds under that token (the precedence clause's effect preserved) — and the authorization vocabulary's token list contains no new token entry. | structural | Bounded read/grep of the Closed token set paragraph for the obligation, its no-match-only routing scope (matched tokens proceed under their token), and the vocabulary's token list diff against the pre-change text — no added token. |
| SC-4 | The change's diff touches exactly one file (`floor.md`); hunks fall within the provenance header, the load-on-demand passage, and the Closed token set paragraph; every other line byte-identical to the pre-change `floor.md`. | structural | `git diff` inspection of the change commit: file list and hunk locations; byte-identity of the untouched remainder against the pre-change blob (identity-preservation is the stated requirement — the byte form is the requirement, not a reduction target). |
| SC-5 | `floor.md` at the change tip contains no incident-specific narrative or identifiers (no `.opencode#2918` reference, no inform7 ticket reference, no incident narrative), and the tracker records — this record and `.opencode#2918` — still carry the incident evidence citations. | structural | Grep `floor.md` at the change tip for the named identifiers and narrative telltales — absent; bounded read of this record's store citations (`.opencode/.issues/2919/`) — present; bounded `gh` read of `.opencode#2918`'s remote tracker record — its Incident evidence section present (the record is tracker-only: no store folder). |

## 5. Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| deck-governance card (skill-creator) | `floor.md` edits go through deck governance; the change is authored in the deck repository and merged by humans upstream | satisfied (loads at implement) |
| deck checkout at trunk tip (`michael-conrad/.opencode`) | the deliverable's file lives here; work authored in this repository's working copy per the parent repo's AGENTS.md | satisfied (trunk tip `8efff8bad` verified this session) |
| `.opencode#2918` | incident evidence record — cited by this spec, not modified | satisfied |

## 6. Traceability

| Requirement | Success criteria |
|-------------|------------------|
| R-1 | SC-1 |
| R-2 | SC-2 |
| R-3 | SC-3 |
| R-4 | SC-4, SC-5 |

## 7. Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| `floor.md` (deck checkout, trunk tip) | document | `.opencode/floor.md` (git `8efff8bad`) | Bounded read: the session's injected floor matches the checkout; the load-on-demand passage, the authorization vocabulary, and the Closed token set paragraph read, 2026-12-29 |
| `.opencode#2919` report body | tracker record | `github.com/michael-conrad/.opencode` issue 2919 | Read via `gh` CLI, 2026-12-29; quoted verbatim in User Intent |
| `.opencode#2839` record state | tracker record | `github.com/michael-conrad/.opencode` issue 2839 | Read via `gh` CLI, 2026-12-29: CLOSED — ground for the search verdict |
| `.opencode#2918` record | tracker record | `github.com/michael-conrad/.opencode` issue 2918 | Read via `gh` CLI, 2026-12-29: OPEN, tracker-only (no store folder, no artifacts pointer), 0 comments; body carries the Incident evidence section — the citation chain for R-4's evidence retention |
| Store search + tracker search output | search output | `.opencode/.issues/` store, remote tracker | Runs dated 2026-12-29; the only open record matching the requirement class is `#2919` itself |

## 8. Cost Frame

- SC-1/SC-2/SC-3 (passage reads): acting costs one bounded read each;
  skipping leaves the obligation's placement and the fallback unverified — the
  exact defect class this change exists to close.
- SC-4 (diff audit): acting costs one diff inspection; skipping lets scope
  creep into other floor rules silently — the class that produced the
  incident chain.
- SC-5 (absence + citation retention): acting costs two bounded greps/reads;
  skipping risks the incident narrative leaking onto the always-injected
  surface.

## 9. Edge Cases

| Condition | Expected behavior |
|-----------|-------------------|
| The platform presents skill descriptions, but none matches the governed act | The fallback fires: the agent locates and reads the governing card in the deck checkout's `skills/` by name, or halts (R-2's wording covers the absent channel and the non-matching presented set alike) |
| An utterance matches a closed-set token exactly | It is that token and proceeds under it; the detection obligation never re-routes a recognized token to clarification (D-4, existing precedence clause) |
| A terse utterance names a stage and carries a near-token imperative ("create a pr and spec …") | The stage-naming part runs its stage per the existing stage-request rule; the near-token imperative matches no token and routes to the clarify-first clause |
| An agent performs a governed act with the governing card unloaded | The act is a violation regardless of outcome; the obligation stands stated on the always-injected surface, so the violation cannot claim the card was unloadable |
| A future floor edit touches the same passages | Governed by the deck's normal governance route; this spec's R-4 binds only this change |

## 10. Completion gate

Every success criterion SC-1 through SC-5 passes before the deliverable is
complete; partial implementation is not permitted.
