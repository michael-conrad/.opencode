# Deck: spec artifacts stay operationally self-contained — mid-implementation deltas amend the artifact in place, spec staleness as a content-defect class

## Intent and Executive Summary

**Problem Statement.** During consuming-repo implementation work on a spec-governed ticket, the implementation can resolve a stated requirement operatively differently than the ticket's spec artifact states — the observed instance (recorded in the filed report, evidenced on the `hermes-ingest-pubmed` repo's issue #391): the merged implementation eliminated a failure class with its code path while the spec's provision kept asserting the failure classes' current shape. The deck's rules, as of 2026-12-16 at trunk tip 6483264d7, do not catch this: the spec card (`skills/spec/SKILL.md` in the `.opencode` deck repository) rule 6's revision discipline — "Findings from review produce targeted revisions" — keys on review findings, and the card's Self-containment clause states the in-place-and-standalone duty without any trigger capturing the mid-implementation delta class; and the `issues` card (`skills/issues/SKILL.md`) artifact-content-defect trigger's named taxonomy dispatches on the store validator's structural YAML defect classes only. The recorded defect followed: the operative truth lived in a validation-record note and a PR body while the spec artifact went stale — the artifact stopped reading standalone-true, which the developer named a regression.

**Root Cause / Motivation.** The spec card's revision-discipline text covers one delta-source class (review findings); the deck states no rule that an implementation's resolution of a requirement's operative truth is itself a revision of the spec artifact, and that a delta recorded outside the artifact is a process-history note, never the operative amendment. An implementation session can satisfy the letter (recording a delta "for traceability") while the artifact goes stale, and nothing classifies the stale artifact as a content defect repairable on discovery.

**Approach Chosen.** Two in-place deck-text amendments in the `.opencode` deck repository: (1) `skills/spec/SKILL.md` rule 6 gains a normative revision-discipline sub-clause — the same shape the delivered-record gate and the `.opencode#2832` clauses already use — stating that any change to a stated requirement's operative truth, including a mid-implementation behavior delta, amends the spec artifact in place (affected provisions updated, superseded text deleted in the same action, the SC set updated as the resolution requires), and stating that validation records and PR bodies carry process history only, never operative amendment text; (2) the `issues` card's artifact-content-defect trigger's named taxonomy gains the spec-staleness class — an artifact whose operative provision diverges from the known operative truth — repaired on discovery in the same workflow, with the single-sourcing discipline pointing its duty at the spec card's sub-clause instead of restating its mechanics.

**Alternatives Considered & Why Discarded.** (a) Amending the implement card instead — discarded: the observed failure's component enumeration names the spec card, and the duty is one revision-discipline fact the spec card's rule 6 owns over spec-artifact revisions whatever session class produces the delta; restating it in another card duplicates the duty and risks divergence. (b) Extending the store's validator (`validate-yaml`) or any other script so staleness detection runs mechanically — discarded: deciding that an artifact is stale requires reading the operative truth; a script cannot decide it, the developer's standing ruling on script gates (`.opencode#2670`) governs, and the on-discovery repair-class shape the deck already carries (the read-side repair classes) states the posture without machinery. (c) A retroactive sweep over existing store artifacts — discarded: no observed failure in this report grounds it; the class applies on discovery going forward. (d) A floor clause — discarded: the duty is the spec card's own revision discipline; the deck's floor-growth discipline keeps the statement in the owning card.

**Key Design Decisions.** (1) The duty statement lands in rule 6 as a normative sub-clause beside the existing revision-discipline machinery, so every spec-artifact revision duty reads in one place. (2) Single-sourcing: the spec card owns the duty; the `issues` card's trigger names the class and points at the duty without restating its mechanics. (3) No scripted enforcement anywhere; the store tool stays unchanged. (4) The interlock with the delivered-record gate is stated in the amendment text: repair-on-discovery of a stale provision on a delivered record restores consistency with the operative truth the delivered work itself established — a defect repair; a new or changed operative requirement on a delivered record proceeds under the delivered-record gate's naming authority, and the repair class never becomes a bypass of that gate. (5) Detection is a reading-time judgment duty: a session that reads a spec artifact and knows the operative truth — from its own implementation work, from a validation dispatch, or from review evidence — reconciles the artifact on discovery and never reports-and-waits.

**User Intent / Original Prompt.**

- 2026-12-14, the developer directive quoted in the filed report: "you do NOT use comments to amend specs, specs must be fully self-contained to prevent loss of SCs"; "this is a regression if you aren't actually updating the specs as self-contained units (adding/removing SCs, other updates as needed)".
- 2026-12-14, the filed report `.opencode#2835`'s Expected behavior: "The deck's spec-card revision discipline must state (and, where fact-decidable, be enforceable so) that ANY change to a requirement's operative truth — including mid-implementation behavior deltas — is an in-place amendment of the spec artifact itself: the affected provisions updated, superseded text deleted in the same action, and the SC set updated (added/removed/re-certified) as needed so the artifact reads standalone-true. Validation records and PR bodies carry process history only, never operative amendment text. A delta recorded outside the artifact is a content defect in the artifact's own class, discoverable and repairable by the artifact-content-defect trigger."
- 2026-12-16, the developer's triage request: "triage .opencode#2835" — the triage verdict classifies the report as actionable work, and the issues card's work-entry conversion converts the record in place into this governing spec.

## Not Included

- No change to the `local-issues` tool or its `validate-yaml` validator — the store tool stays unchanged; R-5 states the boundary.
- No new skill, reference, artifact, or floor clause — the change surface is the two card files in the `.opencode` deck.
- No retroactive sweep of existing store artifacts — the staleness class applies on discovery going forward.
- No plan-card or implement-card amendment — no observed failure in the filed report grounds a third surface.
- No behavioral runtime enforcement — the deliverable is deck text; its verification instruments are content checks.

## Requirements

- R-1. The spec card's rule 6 revision discipline SHALL state the operative-truth amendment duty: any change to a stated requirement's operative truth — including a mid-implementation behavior delta that an implementation session resolves differently than the spec's provision states — amends the spec artifact in place in the same workflow: the affected provisions updated, superseded text deleted in the same action, and the SC set updated (added, removed, or re-certified) as the resolution requires, so the artifact reads standalone-true after the change.
- R-2. The same rule 6 passage SHALL carry the prohibition: validation records and PR bodies carry process history (what was done and why, recorded for traceability) only — they SHALL NOT carry operative amendment text; the spec artifact is the only surface the operative truth lives on.
- R-3. The `issues` card's artifact-content-defect trigger's named taxonomy SHALL gain the spec-staleness class: a spec artifact whose operative provision diverges from the known operative truth of the work the artifact governs is a record-content defect — repaired on discovery in the same workflow, in place, never reported-and-waited — with the delivered-record gate's naming authority standing (R-4); the class's statement points at the spec card's R-1 duty instead of restating its mechanics.
- R-4. Rule 6's existing revision-discipline mechanisms SHALL stand unchanged: the delivered-record gate, the revision scoping analysis, the revision fat/self-conflict re-evaluation, and the cross-concern stacking analysis. The amendment adds coverage; it amends no existing mechanism.
- R-5. The amendment SHALL NOT add a scripted or lexical staleness detector, a validator rule, or any store-tool machinery for the class — detection is a judgment-read duty under R-3's repair-on-discovery posture; the deliverable's change surface is exactly the two card files.

Behavior-space negation, stated where it lives: R-2's SHALL NOT (operative amendment text out of validation records and PR bodies) and R-5's SHALL NOT (no script, validator rule, or store-tool machinery) are the must-not forms; R-3 names the forbidden state (the diverging provision standing unrepaired). Unchanged-behavior preservation, stated where it lives: R-4 names the preserved mechanisms, and R-3's additive-only wording preserves the trigger's existing YAML taxonomy classes as they stand.

## Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | Rule 6 carries a revision-discipline sub-clause that names the mid-implementation behavior delta as a covered operative-truth change class and states the in-place amendment, the same-action superseded-text deletion, and the SC-set update as its mechanics | structural | Read `skills/spec/SKILL.md`'s rule 6 on the deliverable tree; the sub-clause states each named element and the class |
| SC-2 | The rule 6 passage states the prohibition that validation records and PR bodies carry process history only, never operative amendment text, with the artifact-stays-sole-truth consequence | structural | Read the same passage; the prohibition states both surfaces and the consequence |
| SC-3 | The `issues` card's artifact-content-defect trigger lists the spec-staleness class — the artifact's operative provision diverging from the known operative truth — with the repair-on-discovery posture, and points at the spec card's duty rather than restating its mechanics | structural | Read `skills/issues/SKILL.md`'s trigger passage; the named taxonomy carries the class and posture, and the duty pointer resolves to the sub-clause SC-1 checks |
| SC-4 | The delivered-record interlock holds in the amended text: both passages state their side — repair-on-discovery restores consistency with the operative truth the delivered work established, and new or changed operative requirements on a delivered record keep the naming authority | structural | Read both amended passages; no passage grants the repair class authority over new operative requirements |
| SC-5 | Rule 6's four existing revision-discipline mechanisms stand unweakened at their anchors: the delivered-record gate, the revision scoping analysis, the fat/self-conflict re-evaluation, and the cross-concern stacking analysis | structural | Read rule 6; each mechanism's passage present, with the `.opencode#2797` and `.opencode#2832` anchors standing |
| SC-6 | The deliverable adds no script, validator rule, or store-tool machinery; its change surface is exactly the two card files | structural | On the deliverable tree, `git diff --name-only` against the base lists exactly `skills/spec/SKILL.md` and `skills/issues/SKILL.md` — a third path fails the criterion |

SC-6's note on capability: the criterion is the absence R-5 states; the changed-file enumeration observes that absence directly — a file the deliverable must not touch appearing in the diff is the failure the instrument sees.

## Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| skill-creator card (deck governance) | The amendment's implementation runs through the governance card's admission gate — this spec supplies its three prongs: observed failure (the recorded incident the filed report evidences), consumer (spec-stage and implementation-phase agents revising spec-governed requirements), mechanism (the two named card amendments) | satisfied for spec authoring; the implementation stage remains developer-gated |
| spec card ("skills/spec/SKILL.md") rule 6 current text | The insertion surface of the R-1/R-2 sub-clause | satisfied — read 2026-12-16 at trunk tip 6483264d7 |
| `issues` card ("skills/issues/SKILL.md") artifact-content-defect trigger | The insertion surface of the R-3 taxonomy extension | satisfied — read 2026-12-16 |
| The filed report's incident record (observed failure) | The admission evidence the governance gate reads | satisfied — filed 2026-12-14 on the remote tracker, mirrored into this record at triage |

## Traceability

Each requirement derives from the developer directive or the observed failure the intent preamble's User Intent field records: R-1 and R-2 restate the directive's "updating the specs as self-contained units" and "do NOT use comments to amend specs"; R-3 restates the report's "A delta recorded outside the artifact is a content defect … discoverable and repairable by the artifact-content-defect trigger"; R-4 and R-5 are the preservation and negation enumeration the amendment's own risk defines — the naming-gate bypass the repair class could create, and the script-gates ruling.

| Requirement | Success criteria |
|-------------|------------------|
| R-1 | SC-1 |
| R-2 | SC-2 |
| R-3 | SC-3, SC-4 |
| R-4 | SC-4, SC-5 |
| R-5 | SC-6 |

Every success criterion traces to at least one requirement (SC-1→R-1, SC-2→R-2, SC-3→R-3, SC-4→R-3 and R-4, SC-5→R-4, SC-6→R-5) and every requirement to at least one criterion — no orphan in either direction.

## Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| spec card rule 6 passage (keying on review findings; no implementation-delta class) | deck card text | `.opencode` deck, trunk tip 6483264d7, `skills/spec/SKILL.md` lines 98–171 | read 2026-12-16; the read is this spec's gap ground for R-1/R-2 |
| `issues` card artifact-content-defect trigger (validator YAML taxonomy only) | deck card text | same checkout, `skills/issues/SKILL.md` | read 2026-12-16; the read is this spec's gap ground for R-3 |
| Filed report `.opencode#2835` (remote body 2026-12-14T21:13:19Z, local mirror) | filed issue record | the `.opencode` repo's tracker and `issues-data` store, folder `2835/` | read 2026-12-16; carries the observed instance and the verbatim directive |
| Standing ruling on script gates | issue record citation | `.opencode#2670` (cited on the `.opencode#2837` record) | in-store read 2026-12-16 |
| Spec structure standards | reference | same checkout, `skills/spec/references/spec-structure-standards.md` | read 2026-12-16; this artifact's own layout |

## Cost Frame

Verification cost: each instrument reads one card passage or runs one changed-file enumeration — a minutes-class cost per SC. Skip cost: the deck stays blind to the regression class the developer named — consuming-repo spec artifacts go stale at implementation time, the recorded defect recurs in the next spec-governed implementation, and a stale artifact ships under a PASS the artifact does not deserve.

## Edge Cases

| Condition | Expected behavior | Resolution |
|-----------|-------------------|------------|
| A stale provision discovered on a delivered record | The staleness class repairs on discovery — restoring consistency with the operative truth the delivered work itself established; a new or changed operative requirement on that record keeps the delivered-record gate's naming authority | Stated in both amended passages (SC-4 verifies it); the repair class never reads as a naming-gate bypass |
| A validation note recording what the implementation resolved differently | The note is process history — compliant where the artifact carries the operative truth in the same workflow; the trigger class targets the un-amended artifact, never the note's existence | R-2's process-history wording draws the line the observed instance crossed |
| A mid-implementation delta eliminates an SC's subject (the observed instance: a failure class removed with its code path) | The amendment updates the SC set in the same action — the criterion removed or re-certified — so no passage survives with provision and criterion contradicting each other | R-1's SC-set-update element states it; SC-1's instrument checks the mechanic is named |
| A delta resolved during implementation of an approved-but-open ticket | The ticket's spec is revisable under the ordinary revision discipline — the delivered-record gate keys on delivered state (a delivered-closed ticket or an approved record awaiting closure), so no naming gate blocks an in-flight amendment; the amendment still runs rule 6's existing scoping analysis | R-4's unweakened statement preserves it |
| A reading session cannot decide which side is the operative truth | The repair-on-discovery duty keys on the known operative truth — the session that does not know it is not the repairing session; the duty binds the reader that knows (the implementation session, the validation dispatch, the review evidencing the truth) | R-3's known-operative-truth premise states the duty's reach |

## Completion gate

Every success criterion in the table passes before the deliverable is complete: one criterion failing holds the deliverable incomplete, and partial implementation is not permitted.

---

🤖 OpenCode (huggingface/zai-org/GLM-5.3-Flash)
