# Spec — Harness run lifecycle asserted without OS-level evidence

**Problem Statement.** During the `.opencode#2897` SC-7 verification session (2026-12-29), the supervising agent asserted harness-run lifecycle states — terminated, lock-stale, cleaned-up — without OS-level evidence, and the assertions were false: two `2897-sc7-preserved-gates` run process trees ran concurrently (PIDs 2597331/2597361/2597408 from 14:15 and 2631017/2631120/2631183 from 14:26, verified by `ps` after the developer said "there are TWO test runs"); a lock-contention harness failure was cleared as "stale" without any process check; cancellation left the `opencode run` child processes alive and unchecked; the cleanup `pkill -f '2897-sc7-preserved-gates'` matched the issuing command itself and killed the cleanup shell (exit 143); and after the developer's "canceling both. try again", the agent cleaned up but did not re-verify the termination and did not relaunch.

**Root Cause / Motivation.** The behavioral-testing card (and its `tests-v2/AGENTS.md` mirror) governs supervision-cycle reporting cadence (`.opencode#2678`) and names a stale-lock recovery procedure (§10.1), but never states the run's lifecycle-verification duties as checkable rules: what evidence establishes termination, what a live run means for slot exclusivity, what cancellation must clean up, and what a retry instruction requires. Each judgment is currently left to inference; the session's recorded failures show the inference fails under exactly the conditions supervision exists for.

**Approach Chosen.** Add a run-lifecycle verification block to the behavioral-testing card's harness-operations area and mirror it in `tests-v2/AGENTS.md` (the established two-home form, `.opencode#2678`'s precedent), stating the five duties R-1 through R-5 with their named evidence sources.

**Alternatives Considered & Why Discarded.**
- *Mechanized enforcement (a wrapper that asserts liveness at relaunch time)* — discarded: the duties are the agent's behavior; intent-decidable rules are never scripted (floor: mechanisms verify facts only).
- *Extending the poll-cadence mandate of `.opencode#2678`* — discarded: that spec governs in-chat update cadence mid-supervision; its structure (tool call → text update → tool call) carries none of the lifecycle vocabulary (termination, slots, cleanup, relaunch), and its record is closed with delivered work — revision would need the delivered-record naming gate this request does not satisfy.
- *Floor-level change (bounded-shell scope widening)* — discarded: the floor's bounded-shell rule already mandates kill bounds; the defect is not unbounded launching but unevidenced lifecycle assertion, which is the behavioral harness domain.

**Key Design Decisions.** (1) The rules are additive to the card and mirror — no existing rule is reworded, so the §10.1 recovery procedure and the `.opencode#2678` cadence mandate stand untouched. (2) Termination evidence is defined by source (a process-pattern check) rather than by tool — the shell tool's completion reporting is named as non-evidence instead of prescribing a `ps` invocation form. (3) The self-match guard is stated as a prohibited pattern (a termination command whose pattern can match the issuing command's own command line) rather than a mandated implementation, keeping the rule tool-agnostic.

**User Intent / Original Prompt.** (2026-12-29, this session, quoted verbatim)
- "have you launched conflicting test runs?"
- "bullshit" (rejection of the agent's unverified "no conflict" answer)
- "there are TWO test runs I'm canceling both. try again"
- "you not checking background tasks is a deck defect. file a fix-spec."
- "your new refusal approach to monitoring test runs is a new deck defect you have introduced somehow. file a fix spec."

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

## Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| `.opencode#2678` (closed, delivered) | Its two-home form is the structural precedent for the mirror; its cadence mandate is preserved unchanged | Satisfied |
| `.opencode/skills/behavioral-testing/SKILL.md` §10.1 (lock procedure) | R-2 adds its precondition; the block lands adjacent to it | Satisfied |
| Floor's bounded-shell rule (`floor.md` safety) | Supplies the kill-bound discipline R-4's cleanup composes with | Satisfied |

## Traceability

| Requirement | Verified by |
|-------------|-------------|
| R-1 | SC-1, SC-6 |
| R-2 | SC-2, SC-6 |
| R-3 | SC-3, SC-6 |
| R-4 | SC-4, SC-6 |
| R-5 | SC-5, SC-6 |
| Preservation (no reworded rules) | SC-7 |

## Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| Session evidence — concurrent-run `ps` output, exit-143 self-match, orphan process listing | session record | This session's shell results, 2026-12-29 | Executed `ps aux` showing two live SC-7 process trees; `pkill` exit 143; post-cancel `ps` listing orphaned `opencode run` PIDs — bounded reads, 2026-12-29 |
| `skills/behavioral-testing/SKILL.md` | deck card | `.opencode/skills/behavioral-testing/SKILL.md` | Target surface named in scope; content read during the plan stage of `.opencode#2897` work, 2026-12-29 |
| `tests-v2/AGENTS.md` | harness spec | `.opencode/tests-v2/AGENTS.md` | Mirror surface named in scope; §14 read by `.opencode#2678`'s delivered work (record body), cited 2026-12-29 |
| `.opencode#2678` (delivered spec) | store record | `.opencode/.issues/2678/spec.md` | Bounded read 2026-12-29 — confirms the adjacent class (poll cadence) is covered there and this spec's lifecycle class is not |

## Cost Frame

| SC | Acting on the verification costs | Skipping it costs |
|----|----------------------------------|-------------------|
| SC-1–SC-6 | A targeted read of the two files' sections per check | Silent recurrence of the concurrent-run/self-match/refusal failure shapes in every supervised run |
| SC-7 | One diff pass over the change | Unnoticed rewording of neighboring supervision rules |

## Edge Cases

| Condition | Expected behavior |
|-----------|-------------------|
| Tool shell reports completion but child processes persist (the 2026-12-29 shape) | R-1: the completion output is not termination evidence; the process check runs before any "terminated" claim |
| Lock contention occurs during a clean re-run | R-2: the agent checks for live processes before any stale-lock clear; a found live run re- routes to the wait/report decision, never a lock clear |
| Cancellation mid-run with children reaped by the platform | R-4: the PID-list capture confirms zero; cleanup is a no-op and recorded as verified |
| Retry instruction arrives while a run is genuinely still live | R-5 composes with R-2/R-3: cleanup first (verify), then relaunch — never a second live tree |

## Completion gate

Every success criterion SC-1 through SC-7 passes before the deliverable is complete; partial implementation is not permitted.
