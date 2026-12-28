# [SPEC] Bounded shell launches — interior kill bound mandated for cap-reachable shell work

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
offers no documented liveness, status, or kill route (the platform-side defect
facets the report records). The report's own evidence shows an interior bound
survives backgrounding: the follow-up command carrying
`timeout 100 xelatex …` ended at ~100 s despite being auto-backgrounded at the
120 s cap. The bound at launch is therefore available and effective; the deck's
agent has no rule making it mandatory. The report's facet 4 states the need
exactly: the contract needs a mechanism — "a bounded task, a status primitive, a
kill route" — under which the no-polling notice and the operating requirement of
bounded execution can both be honored; the bounded task is the member of that
set the deck's own authority can mandate.

**Approach Chosen.** One additive mandate on the deck's always-injected
instruction surface (`floor.md`): a shell command whose runtime may exceed the
platform shell tool's foreground wait carries an interior kill bound
(`timeout <N>` inside the command string), chosen at launch, so backgrounded
work self-terminates and bound expiry surfaces through the background completion
notification; the same statement records the `timeout` parameter's operative
meaning in the auto-backgrounding mode (backgrounding trigger, not a kill bound
within that mode).

**Alternatives Considered & Why Discarded.**

- **Load-on-demand placement (a guideline or skill-level doctrine):** rejected —
  the binding must be in force at the shell-launch decision, which precedes any
  skill load; a load-on-demand surface is not guaranteed present at the failing
  moment.
- **Platform configuration change (`opencode.jsonc`):** rejected — the live
  config schema (verified 2026-12-27, `https://opencode.ai/config.json`) exposes
  no shell kill-bound, status, or termination knob; its only shell-adjacent key
  (`shell`) names the binary path.
- **The platform tool's implementation behavior** (the report's expected
  behaviors 1–3: caller-supplied kill-at-bound semantics, a documented
  status/liveness route, a kill-by-id route): rejected for this spec's scope —
  those are OpenCode-platform implementation surfaces outside this deck's
  authorship; recorded as the ticket's upstream grounds (§2).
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
- **Interior bound, no runtime ceiling.** The mandate requires a bound, never a
  runtime ceiling: long legitimate work (long compiles) gets a proportionate
  bound and still self-terminates with its completion notification at expiry.
  The failure class eliminated is *no bound at all*, not *long runtime*.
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

- **Platform tool-implementation behavior** — caller-supplied kill-at-bound
  semantics (report expected behavior 1), a documented status/liveness/exit
  route (2), a kill-by-id route (3), any change to the shell tool's `timeout`
  parameter semantics: OpenCode-platform feature requests outside this deck's
  authorship; the live config schema (2026-12-27) exposes no governing
  configuration knob. The ticket's grounds carry them; a directed upstream
  filing remains the developer's call.
- **Polling or liveness-loop doctrine:** excluded by R-3's negation — the
  platform no-polling notice's contract stands uncontradicted.
- **`opencode.jsonc` or any tool-configuration change:** no governing key
  exists (Documentation Sources, live schema row).
- **The `timeout` parameter's explicit-background behavior:** the documented
  mode contract of `background: true` with an explicit `timeout` — the command
  is stopped at expiracy — is the platform's existing caller-supplied bounded-task
  surface for launches made directly in background mode; it lies outside this
  spec's mandate (the interior-bound domain is the foreground-launch mode) and
  this spec proposes no change to it.

## 3. Requirements

- **R-1**: The deck's always-injected instruction surface (`floor.md`) SHALL
  carry the bounded-launch mandate: the agent does not launch a shell command
  whose runtime may exceed the platform shell tool's foreground wait
  (default 120 s) without an interior kill bound placed in the command string
  itself (`timeout <N> …`); the bound is chosen at launch; backgrounded work so
  bounded self-terminates, and bound expiry surfaces through the background
  completion notification.
- **R-2**: The same statement SHALL carry the tool's `timeout` parameter's
  operative meaning in the auto-backgrounding mode (a foreground launch whose
  wait expires): a foreground-wait/backgrounding trigger whose documented
  contract ends at the backgrounding event — within that mode never treated as
  a runtime kill bound, and never a substitute for the interior command-string
  bound R-1 mandates. The parameter's documented explicit-background behavior
  (`background: true` with an explicit `timeout` stops the command) is the
  platform's own bounded-task surface, recorded in §2 — outside this spec's
  mandate.
- **R-3 (negation)**: The added content MUST NOT introduce output-polling of
  backgrounded work, background-liveness loops, or any wait-state instruction
  contradicting the platform's per-backgrounding no-polling notice.
- **R-4 (negation + preservation)**: The change MUST NOT modify any file other
  than `floor.md` — no `opencode.jsonc` change, no new tooling or scripts, no
  skill or guideline file change — and every existing `floor.md` provision
  outside the added lines SHALL remain unchanged.

## 4. Success criteria

The deliverable is deck prose; the class vocabulary's behavioral side has no
runtime surface under this repository's control (the instrument class below
observes the always-injected surface the deliverable owns). Every SC is content
or content-absence, verified by read or diff.

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | `floor.md` carries the R-1 mandate with its named elements present: the cap-reachability trigger (may exceed the platform shell tool's foreground wait, default 120 s), the interior kill bound in the command string (`timeout`), the launch-time choice of the bound, backgrounded work self-terminating, and the completion notification as the surface where bound expiry reports | structural | Content read of the added `floor.md` lines, verifying all five named elements are stated |
| SC-2 | `floor.md` carries the R-2 semantics statement: the tool's `timeout` parameter is named as a foreground-wait/backgrounding trigger within the auto-backgrounding mode (a foreground launch whose wait expires) whose documented contract ends at the backgrounding event — never a runtime kill bound within that mode — and never a substitute for the interior command-string bound | structural | Content read of the added `floor.md` lines, verifying both halves of the mode-scoped statement |
| SC-3 (absence) | The added `floor.md` content contains no output-polling instruction, no background-liveness loop construct, and no wait-state instruction contradicting the platform's no-polling notice | structural | Bounded read of the added `floor.md` lines verifying each of the three absences |
| SC-4 (absence + preservation) | The implementing change modifies exactly `floor.md` — no `opencode.jsonc` change, no new files, no skill or guideline edits — and the `floor.md` passages outside the added lines hold their pre-change content | structural | `git status`/`git diff` of the implementing branch verified to name exactly `floor.md`, plus bounded read of the unchanged floor passages against their pre-change content |

## 5. Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| skill-creator card (deck governance, admission gate) | Governs the `floor.md` edit's implementation; the mandate's landed form passes that card's gate | pending (implementation stage) |
| `floor.md` (current content) | Target file; its read state is the preserved baseline of R-4 | satisfied (read 2026-12-27) |

## 6. Traceability

| Requirement | Criteria |
|-------------|----------|
| R-1 | SC-1 |
| R-2 | SC-2 |
| R-3 | SC-3 |
| R-4 | SC-4 |

Requirement derivation: R-1 and R-2 remediate the observed failure (unbounded
backgrounded run; the parameter read as a runtime bound and delivering,
in the auto-backgrounding mode, a backgrounding trigger instead); R-3 carries
the report's
facet-4 reconciliation (both stances honored); R-4 carries the scope statement
(§2's exclusions). Every requirement traces to the ticket's stated failure or
expected behavior; every criterion maps to exactly one requirement.

## 7. Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| `.opencode#2886` bug report | developer ticket | store record `.opencode/.issues/2886/` (remote tracker twin dated 2026-12-24) | Full read 2026-12-27, this session's triage |
| Platform shell tool text of record | platform tool description | Quoted in the report: "After that, the command moves to the background and you will be notified when it finishes"; per-backgrounding notice: "DO NOT poll for completion …" | Quoted 2026-12-24 in the report; this session's injected tool text matches the quoted wording, re-cited 2026-12-27 |
| OpenCode configuration schema | live schema | `https://opencode.ai/config.json` | Live fetch 2026-12-27: `shell` (binary path) is the only shell-adjacent key; no kill-bound, status, or termination key exists |
| `floor.md` | target file | `.opencode/floor.md` | Read 2026-12-27: no bounded-launch mandate present; current content is R-4's preserved baseline |

## 8. Cost Frame

- **SC-1/SC-2/SC-3:** reading the added lines costs minutes; skipping removes
  the only check enforcing the mandate's presence, shape, and no-polling
  conformance on the always-injected surface — the surface whose absence of
  discipline produced the measured host-hour loss.
- **SC-4:** a branch diff costs minutes; skipping leaves the additive-only
  promise unverified — a scope leak into configuration or skill files would
  ship undetected in an otherwise content-checked change.

## 9. Edge Cases

- **Compound command or pipeline** — *Condition:* the work is expressed as
  multiple statements. *Expected behavior:* the interior bound covers the whole
  invocation (wrapped form), so no statement escapes its own bound and no
  sub-statement re-creates the unbounded class. *Resolution:* launch-time
  decision; the mandate binds the command the tool executes.
- **TERM-ignoring process** — *Condition:* the bound-killed work survives the
  default termination signal. *Expected behavior:* the delivered bound actually
  terminates the work (an escalating form is the launch-time choice where the
  work's character demands it); a bound that cannot terminate the work does not
  satisfy R-1's "terminates". *Resolution:* the mandate's operative test is
  self-termination; the instrument-bearing plan selects the bound form.
- **Interior bound smaller than the foreground wait** — *Condition:* the chosen
  bound is below the 120 s cap. *Expected behavior:* the command completes or is
  terminated by its own bound inside the foreground window — no backgrounding;
  R-1 holds identically.
- **Interactive program** — *Condition:* the launched program is interactive
  and a bounded kill mid-session is unwelcome. *Expected behavior:* the mandate
  still binds — a proportionate bound is stated at launch; no launch sits
  unbounded expecting indefinite liveness. *Resolution:* no exception carve-out —
  the failure class this spec eliminates is unbounded runtime, whatever the
  command's type.

## 10. Completion gate

Every success criterion passes before the deliverable is complete; partial
implementation is not permitted.
