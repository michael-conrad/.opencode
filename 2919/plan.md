# PLAN — .opencode#2919 floor.md: card-loading obligation, absent-channel fallback, near-token detection

## 1. Goal

Implement spec `.opencode#2919`: amend `floor.md` (deck repository
`michael-conrad/.opencode`) at exactly two rule passages plus the provenance
header anchor — (1) the load-on-demand passage gains the always-bound
card-loading obligation and the absent-channel fallback naming the deck
checkout's `skills/` directory; (2) the Closed token set paragraph gains a
named detection obligation routing near-token utterances to clarify-first,
with no new token. No card, hook, or tooling change. Answers SCs SC-1..SC-5
of the governing spec.

## 2. Execution surface

- Repository: the deck repository `michael-conrad/.opencode` — the submodule
  checkout at `<session root>/.opencode` (origin is the deck repo's
  hosted remote).
- Branch: a fresh feature branch cut from the deck repo's trunk tip
  (`main`), named per the `git-workflow-branch` card.
- Files: `floor.md` only (SC-4).
- Boundary exclusions:
  - No `SKILL.md` or other card edit — the report's scope names `floor.md`
    only.
  - No hook/tooling change — near-token detection stays judgment (safety
    line; spec's Not Included).
  - No new authorization token — spec D-2.
  - No incident narrative or identifiers in `floor.md` — R-4.
  - No change to any other floor rule — byte-identity of the remainder.
- The `.issues/2919/` artifact updates (plan, validation records) are
  issue-store workspace maintenance on the `issues-data` branch — not part
  of the feature branch or the PR.

## 3. Items

### Item 1 — Load-on-demand passage: obligation + fallback (SC-1, SC-2)

- **Deliverable:** `floor.md`'s load-on-demand passage ("Everything else is
  loaded on demand: …") rewritten to state, on the always-injected surface
  itself: (a) the always-bound loading obligation — an act whose surface a
  deck card governs SHALL be preceded by loading that card; an act performed
  with its governing card unloaded is a violation regardless of outcome;
  (b) the compliance-is-the-act clause — loading the card is the act; citing
  the obligation never stands as satisfaction of it; (c) the absent-channel
  fallback — when the platform presents no matching skill description,
  locate and read the governing card in the deck checkout's `skills/`
  directory by name, or halt — naming the deck checkout as the cards'
  location.
- **RED:** bounded read of the current load-on-demand passage finds none of
  the three elements (obligation, compliance clause, fallback with
  location); the assertion "passage states the loading obligation" fails
  against current trunk text.
- **GREEN:** single in-place rewrite of that passage inside `floor.md`
  (plus the provenance header's anchor addition for this record, riding the
  same commit); no other line changes.
- **Tier marks:** no authored test; instrument class is fact check (bounded
  read of file text).
- **Instrument:** bounded read of the rewritten passage; grep for the
  obligation's operative wording (`SHALL be preceded by loading` or its
  stated form), the compliance-is-the-act clause, the fallback
  (`locate and read … skills/ … or hal`), and the deck-checkout location
  naming; each present in `floor.md` text itself.
- **Guard:** all other `floor.md` content stays unmodified by this item —
  the item's diff is limited to the passage (verified by the item-3 diff
  audit); the provenance header addition is its only other touch.

### Item 2 — Closed token set: detection obligation (SC-3)

- **Deliverable:** the floor's Closed token set paragraph extended with the
  named detection obligation: before acting on an utterance that could
  plausibly authorize or touch a prohibited or authorization-gated surface,
  the agent SHALL check the utterance against the closed token set; an
  utterance matching no token — the `create a pr` / `file the pr`
  imperative forms named — is not authorization and routes to the
  clarify-first clause; the obligation composes with the existing
  closed-set token precedence clause (matched tokens proceed under their
  token). The vocabulary's token list gains no entry.
- **RED:** bounded read of the current Closed token set paragraph finds no
  detection obligation; the assertion "the paragraph states the check
  obligation with no-match routing" fails against current trunk text.
- **GREEN:** in-place extension of that paragraph only.
- **Tier marks:** no authored test; instrument class is fact check (bounded
  read/grep of paragraph text).
- **Instrument:** bounded read/grep of the Closed token set paragraph for
  the check-before-acting obligation, the no-match-only routing scope
  (an utterance matching a closed-set token proceeds under that token), and
  the `create a pr` example; plus a vocabulary token-list diff against the
  pre-change text showing no added token.
- **Guard:** the existing closed-set token precedence clause's effect —
  the obligation's wording preserves it (never re-routes a matched-token
  utterance); the vocabulary's token list byte-identical (no added entry).
  Verified by this item's instrument and the item-3 diff audit.

### Item 3 — Scope and retention audit (SC-4, SC-5)

- **Deliverable:** executed audit evidence: a `git diff` audit of the change
  commit(s) against the pre-change trunk blob — file list exactly
  `{floor.md}`, hunks confined to the provenance header, the load-on-demand
  passage, and the Closed token set paragraph, every other line
  byte-identical; an absence grep of `floor.md` at the change tip for
  incident identifiers (`.opencode#2918`, inform7 ticket references,
  incident narrative telltales); and a store/tracker confirmation that this
  record's citations (`.opencode/.issues/2919/`) and `.opencode#2918`'s
  remote Incident evidence section remain present.
- **RED:** if the change were to touch another file, spill outside the
  three named hunks, or add an incident identifier to `floor.md`, the
  corresponding assertion fails (audit output non-empty / grep non-empty).
- **GREEN:** no change itself — a verification item whose GREEN is a clean
  audit with zero findings (remediate and re-run if a finding appears,
  per the implement card's loop rules).
- **Tier marks:** no authored test; instrument class is fact check (git
  diff inspection, grep with empty-expected output, bounded reads).
- **Instrument:** `git show --stat` + `git show` of the change commit;
  `git diff <trunk tip>..HEAD -- floor.md` read; expected-empty greps over
  the change-tip `floor.md`; `local-issues read --number .opencode#2919`
  and a bounded `gh issue view 2918 --repo michael-conrad/.opencode` read.
- **Guard:** the change-tip `floor.md` byte-remainder identity asserted by
  the diff audit itself (R-4's requirement, the stated byte form is the
  requirement, not a reduction target).

## 4. Dependency order

Item 1 → Item 2 → Item 3. Both text items edit the same file; sequencing
keeps each commit single-passage (atomic, revertable) and gives Item 3's
diff audit complete hunks from both. Item 3 depends on both commits and is
last. No cycle: Item 3's audit reads the commit chain Items 1–2 produced.

## 5. Deferrals

- Exact sentence wording of the two passages: resolved at implementation
  from the spec's quoted operative elements (Approach/Requirements, D-1..D-4)
  — the spec's own text is the route; no developer re-ask (terminal
  authorization carries it).
- Validation-loop structure re-evaluation (sibling loop rule `.opencode#2660`),
  should the `verify` dispatch resolve to recomposition: owned by the
  recomposition protocol (issues card §4), not this plan.
- No deferred decisions otherwise.

## 6. Traceability

| Item | SC(s) |
|------|-------|
| 1 | SC-1, SC-2 |
| 2 | SC-3 |
| 3 | SC-4, SC-5 |

Every SC covered once; no orphan items.

## 7. Verification summary

- All three items verify through fact checks (bounded reads, greps, git
  diff inspection) — no authored tests, no dispatch-run test tiers.
- Cycle-time runs: Items 1–2 instruments run right after each edit;
  Item 3's audit runs over the completed commit chain before verify.
- PR-check time: none beyond the PR card's own readiness outputs.
- Unobserved failure modes and their routes: (a) a wording drift where the
  new obligation text collides with an existing floor clause — caught by
  reviewer judgment at the plan validation dispatch and the `verify`
  fresh-context review; (b) an incident identifier phrased without the
  known telltales slipping past the grep — caught by the same fresh-context
  reviewer reading the diff against SC-5.

## 8. Status boundary

No status fields or completion markers in this body; state lives in the
pipeline and the issue's validation record.
