<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, .opencode#2622 (remediation of .opencode#2620); admission evidence: #2620 defect record, NewsRxUI#64 and ProcessFinishedNotify#36 owner verdicts, stranded-guide-verbiage finding; currency triggers + read-side repair classes + byline conformance, .opencode#2803; sectional-list currency with the negative-space structure amendments, .opencode#2829 -->

# remote-body-format — the remote issue body mandate

This reference defines what the remote issue body must contain. `spec`
and `issues` point here instead of carrying their own body-format rules;
the local store stays authoritative for full agent-ingest detail.

## Trigger rule

The body mandate binds to **every remote issue that has a matching
issues-data `{N}/` folder** in the repo's issue store, and to no remote
issue without one. Issues filed first gain the mandate at reconciliation,
when their folder comes to exist. The trigger is folder existence —
fact-decidable, no issue-type taxonomy.

## Sizing doctrine

The remote body is a **fuller but still exec summary-style** document —
self-sufficient, so a developer reading only the remote body can
understand and judge the spec or issue without opening the local store.
It is not a two-line pointer, and it is not a mirror of the local spec:
the full agent-ingest detail (exhaustive traceability, edge cases,
evidence) stays local-authoritative in `.issues/{N}/`.

## Universal minimum — every folder-backed filing

Every remote issue body backed by a `{N}/` folder carries:

1. **Problem** — what is wrong or missing and why it matters.
2. **Scope** — what the change requires.
3. **Requirements** — R-x SHALL statements, carrying the behavior-space
   negation enumeration the spec structure standard's §3 mandates at
   authoring time (must-not-happen and unchanged-behavior preservation
   named in the requirement set); the scope-space exclusions stay in Out
   of scope.
4. **Impact** — consumers, risk, blast radius.

## Spec-filing extension

Spec filings add, on top of the universal minimum:

1. **Success criteria** — each classified behavioral or structural and
   each carrying a verification instrument (a check an agent can run —
   never prose recall).
2. **Success-criteria table** — ID / criterion / class / instrument.
3. **Out of scope** — named exclusions.
4. **Approach** — the chosen design path.
5. **Plan-shaped sections — required once a plan exists**: Boundary
   exclusions, Items RED/GREEN (each with its Guard), Dependencies,
   Deferrals, Traceability, Documentation Sources, Enforcement Gate,
   Cost Frame, Edge Cases, Not Included. The section names track the plan
   structure standard's inventory, which owns each element's content; the
   plan validation standards' analysis-families section (the plan-side
   negative-space family) is validation machinery, never a remote-body
   section.

## Blockquote convention

Every folder-backed remote body closes with the blockquoted artifacts
link, present at filing and reconciled on every remote-body edit:

```
> Full spec and plan artifacts: <url>
```

- Build the URL with `local-issues url --number repo#N --artifacts`
  (emits `tree/issues-data/N/`). When the tool cannot produce it, derive
  the platform URL manually from the repo facts (ssh-to-https conversion
  of the origin, or the session-init repo table's url field) — the
  mandate never blocks on the tool.
- Adjacent to the closing blockquote, include the AI-facing
  relative-path artifacts pointer line naming the branch-relative `{N}/`
  directory of the `issues-data` branch — the path that resolves on the
  remote (the `tree/issues-data/{N}/` form the tool emits), never the
  `{issues_prefix}`-mounted working-tree path (same `{N}/` directory,
  mounted at `{issues_prefix}{N}/` inside a store checkout, where
  `{issues_prefix}` is the repo entry's `issues:` field).
- **No hardcoded file lists.** The remote body never enumerates the
  store's files — agents discover store content by globbing
  `{issues_prefix}{N}/` in a store checkout. This mounted form is the
  checkout-side discovery path only — it is **not** the remote-body
  pointer value, which is the branch-relative `{N}/` directory named in
  the bullet above. `{issues_prefix}` is the repo entry's `issues:`
  field, never a hardcoded value.

## Currency triggers (.opencode#2803)

- **Edit-side currency trigger.** A local artifact revision under an
  issue record that has a remote body — the record's `spec.md`, a
  `plan.md` artifact, or work-conversion content — reconciles that remote
  body in the **same workflow**, through the platform CLI's in-place body
  edit: the mechanics the `issues` card's post-create reconciliation
  route owns. Routing the correction through comments is prohibited. The
  binding is to the workflow's artifact state — where a validation loop
  revises an artifact across iterations, the loop reconciles from its
  final artifact content; intermediate reconciliations are permitted, not
  required. The trigger binds where a local-authoritative record exists.
- **Read-side repair classes.** When a session opens or reads a ticket's
  remote body and finds it (a) non-conforming to this mandate — required
  sections, sizing doctrine, the artifacts blockquote, or the byline
  conformance below — or (b) diverged from the record's
  local-authoritative content (`{issues_prefix}{N}/` artifacts), the
  reading session repairs it on discovery, in the same workflow, under
  the `issues` card's §7 repair posture, at record-defect severity —
  never reporting the finding and waiting. Divergence reconciles toward
  the local-authoritative content, never away from it.

## Byline and attribution conformance (.opencode#2803)

A remote body carries **no byline paragraph**. Agent attribution rides
the deck's footer-byline convention where the body allows it — not a
byline block in the body content. A malformed attribution form (a
`Byline: …` attribution lead-in, or equivalent) is a
validator-findings-class defect; its detection joins the read-side
repair classes above.

## Local `{N}/` record set

A folder-backed issue's store folder holds `spec.md` plus the
tool-managed record set — `issue.yaml`, `comments.yaml`, `links.yaml` —
and artifact subdirectories (plan, research, designs, audit as the work
produces them), consistent with the `local-issues-cli.md` store
semantics. `.issues/{N}/spec.md` remains the authoritative full spec;
the remote body is a structured summary of it.
