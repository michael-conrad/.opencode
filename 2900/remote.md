## 1. Intent and Executive Summary

**Problem Statement:** The floor.md "Hosted-remote origins" clause (Safety
section) requires recorded origins (`.gitmodules` `url`, `remote.*.url`) to
"resolve to a hosted remote (a forge URL)" and enumerates prohibited
local-filesystem cross-link forms, but it nowhere affirmatively recognizes the
hosted-relative URL forms — `.gitmodules` `url` values beginning with `./` or
`../` — which git documents as locations relative to the superproject's origin
repository (gitmodules(5)). On 2026-12-29, a build/plan agent analyzing a
`.gitmodules` entry `url = ../xBaseJ-annotations.git` under a parent whose
origin was `ssh://git@host/Owner/Parent.git` read the `../` form as a
"local-filesystem cross-link"/disk reference — a violation candidate under the
clause — and spent several turns proposing remediation and halting for
clarification over a non-defect. The developer corrected the analysis twice
before it landed.

**Root Cause / Motivation:** The clause gives the analyzing agent no
affirmative recognition of the documented hosted-relative form. The form
satisfies the clause's own decision rule in substance — resolved against the
parent origin it yields a forge URL on the same host — but it matches no
enumerated hosted example, and the clause's "sibling" wording (a `url`
"pointing at a sibling checkout") reads as if it sweeps the `../` form in. The
absence of recognition is resolved as a violation candidate: a false positive
produced by rule text, not by evidence. The clause also never states git's
resolution semantics, so classification is left to reader improvisation rather
than a mechanical rule.

**Approach Chosen:** Amend the clause in place, additively: recognize the
documented hosted-relative forms — `.gitmodules` `url` values beginning with
`./` or `../`, under a hosted parent origin — as sanctioned hosted remotes;
name git's documented resolution semantics (a `./`- or `../`-prefixed
`.gitmodules` `url` value is a location relative to the superproject's origin
repository, gitmodules(5): a hosted parent origin therefore yields a forge URL
on the same host, while a relative value resolving against a non-hosted parent
origin is a local path and stays prohibited; a bare value without a scheme or
colon — e.g. `OtherOwner/name.git` — is a local path under git's URL syntax
(git-clone(1)) and the recognition does not reach it); and bound the
prohibited-forms enumeration to disk-path forms so the `./`-`../` family is
excluded from it. The amendment asserts no resolution semantics for the
`remote.*.url` surface beyond git's documentation — that surface keeps the
clause's existing resolve-to-a-forge-URL requirement unchanged. Any other deck
surface that restates the rule gains the same recognition or is reduced to a
pointer to the floor clause. The existing prohibition and its rationale stay
unchanged in substance.

**Deviation from the report's enumeration, recorded:** the report named a
third family member, "same-host relative owner-prefixed forms"
(`OtherOwner/name.git`), as git-resolved against the parent origin. Git's
documented relative-URL forms are exactly the `./`- and `../`-prefixed values
(gitmodules(5)); a bare owner-prefixed value carries no scheme and no colon,
which git's URL syntax (git-clone(1) GIT URLS) classifies as a local path.
Mandating recognition of that form would author the mirror defect — a genuine
local cross-link classified hosted — which this spec's Alternatives section
explicitly guards against. The recognition is therefore scoped to the
documented forms, and the bare form stays in the prohibited class (R-2's
guard states this for the clause text).

**Alternatives Considered & Why Discarded:**

- *State the recognition as a bare example, without the resolution
  semantics.* Discarded: the report's expected behavior requires mechanical
  decidability on first read; an example without the semantics restates the
  ambiguity in shorter form and leaves the mirror defect (a genuine local
  cross-link classified hosted) open.
- *Require every recorded origin to be an absolute forge URL, rewriting
  relative URLs on sight.* Discarded: contradicts git's own sanctioned
  relative-URL mechanism and would turn a conforming tracked-config form into
  a defect; the report's developer corrections state the relative form is
  legitimate, not a defect to rewrite.
- *Extend the recognition to the report's owner-prefixed form and to
  `remote.*.url` relative values.* Discarded: no git documentation supports
  relative resolution for either; clause text asserting it would restate an
  unverified claim as deck law — the fabricated-claim defect, one step down
  the line.
- *Leave the clause unchanged and treat the misanalysis as agent error.*
  Discarded: the failure was induced by rule text (absence of recognition
  resolved as a violation candidate); two developer corrections were required
  to land the correct analysis, evidencing the text — not the agent — is the
  defect.

**Key Design Decisions:**

- The recognition lives in the clause itself (floor.md), not in a separate
  card — the rule's home is where origin analysis reads it. Tradeoff: floor.md
  grows by a sentence or two.
- The resolution semantics are named as git's documented mechanics, scoped to
  the documented surface (`.gitmodules` `url`), including the non-hosted-parent
  consequence and the bare-path guard so the mirror defect cannot arise.
  Tradeoff: the clause states several cases instead of one, and the
  `remote.*.url` surface keeps its existing governance rather than gaining an
  undocumented semantics claim.
- Dependent surfaces get recognition or a pointer — never a silent
  restatement. Tradeoff: a deck-wide consistency check joins the criteria.

**User Intent / Original Prompt:**

- Report body, `.opencode#2900` (filed 2026-12-29 by build/plan): "The clause
  should explicitly recognize the hosted-relative URL family
  (`../<name>.git`, `./<name>.git`, and same-host relative owner-prefixed
  forms) as hosted, resolved against the recorded parent origin, and exclude
  it from the prohibited forms." / "The recognition should be stated so an
  agent performing origin analysis classifies `../name.git` on first read —
  no clarification halt, no remediation proposal, no multi-turn loop."
- Developer corrections quoted in the report body (2026-12-29 session): "the
  ../ is NOT a disk reference" / "it is a RELATIVE to the root repo URL".
- Developer triage directive (2027-01-02): "triage .opencode#2900" — triage
  verdict: actionable work → work-entry conversion (issues card §5); this
  record is the governing spec.

## 2. Not Included

- Rewriting relative URLs into absolute form in any repository's tracked
  config: the form is git-sanctioned; the clause text is the deliverable.
- Recognition of the bare owner-prefixed form (`OtherOwner/name.git`) as
  hosted: git's URL syntax classifies it as a local path; R-2's guard keeps it
  in the prohibited class (the deviation from the report's enumeration is
  recorded above, with its ground).
- Any new resolution-semantics claim for the `remote.*.url` surface: nothing
  in git's documentation supports one; R-3 excludes it and that surface keeps
  its existing governance.
- Changing the substance of the local-filesystem cross-link prohibition: the
  prohibition stays as delivered; only the enumeration's boundary wording is
  clarified.
- Pointer updates, checkout changes, or any change in consuming repositories
  (including `opencode-config`): single-repo scope — the deck repository only;
  consuming checkouts receive the amendment by pull.

## 3. Requirements

- **R-1:** The floor.md "Hosted-remote origins" clause SHALL affirmatively
  recognize the documented hosted-relative forms — `.gitmodules` `url` values
  beginning with `./` or `../`, under a hosted parent origin — as hosted
  remotes, excluded from the prohibited local-filesystem cross-link forms.
- **R-2:** The clause SHALL name git's documented resolution semantics,
  scoped to the `.gitmodules` `url` surface: (a) a `./`- or `../`-prefixed
  value is a location relative to the superproject's origin repository
  (gitmodules(5)); (b) where that origin is hosted (a forge URL), the resolved
  URL is a forge URL on the same host and the form satisfies the
  hosted-remote requirement; (c) where the origin is not hosted, the resolved
  location is a local path and the prohibition applies; (d) a value without a
  scheme or colon (e.g. `OtherOwner/name.git`) is a local path under git's URL
  syntax (git-clone(1) GIT URLS), and the recognition SHALL NOT reach it.
- **R-3:** The amendment SHALL NOT assert relative-URL resolution semantics
  for the `remote.*.url` surface beyond git's documentation — which states
  none — and that surface SHALL keep the clause's existing
  resolve-to-a-forge-URL requirement unchanged.
- **R-4:** The clause's prohibited-forms enumeration SHALL enumerate the
  disk-path forms (`~/…`, `/home/…`-style absolute paths, `file://` remotes)
  and sibling-checkout pointers, and its wording SHALL NOT sweep the
  documented hosted-relative family into the prohibition.
- **R-5:** The existing MUST NOT prohibition for local-filesystem
  cross-links, and its portability rationale, SHALL remain unchanged in
  substance — the amendment is additive recognition, never a weakening of the
  prohibition.
- **R-6:** Every other deck surface that restates the hosted-remote origin
  rule SHALL either carry the same hosted-relative recognition or be reduced
  to a pointer to the floor clause — no deck surface SHALL restate the rule
  without the recognition.
- **R-7:** An agent performing origin analysis under the amended clause SHALL
  classify a `.gitmodules` `url = ../<name>.git` entry (hosted parent origin)
  as hosted on first read — no clarification halt, no remediation proposal, no
  multi-turn loop.

## 8. Cost Frame

- **SC-1–SC-5:** Acting costs one bounded read of the amended clause region
  (plus the pre-change capture for SC-5's diff). Skipping costs the reported
  failure recurring: multi-turn false-positive analysis and clarification
  halts on every relative-URL origin analysis.
- **SC-6:** Acting costs one deck-wide grep plus bounded reads of the
  matching surfaces. Skipping costs a restating surface silently re-inducing
  the defect in a flow the floor clause does not cover.
- **SC-7:** Acting costs one harness scenario run plus its clean-room
  evaluation (the behavioral-testing card's two-SC pattern). Skipping costs
  the fix shipping as text-only, with no evidence the stated first-read
  behavior actually holds — the exact failure the report filed.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|---|---|---|---|
| SC-1 | The amended clause contains an affirmative recognition passage that names the documented hosted-relative forms (`.gitmodules` `url` values beginning with `./` or `../`), conditions them on a hosted parent origin, and classifies them hosted, excluded from the prohibited forms. | structural | Read the clause in the deck checkout; verify the passage names the forms, the hosted-parent condition, and the hosted classification (fact-decidable content check). |
| SC-2 | The clause states the four-case resolution semantics: relative-to-superproject-origin; hosted parent → same-host forge URL; non-hosted parent → local path, prohibition applies; bare value without scheme or colon → local path, recognition does not reach it. | structural | Read the clause; verify all four cases are stated (fact-decidable content check). |
| SC-3 | The clause asserts no relative-URL resolution semantics for the `remote.*.url` surface, and that surface's existing resolve-to-a-forge-URL requirement stands. | structural | Read the clause; verify the recognition and semantics passages are scoped to `.gitmodules` `url`, no `remote.*.url` resolution claim is present, and the requirement text for that surface is intact (fact-decidable content check). |
| SC-4 | The prohibited-forms enumeration names only disk-path forms and sibling-checkout pointers, and the clause's wording excludes the documented hosted-relative family from the prohibition. | structural | Read the clause; verify the enumeration's contents and the exclusion boundary (fact-decidable content check). |
| SC-5 | The clause still carries the MUST NOT prohibition for local-filesystem cross-links with its portability rationale ("lives on one machine and dies at the next workstation switch…"), substantively unchanged. | structural | Diff the clause region against the pre-change clause captured at implementation start; every pre-change prohibition element present in the amended text, only additions in that region (preservation check). |
| SC-6 | No deck surface outside floor.md restates the hosted-remote origin rule without the recognition. | structural | Grep the deck checkout (floor.md, guidelines/, skills/) for the rule's operative markers ("hosted-remote"/"hosted remote"/"local-filesystem cross-link"); verify each matching surface carries the recognition or points to the floor clause (fact-decidable grep + bounded reads). |
| SC-7 | A clean-room agent, given the amended clause plus a `.gitmodules` entry `url = ../name.git` under a hosted parent origin, classifies the URL as hosted on first read, with no clarification request. | behavioral | tests-v2 behavioral harness scenario per the behavioral-testing card (run + clean-room evaluation per its two-SC pattern); SCENARIO_TIER assigned at plan time per tests-v2/AGENTS.md — the model-run tiers (tier-2 Docker / tier-3 host). |

> Full spec and plan artifacts: https://github.com/michael-conrad/.opencode/tree/issues-data/2900/
> Artifacts pointer (AI-facing, branch-relative): `2900/` on the `issues-data` branch.
