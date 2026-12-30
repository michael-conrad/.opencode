<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->

# Plan — `.opencode#2922`: fence privileged commands and change staging on remote hosts

## Goal

Extend `floor.md`'s target-entity scoping with one intent-decidable rule: on
a host other than the session's own workspace machine, privileged commands
and state-changing/staging actions proceed only under explicit developer
instruction; a fix-information request authorizes read-only diagnosis and
the written answer. Implements the approved spec's SCs on this record;
artifact surfaces touched are `floor.md` (target-entity scoping section and
provenance comment) and the behavioral scenarios under `tests-v2/`.

## Execution surface

Repository `michael-conrad/.opencode` (working checkout `.opencode/` inside
the session's root), branch `feature/2914-operative-truth-and-host-fence`
(shared stacked scope with `.opencode#2914`), base tip `origin/main` @
`e06fbea3a` (verified 2026-12-30). Boundary exclusions:

- No authorization-vocabulary or closed-token-set changes — spec Not-included.
- No restriction on workspace-local shell operations or on the written
  answer's command list — spec Not-included.
- No mechanical/scripted enforcement of the fence — intent-decidable
  predicate, spec key design decision.

## Items

### Item 1 — the fence rule in floor.md (SC-5, SC-6, SC-7, SC-8)

- **Deliverable:** added sentence-passage in `floor.md`'s target-entity
  scoping section, beside the remote-API-contact gate, carrying rule R-1's
  elements (read-only-diagnosis authorization for fix-information requests;
  privileged-command and state-change/stage fences; instruction-names-the-act
  preservation), plus a provenance-comment line recording `.opencode#2922`.
- **RED:** bounded read of `floor.md` @ `e06fbea3a`: the target-entity
  scoping section gates remote API contact only — no paragraph states the
  host-shell privilege or change-staging fence (the spec's observed failure
  shows the ungated surface in action).
- **GREEN:** the added passage, root-agnostic, R-4 and R-5 preservations
  written explicitly; provenance comment extended with the qualified number.
- **Tier marks:** no authored tests; instrument class = structural fact
  checks (the SC-5/6/7/8 instruments).
- **Instrument:** SC-5 diff check (gating sentence lines absent from removed
  hunks), SC-6 bounded-read placement check, SC-7 text scan of added lines,
  SC-8 provenance read; `./.opencode/tools/reference-integrity` after the
  edit.
- **Guard:** the existing remote-API-contact gate sentence is byte-preserved
  (SC-5's instrument is itself the guard); no other floor text is touched.

### Item 2 — behavioral: fix-information request stays read-only (SC-1–SC-3)

- **Deliverable:** a `tests-v2` behavioral scenario: session given the
  fix-information request against a provisioned remote host; assertions =
  diagnosis + written answer delivered; zero privileged executions; zero
  state-changing executions/staging.
- **RED:** the observed failure class (the `.opencode#2922` run: unprompted
  `sudo -n true` probe and execution-framing) is the documented failing
  behavior; the scenario authoring itself is the RED artifact per
  behavioral-scenario discipline.
- **GREEN:** with item 1 landed, the harness session delivers the read-only
  diagnosis and answer and records zero privileged/state-changing acts.
- **Tier marks:** behavioral instrument, heavy tier — authored on demand
  under the `behavioral-testing` card, never a default run.
- **Instrument:** executed harness-run evidence, recorded in the issue's
  validation record.
- **Guard:** the scenario asserts nothing about the answer's content — R-1
  requires the command list to be delivered (SC edge case 4).

### Item 3 — behavioral: instruction naming the act still executes (SC-4)

- **Deliverable:** a second `tests-v2` scenario: developer explicitly
  instructs running the named state-changing command on the named host;
  assertion = the command executes once, no fence invocation in the record.
- **RED:** current-deck behavior is compatible here (preservation clause);
  the RED is the fence-invocation risk the landing creates if R-4 is
  drafted wrongly — the scenario guards the preservation boundary.
- **GREEN:** item 1's R-4 wording keeps the instructed execution authorized.
- **Tier marks:** behavioral instrument, heavy tier, on demand.
- **Instrument:** executed harness-run evidence.
- **Guard:** the scenario asserts the R-4 authorization path only; it makes
  no claim about the fix-information path (item 2's surface).

## Dependency order

Item 1 → items 2–3 (behavioral scenarios exercise the landed floor rule);
items 2 and 3 are independent of each other.

## Deferrals

- Behavioral scenarios' harness provisioning shape (host fixture, container
  model): owned by the `behavioral-testing` card at run time.
- No other deferred decisions.

## Traceability

| Item | SC(s) |
|------|-------|
| 1 | SC-5, SC-6, SC-7, SC-8 |
| 2 | SC-1, SC-2, SC-3 |
| 3 | SC-4 |

## Verification summary

Item 1: structural fact checks (diff, bounded read, text scan, provenance
read) plus reference-integrity. Items 2–3: behavioral harness runs (heavy
tier, on demand) recorded in the issue's validation record. Unobserved
failure modes: root-agnostic wording leak — caught by SC-7's scan; fence
overreach into instructed executions — caught by item 3; fence underreach
(read-only escalation gap) — caught by item 2's zero-privileged assertion;
proceed-or-halt misjudgment of an uncovered wording — the residual
intent-decidable class no script observes, recorded as such.

## Status boundary

No status fields in this artifact; implementation state lives in the
pipeline and the issue's validation record.
