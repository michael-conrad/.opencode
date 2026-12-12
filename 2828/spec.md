# [SPEC-FIX] local-issues update — body-file silent flag ignore and misleading success report

Converted in place from bug report `.opencode#2828` (work-entry conversion, `issues` card §5). Triage verdict rendered 2026-12-12 against the post-freshness-sync tree (root repo and `.opencode` submodule pulled to remote trunk tips; `read` of the source verified the guard).

## 1. Intent and Executive Summary

**Problem Statement.** `./.opencode/tools/local-issues update --number <repo>#N --body-file <file>` deviates from the deck's hard-fail/no-silent-flag-ignore rules in three related ways: (1) a zero-byte body file is silently ignored — `issue.yaml`'s `body` is left unchanged — while the command exits 0 and prints `updated: true`; (2) a nonexistent body-file path is silently ignored by the same guard (`read_file` returns `""` for `FileNotFoundError`, `local-issues` ~line 291–295, feeding the `if body:` test at ~lines 1812–1815) while printing the same `updated: true`; (3) more generally, the command prints `updated: true` unconditionally at completion — even when nothing was applied (`changed` never set) — so the success report does not reflect what the command did.

**Root Cause / Motivation.** The body-update path guards on the file's content — `if args.body_file: body = read_file(Path(args.body_file)); if body: issue["body"] = body; changed = True` — which makes empty content indistinguishable from a flag that was never passed. Consequence in practice, observed during the triage conversion of NewsRx/hermes-ingest-pubmed#373 (2026-12-09): a converted record's local `issue.yaml` body could not be emptied to match the converted-record convention (records like `.opencode#302`/`.opencode#360` carry empty bodies), so a non-empty spec-summary body had to be written instead. The silent path also hides a typo'd file path from the caller.

**Approach Chosen.** Make the body-file argument always loud: `update` SHALL apply a passed `--body-file` value to the record's `body` field even when the content is empty (matching the converted-record convention), SHALL fail non-zero when the named path does not exist, and SHALL report `updated` truthfully — `updated: true` only when the invocation actually mutated the record, `updated: false` otherwise. The empty-content apply path is chosen over hard-failing on empty bodies because the converted-record convention depends on empty bodies being settable.

**Alternatives Considered & Why Discarded.**
- *Hard-fail on empty body file* — the bug report offered it as an acceptable outcome; discarded because it would permanently block the converted-record empty-body convention (the practical need that surfaced the defect).
- *Only fix the `updated` report, keep silent skip* — discarded: violates the no-silent-flag-ignore rule; the caller learns nothing about why the request did not apply.

**Key Design Decisions.**
- Existence of the body-file path is checked before content is trusted: a missing path is an error, not an empty apply (a caller passing a wrong path needs the failure, not a body wipe). Empty-content applies remain valid for an existing file.
- `updated` becomes an honest boolean of `changed`; callers scripting against the tool get an observable distinction between "applied" and "no-op". Tradeoff: any consumer treating today's unconditional `true` as a heartbeat sees a changed value — no such consumer was found in the deck or store tooling.

**User Intent / Original Prompt.**
- Developer directive, 2026-12-12: "triage .opencode#2828".
- Observed failure, `.opencode#2828` (filed 2026-12-09): "`update --body-file` with a **zero-byte** body file exits 0, prints `updated: true`, and silently leaves `issue.yaml`'s `body` unchanged. … In neither case should the tool print `updated: true` for an unapplied flag request."

## 2. Not Included

- The `create` subcommand's flag handling — covered by the delivered `.opencode#1574` fix (different command, different mechanism).
- Any change to `read_file`'s generic read helper semantics — the requirement targets `cmd_update`'s body-file path only, leaving the helper's callers untouched.
- The `comment` command — not implicated by the observed failure.

## 3. Requirements

- **R-1.** The `update` command, given `--body-file` naming an existing file with empty (zero-byte) content, SHALL set the record's `issue.yaml` `body` field to the empty string and record a change (`changed` = true), matching the converted-record convention.
- **R-2.** The `update` command, given `--body-file` naming a path that does not exist, SHALL exit non-zero with an error naming the missing path, and SHALL NOT modify the record.
- **R-3.** The `update` command SHALL NOT print `updated: true` unless the invocation mutated the record's `issue.yaml` (the `changed` condition holds); when no change was applied it SHALL report `updated: false` (or the tool's non-success equivalent) for the invocation while still exiting 0 for a well-formed no-op.
- **R-4 (preservation).** The `update` flags that currently apply — `--title`, `--status`, `--phase`, `--labels`, `--github`, `--remote-url`, and `--body-file` with non-empty content — SHALL behave as before and continue to set `changed` and update `updated_at`. The auto-commit and qualified-number output behavior of a mutating `update` SHALL be preserved.
- **R-5 (behavior negation).** The `update` command MUST NOT silently ignore any argument it accepts: there is no flag value for which the command both declines to act on the request and reports success.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|---|---|---|---|
| SC-1 | `update --body-file <existing-zero-byte-file>` on a registered record leaves `body: ''` in the record's `issue.yaml` and `updated_at` advanced | behavioral | Behavioral test harness run: create a temp-store record, run the update, read `issue.yaml` through the tool, assert empty body and `updated: true` |
| SC-2 | `update --body-file /nonexistent/path` exits non-zero, prints the missing path in its error, and leaves the record's `body` unchanged | behavioral | Behavioral test harness run: assert exit code, grep error output for the path, assert `body` byte-identical to pre-run capture |
| SC-3 | `update` invoked with a well-formed argument set that mutates nothing (e.g. re-setting the current title) prints `updated: false` and exits 0 | behavioral | Behavioral test harness run: capture output, assert `updated: false`, assert `issue.yaml` unchanged |
| SC-4 | A mutating `update` (e.g. `--body-file` with non-empty content) applies the change, prints `updated: true`, and auto-commits on the store's `issues-data` branch — the pre-fix behavior holds | behavioral | Behavioral test harness run: assert output, assert `issue.yaml` body matches file content, assert store git log carries the auto-commit |
| SC-5 | No `argparse`-accepted `update` argument value combination both declines to act and yields `updated: true` | behavioral | Behavioral test harness sweep over each accepted flag with empty/absent value payloads, asserting the R-3 invariant per case |
| SC-6 | The empty-body path supports the converted-record convention: after SC-1's run, the record reads with an empty body through `local-issues read` | structural | Run `local-issues read --number <temp>#N --type full` on the temp store record and inspect the parsed `body` field |

## 5. Dependencies

| Reference | Relationship | Status |
|---|---|---|
| `.opencode/tools/local-issues` (script) | The deliverable — `cmd_update` (~lines 1801–1824) and the `--body-file` argument registration (~line 2841) | satisfied |
| `issues` card §7 store tooling posture | Behavioral tests run against a temp store registered through the tool's own flows, never ad-hoc file surgery | satisfied |
| Behavioral test harness (`tests-v2`) | Test surface for SC-1..SC-5 instruments | pending |

## 6. Traceability

| Requirement | Success criteria |
|---|---|
| R-1 | SC-1, SC-6 |
| R-2 | SC-2 |
| R-3 | SC-3, SC-5 |
| R-4 | SC-4 |
| R-5 | SC-5 |

## 7. Documentation Sources

| Source | Type | Location | Verification |
|---|---|---|---|
| Bug report `.opencode#2828` | Issue (remote body) | `https://github.com/michael-conrad/.opencode/issues/2828` | Read 2026-12-12 via `gh issue view` |
| `local-issues` source | Code | `.opencode/tools/local-issues` lines 1812–1815 (`cmd_update` body guard), 2841 (`--body-file` arg) | Read/grep 2026-12-12 in this session |
| `read_file` helper | Code | `.opencode/tools/local-issues` lines 291–295 (returns `""` on `FileNotFoundError`) | Read 2026-12-12 in this session |
| Converted-record convention (empty bodies) | Store records | `.opencode/.issues/302/`, `.opencode/.issues/360/` `issue.yaml` bodies | Grep of store 2026-12-09 per `.opencode#2828`; cited from the report |

## 8. Cost Frame

- SC-1..SC-5 instruments: a behavioral harness scenario against a scratch store — minutes of setup and run; skipping them costs a silent data-loss-adjacent defect re-shipping (a wrong-path `--body-file` wipes nothing but hides the mistake; a false `updated: true` corrupts scripted callers).
- SC-6: one `read` invocation; skipping it costs the converted-record workflow failing again at the next triage conversion.

## 9. Edge Cases

| Condition | Expected behavior | Resolution |
|---|---|---|
| `--body-file` content is empty because the file path does not exist | Non-zero exit naming the path; record untouched (R-2) | Existence check before content trust |
| `--body-file` names an existing zero-byte file and other flags are also passed | Body set to `''`; other flags applied in the same invocation; single auto-commit (R-1, R-4) | `changed` set by either path; one write, one commit |
| `update` invoked with no mutating flags at all | Exit 0, `updated: false`, no auto-commit, no `updated_at` churn (R-3) | Report reflects `changed` |
| `--body-file` content is whitespace-only | Applies as given — the file's literal content is the body; empty-vs-whitespace is the caller's choice, not the tool's (R-5) | No content policy added |
| Update on a record already `closed`, including an empty-body body-file pass | Body applies; closed-state fields (`closed_at`, `close_reason`) are handled by the existing guard unchanged (R-4 preservation) | Existing post-`changed` guard untouched |
| `--body-file` passed to a record in a pull-only repo / non-store host | The command's existing `_reject_pull_only`/`_reject_non_store_host` refusals fire before body handling (unchanged) | Guard order preserved; not an SC (existing behavior) |

## 10. Completion gate

Every success criterion in §4 passes — on the executed instrument outputs — before this deliverable is complete; partial implementation is not permitted.

🤖 OpenCode (ollama-cloud/glm-5.3-flash) ✅
