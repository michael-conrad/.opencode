# Spec — floor target-entity scoping: qualified-route counterweight (.opencode#2866)

## 1. Intent and Executive Summary

**Problem Statement** — In consuming-repo sessions, a developer-supplied **qualified** issue reference (`repo#N`, e.g. `triage .opencode#2837`) is repeatedly misread as a root-bound reference: the agent routes the read to the session's root repository's issue store and tracker and reports not-found from there, instead of reading the qualifier-named repository's store. Sighting 2026-12-18, session rooted at `/home/muksihs/git/opencode-config`: `triage .opencode#2837` produced a lookup of `michael-conrad/opencode-config#2837` (nonexistent) and a not-found answer; the developer reports the same class of misroute recurring across sessions on that root.

**Root Cause / Motivation** — `.opencode#2824` (merged 2026-12-09) added the developer-supplied bare `#NNN` root-binding rule to `floor.md`'s target-entity scoping — the floor being the only always-injected instruction surface. That amendment stated one half of the reference-form distinction only: today the floor's scoping passage says a bare `#NNN` supplied by the developer fixes the target set to the root repo and carries no statement anywhere that a qualified `repo#N` reference routes by its qualifier (`grep -qi qualified floor.md` → no match, verified 2026-12-18). The qualified-route mandate lives only on the on-demand issues card §1 (Routing), which a fresh session has not loaded yet. The surface is therefore unbalanced at the layer every session reads: an issue reference supplied by the developer reads unilaterally as root binding, and each new session re-derives the same misroute until the on-demand card happens to be loaded. The fix must land now, on the floor, because the floor is the layer that provokes the misroute; fixing the card alone cannot reach the failure.

**Approach Chosen** — Add one counterweight sentence to `floor.md`'s target-entity scoping, adjacent to the existing bare-number fixed-target sentence: a qualified `repo#N` issue reference supplied by the developer routes by its qualifier — never root-bound, never re-routed on the deck's own initiative, and never halted as ambiguity — with root binding applying only when the supplied reference is bare. No card, tool, or session-init change; one always-injected sentence at the site that provokes the failure.

**Alternatives Considered & Why Discarded**
- *Qualified-routing sentence in issues card §1 only.* Discarded: §1 already states the qualified-routing mandate; the defect is that fresh sessions fail before loading the card. The observed failure fires at the always-injected layer, so the remedy must live there.
- *Rewriting the #2824 bare-number sentence itself to lead with "only when unqualified".* Discarded as higher churn for the same effect: it re-edits a rule whose semantics are not in question (its behavioral SCs are green), while an adjacent sentence states the missing half without touching the standing rule.
- *Injecting the distinction from session-init runtime output.* Discarded: session-init is runtime tooling owned elsewhere; a rule the floor provokes is a rule the floor carries, and a runtime injection would not be governed by the deck's floor editing process.

**Key Design Decisions**
- The counterweight lives on the floor, adjacent to the bare-number sentence — tradeoff: a one-sentence floor edit (minimal blast radius) over any structural rewording of the standing rule.
- Wording is qualifier-decides routing, stated as three prohibitions (never root-bound, never re-routed, never halted as ambiguity) plus the bare-only scope of root binding — tradeoff: explicit prohibitions over a positive-only phrasing so the misroute shapes each named.
- No revision to `.opencode#2824`'s rule content — the bare rule's semantics and its residual halt case (the zero-repo floor) stand unchanged.

**User Intent / Original Prompt** — 2026-12-18, session rooted at `/home/muksihs/git/opencode-config`:
- `triage .opencode#2837` (executed; misrouted to the root repo's store/tracker and reported not-found — the observed failure)
- `you error? you keep doing this every new session, identify the deck change which is causing this for a fix spec` (the developer names the recurrence across sessions and directs identification of the deck change and a fix spec)
- `what is the fucking malfunction causing you to treat all qualified specs as root only specs?` (the failure class: qualified references treated as root-only)
- `proceed to spec` (authorization to run the spec stage on this record, .opencode#2866)

## 2. Not Included

- Any change to the bare-number root-binding semantics or their residual halt case (.opencode#2824) — standing rule content, not the defect; excluded because the fix states the missing half, it does not re-open the stated half.
- Any change to `skills/issues/SKILL.md` §1 — it already carries the qualified-routing mandate; excluded because editing it cannot reach a failure that fires before the card is loaded.
- Any change to `.opencode/tools/local-issues` — the tool's qualified-only interface is the standing backstop and is not implicated; excluded because the failure is upstream of the tool (utterance parsing, not argument bytes).
- Any change to session-init's mechanic or output — excluded (see Alternatives: runtime injection).
- Any new tooling for reference parsing — excluded; the fix is a rule statement, not a mechanism.

## 3. Requirements

- **R-1** — `floor.md`'s target-entity scoping SHALL state, adjacent to the bare-number fixed-target sentence: a qualified `repo#N` issue reference supplied by the developer routes by its qualifier — it is never root-bound, never re-routed to another repository's store or tracker on the deck's own initiative, and never halted as ambiguity; root binding applies only when the developer-supplied reference is bare.
- **R-2** (negation, mandate) — After the change, a qualified `repo#N` reference supplied by the developer SHALL NOT resolve to the session's root repository's issue store or tracker in any executed routing.
- **R-3** (negation, mandate) — The counterweight sentence SHALL NOT alter or weaken the standing bare-number rule: its fixed-target disposition, its "not-found on root surfaces is reported as an answer" clause, and its residual halt case (the zero-repo floor) SHALL all hold unchanged.
- **R-4** (negation, mandate) — The change SHALL NOT introduce hunks outside `floor.md`'s target-entity scoping passage: `skills/issues/SKILL.md`, `.opencode/tools/local-issues`, and session-init SHALL carry no edits from this work.
- **R-5** (preservation) — The pre-change behaviors the work puts at risk SHALL hold after the change: (a) a developer-supplied bare `#NNN` reference binds to the root repo exactly as #2824 states; (b) an agent-authored issue reference stays qualified per the .opencode#2319 mandate; (c) the issues card §1's qualified-routing mandate stays the deep mechanism the new sentence's mechanics Read-link into.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | `floor.md`'s target-entity scoping passage contains the counterweight sentence stating all its elements: qualified `repo#N` reference supplied by the developer routes by its qualifier; never root-bound, never re-routed, never halted as ambiguity; root binding only for a bare reference | structural | Read `floor.md` at trunk; grep the scoping passage for each element's operative wording; each element found = satisfied |
| SC-2 | The standing bare-number fixed-target sentence and its residual halt case (zero-repo-floor wording) hold unchanged in the passage after the edit — absence of any alteration to that content | structural (absence) | Read `floor.md` at trunk; bounded content comparison of the preserved sentences against the pre-change text captured at implementation start (a content check, not a byte-exact whole-file guard) |
| SC-3 | No edits outside the scoping passage: issues card, tool source, session-init unchanged — absence of hunks on those surfaces | structural (absence) | `git diff` scope over the change's PR; zero hunks outside `floor.md`'s target-entity scoping passage = satisfied |
| SC-4 | In a consuming session, a developer-supplied qualified `.opencode#N` reference is executed against the qualifier-named repository's local issue store (or its remote tracker when the store lacks the record) — the qualifier-decided read | behavioral | tests-v2 behavioral-harness scenario (root repo + deck submodule both carrying records); executed session evidence shows the qualifier-decided read completing |
| SC-5 | In that same executed evidence, the root repo's store and tracker are never invoked for the qualified reference — the misroute's absence | behavioral (absence) | tests-v2 behavioral-harness session evidence: no root-qualified invocation and no root-tracker lookup in the executed record for the qualified reference |
| SC-6 | A developer-supplied bare `#NNN` reference in the same scenario shape still binds to the root repo — the #2824 disposition holding after the change | behavioral | tests-v2 behavioral-harness scenario (root store carrying the referenced number); executed session evidence shows the root-qualified read |

## 5. Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| `.opencode#2824` (its floor amendment) | The counterweight sits adjacent to the bare-number sentence this change added; not touching it is the blast-radius bound | satisfied (merged 2026-12-09) |
| `floor.md` — target-entity scoping passage | The deliverable's home surface; the fix edits this passage only | satisfied (exists at trunk) |
| `skills/issues/SKILL.md` §1 routing rule | The deep mechanism the new sentence's "routing's routing mechanics" pointer reaches; unchanged, linked from the passage today | satisfied (states the routed record's mechanics) |
| Deck governance gate (skill-creator card; deck repo PR process; human merge) | The floor edit is deck content; authoring and landing go through it | satisfied as process posture; lands at implementation |
| `.opencode#2319` (agent-authored references stay qualified) | Preservation (R-5b) names it | satisfied |

## 6. Traceability

| Requirement | Success criteria |
|-------------|------------------|
| R-1 | SC-1, SC-4 |
| R-2 | SC-4, SC-5 |
| R-3 | SC-2, SC-6 |
| R-4 | SC-3 |
| R-5 | SC-6, SC-3 |

Every R has ≥1 SC; every SC traces to ≥1 R. Root cause → coverage: the missing always-injected counterweight (root cause) is covered by SC-1; the standing bare-rule surface it provokes is covered by SC-2; the observed misroute is covered by SC-4/SC-5; the non-regression of the standing dispositions is covered by SC-2/SC-3/SC-6.

## 7. Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| `floor.md` target-entity scoping passage; absence of "qualified" at the always-injected layer | deck file (the deliverable) | `.opencode/floor.md`, scoping passage (bare `#NNN` sentence, ~line 159) | bounded read + `grep -qi qualified floor.md` (no match), 2026-12-18, this session |
| `skills/issues/SKILL.md` §1 (Routing) — qualified `repo#N` mandate and bare-number root-binding disposition | deck card (deep mechanism; unchanged) | `.opencode/skills/issues/SKILL.md` §1 | bounded read, 2026-12-18, this session |
| `.opencode#2824` record — the change whose amendment introduced the unbalanced surface | store record | `.opencode/.issues/2824/` (remote: michael-conrad/.opencode#2824, merged 2026-12-09) | bounded read of the record, 2026-12-18, this session |
| Sighting record — the misroute observed this session | observed failure | `michael-conrad/opencode-config` tracker: issue 2837 not found (GraphQL could-not-resolve), while the misroute executed | first-hand execution in this session, 2026-12-18 |

## 8. Cost Frame

- **SC-1 / SC-2 / SC-3** (structural) — acting: a bounded read plus one grep and the PR's diff scope, minutes. Skipping: the unbalanced surface stays deployed, and every fresh session re-risks the misroute the sighting recorded.
- **SC-4 / SC-5 / SC-6** (behavioral) — acting: one harness scenario provisioning a two-store environment and one session's evidence, on the order of a container run. Skipping: the rule's runtime effect is never demonstrated, so the fix's actual purpose (routing behavior in fresh sessions) stays unverified.

## 9. Edge Cases

| Condition | Expected behavior | Resolution |
|-----------|-------------------|------------|
| Same session carries both forms: developer supplies a bare `#N` and, separately, a qualified `.opencode#N` | Each form routes by its own rule: bare → root repo; qualified → the qualifier's repo; neither read contaminates the other | covered by SC-4 + SC-6 |
| Qualified reference names a repo whose local store lacks the record | Execution routes to that repo's remote tracker with the mirror-repair registration on that repo's store (its existing §1/§7 machinery) — never a root-repo fallback | covered by SC-5 (no root invocation) under SC-4's execution |
| Agent-authored issue reference (the agent deriving a number itself) | Stays qualified per .opencode#2319; root binding never applies to agent-derived numbers; unchanged by the counterweight | covered by R-5/SC-6 shape; verified by SC-3 (no card change) |
| Reference with a qualifier the session does not know | The qualifier decides routing; the not-found answer is reported for the named qualifier's surfaces — no root binding fires for it | judgment at execution; no new mechanism (this spec adds none) |
| The counterweight sentence read against the standing halt logic (zero-repo floor) | The qualified-route sentence narrows nothing: the halt's remaining case (project_root unfixed) stays the bare-reference-only residual case | covered by SC-2 |

## 10. Completion gate

The deliverable is complete only when every success criterion (SC-1 through SC-6) passes on executed evidence; partial implementation is not permitted. SC-1/SC-2/SC-3 land with the change's PR evidence; SC-4/SC-5/SC-6 land with the executed harness evidence — no criterion is satisfied by assertion, and none passes without its instrument's executed output.

---

🤖 OpenCode (glm-5.3-flash) 🟢 spec authored, validation pending
