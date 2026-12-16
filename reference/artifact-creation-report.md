<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, .opencode#2843; restores the pre-rip completion-core §4 report format for the four named creation moments (.opencode#2490 replacement deleted it, 6dbac1aed/2026-10-04); byline form resolves through [the attribution reference](attribution.md) -->

# Artifact-creation report

At each artifact-creation moment — the creation of a feature branch, a pull
request, a spec, or a plan — the agent's chat message announcing the creation
to the developer carries, in this order:

1. **Executive summary** — 1–2 sentences naming what was created and its
   impact. First element of the message.
2. **Review link where one exists** — the link the reviewing developer needs:
   - feature branch: the repository's branch URL;
   - pull request: the PR's URL;
   - spec or plan: the issue-store record URL for the artifact's record
     (the `local-issues url` form for the store record).
   An artifact with no natural URL carries the closest existing anchor per the
   list above; when none exists, the summary stands alone. In a multi-creation
   cycle (several artifacts announced in one message), each artifact carries
   its summary and link; the byline closes the message once.
3. **Status byline, as the last element** — the byline in the byline
   contract's form, its status resolved through the existing status/icon
   table, never invented ad hoc.

## Chat-only boundary

This duty governs chat messages to the developer only. It adds no content
requirement to any artifact surface — comments, issue bodies, PR bodies,
artifact prose, and validation records keep their existing contracts.

The report's presence and quality are a reader's check against the session's
own chat record — no script, gate, or validator enforces it.

The byline contract, the status/icon table, and the byline's forms live in
[the attribution reference](attribution.md) — this reference restates nothing
of them.
