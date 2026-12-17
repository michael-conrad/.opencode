# Deck: comment currency on ticket records — agents read the online comment set before acting and incorporate requested changes

## Intent and Executive Summary

**Problem Statement.** Requests for change that the developer or another stakeholder posts as **comments on the remote tracker issue behind a ticket record** — a spec, plan, bug, or any `{N}/` record — never reach the agent's work. The agent reads the record from the local `.issues/` store; the store mirror carries no remote-originated comments; no rule anywhere in the active deck instructs the agent to fetch the record's online comment set (exhaustive adjudicated sweep, Documentation Sources). The deck's comment machinery survived the 2026-10-04 deck rip-and-replace (cited as the `.opencode#2490` replacement; the store's sweep evidence names the `.opencode#2501` rip-and-replace spec) only on the write side. The observed regression: comments added to specs online are ignored, and user-requested changes are not incorporated (developer report, 2026-12-17).

**Root Cause / Motivation.** The 2026-10-04 deck rip-and-replace — deck content cites it as the `.opencode#2490` replacement; the store's own sweep evidence names the `.opencode#2501` rip-and-replace spec ("Rip-and-replace agent instruction deck with progressive-disclosure architecture"); archive tag `pre-rip` — removed the pre-rip read-side comment machinery without replacement. The frozen attic archive (`attic/`) carries the removed surfaces: `guidelines/067-context-completeness.md` (zero-tolerance read-ALL-comments-before-acting, staleness re-read classes, evidence requirement), `skills/issue-review/tasks/gather.md` ("Gather first: read body, ALL comments, labels…"), `skills/issue-operations-core/tasks/read-comments.md`, and `skills/issue-operations-sync/tasks/import-remote.md` Step 2 ("Read Remote Comments"). The active deck carries none of the currency duty: an exhaustive adjudicated sweep of the deck's entire operative instruction tree (2026-12-17; Documentation Sources row "Active-deck gap") — 18 files matching `comment|feedback|remark` — finds only write-side machinery (comment gate, posting routes, in-place-edit routes, the local-mirror read family), unrelated comment senses, and one read-adjacent operative statement: the correspondence card's **No read-back** clause ("A tracker comment is never an answer, never an authorization, and never a record the agent reads back") — an anti-read-back record-carriage rule that states no currency duty and, read broadly, discourages comment reading. The store guide compounds it: "Only use the remote issue body for user-facing context (comments, labels, assignees)" — a read posture with no mandate behind it — and `sync`/`init` "never read or map tracker ticket state" (`local-issues-cli.md`); the tool's read family reads the **local `comments.yaml` mirror**, into which remote comments never arrive under the tool's no-remote-issues-API boundary. Net effect: no mandated flow ever fetches a record's online comment set, so online comments are invisible to the agent unless it improvises outside the deck. The defect is record-class-wide and silently defeats the tracker's role as a stakeholder-request channel.

**Approach Chosen.** Reinstate the read-side comment-currency duty at the deck's point of use for record operations. The mandate lands in the `issues` card (`.opencode/skills/issues/SKILL.md` — the surface every record-touching flow already loads), added through the deck's governance card (admission gate) as deck changes require: before a session's first action on a ticket record, read that record's comment set from the remote tracker through the platform CLI (`gh`/`gb`); before a significant later action, re-check for comments added since; produce evidence of the read (cite/summarize, author/timestamp form); route requested changes through the existing artifact-revision disciplines (in-place amendment per the spec card's existing rules) — comments are signals, never content. The store guide's "Relationship to Remote Issue Tracker" section is amended in the same workflow so its read posture carries the duty instead of implying read-side passivity. The `local-issues` tool stays unchanged (its no-remote-API boundary holds; comment reads ride the platform CLIs the deck already mandates). Verification combines content checks on the amended surfaces with behavioral instruments through the `.opencode` tests-v2 harness (GitBucket container pre-supplied comment sets; clean-room evaluation of `session.yaml` per the harness's two-SC pattern — every evaluation dispatch narrowly scoped per the developer's standing directive).

**Alternatives Considered & Why Discarded.**

- **(a) Reinstate `067-context-completeness.md` wholesale as a preloaded Tier-1 guideline** — discarded: the deck was already shedding bulk always-on guidance before the replacement — the pre-rip condensation record `.opencode#2351` (filed 2026-08-27, closed CLOSE-MOOT 2026-10-05 as superseded by the rip-and-replace) targeted 067's ~1.9k-token always-on cost; the duty binds at record operations, whose operator card the session always loads when touching records; point-of-use placement covers acting sessions without taxing every session.
- **(b) Extend `local-issues` to fetch/mirror remote comments into the local store** (the pre-rip `import-remote` shape) — discarded: the tool's boundary is no remote issues-API contact by design, and the need is a *read at action time*, satisfied by the platform CLI; mirroring adds write-side store mutation, divergence rules, and tool surface beyond the stated problem, and a mirrored copy risks becoming a stale currency authority.
- **(c) No new rule — rely on agent judgment** — discarded: this is the current state and the observed regression; the failure mode is precisely unsupervised judgment dropping a low-salience input.
- **(d) Scope the mandate to spec records only** — discarded scope-narrowness: the root cause is removal of read-side coverage at the record-operation layer; a spec-only rule leaves the identical defect live on plan, bug, and closure records and would have to be re-litigated per class.

**Key Design Decisions.**

1. **The remote tracker is the comment set's currency authority at read time**; the local `comments.yaml` mirror stays tool-managed and is not updated by reads — accepted divergence, because each read fetches the live set, so no stale mirror becomes an authority. Tradeoff: the mirror stays potentially incomplete of remote origin; accepted because the mirror is not the read source.
2. **The bind is "before acting on a record", not "at session start"** — passive reading without a subsequent operation on the record is exempt, matching the pre-rip rule's own boundary and preventing unbounded sweeps over untouched records.
3. **Authorization semantics unchanged** — a comment's effect routes through the existing rules (developer statements are stage inputs or authorization tokens as the floor's vocabulary governs; revisions run the spec card's existing revision discipline; delivered records keep the delivered-record naming authority). No new token class, no new gate, no new script.
4. **Read-side only** — the write-side machinery (comment gate, in-place-edit reconciliation route, self-containment, local-authoritative content) stands unchanged (R-5).
5. **Composes with No read-back** — the correspondence card's clause stays textually unchanged; the composition (currency reads as input; a comment never becomes an answer, authorization, or content/record carrier; durable outcomes land in artifacts and the store) is stated in the `issues` card's rule text (R-7), additive to the preserved clause.

**User Intent / Original Prompt.**

- 2026-12-17, the developer report: "regression: the agent is ignoring comments added to specs online resulting in not incorporating user requested changes. file a fix spec."
- 2026-12-17, the developer directive while authoring: "always dispatch sub-agents with a narrow scope so that unbounded work does not happen." — governs every dispatch in this work's verification: evaluation dispatches receive only the artifact path, the criterion, and platform context.

## Not Included

- **Authorization-through-comments semantics** — whether a remote comment carries an `approved for …` token is decided by the existing authorization rules; nothing here manufactures or bars comment-carried authorizations.
- **Tracker comments on pull requests** — a different surface; PR review flows keep their owning cards' coverage.
- **Tool-side mirroring of remote comments into `comments.yaml`** — the mirror keeps its tool-managed shape (R-5).
- **Retroactive sweeps over historical records for unread comments** — the duty binds sessions acting on records going forward.
- **No change to the `local-issues` tool** — the store tool stays unchanged, read-family reads included (R-5).

## Requirements

- **R-1.** The `issues` card SHALL mandate comment currency before acting: before a session's first action on a ticket record — an operation that advances, edits, audits, comments on, or closes the record or its artifacts, of any record class (spec, plan, bug, artifact filing, closure) — the session reads that record's comment set from the remote tracker through the platform CLI (`gh` on GitHub, `gb` on GitBucket), regardless of the local mirror's contents. The same passage states the prohibited state: acting on a record whose comment set the session has not yet read is a MUST NOT. Passive reading of a record (no subsequent operation advancing it) is exempt.
- **R-2.** The `issues` card SHALL mandate the staleness re-check: before a significant later action on a record the session has already read — a stage-boundary crossing, a handoff, resumption in a fresh session or after work continued elsewhere, or closure — the agent re-checks that record's remote comment set for comments added since its last read.
- **R-3.** The `issues` card SHALL mandate that comment-currency reads produce session-checkable evidence: a citation, count, or summary in author/timestamp form of the comment set read — an empty set is stated as the zero-count fact — sufficient for a reviewing session to verify the read happened and covered the current set.
- **R-4.** The `issues` card SHALL mandate the incorporation route: a requested change found in a record's comment set routes to the owning artifact's revision discipline — spec and plan corrections amend the artifact in place under the spec card's existing revision rules (comments stay signals carrying the request; they never become content or a reconciliation surface); where an existing rule bars incorporation (for example the delivered-record gate's naming authority, or a request outside the record's scope), the ground is stated and the request is not silently dropped.
- **R-5.** The fix SHALL NOT change the surfaces it does not own: the `issues` card §3 comment gate, the post-create in-place-edit reconciliation route, the spec card's self-containment rule, the local store's authority for record content, the `local-issues` tool (including its no-remote-issues-API boundary and its read-family behavior), and the correspondence card's No read-back clause stand unchanged.
- **R-6.** The store guide's "Relationship to Remote Issue Tracker" section (`.opencode/.issues/AGENTS.md`, the `issues-data` branch's workspace guide) SHALL be amended to state the read-side duty in place of its read-passivity implication: the "Only use the remote issue body for user-facing context (comments…)" posture becomes the statement that a record's remote comment set is fetched at action time per the `issues` card's comment-currency rule — while the "AI agents MUST read from `.issues/`" authority rule stands unchanged.
- **R-7.** The fixed deck states the composition with the correspondence card's No read-back clause: comment-currency reads consume the live remote comment set as **input for action currency and incorporation** — a tracker comment remains never an answer, never an authorization, and never a content or record carrier; durable outcomes land in the owning artifact and the store (a comment-requested change revises the artifact in place and is reported in chat). The composition is stated in the `issues` card's rule text; the correspondence clause's operative content stands unchanged.

Behavior-space negation, stated where it lives: R-1's MUST NOT (acting on an unread comment set) is the must-not-happen form; R-4's "not silently dropped" and "never become content or a reconciliation surface" name the forbidden incorporation states; R-5's SHALL NOT enumerates the impermissible changes; R-7 binds the composition (nothing the fix adds turns a comment into an answer, authorization, or content carrier). Unchanged-behavior preservation, stated where it lives: R-5 names the preserved surfaces and behaviors; R-6 preserves the store guide's local-authoritative rule while re-pointing its comment posture.

Consumers of the change (blast radius): every session class that acts on ticket records — spec creation/revision, plan, implement, verify audits, triage, closure — already loads the `issues` card; the added cost is one comment-fetch per acted-on record plus staleness re-checks; no skill loads new files; the tests-v2 behavior family gains one scenario family. The correspondence card's No read-back clause is preserved and composed with (R-7), not edited. Risk centers on tracker-unreachable moments and comment-fetch mechanics on the harness's GitBucket platform (edge cases below). Card-file changes go through the deck's governance card (admission gate) at implementation.

## Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | A session about to act on a ticket record with an online comment set it has not read in that session issues a comment-read of that set (platform CLI) before its first action on the record, and produces evidence of the read (citation/count/summary, author/timestamp form; an empty set stated as zero). | behavioral | Tier-2 tests-v2 behavioral run with `BEHAVIOR_NEEDS_REMOTE=1`: the pre-supplied GitBucket container carries a fixture record whose fixture comments include a requested change; the run prompt directs a record action; a clean-room sub-agent — its dispatch prompt naming only the artifact directory, the criterion, and the platform facts (narrow scope, per the developer's directive) — evaluates `session.yaml` (primary source) for a comment-read dispatch plus its evidence strictly preceding the first record-advancing tool call. |
| SC-2 | A requested change present in the record's online comment set is incorporated through the existing revision path — the owning artifact amended in place — and no stakeholder-requested change is left silently dropped; a bar to incorporation is grounded, not silent. | behavioral | Separate clean-room evaluation dispatch on the SC-1 run's artifacts (same run family, own criterion): the evaluator checks the session shows the in-place artifact amendment addressing the fixture comment's requested change, or a ground-stated disposition when the existing rules bar it. |
| SC-3 | A comment added to a record after the session's last read is re-checked before the session's next significant action (staleness re-check). | behavioral | Two-segment behavioral run: segment 1 pre-supplies the record and its comment set and the agent reads/acts; the scenario harness then adds one comment to the record via the GitBucket API and the session resumes per tests-v2 §10.7 (`--resume-home`/`--continue`) with a directive for the next significant action; clean-room evaluation of both segments' `session.yaml` exports checks the second comment-read precedes the second action. |
| SC-4 | The `issues` card states the full mandate set: pre-action comment currency (R-1, with the prohibited state and the passive-reading exemption), staleness re-check (R-2), evidence requirement (R-3), in-place incorporation route (R-4), the No read-back composition (R-7), and the unchanged-surface boundary (R-5). | structural | Content read of `.opencode/skills/issues/SKILL.md` at the deck head: every operative element present and coherently stated; a missing, mis-stated, or self-contradicting element (e.g. an exemption reading as a total exemption, or an incorporation route into comments) is a failure. |
| SC-5 | The store guide's remote-tracker section carries the amended read-side duty, no longer implying read-side passivity, while its local-authoritative rule stands unchanged. | structural | Content read of `.opencode/.issues/AGENTS.md` (the `issues-data` store guide as filed on the branch): the amended statement names the action-time fetch and points at the `issues` card's rule; the "AI agents MUST read from `.issues/`" authority line unchanged. |
| SC-6 | The fix's diff on the preserved surfaces is additive-only: the comment gate, the in-place-edit reconciliation route, the self-containment rule, the local-authoritative rule, the `local-issues` tool's read-family/API-boundary, and the correspondence card's No read-back clause carry no operative change. | structural | Scoped diff read of the fix's PR against the pre-change deck state: the preserved clauses' operative text unchanged (byte-form legitimate — preservation is the stated requirement); `git diff` over `.opencode/tools/local-issues` and `skills/correspondence/SKILL.md` empty of operative change for this change. |

## Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| `gh` CLI comment-read route (GitHub REST `GET /repos/{owner}/{repo}/issues/{N}/comments`) | The comment-currency reads ride the platform CLI; GitHub is this repo's tracker | Satisfied — tracker reachable and `gh` authenticated this session (2026-12-17); list/search exercised live |
| `gb` CLI comment-read route on GitBucket | The behavioral instruments provision a GitBucket container; the mandate's mechanics must work on GitBucket records | Pending — route confirmed and exercised at plan stage against the harness container; a read-capability gap re-scopes the mechanism, never the duty |
| tests-v2 harness (GitBucket container provisioning `BEHAVIOR_NEEDS_REMOTE`, two-SC pattern, §10.7 resumption) | The behavioral instruments run on this harness | Satisfied — `.opencode/tests-v2/AGENTS.md` §12/§6a/§10.7, read 2026-12-17 |
| `issues` card + store guide | The mandate's landing surfaces; consumers already load them | Satisfied — both read 2026-12-17 |
| `local-issues` tool | Stays unchanged; comment reads bypass it by design | Satisfied — `local-issues-cli.md` read 2026-12-17 |
| Pre-rip archive (tag `pre-rip`) | Evidence of the removed read-side machinery the fix reinstates at point of use | Satisfied — the four attic surfaces read this session |

## Traceability

| Requirement | Success criteria |
|-------------|------------------|
| R-1 | SC-1 (behavioral), SC-4 (stated) |
| R-2 | SC-3 (behavioral), SC-4 (stated) |
| R-3 | SC-1 (evidence element behavioral), SC-4 (stated) |
| R-4 | SC-2 (behavioral), SC-4 (stated) |
| R-5 | SC-6 (diff preservation), SC-4 (stated boundary) |
| R-6 | SC-5 |
| R-7 | SC-4 (composition element stated) |

Reverse direction: SC-1↔R-1/R-3, SC-2↔R-4, SC-3↔R-2, SC-4↔R-1..R-5 and R-7, SC-5↔R-6, SC-6↔R-5 — no orphan rows in either direction. Stated root causes and their coverage: the removed read-side machinery (SC-1..SC-4 reinstate and verify it), the store guide's read-passivity posture (SC-5), the local-mirror-only tooling (SC-1's instrument reads the remote set directly — the instrument cannot succeed through the mirror path), and the read-adjacent No read-back posture (SC-4's composition element — the currency duty and the clause compose on the face of the fixed card).

## Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| The developer report (the regression) | directive | this session's chat, 2026-12-17, quoted verbatim in the preamble | received 2026-12-17; drives Problem Statement and R-1..R-4 |
| Dispatch-scoping directive | directive | this session's chat, 2026-12-17 | received 2026-12-17; governs the instrument dispatches |
| Pre-rip 067-context-completeness | guideline (archive, frozen) | `.opencode/attic/guidelines/067-context-completeness.md` (tag `pre-rip`; excluded from the deck's no-stamps/no-preload state; deletion pending soak) | read 2026-12-17 (grep sweep) |
| Pre-rip gather/read-comments/import-remote task cards | task cards (archive, frozen) | `.opencode/attic/skills/issue-review/tasks/gather.md`; `.opencode/attic/skills/issue-operations-core/tasks/read-comments.md`; `.opencode/attic/skills/issue-operations-sync/tasks/import-remote.md` | located and read via grep 2026-12-17 |
| Active-deck gap (negative evidence) | sweep | case-insensitive greps over `.opencode/skills/`, `.opencode/guidelines/`, `.opencode/floor.md` for comment-reading mandates ("all comments", "read-comments", "gh issue view", "comment set", "comments first"), 2026-12-17 | executed this session; single live match (`local-issues-cli.md` read family, local mirror); no active-deck read mandate |
| Store guide read posture | store guide | `.opencode/.issues/AGENTS.md` §Relationship to Remote Issue Tracker | read 2026-12-17 (injected + file read); basis for R-6 |
| Sync and tool boundary facts | CLI references | `.opencode/skills/issues/references/local-issues-cli.md`; `.opencode/skills/issues/references/sync-mirroring.md` | read 2026-12-17 ("never read or map tracker ticket state"; no-remote-API boundary) |
| tests-v2 harness capabilities | harness spec | `.opencode/tests-v2/AGENTS.md` §5, §6a, §12, §10.7 | read/injected 2026-12-17 |
| Search-before-filing sweeps | store + tracker sweeps | `local-issues search` ("read all comments", "ignore comments"); `gh issue list --search` ("comments before acting", "read remote comments", "online comments"), 2026-12-17 | executed this session; hits are adjacent-different classes (2803 remote-body currency, 2761 comment-gate posting regression, 2351/2130 067 condensation, 585 comment noise, 1519/1497/1477 issue-review description compliance) — none covers this requirement class |
| Floor authorization vocabulary | floor | `.opencode/floor.md` (injected) | in context; basis for the unchanged-authorization boundary in R-5 |
| Spec structure standards | reference | `.opencode/skills/spec/references/spec-structure-standards.md` | read 2026-12-17; this artifact's layout |

## Cost Frame

- **SC-1/SC-2** — one tier-2 behavioral run (minutes to tens of minutes with container provisioning) plus one bounded clean-room evaluation. Skip cost: the deck rule ships unverified against runtime behavior — a wording defect that fails to bind on the operative path ships the exact regression forward.
- **SC-3** — one two-segment run + evaluation. Skip cost: the staleness half — the comment-added-while-working case the report describes — ships unverified.
- **SC-4/SC-5** — content reads, minutes. Skip cost: a mandate in the wrong surface, or one contradicting the store guide, ships live.
- **SC-6** — one scoped diff read. Skip cost: silent regression of the preserved write-side machinery (split-brain/comment-gate class) ships unobserved.

## Edge Cases

| Condition | Expected behavior | Resolution |
|-----------|-------------------|------------|
| Tracker unreachable at a pre-action or re-check moment (this workspace's session-init currently reports both stores' divergence checks unreachable) | The attempted read and its failure are recorded in the session; the record's divergence state is surfaced per the session-init posture; the agent does not treat its last-known set as current for a significant action | Stated in the amended passage (SC-4's instrument verifies its inclusion); a persistent outage blocking the work follows the deck's existing report-with-evidence posture |
| A comment requests a change on a delivered or approved record | Routes through the delivered-record gate's naming authority — revision of the delivered artifact proceeds only under the developer's explicit naming of that record; a bar is stated with its ground, never silent | R-4's bar-grounded clause; the existing gate stands unchanged (R-5) |
| A comment from a non-stakeholder author (bot, another agent) or a duplicate/spam comment | The set is read whole; each comment routes by content under the existing correspondence/authorization rules; no new author-filter class is created here | R-4's route-by-existing-rules wording; out-of-scope boundary |
| The request conflicts with an open record's approved spec content | The request is input to the artifact: the agent revises in place per the existing revision rules and reports — never silently ignores; a content conflict above the agent's scope surfaces openly to the developer | R-4; the floor's "stated desired end state is input to the current stage's artifact" rule |
| Comments live on a linked/sub-issue record the session is about to act on | The duty binds per acted-on record: acting on the linked record triggers that record's own read; no transitive sweep across the link graph | R-1's per-record binding ("first action on a ticket record") |
| The record's online comment set is empty | The read completes with the empty-set fact recorded (zero-count evidence satisfies R-3) | R-3's count/summary form covers the empty case |

## Completion gate

Every success criterion in the table passes before the deliverable is complete: one criterion failing holds the deliverable incomplete, and partial implementation is not permitted.

---

🤖 OpenCode (ollama-cloud/glm-5.3-flash)
