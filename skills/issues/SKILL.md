---
name: issues
description: "Load when creating, reading, updating, commenting on, linking, or closing any issue — local .issues/ stores, GitHub, or GitBucket, and before asserting or being asked about the state of tracked work (has work started / completed / what is next: rule 10's operative-truth check runs a real-state check before the claim). Covers qualified issue names, platform routing via the authenticated CLIs, the local-issues tool, the comment gate (a remote comment is posted only when the correspondence card's channel rule qualifies it as a stakeholder notice, evaluated before the agent commits to posting), and comment currency (rule 9): read a record's remote comment set before acting on the record."
license: MIT
provenance: AI-authored, .opencode#2490; tooling contract consolidated per .opencode#2543; .opencode#2382; recomposition protocol, .opencode#2661; search-before-filing mandate in §5 work-entry conversion, .opencode#2756; post-create reconciliation route, .opencode#2331; delivered-target naming gate + reopen authority, .opencode#2797; bare-number root binding (developer-supplied) in §1, .opencode#2824; comment currency, .opencode#2850
---

<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, .opencode#2490; .opencode#2543; .opencode#2561 verified-resolved closure; ticket-state hygiene, .opencode#2563; mirror-repair + pointer check, .opencode#2597; local/remote boundary + §7 routing correction, .opencode#2382; recomposition protocol, .opencode#2661; self-triggering triage, .opencode#2699; self-firing evidence trigger + ticket-status semantics, .opencode#2702; work-entry conversion triage outcome, .opencode#2707; interrupted-sync remediate-on-discovery trigger (reported-with-commands-and-waited regression, 2026-11-12), .opencode#2731; search-before-filing mandate in work-entry conversion, .opencode#2756; pre-triage freshness gate, .opencode#2764; store-mount state-defect repair-on-discovery trigger, .opencode#2781; post-create reconciliation route, .opencode#2331; provisioning setup contract + forge-facing bad-setup repair trigger, .opencode#2792; delivered-target naming gate + reopen authority, .opencode#2797; remote-body conformance trigger in §7, .opencode#2803; bare-number root binding (developer-supplied) in §1, .opencode#2824 -->

# issues — issue operations

1. **Routing.** Local stores go through `.opencode/tools/local-issues` with
   qualified names (`repo#N`) on every command that takes a number — bare
   numbers are rejected; remote operations go through the platform CLI
   (`gh` / `gb`) — authenticated tools, never raw API scripts. The script's
   `--help` is the flag-level source of truth; the CLI mechanics are Read
   [the local-issues CLI reference](references/local-issues-cli.md), and the
   sync mechanics are Read
   [the local-issues sync and worktree mechanics](references/sync-mirroring.md).
   **Bare-number root binding (developer-supplied):** a bare `#NNN` issue
   reference supplied by the developer binds to the session's `project_root`
   repository — the agent resolves that entry against the root repo's local
   issue store when the store exists and holds a record for that number
   (invoking the tool with the root-qualified form), and against the root
   repo's remote tracker through the §7 mirror-repair machinery when the
   root store has no local record for that number. A developer-supplied bare
   `#NNN` is never routed to a submodule's store on the deck's own
   initiative; a not-found answer on the root surfaces is reported as an
   answer — never re-routed to sibling stores and never halted as ambiguity.
   The tool's qualified-only interface stays the backstop: agent-derived
   references stay qualified, and a bare-number argument still rejects with
   the qualifier list. **Pull-only repositories
   (#2667):** a repository the tool classifies pull-only (its effective
   origin is `http`/`https`) holds no local issue store; the local store's
   operations never target it, and its issues are read and written through
   the platform CLI against its own tracker.
2. **Creation.** Tracker existence is fact-decidable from the
   session-init routing table (per-repo platform + writability), never
   determined by listing remote or local issues. Remote first: when the store has a remote tracker, file the
   remote issue to reserve the number before any local folder setup — every
   issue type; the local `{N}/` mirror follows, its `remote_url` field
   written locally via `update --remote-url` (a local-store write — see §1's
   boundary; the remote body itself is edited through the platform CLI).
   After every remote filing into a synced store, advance `.counter` to
   max(counter, filed number) as post-filing store maintenance; if it has
   drifted behind the store's highest `{N}/`, advance it to that number —
   the counter is reserve-state hygiene (the remoteless-selection semantics
   unchanged), never a number-selection input.
   Remoteless stores pick the next free number in that repo's own namespace.
   The local-artifacts pointer written into the remote body must resolve to
   the actual local folder at write time — an unresolvable pointer is a flow
   defect to fix in the same action through the reconciliation route below,
   not a formatting choice.
   **Post-create reconciliation route (.opencode#2331):** a filed remote
   body's correction — both an unresolvable artifacts-pointer correction and
   a post-filing spec-body reconciliation — is reconciled in place: the
   platform's native in-place issue-body edit (`gh issue edit` on GitHub;
   `gb issue edit --body` on GitBucket, whose web-fallback mechanics the
   gb-cli card's body-route docs carry), never through comments. One
   in-place body edit carries the correction; corrections routed to tracker
   comments split the spec across the body and the comments — prohibited;
   §3's comment gate governs the class.
   The remote body follows Read
   [the remote body format](../spec/references/remote-body-format.md)
   — sizing doctrine, required sections, and the closing blockquoted
   artifacts link, reconciled on every remote-body edit; the full
   spec and artifacts live locally and stay local-authoritative. Title states the work; labels describe
   pipeline state. Never derive the number by listing remote issues and never
   hand-create the `{N}/` folder — register it via
   `local-issues create --number repo#N`.
3. **Comment gate.** The gate defers to Read
   [the channel rule](../correspondence/SKILL.md):
   a remote comment is posted only when the channel rule qualifies the
   content as a stakeholder notice, and the gate is evaluated only by the
   agent, before the agent commits to posting — posting is not the default
   outcome. Spec and plan corrections always edit the artifact in place —
   never route to comments. The read-side counterpart of this gate is the
   comment-currency duty in §9: read a record's remote comment set before
   acting on the record.
4. **Relationships.** Link sub-issues to parents; the hierarchy carries the
   authorization cascade and closure order.

   **Recomposition protocol** — when a validation loop's structural
   re-evaluation (the sibling loop rule `.opencode#2660` carries) resolves an
   artifact to recomposition, its **Recompose** outcome, the agent running
   that loop performs the split:

   - **Parts.** One issue per part artifact; each part is registered as a
     sub-issue of the recomposed issue via the `local-issues` tool's `link`
     command. Each part's spec reads standalone under the spec card's own
     discipline and records its side of the seams the umbrella names.
   - **Umbrella.** The recomposed issue's spec becomes the umbrella: it
     records the parts, the seams between them (the shared conventions,
     interfaces, and ordering constraints a part builds on), and the
     re-evaluation's grounds; the redistributed content is deleted from it
     in the same action that records the recomposition — no
     superseded-content pointers remain.
   - **Authorization void.** Implementation or PR authorization carried for
     the pre-split scope is void at recomposition and does not authorize the
     parts; work already delivered under a then-valid authorization stays
     delivered; the parts' further implementation and PR work proceeds only
     under the authorization the developer states after the notification. A
     recomposition reached during the spec phase — before any implementation
     or PR authorization exists — has nothing to void, and the notification
     still applies. The work card's authorization check carries the same
     void.
   - **Notification.** The developer is notified at split time by a
     stakeholder comment on the recomposed issue per §3's comment gate,
     carrying the recomposed issue's and each part's issue and artifacts
     URLs plus the authorization consequence; chat reporting accompanies
     the comment and does not replace it.
   - **Review shape.** The parts' review shape follows the PR contract —
     Read [the git-workflow-pr card](../git-workflow-pr/SKILL.md): issues the
     developer authorizes together share one branch and one PR carrying one
     squashed commit per part; a part never opens its own branch or PR
     outside the authorization scope that names it. This protocol states no
     second PR rule.
   - **Closure order.** Each part closes by its own delivered work or triage
     verdict (§5); the recomposed issue closes only after every part has
     closed, as a verdict-backed closure whose record states the
     redistribution — the pre-split scope was superseded by the parts. This
     is the closure order the hierarchy sentence above carries.
   - **No thresholds.** The protocol states no part count and no size
     threshold: which parts an over-fat artifact decomposes into, and when,
     is the loop rule's structural re-evaluation's judgment; this protocol
     governs the split's mechanics, recording, authorization, notification,
     review shape, and closure.
 5. **Closure.** Ticket-status semantics: `open` marks a ticket with pending
    work; `closed` marks a ticket with none. The `needs-approval` label marks
    content awaiting developer approval and is removed on approval or
    supersession — a verified-complete deliverable never keeps it. Issue
    closure follows delivered work (post-merge cleanup), an
   evidence-backed verified-resolved/moot triage verdict, an evidence-backed
   routing-supersession triage verdict — when a triage (work-entry
   conversion, this section's own mechanism) routes the record's requirement
   into a governing spec whose recorded promotion path covers the fix and its
   verification instrument, the routed record closes at routing on that
   verdict — or explicit developer instruction — never closure to tidy up.
   The routing-supersession verdict records its dated grounds on the store
   record at closure time — the sighting's date and source, the routing
   decision, and the governing spec's identity — and applies the tracker's
   existing `superseded` label to the closed record (local record labels and
   the remote tracker twin, reconciled in the same closure workflow), so the
   closed record's
   citations remain resolvable and the closure is evidence-anchored, not a
   tidy-up; closure never deletes store content — the record's sighting,
   dated grounds, and routing decision survive closure intact. Closure by
   this verdict is a verdict-backed closure: reopening the closed record
   remains governed by §6's reopen authority and the existing verdict-backed
   closure rules, exactly as for the verified-resolved/moot classes. The triage path is
   self-triggering: when a ticket's deliverables are verifiably complete on
   dated evidence (executed instrument outputs matching the ticket's
   success-criteria outcomes) and the developer names that state or asks why
   the ticket remains open, the agent runs the evidence-backed triage and
   reconciles the tracker to the verdict in the same workflow — it does not
   re-explain the closure gate and wait. The same trigger is self-firing on
   the agent's own discovery: when a validation or audit session's executed
   evidence independently verifiably shows the ticket's deliverables
   complete on trunk — no pending work — the agent running that session
   records the verdict grounds and performs the same reconciliation (local
   state update and remote-tracker closure) in the same workflow, without
   waiting for the developer to name the state. The closure bar is executed
   evidence; closure to tidy up stays prohibited. A verdict-backed closure
   reconciles the remote tracker to the same closed state in the same
   workflow; the local store is authoritative (#2561).
   **Pre-triage freshness gate.** Every triage path in this card — closure
   triage and work-entry conversion alike, self-triggered or
   developer-directed — is preceded by a freshness sync before the triage
   verdict is rendered. The gate pulls every session-enumerated repo to its
   remote trunk tip — the target set is exactly session-init's enumerated
   repo set (root repo plus registered submodules, the `#2544` strict
   discovery), no more and no less — and runs `git submodule status` over
   the registered submodules, syncing each submodule checkout to its own
   remote trunk tip (the `#2563` ruling's definition of up to date — never a
   possibly-stale recorded pointer: syncing to the recorded pointer
   reproduces the bitrot the gate exists to remove). Where the pulled parent
   tip's registered gitlink differs from a submodule's remote trunk tip —
   the sanctioned pointer-drift state — the trunk-tip checkout governs the
   triage's reading and the drift is recorded in the verdict's grounds
   rather than resolved by the gate (pointer resolution rides with real
   parent-repo changes, outside the triage moment). A triage whose freshness
   sync fails (network or auth) is a cannot-continue state under the floor's
   existing report-with-evidence-and-halt rule. The verdict is rendered
   against the post-sync state, and the verdict's recorded grounds state
   that the freshness gate ran.
   **Work-entry conversion — the second triage outcome class.** When a
   triage verdict classifies a triaged bug report as actionable work, the
   triaging agent converts the report's record in place into the governing
   spec under the spec card's discipline: the original bug report is always
   converted into the only spec when the report warrants one spec, and into
   the first spec when it warrants more than one — new issues are filed by
   the agent only when the report warrants multiple specs, and the further
   specs are new issues linked to the converted record (the sub-issue
   hierarchy per §4). No separate spec issue is filed alongside the
   converted record. After conversion the record reads as the spec on every
   surface the record lives on — the local store record, when the
   repository holds an issue store, and the remote tracker, when the
   repository has one — each existing surface updated in place (title,
   labels, and body carrying the spec) and reconciled to each other in the
   same workflow; a remoteless store-holding repository (§2) updates its
   local record alone; a pull-only repository (§1 — no local issue store)
   operates on the remote tracker record alone, through the platform CLI.
   No bug report is left detached from the spec governing its work:
   re-triage and work requests land on the spec record, not on a stale
   pre-spec ticket. (.opencode#2707) The conversion inherits the spec
   card's search-before-filing mandate (.opencode#2756): before converting
   a report into a spec, the triaging agent searches the repository's local
   issue store and its linked remote tracker for a spec already covering
   the same requirement or behavior class, and on a match routes the
   report's requirement into that existing spec in place — amended or
   extended under the spec card's revision discipline, or this clause's
   conversion mechanics — instead of filing a new spec record when a match
   exists. When the conversion routes the requirement into the governing
   spec in place — the routed record being the bug-report record that
   carried the requirement — the routing-supersession closure fires: the
   converted record closes at routing under the routing-supersession
   verdict rather than parking open through the fixing spec's implementation
   window, provided the routing target is an open (not delivered or
   delivered-closed) record per the delivered-target naming gate below. The
   routing-supersession verdict is intent-decidable — the triage judgment
   decides whether the governing spec's promotion path genuinely covers the
   fix and its verification instrument; no script or token heuristic decides
   it — and it runs under the §5 pre-triage freshness gate, its recorded
   grounds stating that the freshness gate ran. The conversion's triage
   runs the §5 pre-triage freshness gate
   before rendering its verdict, and the conversion record's grounds state
   that the freshness gate ran.
   **Delivered-target naming gate (.opencode#2797).** When the
   search-before-filing match is a delivered or closed record — a ticket
   closed with delivered work, or an approved record awaiting closure — the
   requirement routes into that record in place (amended or extended under
   the spec card's revision discipline) only when the developer's statement
   names that record as the target; a requirement statement that does not
   name the delivered or closed record defaults to the creation flow (a new
   record), never to in-place revision of the delivered or closed record. A
   statement of desired change is never that naming, and an approval token
   does not substitute for it.
6. **Ticket-state hygiene.** A stale ticket state — the local store mirror's
   record diverging from the remote tracker's state — is corrected on
   discovery, reconciling both sides to the true state. The remote tracker
   anchors reality for changes made outside the local workflow (e.g. a
   remote-side closure the local mirror missed); the local-authoritative
   closure ruling (#2561) governs the closure workflow it drives. The two
   govern different moments and do not collide.
   **Reopen authority (.opencode#2797).** Reopening a delivered-closed
   ticket — and classifying work on it as pending — requires the
   developer's explicit naming of that ticket. The true-state correction
   above never treats an unapproved agent-authored revision as pending work
   on a delivered ticket, and no agent-owned "true state" judgment
   substitutes for that naming: ticket state is a hygiene fact, and a
   delivered or closed ticket's state moves only on delivered work, an
   evidence-backed triage verdict, or the developer's explicit instruction.
7. **Mirror-repair.** On discovery that a remote issue's local record is
   absent, or that the issue's local-artifacts pointer does not resolve to
   the local folder it names, repair instead of reporting: create the local
   record at the remote-assigned number via `local-issues create --number
   repo#N`, mirror the remote-tracked content into `{N}/`, and correct the
   remote body's pointer through the platform skill — Read
   [the gh-cli skill](../gh-cli/SKILL.md) or Read
   [the gb-cli skill](../gb-cli/SKILL.md) — per §1. **Identity anchor
   (.opencode#2769):** the remote-tracker-assigned number is the record's
   identity anchor; the just-created correct record is never deleted in
   favor of a stored phantom folder (a legacy counter-derived or otherwise
   misnumbered record), and a stored pointer naming a different folder is
   the defect to repair, never the precedent to follow. **Reconciliation
   disposition (.opencode#2769):** an already-diverged store (local folders
   or in-record pointers disagreeing with the tracker-assigned numbers)
   reconciles to the anchor: local folders and in-record pointers are
   renumbered to the tracker-assigned number via the existing `renumber`
   command, pointer corrections (remote body via §2's post-create
   reconciliation route — the in-place issue-body edit, `gh issue edit` /
   `gb issue edit --body`, never through comments; local
   cross-references) are performed in the same reconciliation workflow,
   alias-keeping is not the disposition, and a collision at the target
   number is resolved from the records' identities — never silently
   overwritten. **Interrupted-sync
   trigger (.opencode#2731):** the trigger list also names an `issues-data`
   worktree left mid-rebase or mid-merge by a failed `init`/`sync` — that
   state is repaired on discovery in the same workflow, never reported with
   remediation commands and waited on: complete or abort-then-reapply the
   rebase per the tool's remediation output, re-sync, and re-verify the
   store, reconciling to the remote tracker's truth where the aborted side
   carries divergent content. A repair that fails on evidenced tool error is
   a report-with-halt scoped to that store alone — the session's independent
   work continues unaffected; the halt is never a waiting state for the
   whole session's work. Boundary: local-issues commands manage only the local
   issues-data store — they never contact or update any remote issues-system
   API on any platform; `update --remote-url` writes the local store's
   `remote_url` field only and is never the mechanism for a remote-body
   correction. The repair is fact work performed on discovery — never a
   blocker or fail reason by itself. **Store-mount state-defect trigger (.opencode#2781):** defects in the `.issues/` worktree and branch state — a store-holding repository's index shadowing the `.issues/` mount (unmerged entries or staged adds over `.issues/` paths), interrupted mid-rebase/mid-merge state, store-branch divergence, stale worktree state — are repaired by the detecting agent on discovery, in the same workflow, with no developer gate; the interrupted-sync trigger's escalation posture governs, and report-and-wait on a repairable defect of these classes is itself a defect.
   The repair preserves data: the detecting agent untracks shadowed paths — store files are never deleted or overwritten — keeps corrections history-additive, keeps stash entries and store records, and removes store content only through the store's own tooling (`local-issues`).
   The disposition is recorded where the defect was found: pre-repair state, repair performed, post-repair git state plus store-integrity checks. **Forge-facing bad-setup trigger (.opencode#2792):** the trigger list also names the provisioning/setup defect class — the forge's default branch or the hook's derived trunk resolving to `issues-data` (an agent-created store-first provisioning defect: the store branch became the repo's only and therefore default branch), and the store's wedged push state (`push_failed` records with accumulated unpushed store commits, whether from the hook's misclassification or otherwise). Ownership: **the agent manages the issues-data branch** — this class is repaired by the detecting agent on discovery, in the same workflow, with no developer gate and never a report-and-wait. Repair: re-push the store branch to catch up the accumulated divergence (unblocked by the pre-push exemption, #2792 R-1) in every case; where the platform surface carries a dated-verified default-branch write route, also re-point the forge default to the primary trunk branch (GitHub: REST `PATCH /repos/{owner}/{repo}`, `default_branch` body parameter — docs-verified 2026-12-01; refresh trigger: before a repair relies on or extends this route after the stated verification date, re-verify the route against GitHub's current REST documentation, and a reliance without the re-verification states the verified date it relies on; on surfaces without a verified route, e.g. the carried GitBucket API reference, the completed repair records the residue — the forge default remains on the store branch, its blocking effect already removed by the exemption — in the disposition and reports it; the platform's human-capable route, never a capability assertion). Disposition: pre-repair state, repair performed, post-repair git state plus store-integrity checks. A repair failing on evidenced tool error is a report-with-halt scoped to that store alone, matching this section's existing repair-failure posture. The repair never bypasses the pre-push trunk-protection hook (or any structural protection) to push a trunk branch — restoring a removed primary branch on the forge is likewise prohibited (trunk changes land only through PRs merged by humans); on surfaces without a verified write route the completed repair records the residue — the forge default state and any missing primary-branch ref alike — in the disposition and reports it. **Registration-on-demand:**
   work targeting an issue — spec creation, plan, implementation, or an
   audit dispatch — whose local record is absent begins by registering the
   record at the remote-assigned number (`create --number repo#N`), before
   any other store work on that issue; the store then carries the work's
   artifacts per the store's workspace guide. This rule governs a record's
   absence;
   ticket-state hygiene (§6) governs state divergence for an existing record.
   **Remote-body conformance trigger (.opencode#2803):** the trigger list
   also names a ticket's remote body — when a session opens or reads a
   remote body and the body is non-conforming to
   Read [the remote body format](../spec/references/remote-body-format.md)
   (required sections, sizing doctrine, the artifacts blockquote, the
   byline and attribution conformance), or diverged from the record's
   local-authoritative content (`{issues_prefix}{N}/` artifacts), the
   reading session repairs it on discovery, in the same workflow, under
   this section's repair posture — the in-place body edit via §2's
   post-create reconciliation route, never comments — treating the finding
   with record-defect severity, never reporting the finding and waiting.
   Divergence reconciles toward the local-authoritative content, never
   away from it; the trigger's repair-failure posture matches this
   section's existing report-with-halt scoped to that store alone.
   **Artifact-content-defect trigger (.opencode#2755):** the trigger list
   also names record-content defects that the store's own validator
   (`local-issues validate-yaml`) names in a store-holding repo — invalid-YAML
   artifacts, malformed frontmatter, schema violations, the validator's whole
   named taxonomy. That state is repaired on discovery in the same workflow
   (agent-owned store maintenance) — the discovering session never reports
   the validator's findings to the developer and waits, and the store never
   stays knowingly defective across sessions. The emission-side half of this
   trigger is the spec card's validation-record contract guidance — prose
   scalars carrying embedded `key:`-pattern text are emitted quoted or folded
   (Read [the validation-standards reference](../spec/references/validation-standards.md))
   — so a session emitting validation records does not create the next
   finding.
   The class additionally names the spec-staleness class: a spec artifact
   whose operative provision diverges from the known operative truth of the
   work the artifact governs — including a mid-implementation behavior delta
   recorded outside the artifact — is a record-content defect, repaired on
   discovery in the same workflow, in place, never reported-and-waited; the
   repair restores consistency with the operative truth the delivered work
   itself established, while a new or changed operative requirement on a
   delivered record keeps the delivered-record gate's naming authority — the
   repair class never bypasses that gate. The class's mechanics are the spec
   card's operative-truth amendment duty
   (Read [the spec skill](../spec/SKILL.md)) —
   this class names and routes the defect; it restates no mechanics.
   Repair procedure: mechanical content repairs — the validator's
   whole named taxonomy, not a syntax-only subset — dispatch per file to a
   sub-agent under the dispatch-scope doctrine; each repair preserves the
   record's content byte-exactly except the defect itself (syntax-only
   rewrites — quoted or folded scalars, separator removal, shape dedent —
   each asserted against the pre-repair captured text); the discovering
   session — never the repair sub-agent alone — re-verifies the full store
   sweep clean (`validate-yaml` exit 0) at the store's synced HEAD and
   records the repair disposition with the work that discovered the
   findings. A repair that fails on evidenced tool error is a
   report-with-halt scoped to that store alone, matching this section's
   existing repair-failure posture.
   Sweep completeness: before repairing, the discovering session counts the
   validator's full output and verifies the count — a sampled or
   tail-truncated view of the findings is never the repair dispatch's
   premise; the re-verification after repair likewise runs against the
   full sweep, not a sample.
   The proactive, check-on-touch counterpart of this on-discovery class
   (staleness, deprecated surface, superseded practice, dead references) is
   Read [the standing bitrot-check duty](../../guidelines/bitrot-check-duty.md).
8. **Email actions.** Mid-flow email work — drafting, sending, or mailbox
   checks — dispatches to the `email-ops` subagent, which holds the gmail
   tool permissions; the flow itself never calls gmail tools directly.
9. **Comment currency (.opencode#2850).** Before a session's first action on
   a ticket record — an operation that advances, edits, audits, comments on,
   or closes the record or its artifacts, of any record class (spec, plan,
   bug, artifact filing, closure) — the session reads that record's comment
   set from the remote tracker through the platform CLI (`gh` on GitHub, `gb`
   on GitBucket), regardless of the local mirror's contents. Acting on a
   record whose comment set the session has not yet read is a MUST NOT.
   Passive reading of a record with no subsequent operation advancing it is
   exempt. **Staleness re-check:** before a significant later action on a
   record the session has already read — a stage-boundary crossing, a
   handoff, resumption in a fresh session or after work continued elsewhere,
   or closure — the agent re-checks that record's remote comment set for
   comments added since its last read. **Evidence:** a comment-currency read
   produces session-checkable evidence — a citation, count, or summary in
   author/timestamp form; an empty set is stated as the zero-count fact —
   sufficient for a reviewing session to verify the read happened and
   covered the current set. **Incorporation:** a requested change found in a
   record's comment set routes to the owning artifact's revision discipline —
   spec and plan corrections amend the artifact in place under the spec
   card's existing revision rules; comments stay signals carrying the request
   and never become content or a reconciliation surface; where an existing
   rule bars incorporation (for example the delivered-record gate's naming
   authority, or a request outside the record's scope), the ground is stated
   and the request is not silently dropped. **Composition with No read-back:**
   comment-currency reads consume the live remote comment set as input for
   action currency and incorporation; a tracker comment remains never an
   answer, never an authorization, and never a content or record carrier
   (the correspondence card's No read-back clause stands unchanged); durable
   outcomes land in the owning artifact and the store. **Unchanged surfaces:**
   §3's comment gate, the post-create in-place-edit reconciliation route,
   the spec card's self-containment rule, the local store's authority for
   record content, the `local-issues` tool (including its no-remote-API
   boundary and read-family behavior) stand unchanged by this rule.
   **Tracker unreachable:** when the attempted read fails (network or auth),
   the attempt and its failure are recorded in the session; the agent does
   not treat its last-known set as current for a significant action, and a
   persistent outage blocking the work follows the deck's
   report-with-evidence-and-halt posture.

10. **Operative-truth check on project-state claims.** Before a session
   asserts a project-state claim — that named work has or has not started,
   completed, or is "next" in a tracked pipeline (roadmaps, milestone tables,
   per-issue `status:` fields, release plans) — the session runs at least one
   operative-truth check against real state (git history, source or directory
   inspection, build output) and either corroborates the tracked metadata or
   reports the divergence. Tracked metadata (`status:` fields, roadmap
   tables) is an input to that check, never the claim itself — a stale
   `status:` field is not session ground truth. The check binds to
   project-state claims only: it governs the work-state narrative class, not
   every factual sentence an output carries, and it adds nothing to the
   record-scoped operative-truth duties this card's §7 and the spec card's
   rule 6 already own.

## local-issues operating contract

- **Tool path:** `.opencode/tools/local-issues` — run it directly
  (`./.opencode/tools/local-issues <command> [flags]`). First mutation
  auto-initializes the `.issues/` orphan-branch worktree in a store-holding
  repository — the workspace root unconditionally; a child repository only
  when the issue store already exists on it: its origin carries a
  live-verified `issues-data` ref, or local store evidence (`.issues/`
  worktree or local branch) exists. A child with neither evidence is a
  non-host: it receives no store from any passive path, mutations naming
  it are refused, and provisioning goes through the explicit opt-in
  (`init --adopt <child>`); a pull-only
  repository carries no store and never receives one (#2667).
- **Provisioning setup contract (.opencode#2792):** when provisioning
  creates the store's `issues-data` branch — workspace-root unconditional
  establishment, `init --adopt` establishment push, or the first
  store-branch push — in a repository whose primary trunk branch does not
  yet exist as a pushed branch, the workflow pushes the repository's primary
  trunk branch (deck convention `main`; otherwise the repo's existing trunk
  name) as the FIRST pushed branch, before any store-branch push. The
  forge's default branch follows the first-pushed branch, so it never
  resolves to `issues-data` at provisioning end (verified on both forge
  surfaces the deck operates — GitHub live evidence 2026-11-30, GitBucket
  harness probe 2026-12-01; evidence on the `.opencode#2792` record).
  Establishment
  is push-ordering: it uses no forge-settings write. Executed agent-owned;
  the `local-issues` tool remains unchanged and keeps its loud-report
  posture when it meets the wedge state.
- **Invocation:** every number argument uses the qualified `repo#N` form;
  bare numbers exit with the available-qualifier list.
- **Session start:** `init` (bootstrap worktrees + pull remote `issues-data`
  for all repos), then `sync` (commit + pull-rebase + push) for bidirectional
  currency.
- **Fail-fatal worktree:** if worktree establishment fails, the tool exits
  non-zero with a remediation command — never continue in plain-file mode.
  The remediation command is agent-executed on discovery, in the same
  workflow — the repair is agent-owned store maintenance (issues card §7),
  never a developer-token wait (.opencode#2731).
- **Mutation commands** (`create`, `update`, `comment`, `close`, `delete`,
  `link`, `renumber`) auto-commit and auto-push to the `issues-data` branch.
- **Local-only registration warning (`.opencode#2723`):** `create` on a
  store-host whose origin resolves to a live remote tracker (host
  `github.com`, or a host-mapped GitBucket base per the committed
  host-maps conf) prints a stderr warning at creation time — naming the
  issues card §2 creation rule (remote-first reservation; never derive the
  number by listing remote issues) and the number-space/visibility fork the
  local-only registration causes. The create proceeds: the warning surfaces
  the divergence, and `create --number` stays the sanctioned mirror-repair
  registration path (§7); the tool never contacts a remote issues-system
  API to verify the reservation.

