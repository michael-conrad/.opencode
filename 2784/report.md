# BUG: Agents escalate on implementation blockers without re-evaluating specs/plans in place

Local-authoritative copy of the filed record (remote: michael-conrad/.opencode#2784). Full report content; the remote body is its structured summary.

## Problem

The implementation-workflow gate for mid-cycle spec/plan revision — implement card rule 4 (developer directive, 2026-10-30: "agents were skipping needed spec and plan revisions during implementation cycles") — is not binding at the moment an implementation blocker is *detected*. Its trigger reads as covering only a self-evident "discovered flaw in the spec or plan itself", and agents read an environment/verification blocker as *not* that class. The escalation rule in the implementation-workflow reference ("any step that cannot complete honestly stops the cycle — report the state, the blocker, and what is needed") then fires first, and the agent escalates on a live blocker without running the re-evaluation pass on the spec and plan that its own rules require at that moment.

Observed 2026-11-29 (this session, `.opencode#2331` SC-5): the behavioral success criterion's provisioned-container instrument could not realize the documented reconciliation route (evidenced: `gb issue edit`'s web fallback password-prompts on the harness container's GitBucket and REST `PATCH issues/{n}` is 404). The agent revised the plan's instrument mechanics in place (one implement-card-4 pass) but did **not** re-evaluate the spec under the spec card's rule 6 discipline, and instead halted with an open-ended disposition question (harness-parity item / spec-side disposition / other) — the exact escalation-before-re-evaluation shape this rule was written to prevent. The agent's own spec-card rules (rule 6 revision discipline, rule 4 testability: "an instrument capability the evidence layer lacks" is a named mid-cycle revision class in implement rule 4's rationale) were available and applicable to the blocker, but the escalation rule's ordering did not force the re-evaluation pass before the halt.

## Root cause

Two rules compose with a gap between them: implement rule 4 mandates revising flawed spec/plan artifacts, and the implementation-workflow reference's escalation rule halts on any honestly-uncompletable step. Neither rule states the **ordering**: the re-evaluation pass runs *first*, on every implement-stage blocker, before any escalation — the "cannot complete honestly" state is reached only after the owning artifacts have been re-adjudicated (and revised in place if the evidence faults them). Nothing in the current wording forces that order, and the rule 4 trigger's phrasing ("a discovered flaw in the spec or plan itself") lets an agent scope the re-evaluation to defects whose flaw is already self-evident — precisely the judgment shortcut this session's escalation displayed.

## Scope

- `.opencode/skills/implement/SKILL.md` rule 4 (mid-cycle changes) — extend the trigger: the re-evaluation pass on spec and plan runs at every implementation blocker before escalation, recording the discovery and the amendment.
- `.opencode/skills/implement/references/implementation-workflow.md` (Escalation row, post-implementation table) — state the ordering: escalation reports state/blocker/needed **after** the re-evaluation pass; the escalation body carries the artifacts' re-adjudication outcome.

## Requirements

- **R-1** The implementation-workflow escalation row SHALL state that any step that cannot complete honestly first runs the spec/plan re-evaluation pass (implement rule 4's revision mechanics), and the escalation report carries the pass's outcome — the escalation never precedes the re-evaluation.
- **R-2** The implement card's rule-4 trigger SHALL name the class explicitly: an instrument/environment capability the evidence layer lacks is a spec/plan re-evaluation trigger, not only a self-evident artifact flaw.

## Out of scope

- Other cards' escalation or halt rules (verify, spec, plan validation loops) — unchanged.
- The `tests-v2` harness surface — the harness-side facts of the trigger incident (GitBucket parity of the provisioned container) route separately and are not this record's deliverable.

## Impact

Agents on live blockers halt for developer direction on questions their own spec-card discipline settles — burned cycles, option-listing escalations, and the pre-2026-10-30 defect class re-manifesting with new wording. Consumers: every implement-stage cycle on every deck target.

> Full spec and plan artifacts: https://github.com/michael-conrad/.opencode/tree/issues-data/2784/
>
> Artifacts for agent ingest: `.opencode/.issues/2784/`

🤖 Co-authored with AI: OpenCode (huggingface/zai-org/GLM-5.3-Flash)
