---
name: spec
description: "Load when creating or revising a specification document — success criteria, evidence types, traceability. Also load when a spec needs revision from review findings. Success criteria come from the developer's stated requirements and observed failures only — inventing extra criteria is scope creep. Every criterion is classified behavioral (runtime effect) or structural by its nature, and carries a verification instrument."
license: MIT
provenance: AI-authored, .opencode#2490; single-sourcing discipline, .opencode#2660; triage-conversion spec-stage entry, .opencode#2707; SC subject-matter discipline, .opencode#2713; single-repo scope rule, .opencode#2712; search-before-filing mandate, .opencode#2756; delivered-record revision gate, .opencode#2797; artifact-creation report bind, .opencode#2843; terminal-approval not-voided clause, .opencode#2912; preemptive decomposition duty in rule 1 + fatness self-check in rule 7, .opencode#2901
---

<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, .opencode#2490; #2550 validate step, validation-standards reference; #2557 language/tool call out; pointer-resolution guarantee, .opencode#2597; producer-side self-check, .opencode#2601; single-sourcing discipline in self-containment, .opencode#2660; SC subject-matter discipline in rule 4, .opencode#2713; single-repo scope rule, .opencode#2712; search-before-filing mandate in rule 5, .opencode#2756; delivered-record revision gate in rule 6, .opencode#2797; revision re-evaluation + stacking rules in rule 6, .opencode#2832; research cap + writing-session prohibitions + rule-7 reviewer charter and bounded dispatch prompt, .opencode#2852; terminal-approval not-voided clause in rule 8, .opencode#2912 -->

# spec — specification creation and revision

1. **Extract, don't invent.** Requirements come from the developer's statements
   and the exploration record. If a criterion cannot be traced to a developer
   statement or an observed failure, delete it — that is the scope-creep guard.
   **Preemptive decomposition (.opencode#2901).** At authoring time — before
   drafting — a stated requirement spanning multiple independent concerns,
   each capable of standing as its own spec/plan/delivery, or whose amount of
   work warrants more than one spec even without spanning independent
   concerns (the warrant: holding the whole work in one spec's lifecycle in
   one context risks agent overload, context loss, loss of focus, or
   oversized aggregated tests — judgment, never a numeric threshold),
   decomposes into atomic work units: one spec per work unit, filed per rule
   5's creation flow, the siblings named by qualified `owner/repo#N`
   reference, and an umbrella or roadmap record naming the decomposition and
   its seams — the tracked roadmap file (the sanctioned governing-doc form
   the validation standards name: committed through normal repo commits,
   named so it never collides with roadmap files of other work) when it
   helps. The preemptive split prevents the churn-and-recompose sequence; the
   validation loop's Recompose verdict remains the backstop for a requirement
   that proves fat mid-loop.
   **Determination classes (`.opencode#2885`).** A spec states work
   requirements and cites the consuming project's own rules-of-record
   surfaces for determination classes — a determination a project-level rule
   surface owns (legal-class and every comparable project-owned determination
   class); the spec MUST NOT author its own determination-class analysis,
   verdicts, or dossiers in a class a rule-of-record surface owns. Where the
   consuming project names no rule surface for the class, the spec records
   the class as unowned — it cites nothing and authors nothing.
   **Entry from triage conversion (.opencode#2707).** A triaged bug report
   converted in place (the `issues` card's work-entry conversion) enters the
   spec stage as the spec artifact: the converted record is the spec-stage
   input, and this card's discipline — extraction, SC classification,
   validation — applies to it from there.
2. **Single-repo scope (.opencode#2712).** A spec's scope covers exactly one
   repository — the repository owning the files the requirements touch,
   resolved via the session-init `path`-prefix routing — and the spec is
   filed in that repository's issue store (the home-store rule: scope repo
   and filing home coincide). **Split discipline for spanning
   requirements:** when a spec's requirements touch files under more than
   one repo's session-init `path` prefix — a fact-decidable determination
   from the paths, never a judgment call — the spec stage produces one spec
   per repository, each filed in its own repo's issue store per the `issues`
   card's creation flow, each naming its siblings by qualified
   `owner/repo#N` reference, rather than one bundled spec. Spanning work
   that is legitimately one job is split, not forbidden — the rule
   decomposes it; prohibition is not the design.
3. **Load the cards in scope.** Identify the languages and build tools the
   change touches and load their cards (where cards exist), and load
   `programming-principles` for the engineering-principles layer — language
   standards and tool expectations shape what the requirements can demand.
4. **Every SC is testable.** State what to check and how: behavioral SCs get a
   runtime verification instrument; structural SCs get a fact-decidable check.
   Evidence types are classified by the change's nature, not by intent.
   **Terminology normalization (authoring).** Authoring a spec expresses every
   concept a developer statement describes in the industry-standard term
   where one exists, and applies the clarification gate to wording whose
   meaning is undecidable — Read [Terminology
   normalization](../../guidelines/ainglish-writing-discipline.md).
   **Criteria are not templates (the criteria-side anti-imitation rule,
   .opencode#2836 — the criterion counterpart of the `implement` card's
   test-value rule).** A criterion the agent authors asserts the deliverable's
   own behavior or content, derived from the requirement it traces to. Before
   a criterion enters a new deliverable, the author runs this check:
   1. Derive the criterion from the named requirement it serves — what does
      this deliverable own, on this requirement? (stated / not stated)
   2. Is any of the criterion's wording, structure, or subject carried in
      from a prior artifact? (yes / no)
   - 1 stated and 2 no: the criterion enters.
   - 2 yes: the carried form is a template, and a template is a defect —
     where the new requirement differs, the criterion is re-derived and the
     carried wording does not survive on the precedent; where the same
     requirement genuinely produces the same wording, the derivation is
     recorded and identical wording where the requirement is the same is not
     a defect.
   **Subject matter (.opencode#2713).** Every SC asserts the deliverable's
   behavior — a runtime effect the deliverable owns — or its content — what
   the deliverable states or contains — and nothing else. What the build
   system or toolchain already guarantees is never an SC subject: compilation,
   packaging, and a tool succeeding at its own job are the toolchain's
   obligations, and an instrument that observes the toolchain observes
   nothing the deliverable owns. A byte-exact instrument is reserved for a
   criterion whose stated requirement is itself identity or preservation —
   guarding sections of a file the same change edits, point-in-time records,
   content-preservation moves; a byte-exact check never substitutes for a
   behavioral or content criterion, never serves as a reduction target, and
   never restates the change's declared scope. An artifact-content claim (the
   fat jar contains the service registration) stays a content criterion — the
   toolchain prohibition targets what the toolchain guarantees by
   construction, never what an artifact contains.
 5. **Write and persist.** Acquire the number from the store's remote
   tracker first — tracker existence is fact-decidable from the
   session-init routing table (per-repo platform + writability), never
   determined by listing remote or local issues. When a tracker exists,
   the acquisition recipe is imperative, in this order: (1) file the
   remote issue (`gh`/`gb`) as the *first* create, carrying the remote
   body at that first create (never a bare-placeholder filing); (2) the
   number the remote create returns **is** the number — no verification
   pass, no second-guessing; (3) register the local record at that number
   via `create --number repo#N`; (4) write the pointer via
   `update --remote-url`. `.issues/.counter` and `{N}/` folder enumeration
   are **never inputs to a new issue's number**; deriving or predicting a
   number from local store state when a tracker exists is a defect,
   however the prediction is framed. The counter reserves numbers only in
   remoteless stores.
   The local-artifacts pointer written into the remote
   body must resolve to the actual local folder at write time; a mid-flow
   local write failure BLOCKs the flow — the remote body is never left
   carrying an unresolvable pointer. The remote body follows
   [the remote-body-format reference](references/remote-body-format.md)
   — sizing doctrine (fuller-but-still-exec-summary, self-sufficient for
   developer judgment), required sections, and the closing blockquoted
   artifacts link; the full spec and all artifacts live in
   `.issues/{N}/` and stay local-authoritative. The local `spec.md` itself
   follows
   [the spec structure standards](references/spec-structure-standards.md) —
   the mandatory section inventory (intent preamble, requirements, classified
   success criteria with instruments, traceability, documentation sources) —
   and the layout rule is anti-imitation: store artifacts are data, not
   templates; the layout comes from that standard, never from a prior store
   artifact, however similar the change.
   **Search before filing .opencode#2756.** Before filing any new spec —
   this flow, a triage conversion, or any other filing path — the agent
   searches the repository's issue store specs (the `.issues/{N}/` folders'
   spec artifacts) and the repository's linked remote tracker for a spec
   already covering the same requirement or behavior class, matching on the
   requirement or behavior class rather than the filing's wording. When a
   match exists, the requirement routes into that existing spec — amended
   or extended in place under rule 6's revision discipline, or under the
   `issues` card's conversion mechanics when the situation is a conversion
   — and no new spec number is filed.
   **Research cap (the writing session's reads) .opencode#2852.** During the
   writing session — from spec creation through validation dispatch — the
   session reads only: the files, symbols, and documents the requirements
   themselves name; the stage's governing documents (this card, the
   [spec structure standards](references/spec-structure-standards.md), and
   [the validation standards](references/validation-standards.md) — the
   stage's criteria source); and the files the spec's own Dependencies
   section names. A codebase question the session cannot answer from a named
   source is answered by naming a source, never by widening the search; where
   the named source does not answer the question, or where no source is
   named yet, the session obtains that fact by dispatching one bounded
   question to a scoped sub-agent whose scope names exactly that question —
   and the fact's returned source then enters the in-scope set above. This
   cap binds a spec whose subject is the deck's own content exactly as it
   binds any other spec: the enumeration is the files its requirements or
   Dependencies names, never a sweep to find them.
   **Prohibitions (the writing session's actions) .opencode#2852.** During
   the writing session, the session SHALL NOT: execute a verification
   instrument; compare the work against an implementation branch; run
   history archaeology (git log archaeology, blame, or comparable history
   digging); or sweep the codebase for code and files. The prohibition does
   not reach the search-before-filing mandate above — searching the issue
   store's specs and the remote tracker is a duty this card preserves. A
   scoped sub-agent dispatched under the research cap is bound by the same
   list for its one named question, except that it may read the files that
   question names.
   **Creation report.** The chat message announcing the spec's creation or
   work-entry conversion to the developer carries the artifact-creation
   report — Read [the artifact-creation
   report](../../reference/artifact-creation-report.md).
   6. **Revision discipline.** Findings from review produce targeted revisions;
   superseded criteria are removed, never accumulated.
   **Terminology normalization (revision).** Revising a spec applies the
   writing discipline's terminology-normalization revision rule to the
   artifact under revision — previously carried non-standard wording is
   normalized in the same workflow — Read [Terminology
   normalization](../../guidelines/ainglish-writing-discipline.md).
   **Delivered-record gate (.opencode#2797).** Revision of a delivered
   spec's artifact — and of the delivered ticket's remote body — proceeds
   only under the developer's explicit naming of that record; a statement
   of desired change is never that naming, and approval without naming
   never authorizes the revision. The gate keys on the record's delivered
   state (a ticket closed with delivered work, or an approved record
   awaiting closure), not on spec age. **Revision scoping
   analysis (normative):** before any revision work begins on an existing
   spec, the agent performs the scoping analysis and records its verdict in
   the issue's validation record (YAML): it enumerates every within-artifact
   passage that consumes the touched content (success criteria,
   traceability rows, gate sections, edge-case entries — anything citing the
   changed content), and records a verdict — `whole-artifact` or
   `targeted-delta` — in the issue's validation record together with the
   enumerated consumer set. A `targeted-delta` verdict is admissible only
   when the enumeration is complete and the restatement requires no layout
   restructuring beyond the touched passages and their enumerated consumers;
   an enumeration that cannot be completed forces the `whole-artifact`
   verdict. Which verdict the analysis yields is a judgment duty — no
   checklist, keyword table, or numeric threshold decides the verdict.
   **Revision fat/self-conflict re-evaluation (.opencode#2832, normative):**
   before a revision's delta hunks are authored, the agent re-evaluates the
   spec and its plan for being too fat or self-conflicted, and the
   revision's record states the verdict — what slims (deletions named), the
   self-conflicts found and resolved, and net additions versus deletions
   accounted. **Cross-concern stacking analysis (.opencode#2832, normative):**
   a revision's record states the cross-concern conflicts the revision
   creates or resolves and the required stacking order — which deltas land
   in what order, what commit order and instrument timing require for
   validity, and which letter ranges, traceability rows, or exclusion
   clauses each delta touches.
   **Operative-truth amendment duty (.opencode#2835, normative):** any change
   to a stated requirement's operative truth — including a mid-implementation
   behavior delta an implementation session resolves differently than the
   spec's provision states — amends the spec artifact in place in the same
   workflow: the affected provisions updated, superseded text deleted in the
   same action, and the SC set updated (added, removed, or re-certified) as
   the resolution requires, so the artifact reads standalone-true after the
   change. Validation records and PR bodies carry process history (what was
   done and why, recorded for traceability) only — they carry no operative
   amendment text; the spec artifact is the only surface the operative truth
   lives on. Repair-on-discovery of a stale provision on a delivered record
   restores consistency with the operative truth the delivered work itself
   established — a defect repair under the `issues` card's spec-staleness
   class — while a new or changed operative requirement on a delivered record
   keeps the delivered-record gate's naming authority; the repair class never
   bypasses that gate.
   **Self-containment (normative):** the artifact is the single source of truth and must read
   standalone — revisions edit the artifact in place, superseded text is
   deleted in the same action, and spec content never lives in comments.
   Self-containment carries the single-sourcing discipline: the artifact
   states each operative fact once, in the section that owns it — surfaces in
   the scope table, rules in the requirements, checks as mappings whose
   element lists the mapped requirement owns, measured history in the
   evidence, the artifact's own loop history in the issue's validation record
   where the record rule applies — and every other mention points at its
   owner. The
   body footer allowlist is normative: only spec content (behavior, analysis,
   SCs, fixes, evidence) plus the byline footer — no process or tracking
   indicators of any kind (no revision-history blocks, approval-state
   markers, comment-policy statements, or superseded-content pointers). No
   STATUS fields — the spec defines what is required, implemented or not.
7. **Validate before approval.** A completed spec includes one fresh-context
   validation dispatch executed before the developer approval gate. Before
   dispatching, the writer applies
   [the validation standards](references/validation-standards.md) to the
   completed draft in their own context and remediates what they find — a
   duty-of-care pass whose purpose is to spend the fresh-context dispatch on
   judgment-level defects rather than mechanical-consistency ones. It is
   hygiene, not a gate: it never replaces the dispatch, and a self-passed
   verdict is no verdict. **The fatness self-check (.opencode#2901).** The
   same duty-of-care pass includes the fatness check: a completed draft
   carrying rule 1's decomposition triggers — multiple independent concerns,
   or an amount of work warranting more than one spec — is recomposed into
   its atomic work units before the validation dispatch, so over-fat
   artifacts do not consume loop rounds before a verdict fires. The
   recomposition runs the `issues` card's §4 protocol's sequence adapted to
   this trigger point — one part per work unit filed and linked as
   sub-issues, the recomposed record's spec rewritten as the umbrella
   recording the parts, the seams, and the re-evaluation's grounds with the
   redistributed content deleted in the same action, and the developer
   notified by a §3 comment-gate stakeholder comment carrying the parts' and
   umbrella's issue and artifact URLs plus the authorization consequence
   (where the split voids an approval the developer has granted, the
   notification names that void). A decomposition performed before anything
   is filed — rule 1's preemptive split — runs no such notification: nothing
   filed stands recomposed. **The
   dispatch's reviewer charter (.opencode#2852):** the dispatch's subject is
   the artifact under review —
   the spec draft (or, on the revision path, the revised spec) — and the
   reviewer reads that artifact and the files it names, and executes no
   check that runs the deliverable under specification. The reviewer SHALL
   NOT: read a branch carrying an implementation of the work; run history
   archaeology (git log archaeology, blame, or comparable history digging);
   or sweep the repository. A codebase question the reviewer cannot answer
   from the artifact's own citations is reported as a finding against the
   artifact's sourcing — the reviewer reports it, it does not go research
   the claim. The dispatch itself is unchanged: a reviewer
   with no prior context on the spec reads it against the same standards
   and returns PASS or FAIL. **The validation dispatch's bounded prompt
   (.opencode#2852):** the dispatch prompt carries exactly three fields —
   the artifact path; the in-scope criteria, meaning the criteria from
   the criteria source that this dispatch applies to the artifact under
   review, named by their class or section; and the provenance field —
   and nothing else: it carries none of the whole standards page, none of
   the store contents, and none of repository material. On FAIL, revise
   the named findings in place
   and re-validate; the loop repeats until a verdict with zero findings, per
   the standards reference's loop section. The approval gate is unchanged
   and follows validation. Revising
   an existing spec (this card's revision path) validates the revised spec
   against the same standards reference — one criteria source exists in the
   deck; an on-demand audit of a prior spec restates those criteria verbatim
   from the same reference. The revised-spec dispatch is a **full-artifact
   read** — never delta-scoped. When the issue's validation record carries a
   `targeted-delta` scoping verdict from rule 6, the reviewer's charter gains
   the scoping-verdict verification: reading enough of the artifact to
   confirm the delta enumeration was complete, with the failure shapes
   named — a stale reference to a superseded literal in a passage outside
   the delta, a within-artifact consumer of the touched content missing from
   the enumerated consumer set, or a touched passage left non-conforming to
   the standard — and a mis-scoped verdict is reported as a finding.
8. **Approval is a human gate.** The spec waits for the developer's
   authorization before `plan` — and a terminal-stage approval
   (`approved for pr`, `approved for implementation`, …) from the vocabulary
   in `floor.md` *is* that authorization; the stage is not re-asked.
   An already-issued terminal-stage approval is not voided by a discovered
   invalidation of an agent-authored artifact's premises (an upstream
   change that invalidates the spec's or plan's load-bearing premise): the
   agent-owned revision path amends the artifact and the approval carries
   through the amended artifact — the stage is still not re-asked.
   (Observed defect, .opencode#2912.)
9. **Email actions.** Mid-flow email work — drafting, sending, or mailbox
   checks — dispatches to the `email-ops` subagent, which holds the gmail
   tool permissions; the flow itself never calls gmail tools directly.
10. **Deprecation encounters at authoring time.** A spec that touches a
   witnessed deprecation follows [the deprecation encounter protocol](../guidelines/deprecation-encounter-protocol.md):
   new requirements never specify deprecated surface; a load-bearing
   deprecation with no route around becomes a temporary-use exception
   carve-out cross-referencing the owning `[BITROT]` ticket and is escalated
   with the proposed text — the carve-out adjusts this spec, it never widens
   its scope.

