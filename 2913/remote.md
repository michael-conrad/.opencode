## Not Included

- Any scripted or mechanical enforcement of the duties — each is the agent's behavior; intent-decidable rules are never scripted.
- The harness's own lock implementation and §10.1's recovery procedure — untouched beyond the precondition R-2 adds.
- The poll-cadence supervision mandate (`.opencode#2678`) — unchanged.
- Platform shell-tool behavior (cancellation semantics, child-process reaping) — the deck governs agent behavior; the tool's internal cancellation contract is not deck-editable.

## Requirements

1. **R-1** — A harness run SHALL be treated as terminated only on OS-level evidence: a `pgrep`/`ps` check against the run's process pattern (for example the scenario name) showing no live processes. The shell tool's completion output, the absence of a completion notification, or the session's own reporting SHALL NOT substitute for that check.
2. **R-2** — Harness lock contention SHALL be read as a live-run signal first: clearing the lock file and relaunching MUST NOT happen before the R-1 absence check has run and found no live processes.
3. **R-3** — At most one harness run process tree SHALL be live at any time; launching a run while a live one exists on the run's pattern is prohibited.
4. **R-4** — Canceling or abandoning a run SHALL include verifying and terminating its remaining child processes from an explicitly captured PID list; a termination command whose pattern can match the issuing command itself (the `pkill -f <pattern>` self-match form) MUST NOT be used.
5. **R-5** — After a cancel-and-retry instruction ("try again", "re-dispatch and continue"), the agent SHALL execute the cleanup, re-verify it with the R-1 check, and relaunch the run; a report-and-wait without the relaunch is the defect.

Behavior-space negations carried as their own duties, per the structure standard's §3: the change must not make termination claims from tool-output evidence alone (R-1's negation form); must not clear a contention lock un-investigated (R-2's MUST NOT); must not double-launch onto a live slot (R-3's prohibition); must not self-match cleanup patterns (R-4's MUST NOT); must not substitute reporting for relaunch on a retry instruction (R-5's defect naming). Preservation: the `.opencode#2678` poll-cadence mandate, the §10.1 recovery procedure, and all other card and mirror rules remain unchanged — this change is additive.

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
| SC-7 | Every other line of both files is unchanged in operative content — the edit is additive | structural | The change's diff; assert additions only within the targeted sections and no operative-content change elsewhere |

> Full spec and plan artifacts: https://github.com/michael-conrad/.opencode/tree/issues-data/2913/
> Artifacts pointer (AI-facing, branch-relative): `2913/` on the `issues-data` branch.
