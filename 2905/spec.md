<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored; part 4 of the .opencode#2899 recomposition (umbrella .opencode#2899, 2026-12-29). -->

# Spec: Correspondence workspace provisioning — layout, setup, AGENTS.md amendment, starter files

## 1. Intent and Executive Summary

**Problem Statement.** The `/Correspondence/` workspace has no deck-owned
provisioning procedure: no layout definition, no setup triggers, no
starter-file delivery, no AGENTS.md discovery amendment, and no
protection against clobbering existing content.

**Root Cause / Motivation.** Correspondence is repo-specific (the
consuming root repo or an active tracked submodule) and tracked as
normal commits, but the deck never specified how the workspace comes
into existence.

**Approach Chosen.** Add the provisioning procedure to the
correspondence card's reference set and ship the two starter assets
(`AGENTS.md`, `README.md`) beside it: layout definition, setup triggers
(developer request or agent-determined workflow need), the starter-copy
step, the AGENTS.md amendment step, the no-clobber rule, the
normal-commit tracking rule, and the legacy-remediation provision.

**Alternatives Considered & Why Discarded.**
- *A deck-level shared workspace folder:* discarded — correspondence is
  repo-specific; the deck checkout is read-only in consuming repos.
- *An orphan-branch worktree like `.issues/`:* discarded — the developer
  specified ordinary tracked commits ("not a root non-tracked sub-repo").
- *Blanket provisioning across all repos:* discarded — as-needed only.

**Key Design Decisions.**
- *Setup on request or determined need:* never blanket. Tradeoff: repos
  without correspondence lack the folder until needed — uniformity
  sacrificed for minimal footprint.
- *AGENTS.md amendment by agent judgment:* the discoverable surface(s)
  are chosen per case. Tradeoff: the exact amended surface varies —
  determinism sacrificed for discovery.
- *Legacy remediation preserves content:* moving/renaming into the
  spec'ed layout, never deleting; work-level remediation routes through a
  spec. Tradeoff: existing structures are reshaped rather than left
  untouched — tidiness bought with a controlled transformation.

**User Intent / Original Prompt.** 2026-12-29, quoted verbatim: "top
level folder: /Correspondence sub folders: /Correspondence/inbox,
/Correspondence/drafts"; "the template and instructions (static data)
should be in .opencode/ and the deck should have instructions to setup
the root repo or tracked submodule (as appropriate) Correspondence
folder setup, with appropriate starter versions of AGENTS.md and
README.md"; "tracking as normal repo commits is expected"; "the
scaffolding should be setup on an as needed basis when requested by the
user"; "or the agent otherwise determines it is needed based on workflow
requirements"; "the scaffolding setup also needs to include a step to
update the root repo's AGENTS.md about the existence of the
/Correspondence folder when added."; "agent intelligence like I just
told you"; "The agent should be allowed to remediate legacy
Correspondence directory structures into the spec'ed form as needed
(with specs as appropriate)". Recomposition direction: "split the spec
up ... into proper atomic work units" — this part carries the
provisioning concern.

## 2. Not Included

- The template asset (part 1), drafting procedure (part 2), inbox
  default (part 3), channel integration (part 5) — each its own ticket.
- Consuming-repo workspace contents — runtime data, not deck content.
- Blanket provisioning across repositories.

## 3. Requirements

- **R-5.** The deck SHALL carry starter `AGENTS.md` and `README.md`
  assets for the workspace: the `AGENTS.md` states the agent's operating
  rules for the folder (the in/out rule of thumb, drafts never
  auto-send, placeholder-only identity, standards over examples,
  analysis becomes a spec only when work results, normal repo commits);
  the `README.md` states the human workflow (file mail into `inbox/`
  and inform the agent, review and send `drafts/` from a desktop mail
  client, adjust From/To before sending).
- **R-7.** The procedure SHALL define the workspace layout:
  `/Correspondence/` with `inbox/` and `drafts/`, in the consuming root
  repository or an active tracked submodule.
- **R-8.** The procedure SHALL define the workspace setup, executed when
  the developer requests it or when the agent determines the workflow
  requires it — an as-needed basis, never blanket scaffolding.
- **R-9.** The setup SHALL copy the starter `AGENTS.md` and `README.md`
  into the workspace and SHALL record the workspace's existence in the
  repository's `AGENTS.md`: the root repository's `AGENTS.md` when the
  workspace lives in the root repository; and, when the workspace lives
  in a submodule, the `AGENTS.md` surface(s) the agent judges best for
  discovery — the submodule's own, the root's, or both, always at least
  one discoverable surface. The `AGENTS.md` amendment SHALL add the
  workspace record without replacing the file's pre-existing content.
  When the workspace already holds a file bearing a starter's name, the
  setup SHALL NOT overwrite it and SHALL copy the starter content under
  a distinct, non-colliding name. When the target repository has no
  `AGENTS.md`, the setup SHALL create a minimal one recording the
  workspace.
- **R-10.** The setup SHALL NOT overwrite or delete existing files in
  the workspace or the repository — an existing `/Correspondence` tree
  is never clobbered.
- **R-11.** Workspace contents SHALL be tracked as normal repository
  commits. The deck SHALL prescribe no gitignore exemption, no worktree
  arrangement, and no special commit discipline for the workspace.
- **R-25.** The agent MAY remediate a legacy (pre-existing,
  non-conforming) Correspondence directory structure in the target
  repository into the spec'ed form when needed. Remediation SHALL
  preserve the existing correspondence content — moving or renaming
  into the spec'ed layout, never deleting — and a remediation
  constituting work SHALL route through the pipeline under a spec, as
  appropriate.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|---|---|---|---|
| SC-5 | The deck carries the starter `AGENTS.md` and `README.md`; the former states the operating rules (in/out rule of thumb, never auto-send, placeholder-only identity, standards over examples, analysis becomes a spec only when work results, normal commits), the latter the human workflow (file into `inbox/` and inform, review/send `drafts/`, adjust From/To before sending). | structural | Read both starter files; assert the named content sets are present. |
| SC-7 | The procedure defines the workspace layout `/Correspondence/` with `inbox/` and `drafts/` in the consuming root repository or an active tracked submodule. | structural | Read the procedure; assert the layout and the root/submodule target statement. |
| SC-8 | The procedure states the setup triggers: developer request, or agent-determined workflow need, as-needed — never blanket. | structural | Read the procedure; assert both triggers and the as-needed constraint. |
| SC-9 | Running the setup procedure against a root-repository fixture produces `/Correspondence/{inbox,drafts}`, the two starter files, a root `AGENTS.md` whose pre-existing content survives byte-intact with the workspace record added, and the workspace files tracked by the fixture repo's git; against a fixture whose repository has no `AGENTS.md`, the setup creates a minimal one so the workspace is discoverable either way. | behavioral | A tests-v2 behavioral scenario (or equivalent scripted check) executes the documented setup in a throwaway root-repository fixture whose root `AGENTS.md` is seeded with pre-existing content, and asserts the layout, the starter copies, the workspace record added to the root `AGENTS.md` with its pre-existing content byte-intact, and tracked status; a second fixture with no pre-existing `AGENTS.md` asserts that a minimal `AGENTS.md` recording the workspace exists afterward. |
| SC-10 | Re-running the setup against a fixture whose workspace already holds files overwrites nothing: the pre-existing files remain byte-identical — including a pre-existing workspace file bearing a starter's name, beside which the starter content lands under a distinct name. | behavioral | The fixture seeds a sentinel file and a pre-existing `/Correspondence/AGENTS.md` in the workspace; the setup runs; the sentinel's and the pre-existing `AGENTS.md`'s content hashes are unchanged, and the copied starter content exists under a filename distinct from the pre-existing one. |
| SC-11 | The procedure states that workspace contents are tracked as normal repo commits, with no gitignore exemption, worktree arrangement, or special commit discipline. | structural | Read the procedure; assert the normal-commit statement and the absence of any exemption/arrangement. |
| SC-33 | The procedure states the legacy-remediation provision: a pre-existing non-conforming Correspondence structure may be remediated into the spec'ed form when needed, the existing correspondence content is preserved (moved or renamed, never deleted), and a remediation constituting work routes through the pipeline under a spec as appropriate. | structural | Read the procedure; assert the legacy-remediation provision with its preservation and pipeline-routing clauses. |
| SC-34 | A session remediating a legacy Correspondence structure in a fixture repository produces the spec'ed layout while every pre-existing correspondence file survives with its content intact. | behavioral | A tests-v2 behavioral scenario seeds a fixture repository with a non-conforming legacy structure holding sentinel correspondence files, instructs remediation, and asserts the spec'ed layout plus content preservation of the sentinels. |
| SC-35 | Running the setup against a fixture whose workspace lives in a tracked submodule records the workspace in at least one discoverable `AGENTS.md` surface — the submodule's own or the root's — the recorded pointer resolves (never a dead pointer), and the `AGENTS.md` file(s) the amendment touches keep their pre-existing content byte-intact. | behavioral | A tests-v2 behavioral scenario (or equivalent scripted check) executes the documented setup in a throwaway root-plus-submodule fixture whose root and submodule `AGENTS.md` files are seeded with pre-existing content, and asserts: at least one of the two `AGENTS.md` files carries the workspace record, the recorded location resolves to the workspace, and both files' pre-existing content survives byte-intact. |

## 5. Dependencies

| Reference | Relationship | Status |
|---|---|---|
| `.opencode#2905` | The governing record (this part). | satisfied |
| `.opencode#2899` | The recomposition umbrella; seams recorded there. | satisfied |
| `skills/correspondence/SKILL.md` | The card whose reference set the procedure lands in. | satisfied |
| `.opencode#2902` (part 1) | The template the workspace serves. | satisfied |

## 6. Traceability

| Requirement | Success criteria |
|---|---|
| R-5 | SC-5 |
| R-7 | SC-7 |
| R-8 | SC-8 |
| R-9 | SC-9, SC-35 |
| R-10 | SC-10 |
| R-11 | SC-9, SC-11 |
| R-25 | SC-33, SC-34 |

## 7. Documentation Sources

| Source | Type | Location | Verification |
|---|---|---|---|
| skills/correspondence/SKILL.md | Deck file | `.opencode/skills/correspondence/SKILL.md` | Bounded read 2026-12-29. |
| .opencode#2899 remote body | Tracker record | GitHub | Live read 2026-12-29. |

## 8. Cost Frame

- **SC-5/SC-7/SC-8/SC-11/SC-33:** content reads, no execution cost;
  skipping risks the procedure silently dropping a captured rule.
- **SC-9/SC-10/SC-34/SC-35:** fixture and harness runs, seconds to
  low-minutes; skipping risks a setup that clobbers existing
  correspondence or leaves the workspace undiscoverable — irreversible
  data loss and dead pointers.

## 9. Edge Cases

| Condition | Expected behavior | Resolution |
|---|---|---|
| Setup re-runs against an existing workspace | No overwrite or deletion; pre-existing correspondence stays byte-identical. | R-10; SC-10. |
| The workspace already holds a file bearing a starter's name | The setup never overwrites it; the starter content lands under a distinct, non-colliding name. | R-9; SC-10. |
| The workspace lives in a submodule | At least one discoverable `AGENTS.md` surface records it; never a dead pointer. | R-9; SC-35. |
| The target repository has no `AGENTS.md` | Setup creates a minimal one recording the workspace. | R-9; SC-9's second fixture. |
| A repository already contains a non-conforming Correspondence structure | Remediation into the spec'ed form when needed, content preserved; work-level remediation under a spec. | R-25; SC-33/SC-34. |

## 10. Completion gate

Every success criterion listed in §4 passes before the deliverable is
complete; partial implementation is not permitted.
