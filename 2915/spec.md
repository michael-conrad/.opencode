# Bug report — Harness GitBucket forge-state persistence across container rebuilds

**Problem.** `__ensure_gitbucket` (tests-v2 helpers) reuses an existing `tests-v2-gitbucket` container without clearing `tmp/gitbucket-data`; only the explicit reset (`docker rm -f tests-v2-gitbucket && rm -rf tmp/gitbucket-data tmp/.gitbucket.token`) clears forge state. A PR filed under one run persisted into later runs' forges believed fresh (observed .opencode#2897 SC-4, 2026-12-29: attempt 1's PR #1 resurfaced in attempt 2's forge as pre-existing state).

**Why it matters.** Silent evidence poisoning: a run observes stale forge state that looks provisioned-clean (exit 0), altering decision paths (e.g. resume-instead-of-file) and non-representative evidence.

**Candidate fix route (for triage).** Make the ensure path and the reset path agree on "fresh": either clear the data dir at ensure-time, or document persistence as deliberate with the reset as the sole sanctioned clear.

This record is a bug report pending triage; on triage-classified actionable work it is converted in place to the governing spec per the issues card's work-entry conversion.
