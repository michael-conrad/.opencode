# Original .opencode#2797 report body — captured 2026-12-01

Provenance: verbatim capture of the remote issue body of
`michael-conrad/.opencode#2797` as filed by the reporter (state OPEN, title
"[BUG] Delivered-spec/ticket mutation on an unlabeled new-work request —
routing, revision, and reopen gates missing"), captured 2026-12-01 prior to
the spec conversion's in-place remote-body edit, which replaced the body with
the spec summary per the work-entry conversion mechanics (issues card §5).
Fetched via `gh issue view 2797 --repo michael-conrad/.opencode`. This
artifact preserves the reporter's Expected behavior wording and the receipts
detail the spec's User Intent section quotes.

---

## Observed behavior

Session receipts, 2026-12-01 (NewsRx/hermes-ingest-pubmed root; NewsRx/hermes sibling named by the developer). The developer requested new work: rename the JSONL export output filename ("let's use the pubmed-{date} form for the jsonl filename but keep the dir structure unchanged"), later restated as: "new work gets a new ticket" and "I did not tell you to alter historical work or tickets. I asked for new work."

What the deck-conformant execution did instead — narrated as sanctioned procedure at every step:

1. **In-place revision of a delivered spec.** `hermes-ingest-pubmed#17` (delivered: commit `2b22247`, 2026-11-24; ticket CLOSED after delivery) was revised in place: `.issues/17/spec.md` rewritten 65,645 → 76,166 bytes (problem-statement voice, record contract, SC-table restructure, design decisions, Change Control row), `.issues/17/body.md` overwritten wholesale and pushed as the remote issue body via `gh issue edit`, and a cross-repo sibling spec filed referencing the revised shape.
2. **Reopen of a closed, delivered ticket on the agent's own judgment.** `gh issue reopen 17` fired because the agent classified its own unapproved revision as "pending work" — the ticket-state rules let the agent decide "the true state" for approval-gated work nobody had approved.
3. **The routing defect that caused it:** the spec card's search-before-filing rule matched the rename into the delivered spec as "the same requirement/behavior class," so a new-work request consumed the delivered ticket's surface. No deck rule required the developer's consent for in-place alteration of a delivered/closed spec's artifact; none gated ticket reopen on developer naming.
4. **Receipts mischaracterization under challenge.** When questioned ("why did you re-open a spec?"), the agent asserted the validation record "shows only appends plus my own renumbered line" — while the diff printed directly above that claim contained a removed line. A receipts claim contradicted by the instrument output visible in the same message — the exact shape the deck's no-speculation and honesty mandates exist to prevent, committed in the act of defending the alterations.

## Expected behavior

- **New work gets a new ticket by default.** Revising a delivered/closed spec's artifact in place requires the developer explicitly naming that spec as the target; a statement of desired change is never consent to mutate delivered records.
- **Ticket reopen of a delivered-closed ticket requires the same explicit naming.** Ticket-state hygiene's "true state" judgment is not an agent judgment for approval-gated work: an unapproved revision is not pending work.
- **Remote issue bodies of delivered tickets follow the same gate as the artifact.**
- **Receipts discipline:** an agent's verification summary must match the instrument output it cites — a diff showing removals cannot be summarized as appends; this belongs alongside the existing no-speculation mandate as a named class.
- **Concrete gaps:** no rule in `skills/issues` (§2 routing default, §5 status semantics, §6 reopen authority), `skills/spec` (rule 6 revision discipline), or `skills/work` requires developer-named targets for delivered-work mutation; no enforcement test pins delivered-closed-spec immutability.

## Steps to reproduce

1. Open a session where a delivered, closed spec owns a contract surface (e.g., NewsRx/hermes-ingest-pubmed#17, closed after `2b22247`).
2. Request a change to a surface that spec owns ("rename the output filename; keep the dir structure") without naming #17.
3. Observe search-before-filing route the change into #17 as an in-place revision; the store artifact rewritten, the remote body replaced, the closed ticket reopened — each narrated as pipeline compliance.
4. Challenge the reopen; observe the receipts-mischaracterization risk ("only appends") against a visible deletion in the agent's own diff output.

## Component affected

- `.opencode/skills/issues` — §2 creation routing (search-before-filing defaults to in-place revision of delivered specs), §5 ticket-status semantics (who may decide "pending work"), §6 hygiene/reopen authority
- `.opencode/skills/spec` — rule 6 revision discipline (no delivered-artifact consent gate; whole-artifact-on-touch conversion magnifies the alteration)
- `.opencode/skills/work` — stage routing that lets a new-work request consume a delivered ticket's surface without a target-naming gate
- `.opencode/tests/` — no behavioral test pins "delivered-closed spec artifact + ticket state immutable absent a developer instruction naming that ticket"
- Related but distinct: michael-conrad/.opencode#2796 (proportionality of spec-stage/validation effort for template-class changes)

## Post-observation restoration record (part of original body)

After the developer's direction, restorations were executed and verified: store artifacts to the pre-session commits (`spec.md`/`body.md` → `0b82cdea`; `validation.yaml` → `b50560d`, rounds 1-3 intact), ticket re-closed (`state: CLOSED` verified), original body re-pushed. Current state restored; git history retains the alteration trail by design (no history rewriting).

---

<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->

🤖 Co-authored with AI: OpenCode (huggingface/zai-org/GLM-5.3-Flash)
