# Original report body — `.opencode#2919` (pre-conversion mirror)

Mirrored verbatim from the remote tracker (read via `gh` CLI, 2026-12-29)
before the work-entry conversion rewrote the remote body. Retained here so
the incident evidence stays on a tracker record per the report's R-4.

---

## Problem

Two `floor.md` text defects discovered while analyzing the 2026-12-29/30 incident chain recorded in `.opencode#2918` (agent filed an out-of-order, pointer-only parent PR and other governed acts with the governing cards never loaded). The deck's model makes `floor.md` the entire always-injected instruction surface — everything else loads on demand. That model contains two holes:

**R-1 — the load-on-demand passage binds no obligation and assumes a channel that can be absent.** floor.md states: "Everything else is loaded on demand: match your current intent against the skill descriptions the platform presents, then load only what matches." Two defects in that passage:

- It describes a mechanism, never an obligation. The floor nowhere states that an act whose surface a card governs SHALL be preceded by loading that card, nor that an act performed with its governing card unloaded is a violation regardless of outcome. Every prohibition lives inside the unloaded cards; the always-injected surface permits skipping the load. This is the unbackstopped gap `.opencode#2839` left when its Out of scope deferred mechanical enforcement — and it lives in `floor.md` itself, not in the cards.
- It assumes the platform presents the deck's skill descriptions. In the incident session the platform presented only an unrelated three-skill set — none of the deck's cards (`git-workflow-pr`, `issues`, `correspondence`, …). The floor names no fallback for that state (read the deck checkout's `skills/` by name, or halt) and never names the deck checkout as the cards' location. With the channel absent, the load instruction is unsatisfiable by construction; the incident's card-free acts follow directly.

**R-2 — the closed token set has no token matching "create a pr".** The authorization vocabulary lists `approved for pr` (the PR-boundary token) and `create a release pr` (release pipeline) — nothing matching the developer utterance "create a pr and spec to capture all changes to date". Under the floor's own closed-set rule, an utterance matching no token carries no authorization and routes to the default read-only scope; the only guard against that reading is the terse-message clarify-first clause, which failed silently because nothing structural detects a near-token utterance. Under a strict reading the entire PR filing was unauthorized from the floor's perspective — a sharper finding than the card-level violations.

## Scope

`floor.md` only: the load-on-demand passage (Identity-adjacent, top of file) and the authorization vocabulary's PR-boundary tokens. No card text, no hook, no tooling change, no other floor rule — per deck governance, floor changes are authored upstream and merged by humans.

## Requirements

- R-1 (structural): the floor SHALL state the loading obligation as an always-bound rule — an act whose surface a deck card governs SHALL be preceded by loading that card; an act performed with its governing card unloaded is a violation regardless of outcome. Compliance is the act, never the citation.
- R-2 (structural): the floor SHALL state the fallback when the platform presents no matching skill description for a governed act — locate and read the governing card in the deck checkout's `skills/` by name, or halt — and SHALL name the deck checkout as the cards' location.
- R-3 (structural): the closed token set SHALL either gain a token matching the developer's `create a pr` / `file the pr` form, bound to the `approved for pr` semantics, or explicitly route near-token utterances to the clarify-first clause with a named detection obligation (the agent checks the utterance against the token set before acting on it).
- R-4 (structural): the change SHALL NOT alter any other floor rule, any card's rule text, or any tooling; the incident evidence SHALL be retained in the tracker records, not baked into `floor.md`.

## Impact

Consumers: every agent operating under the deck, on every governed surface — the loading obligation's absence is general, not PR-specific: commits, issue operations, comments, and PRs all ran or can run card-free the same way. The materialized cost is the `.opencode#2918` incident chain (rejected PR, corrected report, developer intervention). Fixing R-1/R-2 makes card discipline an always-bound floor obligation with a working fallback; fixing R-3 removes the authorization ambiguity that left the incident's PR filing outside the token set.

## Incident evidence

- `.opencode#2918` — the PR pre-create gate regression record (corrected body; enforcement gap localized there to the card's checklist).
- `michael-conrad/inform7-godot-dev#16` — out-of-order, pointer-only parent PR; rejected and closed unmerged by the developer 2026-12-30.
- `michael-conrad/inform7-godot#10` — the submodule PR filed by the same session (open, correct order).
- This report's R-1/R-2 were found by re-reading `floor.md` against the session's actual mechanics (the platform's presented skill set contained none of the deck's cards).
