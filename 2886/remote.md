## Component

The platform's shell-command execution tool (the interactive shell surface, foreground/background lifecycle).

## Summary

An auto-backgrounded shell command runs **unbounded**: the platform applies no kill bound to backgrounded work, the tool's own documented `timeout` parameter is a *backgrounding trigger* (it moves work to the background at expiracy) rather than a *kill bound*, and the platform provides **no documented interface to poll the liveness of, query the status of, or kill a backgrounded shell**. The only documented contract for a backgrounded task is the completion notification — whose accompanying instruction explicitly forbids polling — so an agent whose backgrounded task hangs (error-loop) can neither detect the hang nor terminate it through the documented surface. This produced a ~10-hour runaway compile during today's session, remediable only via an undocumented workaround (`pkill` by process name), and a subsequent bounded command (carrying its own internal `timeout`) was likewise auto-backgrounded and parked.

## Environment

- Session: 2026-12-23/24, working repo `snea-phonetics` (XeLaTeX toolchain, LyX 2.5.0).
- Command class: plain shell invocations of the platform's shell tool, with and without the tool's `timeout` parameter.
- Model/agent: OpenCode (ollama-cloud/glm-5.3-flash), shell tool as delivered.

## Observed sequence (reproducible)

1. A `xelatex` invocation whose input contained malformed option tokens (a broken `\covexnumber` redefinition line with unbalanced grouping) entered a TeX error loop. The tool's foreground wait (default 120 s) expired; the command **moved to the background and continued running**. No kill bound applied at backgrounding or ever after — the process consumed host CPU for **~10+ hours** until a manual remedy.
   - Tool text of record: *"After that, the command moves to the background and you will be notified when it finishes"* — the notification that would report the finish never fired, because the process never finished.
2. Detection of the hang required the *caller* to notice elapsed wall-time and suspect the background command; the platform surfaced no liveness/status difference between "running", "hung", and "would-never-finish".
3. Termination required `pkill -f <pattern>` on the suspect process name — an **undocumented workaround** (process-name guessing against the host's process table; the backgrounded shell's platform-side id gives the agent no kill path).
4. A subsequent command that already carried its own internal bound (`timeout 100 xelatex …` inside the command string) and the tool's `timeout` parameter was **still auto-backgrounded** at the 120 s foreground cap (the platform cap fired *around* the caller's bound) — the run parked with the same no-poll/no-kill posture even though it was bound to end at ~100 s.
5. The platform's per-backgrounding instruction states: *"DO NOT poll for completion … Repeatedly sleeping and reading or searching the output file is polling, not useful work … If you have nothing else useful to do, finish your response"* — under which the compliant posture for a hung background task is **indefinite parking**.

## Defect facets

1. **No kill bound on backgrounded work.** Moving to background drops every bound: the platform applies none, and the caller cannot supply one (the `timeout` parameter's documented semantics *end at* the backgrounding event).
2. **`timeout` is a backgrounding trigger, not a kill bound.** The parameter that reads as a bounding option to any reasonable caller actually guarantees only "run to completion, eventually, in the background." A caller who wants *terminate-at-N-seconds* has no parameter to ask for it.
3. **No status/liveness/kill interface for backgrounded shells.** The background-shell id (e.g. `sh_…`) exists as an identifier but carries no documented query/kill/poll route. Combined with the no-polling instruction, the documented contract makes a hung background task undetectable and unkillable in-platform.
4. **Instruction tension (the operating consequence).** The platform's own backgrounding notice forbids polling, while the operating environment's requirement is exactly the opposite — *"you cannot rely on the sub-task completing properly or not hanging — you must always use a polling routine to detect these types of issues" (the operating developer, 2026-12-24)*. A backgrounded task can satisfy neither: polling it is an instruction violation, parking it is an operating violation. The contract needs a mechanism (a bounded task, a status primitive, a kill route) under which both can be honored.

## Impact

- A runaway background process consumed ~10+ host-hours (an unattended GPU/CPU-heavy compile loop) before a human noticed.
- The agent's stated "the compile is running in the background; I will be resumed on completion" is unverifiable and unkillable for the whole backgrounded window — a false-assurance surface for any workflow whose correctness depends on bounded execution.
- The only working remedy (process-name `pkill`) is name-collision-prone and undocumented.

## Expected behavior

1. A caller-supplied bound terminates backgrounded work: at bound expiracy the task is killed (SIGTERM→SIGKILL), and the completion notification reports the kill (state = `killed-at-bound`, with whatever partial output survived).
2. A documented status route for backgrounded shell ids (is-alive / exit-state / elapsed) that satisfies hang detection *without* the output-polling the notice forbids.
3. A documented kill route for a backgrounded shell id (terminate by id, not by process-name guessing).
4. The backgrounding notice's no-polling instruction reconciled with 1–3: with a hard kill bound, the no-polling contract becomes tenable *because* nothing can outlive its bound.

*Co-authored with AI: OpenCode (huggingface/zai-org/GLM-5.3-Flash)*

