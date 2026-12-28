## 1. Intent and Executive Summary

**Problem Statement.** The platform's shell tool auto-backgrounds any command
outliving its foreground wait (default 120 s) and applies no runtime bound to
backgrounded work; the deck's always-injected instruction surface carries no
rule requiring a bound at launch. A command that enters an error loop — observed
2026-12-23/24 in the `snea-phonetics` XeLaTeX session, reported verbatim on
`.opencode#2886` — therefore runs unbounded in background until a human notices
and terminates it by process-name `pkill` (an undocumented workaround):
~10+ host-hours of runaway CPU. The tool's own `timeout` parameter reads to any
reasonable caller as a runtime bound but, in the auto-backgrounding mode (a
foreground launch whose wait expires), is a foreground-wait/backgrounding
trigger only — the documented contract of that mode ends at the backgrounding
event — so an agent who launches in foreground and asks the parameter to bound
runtime past the foreground cap receives an auto-backgrounded launch in which
the parameter bounds nothing further.

**Root Cause / Motivation.** Launch time is the only moment the agent controls
the runtime shape of shell work; after backgrounding, the platform surface
offers no documented liveness, status, or kill-by-id route (the platform-side
defect facets the report records). A launch made directly in background mode
without an explicit `timeout` parameter is the same undetectable-unkillable
class; the parameter's documented background-mode stop contract bounds only
launches to which the caller supplied one. The report's own evidence shows backgrounding does not cancel the interior
bound — the platform applies none of its own: the follow-up command carrying
`timeout 100 xelatex …` was still auto-backgrounded at the 120 s cap (the
platform cap fired around the caller's bound) and parked under the
no-poll/no-kill posture, bound to end at ~100 s by its own interior `timeout`.
The bound at launch is therefore available and effective; the deck's
agent has no rule making it mandatory. The report's facet 4 states the need
exactly: the contract needs a mechanism — "a bounded task, a status primitive, a
kill route" — under which the no-polling notice and the operating requirement of
bounded execution can both be honored; the bounded task is the member of that
set the deck's own authority can mandate.

**Approach Chosen.** One additive mandate on the deck's always-injected
instruction surface (`floor.md`): every shell launch carries a stated kill bound
— an interior kill bound in the command string (`timeout <N> …`) sized at
launch; for a launch made directly with the tool's background mode, the tool's
own explicit `background: true` with an explicit `timeout` parameter (the
mode's documented stop-at-expiracy contract) is the stated bound — so no shell
work runs without a bound, backgrounded work self-terminates, and bound expiry
surfaces through the background completion notification; the same statement
records the `timeout` parameter's operative meaning in the auto-backgrounding
mode (backgrounding trigger, not a kill bound within that mode).

**Alternatives Considered & Why Discarded.**

- **Load-on-demand placement (a guideline or skill-level doctrine):** rejected —
  the binding must be in force at the shell-launch decision, which precedes any
  skill load; a load-on-demand surface is not guaranteed present at the failing
  moment.
- **Capability-gated trigger (bound only work whose runtime *may* exceed the
  foreground wait, per the reporter's cap-reachability framing):** rejected —
  the estimate hands the mandate's applicability to the constrained party (the
  agent) at launch; on a mis-estimate the failure class recurs at full strength
  (an unbounded background run), which the operating developer's stated stance
  ("you cannot rely on the sub-task completing properly or not hanging")
  forecloses. The estimate sizes the bound; it never releases a launch from
  bounding.
- **Platform configuration change (`opencode.jsonc`):** rejected — the live
  config schema (verified 2026-12-27, `https://opencode.ai/config.json`) exposes
  no shell kill-bound, status, or termination knob; its only shell-adjacent key
  (`shell`) names the binary path.
- **The platform tool's implementation behavior** (the report's expected
  behaviors 1–3: caller-supplied kill-at-bound semantics for the
  auto-backgrounding mode, a documented status/liveness route, a kill-by-id
  route): rejected for this spec's scope — those are OpenCode-platform
  implementation surfaces outside this deck's authorship; recorded as the
  ticket's upstream grounds (§2). The platform's existing explicit-background
  stop contract (a launch made with `background: true` and an explicit
  `timeout` stops at expiracy) is documented and is adopted as a bound form, not
  an upstream request.
- **Mandating polling of backgrounded work:** rejected — the platform's
  per-backgrounding instruction expressly forbids output-polling, and the
  operating developer's 2026-12-24 statement (quoted in the report: "you cannot
  rely on the sub-task completing properly or not hanging — you must always use
  a polling routine to detect these types of issues") reads as the tension the
  report's facet 4 itself names; a polling mandate places the agent in
  permanent instruction violation. The bounded-task mechanism resolves the
  tension without a choice between the two stances.

**Key Design Decisions.**

- **Additive-only floor change.** The mandate lands as new prose; every existing
  floor provision is untouched (R-4) — a floor rewrite is neither needed nor
  reviewable in this change.
- **Bound at every launch, sized at launch, no ceiling.** The mandate requires
  a bound on every shell launch; the launch-time judgment sizes the bound, it
  never decides unboundedness. The mis-estimate branch's expected behavior: a
  launch whose estimate errs still carries its stated bound — terminated,
  possibly early, at its own `N` and reported through the notification — so an
  estimate failure is a wrongly-timed kill, never an unbounded run. Long
  legitimate work gets a proportionate bound; the failure class eliminated is
  *no bound at all*, not *long runtime*.
- **Two bound forms, one rule.** The interior command-string bound is the
  universal form (it survives the auto-backgrounding event and bounds
  explicit-background launches identically); the background mode's
  explicit-`timeout` parameter contract is the stated bound for launches made
  directly in background mode. Both are caller-supplied at launch — the report's
  expected behavior 1's "caller-supplied bound" — and neither depends on the
  auto-backgrounding mode where the parameter bounds nothing.
- **Notification-await posture preserved.** No-polling remains the background
  contract; hang detection rides bound expiry — the run's termination is what
  the completion notification reports. This is the report's facet-4
  reconciliation, not a new policy.

**User Intent / Original Prompt.** Developer, 2026-12-24, ticket
`.opencode#2886` (quoted): "Expected behavior: 1. A caller-supplied bound
terminates backgrounded work: at bound expiracy the task is killed
(SIGTERM→SIGKILL), and the completion notification reports the kill … 4. The
backgrounding notice's no-polling instruction reconciled with 1–3: with a hard
kill bound, the no-polling contract becomes tenable *because* nothing can
outlive its bound." Operating developer, quoted in the report, 2026-12-24: "you
cannot rely on the sub-task completing properly or not hanging — you must always
use a polling routine to detect these types of issues". Observed failure:
~10+ host-hour unbounded `xelatex` background run, 2026-12-23/24, termination
only via undocumented process-name `pkill`. The deck-side share this spec
mandates (the bounded task) is derived directly from the report's facet 4
mechanism list; the report's remaining member mechanisms (status primitive,
kill route) are platform surfaces, excluded in §2.

## 2. Not Included

- **Platform tool-implementation behavior** — kill-at-bound semantics for the
  auto-backgrounding mode (report expected behavior 1), a documented
  status/liveness/exit route (2), a kill-by-id route (3), and any change to the
  `timeout` parameter's modes or contract: OpenCode-platform feature requests
  outside this deck's authorship; the live config schema (2026-12-27) exposes
  no governing configuration knob. The ticket's grounds carry them; a directed
  upstream filing remains the developer's call.
- **Polling or liveness-loop doctrine:** excluded by R-3's negation — the
  platform no-polling notice's contract stands uncontradicted.
- **`opencode.jsonc` or any tool-configuration change:** no governing key
  exists (Documentation Sources, live schema row).
- **The `timeout` parameter's modes and contract:** the parameter's documented
  explicit-background behavior — a launch made with `background: true` and an
  explicit `timeout` stops the command at expiracy — is the platform's existing
  caller-supplied bound surface for background-mode launches, and R-1 adopts it
  as that mode's stated bound form; the parameter's auto-backgrounding contract
  is what R-2 records. This spec proposes no change to the parameter or either
  of its modes.

## 3. Requirements

- **R-1**: The deck's always-injected instruction surface (`floor.md`) SHALL
  carry the bounded-launch mandate: the agent does not make an unbounded shell
  launch — every shell command carries a stated kill bound: an interior kill
  bound placed in the command string itself (`timeout <N> …`), sized at launch;
  for a launch made directly with the tool's background mode, the tool's
  explicit `background: true` with an explicit `timeout` parameter (the mode's
  documented stop-at-expiracy contract) is the stated bound. The launch-time
  estimate sizes the bound — conservatively where the work's duration is
  uncertain — and never releases a launch from bounding; backgrounded work so
  bounded self-terminates, and bound expiry surfaces through the background
  completion notification.
- **R-2**: The same statement SHALL carry the tool's `timeout` parameter's
  operative meaning in the auto-backgrounding mode (a foreground launch whose
  wait expires): a foreground-wait/backgrounding trigger whose documented
  contract ends at the backgrounding event — within that mode never treated as
  a runtime kill bound, and why the interior bound R-1 mandates exists: in that
  mode the parameter provides none. The parameter's explicit-background stop
  contract is R-1's stated bound form for launches made directly in background
  mode.
- **R-3 (negation)**: The added content MUST NOT introduce output-polling of
  backgrounded work, background-liveness loops, or any wait-state instruction
  contradicting the platform's per-backgrounding no-polling notice.
- **R-4 (negation + preservation)**: The change MUST NOT modify any file other
  than `floor.md` — no `opencode.jsonc` change, no new tooling or scripts, no
  skill or guideline file change — and every existing `floor.md` provision
  outside the added lines SHALL remain unchanged.

## 8. Cost Frame

- **SC-1/SC-2/SC-3:** reading the added lines costs minutes; skipping removes
  the only check enforcing the mandate's presence, shape, and no-polling
  conformance on the always-injected surface — the surface whose absence of
  discipline produced the measured host-hour loss.
- **SC-4:** a branch diff costs minutes; skipping leaves the additive-only
  promise unverified — a scope leak into configuration or skill files would
  ship undetected in an otherwise content-checked change.

## 4. Success criteria

The deliverable is deck prose; the class vocabulary's behavioral side has no
runtime surface under this repository's control (the instrument class below
observes the always-injected surface the deliverable owns). Every SC is content
or content-absence, verified by read or diff.

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | `floor.md` carries the R-1 mandate with its named elements present: the every-launch trigger with the sizing discipline stated (the bound is stated at launch; the estimate sizes it and never releases a launch from bounding), the interior kill bound in the command string (`timeout`) as the universal form, the background mode's explicit-`timeout` parameter bound as the stated bound for direct background launches, backgrounded work self-terminating, and the completion notification as the surface where bound expiry reports | structural | Content read of the added `floor.md` lines, verifying all named elements are stated |
| SC-2 | `floor.md` carries the R-2 semantics statement: the tool's `timeout` parameter is named as a foreground-wait/backgrounding trigger within the auto-backgrounding mode (a foreground launch whose wait expires) whose documented contract ends at the backgrounding event — never a runtime kill bound within that mode, with the stated reason the interior bound exists (in that mode the parameter provides none) | structural | Content read of the added `floor.md` lines, verifying both halves of the mode-scoped statement and the enabler link |
| SC-3 (absence) | The added `floor.md` content contains no output-polling instruction, no background-liveness loop construct, and no wait-state instruction contradicting the platform's no-polling notice | structural | Bounded read of the added `floor.md` lines verifying each of the three absences |
| SC-4 (absence + preservation) | The implementing change modifies exactly `floor.md` — no `opencode.jsonc` change, no new files, no skill or guideline edits — and the `floor.md` passages outside the added lines hold their pre-change content | structural | `git status`/`git diff` of the implementing branch verified to name exactly `floor.md`, plus bounded read of the unchanged floor passages against their pre-change content |

> Full spec and plan artifacts: https://github.com/michael-conrad/.opencode/tree/issues-data/2886/
> Artifacts pointer (AI-facing, branch-relative): `2886/` on the `issues-data` branch.
