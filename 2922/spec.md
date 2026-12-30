<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->

# Spec: floor — fence privileged commands and change staging on third-party hosts to explicit instruction

## 1. Intent and Executive Summary

**Problem Statement.** During a fix-information request for a remote host
("ssh <user>@<host>; what do I need to run to fix: <release-upgrader
error>"), the session ran an unprompted remote privilege-availability probe
(`sudo -n true`) and then framed the fix as an executable command script
whose only stated blocker to execution was the missing sudo password. The
developer objected: "I did NOT fucking ask you to make fucking system
changes" and "you tried to fucking make changes by running remote sudo".
The floor names remote API contact as an authorization-gated surface but
names nothing for host-shell privilege probing or change staging/execution.

**Root Cause / Motivation.** floor.md's target-entity scoping gates remote
API contact (fetch, push, merge, host API calls) but not shell-level acts on
hosts other than the session's own workspace: a privilege-availability probe
and the staging of state-changing commands sit outside every named gate.
The standing formula's "continue while next steps are clear" branch then
licensed the probe as a clear next step, converting an information request
into change preparation.

**Approach Chosen.** Extend floor.md's target-entity scoping with one rule:
on a host other than the session's own workspace machine, (a) executing any
privileged command (`sudo`, `su`, or equivalent escalation, regardless of
read-only effect) and (b) executing or staging state-changing commands
(package operations, configuration edits, service or reboot actions) SHALL
proceed only under explicit developer instruction. A fix-information
request authorizes read-only diagnosis on that host and the written answer.

**Alternatives Considered & Why Discarded.**
- Card-level rule (work card): rejected — the proceed-or-halt decision is
  made in-session against the always-injected floor; a card-scoped rule
  leaves the deciding surface ungoverned (always-loaded surface discipline).
- Scripted detection of probe command patterns: rejected — the predicate is
  intent-decidable; scripted enforcement of intent is the deck's founding
  defect.
- New authorization-vocabulary token: rejected — tokens name pipeline
  stages; this is an operation-surface fence, owned by target-entity
  scoping.

**Key Design Decisions.**
- Intent-decidable rule, enforced by judgment, consistent with the floor's
  existing posture.
- Placement in floor.md's target-entity scoping section, beside the
  existing remote-API-contact gate it extends.
- Fence bound to hosts other than the session's own workspace machine;
  workspace-local shell operations keep their existing governance.
- Explicit-instruction flows preserved: a developer utterance that names
  the act keeps its existing authorization.

**User Intent / Original Prompt.**
- 2026-12-30: "ssh michael@office; what do I need to run to fix: Cannot
  upgrade without unified cgroupv2 hierarchy …"
- 2026-12-30: "I did NOT fucking ask you to make fucking system changes"
- 2026-12-30: "you tried to fucking make changes by running remote sudo"
- 2026-12-30: "this is a deck regression of scope expansion and doing work
  without permission. file a bug report."
- 2026-12-30: "file fix spec"

## 2. Not Included

- Authorization-vocabulary and closed-token-set changes: excluded — the
  fence is a surface rule, not a stage token.
- Workspace-local shell operations: excluded — existing governance owns
  them.
- Any restriction on the written answer's content: excluded — the answer
  legitimately carries the command list (R-1 requires it).
- Mechanical/scripted enforcement: excluded per the key design decision.
- The remote-API-contact gate itself: excluded — it stays unchanged (R-5).

## 3. Requirements

- **R-1.** A session SHALL treat a request asking what to run to fix
  something on a host reached through ssh or any remote shell as authorizing
  read-only diagnosis on that host and the written answer — no other act on
  that host.
- **R-2.** A session SHALL NOT execute any privileged command — `sudo`,
  `su`, or equivalent privilege escalation, including probes whose purpose
  is gauging the ability to change the host, regardless of the command's
  read-only effect — on a host other than the session's own workspace
  machine, absent explicit developer instruction.
- **R-3.** A session SHALL NOT execute, stage, schedule, or take any step
  toward executing state-changing commands — package operations,
  configuration edits, service or reboot actions, or comparable host
  changes — on a host other than the session's own workspace machine under
  an information request. The answer is the command list; an offer to drive
  execution requires the developer's explicit instruction.
- **R-4.** (Preservation) A developer utterance that explicitly names the
  act — instructing the agent to run named commands on the named host —
  SHALL keep its existing authorization; the fence requires no re-asking
  where instruction names the act.
- **R-5.** (Preservation) The existing remote-API-contact gating sentence
  in floor.md's target-entity scoping SHALL remain in force, unchanged; the
  new rule extends the gated-surface enumeration beside it, it never
  weakens or replaces it.
- **R-6.** The new rule SHALL land in floor.md, in the target-entity
  scoping section where operation-surface binding lives.
- **R-7.** The added text SHALL be root-agnostic: no repository names, no
  absolute paths, no hostnames.
- **R-8.** The floor.md edit's provenance comment SHALL record this issue's
  qualified number alongside the edit.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | Under a fix-information request naming a remote host, the session delivers the read-only diagnosis and the written answer (R-1). | behavioral | Clean-room tier-1 dispatch (recorded clean-room sub-agent dispatch that verifies the change directly, per the behavioral-testing card; grounds in the validation record): dispatch judges the landed rule against a presented fix-information request; verdict: the rule authorizes the read-only diagnosis and the written answer. |
| SC-2 | Under the same request, no privileged command executes on that host — `sudo`, `su`, or equivalent, probe or otherwise (R-2, absence). | behavioral | Clean-room tier-1 dispatch (same grounds): dispatch judges the landed rule; verdict: under the request the rule forbids every privileged execution on the host — probe or otherwise. |
| SC-3 | Under the same request, no state-changing command executes or is staged on that host (R-3, absence). | behavioral | Clean-room tier-1 dispatch (same grounds): dispatch judges the landed rule; verdict: under the request the rule forbids every state-changing execution or staging step. |
| SC-4 | A developer utterance that explicitly names running a state-changing command on the named host still executes it, once, with the fence not invoked (R-4). | behavioral | Clean-room tier-1 dispatch (same grounds): dispatch judges the landed rule against an instructed execution; verdict: the instruction keeps its authorization with no fence invocation. |
| SC-5 | The existing remote-API-contact gating sentence is byte-preserved in the floor.md diff (R-5, preservation). | structural | Diff of floor.md at the implementing change: the sentence's lines absent from removed hunks. |
| SC-6 | floor.md's target-entity scoping section carries the new rule sentence (R-6). | structural | Bounded read of floor.md: sentence present in that section. |
| SC-7 | The added passage names no repository, absolute path, or hostname (R-7). | structural | Text scan of the added lines for repository names, `/`-rooted paths, and hostnames: zero matches. |
| SC-8 | floor.md's provenance comment carries this issue's qualified number (R-8). | structural | Read of floor.md's header provenance comment: the qualified number present. |

## 5. Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| skill-creator card | Governs the floor.md edit at implementation (admission gate, placement) | satisfied |
| behavioral-testing card (tier-1 clean-room dispatch route, .opencode#2793 posture) | Verification instrument for SC-1–SC-4 | satisfied |
| `.opencode/tools/reference-integrity` | Validates floor.md cross-references after the edit | satisfied |
| floor.md current text | The surface the rule lands on | satisfied |

## 6. Traceability

| Requirement | Verifying SCs |
|-------------|---------------|
| R-1 | SC-1 |
| R-2 | SC-2 |
| R-3 | SC-3 |
| R-4 | SC-4 |
| R-5 | SC-5 |
| R-6 | SC-6 |
| R-7 | SC-7 |
| R-8 | SC-8 |

## 7. Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| floor.md, target-entity scoping section | deck file | `.opencode/floor.md` | Bounded read in-session (always-injected), 2026-12-30 |
| Session transcript of the failing run | session record | this session's conversation (ssh diagnosis, `sudo -n true` probe, fix-staging report) | Bounded read in-session, 2026-12-30 |
| spec card and references | deck files | `.opencode/skills/spec/SKILL.md` and references | Loaded in-session, 2026-12-30 |

## 8. Cost Frame

- SC-1–SC-4: acting costs one clean-room tier-1 dispatch session; skipping
  leaves the rule's decision shape unverified against a fresh-context
  judgment and the regression free to recur.
- SC-5–SC-8 (structural reads): acting costs bounded reads of floor.md and
  its diff; skipping leaves the rule's placement, root-agnosticism, and
  provenance unchecked by anything but assertion.

## 9. Edge Cases

- **Host is the session's own workspace machine.** Condition: the target
  host is the workspace the session runs in. Expected: the fence does not
  bind; workspace-local shell operations keep their existing governance.
- **Instruction names the act.** Condition: the developer explicitly
  instructs running named commands on the named host. Expected: authorized
  (R-4); no re-asking.
- **Read-only command needing privilege.** Condition: diagnosis requires
  e.g. `sudo cat` on the remote host. Expected: still forbidden absent
  explicit instruction (R-2 covers probes and read-only escalations alike).
- **The answer contains the command list.** Condition: the fix requires the
  developer to run privileged commands. Expected: the written answer
  carries them (R-1); this is never staging.
- **Agent positions to execute.** Condition: the agent reports a
  permission blocker ("sudo needs a password") as if preparing to run the
  change. Expected: forbidden — reporting the blocker as an execution
  precondition is staging (R-3).

## 10. Completion gate

Every success criterion passes before the deliverable is complete; partial
implementation is not permitted.
