## Not Included

- Any scripted or mechanical enforcement of the duties — each is the agent's behavior; intent-decidable rules are never scripted.
- Any §10.1 content beyond its standing directive sentence — symptom, root cause, the `rm -f` remediation command itself, and the prevention note stand unchanged; R-2 adds the precondition to the directive, never rewrites the procedure.
- The poll-cadence supervision mandate (`.opencode#2678`) — unchanged.
- Platform shell-tool behavior (cancellation semantics, child-process reaping) — the deck governs agent behavior; the tool's internal cancellation contract is not deck-editable.

## Requirements

1. **R-1** — A harness run SHALL be treated as terminated only on OS-level evidence: a `pgrep`/`ps` check against the run's process pattern (for example the scenario name) showing no live processes. The shell tool's completion output, the absence of a completion notification, or the session's own reporting SHALL NOT substitute for that check. This duty generalizes the evidence class the card's existing run-kill rule already mandates for post-kill verification ("re-verify gone by PID"; "Activity or uptime proxies are INADMISSIBLE as the check") to every termination claim a supervisor makes — including run-completion claims and lock-contention decisions — and composes with that rule: the existing rule stands unchanged as the post-kill procedure, so R-1 never restates or weakens it.
2. **R-2** — Harness lock contention SHALL be read as a live-run signal first: clearing the lock file and relaunching MUST NOT happen before the R-1 absence check has run and found no live processes. This duty qualifies `tests-v2/AGENTS.md` §10.1's standing directive in place: the directive's sentence ("Always clean stale locks before re-running") is amended to carry this precondition — a stale-lock clear follows the R-1 absence check, never precedes it. The §10.1 recovery procedure's other content (symptom, root cause, remediation command, prevention note) stands unchanged.
3. **R-3** — At most one harness run process tree SHALL be live at any time; launching a run while a live one exists on the run's pattern is prohibited.
4. **R-4** — Canceling or abandoning a run SHALL include verifying and terminating its remaining child processes, composing with the card's existing abort-completeness rule: survivor enumeration follows that rule's strength unchanged — by recorded-PID descendants AND by test-home environment (a command-line check misses env-only carriers) — with zero survivors verified before proceeding from an explicit capture of the run's process tree at the cancellation moment. A termination command whose pattern can match the issuing command itself (the `pkill -f <pattern>` self-match form) MUST NOT be used. The existing abort-completeness rule stands unchanged; this duty extends it to the cancel-and-abandon path, which the rule as written does not reach.
5. **R-5** — After a cancel-and-retry instruction ("try again", "re-dispatch and continue"), the agent SHALL execute the cleanup, re-verify it with the R-1 check, and relaunch the run; a report-and-wait without the relaunch is the defect.

**Rules and Standards.** Negation enumeration — the change must not make termination claims from tool-output evidence alone (R-1's negation form); must not clear a contention lock un-investigated (R-2's MUST NOT); must not double-launch onto a live slot (R-3's prohibition); must not self-match cleanup patterns (R-4's MUST NOT); must not substitute reporting for relaunch on a retry instruction (R-5's defect naming). Preservation — every existing rule of both surfaces other than the single §10.1 directive sentence R-2 names remains unchanged in operative content; the `.opencode#2678` poll-cadence mandate, §10.1's symptom/root-cause/remediation/prevention content, the card's run-kill PID re-verification rule, the card's abort-completeness rule (recorded-PID descendants AND test-home environment enumeration), and the rest of the §10 remediation path are untouched — the new block composes with them by reference, never by restatement.

## Cost Frame

| SC | Acting on the verification costs | Skipping it costs |
|----|----------------------------------|-------------------|
| SC-1–SC-6 | A targeted read of the two files' sections per check | Silent recurrence of the concurrent-run/self-match/refusal failure shapes in every supervised run |
| SC-7 | One diff pass over the change | Unnoticed rewording of neighboring supervision rules |

## Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | The card states the OS-level termination-evidence duty and names the shell tool's completion output as non-evidence | structural | Read `skills/behavioral-testing/SKILL.md` (run-lifecycle section); assert both statements present |
| SC-2 | The card states the live-run-signal-first reading of lock contention and the absence-check precondition for any stale-lock clear | structural | Read the same section; assert both statements present |
| SC-3 | The card states single-live-run slot exclusivity and prohibits launch while a run is live | structural | Read the same section; assert both statements present |
| SC-4 | The card states capture-by-PID-list cancellation cleanup and prohibits self-match-capable termination patterns | structural | Read the same section; assert both statements present |
| SC-5 | The card states the cancel-and-retry relaunch duty and names report-and-wait without relaunch as the defect | structural | Read the same section; assert both statements present |
| SC-6 | The mirror in `tests-v2/AGENTS.md` carries the same five statements | structural | Read the mirror section; assert each of the five statements present |
| SC-7 | Every line of both files other than the run-lifecycle block additions and the single §10.1 directive sentence R-2 qualifies is unchanged in operative content | structural | The change's diff; assert the only non-additive hunk is the §10.1 directive sentence and no operative-content change elsewhere |

> Full spec and plan artifacts: https://github.com/michael-conrad/.opencode/tree/issues-data/2913/
> Artifacts pointer (AI-facing, branch-relative): `2913/` on the `issues-data` branch.
