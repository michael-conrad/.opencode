<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->

# Spec — Remote-body currency: same-workflow reconciliation on local edits, read-side repair triggers, byline-prohibition conformance

## 1. Intent and Executive Summary

**Problem Statement.** The remote issue body — the ticket's developer-facing
surface — drifts silently from the local-authoritative spec with no deck
trigger forcing reconciliation. `remote-body-format.md` mandates reconciliation
only "on every remote-body edit"; no rule re-reconciles a remote body when a
**local** artifact under the issue record is edited, no repair trigger treats a
drifted remote body as a defect when a session encounters it, and no rule
identifies malformed attribution content in the body as a defect class.

**Root Cause / Motivation.** The existing remote-body rules own two moments —
filing and remote-body edit — while the drift's cause (a local-artifact edit
that leaves the remote body behind) owns neither. The agent that happened to
read the drifted body on 2026-12-03 caught it by luck, not by process; every
folder-backed issue in every repository is exposed while the trigger set has
no currency trigger.

**Approach Chosen.** Amend the deck's remote-body rule set:
`remote-body-format.md` (the body-format authority the `issues` and `spec`
cards point at) gains (1) an edit-side currency trigger binding local-artifact
revision to same-workflow remote-body reconciliation through the platform
CLI's in-place body edit — the mechanics the `issues` card §2's post-create
reconciliation route already owns — (2) the read-side repaired-on-discovery
classes for a body non-conforming to `remote-body-format` and for a body
diverged from the local-authoritative record, anchored in the `issues` card
§7's existing repair-on-discovery posture, and (3) a byline-prohibition
conformance clause. Deck-consumption discipline is unchanged: deck content
changes are authored upstream in the `.opencode` repository through its own
governance route and land here by a human-merged PR.

**Alternatives Considered & Why Discarded.**
- *Second sync mechanism (comment-based mirroring or a scheduled sweep)* —
  discarded: comments split spec content across surfaces (prohibited by the
  `issues` card's comment gate, which routes corrections to the in-place body
  edit), and a background sweep is a new mechanism where the existing
  reconciliation route already owns the mechanics.
- *Do nothing; rely on agents noticing* — discarded: the observed 2026-12-03
  failure (drift persisted silently from 2026-12-03 until the agent happened
  to read the remote body; the developer read only the remote tracker and saw
  no changes after a local-spec revision) is exactly this alternative
  operating.
- *Whole-mirror on every local write (rewrite the body wholesale regardless of
  read)* — discarded: beyond the sizing doctrine the body mandate already
  owns, and it duplicates what in-place reconciliation of the record's
  structured summary provides; the read-side repair class is what catches
  bodies edited out of the local workflow.

**Key Design Decisions.**
- Reuse, don't add: the edit-side trigger routes through the `issues` card
  §2's post-create reconciliation route mechanics (platform CLI in-place body
  edit, never comments) — tradeoff: no new mechanism, and the mandate binds
  the one route that already owns remote-body corrections.
- The read-side classes join the `issues` card §7's agent-owned
  repair-on-discovery trigger set — tradeoff: no developer gate and no
  waiting state, matching the store-hygiene precedent, with record-defect
  severity rather than cosmetic-drift treatment.
- The read-side trigger keys on a session opening or reading a ticket's
  remote body — tradeoff: no background sweeping duty is added (not
  requested); drift is caught at every actual reading, the exact moment the
  observed failure escaped.

**User Intent / Original Prompt.**
- "triage .opencode#2803" (developer, this session, 2026-12-03) — triaging the
  report that carries the fix statement.
- The triaged report's Required fix (dated 2026-12-03): "1. **Edit-side
  trigger:** any local artifact revision under an issue record that has a
  remote body (local spec.md, plan, work-conversion) reconciles the remote
  body **in the same workflow** via the platform CLI's in-place body edit —
  the same mechanics §2's post-create reconciliation route already owns;
  never comments. 2. **Read-side hygiene:** a session that opens/reads a
  ticket's remote body and finds it non-conforming to `remote-body-format`
  ... or diverged from the local-authoritative record repairs it on
  discovery, recorded under §7's repair posture ... and treats the finding
  with the severity of a record defect, not cosmetic drift. 3.
  **Byline/content conformance:** the remote body carries no byline
  paragraph; agent attribution rides the deck's footer-byline convention
  where a body allows it — malformed attribution forms (`Byline: …` lead-ins)
  are a validator-findings-class defect."
- Observed failure quoted from the report (2026-12-03): the developer
  reported **"I see no changes"** after a local-only spec revision
  (CrossrefAbstracts#87); the remote body carried the malformed lead-in
  paragraph `Byline: 🤖 OpenCode (huggingface/zai-org/GLM-5.3-Flash) for
  Michael Conrad`.

## 2. Not Included

- **Comment-based remote-body sync** — the comment gate routes remote-body
  corrections to the in-place body edit; a comment route is prohibited, not
  an alternative.
- **Background sweeping of every issue's remote body** — the read-side
  trigger keys on opens/reads (what the fix statement states); a pro-active
  repo-wide sweep was not requested and adds a duty the observed failure does
  not require.
- **Changes to the remote body's required sections** — the mandate binds
  currency and conformance of the existing body shape; the section inventory
  in `remote-body-format.md` stands unchanged.
- **Byline rules for other artifact surfaces** — the deck's footer-byline and
  identity conventions (floor.md byline form; `Co-authored with AI:` footer)
  stand unchanged; the prohibition is remote-body-specific.
- **The CrossrefAbstracts#87 record itself** — the observed failure's ticket
  lives in another repository's store; its own content drifted and was
  repaired in that session's workflow, outside this spec's scope.

## 3. Requirements

- **R-1** The deck's remote-body rules (`remote-body-format.md`, which the
  `issues` and `spec` cards read for body-format mandates) **SHALL** state the
  edit-side currency trigger: a local artifact revision under an issue record
  that has a remote body (the record's `spec.md`, `plan.md`, or
  work-conversion content) **SHALL** reconcile that remote body in the same
  workflow, through the platform CLI's in-place body edit — the mechanics the
  `issues` card §2's post-create reconciliation route owns — and routing the
  correction through comments is prohibited.
- **R-2** The `issues` card's agent-owned repair-on-discovery trigger set
  (§7) **SHALL** name the read-side remote-body conformance class: when a
  session opens or reads a ticket's remote body and the body is
  non-conforming to `remote-body-format` — required sections, sizing
  doctrine, the artifacts blockquote, and the R-4 byline-prohibition
  conformance —
  the reading session repairs it on discovery in the same workflow under the
  §7 repair posture, treating the finding as a record defect and never
  reporting the finding and waiting.
- **R-3** The same trigger set **SHALL** cover divergence from the
  local-authoritative record: when a session opens or reads a ticket's remote
  body and the body has drifted from the record's local-authoritative
  content (`{issues_prefix}{N}/` artifacts), the reading session reconciles
  the body to the local-authoritative content on discovery in the same
  workflow under the same repair posture.
- **R-4** The remote-body rules **SHALL** state the byline/content
  conformance mandate: a remote body carries no byline paragraph; agent
  attribution rides the deck's footer-byline convention where a body allows
  it; a malformed attribution form (a `Byline: …` attribution lead-in) is a
  validator-findings-class defect whose detection joins the R-2/R-3
  read-side repair triggers.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | `remote-body-format.md` states the edit-side currency trigger with all three operative elements — the local-artifact-revision event, same-workflow reconciliation, and the platform CLI's in-place body edit with comments prohibited | structural | Read the file at the deck head; a content read verifies the trigger clause states the event, the same-workflow binding, the in-place-edit mechanics routing to the `issues` card §2 route, and the comment prohibition — the read observes absence, mis-stating (e.g. a comment route), or a missing binding |
| SC-2 | The `issues` card's §7 trigger set names the read-side remote-body conformance class — a body non-conforming to `remote-body-format` is repaired on discovery, in the same workflow, under the §7 repair posture, at record-defect severity | structural | Read the `issues` card's §7 trigger list at the deck head; verify the trigger entry names the class, its same-workflow discovery posture, and the record-defect severit |
| SC-3 | The trigger set's read-side class also covers divergence from the local-authoritative record — a body drifted from `{issues_prefix}{N}/` content is reconciled to the local-authoritative content on discovery, same workflow, same posture | structural | Read the trigger entry (and the `remote-body-format.md` mandate the `issues` card points at); verify the divergence clause names the local-authoritative direction of reconciliation |
| SC-4 | The remote-body rules state the byline-prohibition conformance — no byline paragraph, attribution rides the footer-byline convention, malformed attribution forms are a validator-findings-class defect joining the read-side triggers | structural | Read `remote-body-format.md` (and the read-side trigger entry it binds to) at the deck head; verify the byline clause states the prohibition, the attribution convention route, and the defect classification |

## 5. Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| `issues` card §2 post-create reconciliation route (`.opencode/skills/issues/SKILL.md`) | R-1's mechanics reuse the route's platform CLI in-place body edit — no new mechanism is added | satisfied (read at deck head 3c1680323, 2026-12-03) |
| `issues` card §7 repair-on-discovery posture (`.opencode/skills/issues/SKILL.md`) | R-2/R-3 anchor the read-side classes in the existing agent-owned trigger set and its failure posture | satisfied (read at deck head 3c1680323, 2026-12-03) |
| validator-findings-class severity vocabulary (`.opencode#2755`, carried by the `issues` card §7) | R-4's defect classification reuses the established severity class | satisfied |
| `spec` card revision discipline (`.opencode/skills/spec/SKILL.md` rule 6) | R-1 binds the revision path: when a spec artifact is revised in place, the remote body reconciles in the same workflow; the card points at `remote-body-format.md` | satisfied (read at deck head 3c1680323, 2026-12-03) |
| Deck governance route (deck changes authored upstream, human-merged PR) | The work's own pipeline — amendments to `.opencode` deck files land only through that route | satisfied (structural route) |

## 6. Traceability

| Requirement | Success criteria |
|-------------|------------------|
| R-1 | SC-1 |
| R-2 | SC-2 |
| R-3 | SC-3 |
| R-4 | SC-4 |
| SC-1 | R-1 |
| SC-2 | R-2 |
| SC-3 | R-3 |
| SC-4 | R-4 |

## 7. Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| `remote-body-format.md` reconciliation clause ("reconciled on every remote-body edit") | deck reference | `.opencode/skills/spec/references/remote-body-format.md` lines 51–70 | read, 2026-12-03, at deck head 3c1680323 — confirms no edit-side trigger exists |
| `issues` card §2 (post-create reconciliation route) and §7 (repair-on-discovery triggers) | skill card | `.opencode/skills/issues/SKILL.md` | read and grep, 2026-12-03, at deck head 3c1680323 — confirms the route exists and the trigger set carries no remote-body read-side class |
| `.opencode#2803` (the triaged report) | issue record | `.opencode/.issues/2803/` and the remote body at `https://github.com/michael-conrad/.opencode/issues/2803` | read (remote body), converted 2026-12-03 |
| Observed failure: CrossrefAbstracts#87 drift and malformed `Byline:` lead-in; developer statement "I see no changes" | report-carried session evidence, dated 2026-12-03 | triaged report's Evidence section | carried by the dated report; the referenced repository does not resolve from this session's credentials, so live re-verification was not possible at write time — the deck-side claims (no edit-side trigger; no read-side trigger) were verified directly |
| Deck footer-byline convention | floor + convention | `floor.md` Identity (byline form); `guidelines/ainglish-writing-discipline.md` footer line (`Co-authored with AI: OpenCode (<model id>)`, line 145) | read, 2026-12-03 |

## 8. Cost Frame

- **SC-1..SC-4 (shared economics).** Acting: one content read of the amended
  deck text per criterion — seconds of context, no tooling beyond file reads.
  Skipping: the deck rule stays absent or understated; remote bodies drift
  silently from the local record (the 2026-12-03 observed failure — a
  developer deciding approval against a stale, malformed body the record does
  not endorse) recurs on every folder-backed issue, and its escape again
  depends on an agent incidentally reading the remote body.

## 9. Edge Cases

| Condition | Expected behavior | Resolution |
|-----------|-------------------|------------|
| A spec or plan under validation is revised across loop iterations (the edit-side trigger's event fires repeatedly) | The remote-body reconciliation binds to the workflow's artifact state — a validation loop reconciles from the loop's final artifact content; intermediate reconciliations are permitted, not required | Stated in `remote-body-format.md`'s currency trigger (R-1's mandate text scopes the binding to the workflow, not each intermediate write) |
| A ticket's remote body has no local store backing — pull-only repositories (no local issue store, `issues` card §1) or folder-absent issues | The edit-side trigger binds only where a local-authoritative record exists; the read-side classes (R-2/R-3) apply as written — opening/reading the body is the sole reading mode on pull-only records, and conformance repairs (R-2) proceed under the existing platform-CLI route | Stated in the mandate's trigger rule; R-3's divergence clause binds where an authoritative local record exists |
| A remote-body reconciliation edit fails on platform error mid-workflow | The `issues` card §7's existing repair-failure posture governs — report-with-halt scoped to that store, not a whole-session blocker | The read-side triggers join the existing posture; the mandate adds no new failure handling |

## 10. Completion gate

All success criteria (SC-1 through SC-4) pass before the deliverable is
complete; partial implementation is not permitted. Every criterion is verified
by its instrument against the amended deck text; the work is complete only
when no criterion remains unverified.

<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->

🤖 Co-authored with AI: OpenCode (huggingface/zai-org/GLM-5.3-Flash)
