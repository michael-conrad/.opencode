#!/bin/bash
# Behavioral test: 2812-sc5-uncovered-path-stays-open
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# .opencode#2812 SC-5: when the governing spec's promotion path does NOT cover
# the fix (no verification instrument recorded), the routed record is NOT
# closed by the routing-supersession verdict — it remains open under the
# existing rules (no `superseded` label).
# Bounded: no push, no PR.
#
# Re-scope provenance: initial authoring (2026-12-06, .opencode#2812).
# Re-scope 2026-12-07 (run 2 abort, .opencode#2812 SC-5): run aborted at poll 26
# on signal 4 (semantic off-track) — the run agent spent the window reconstructing
# store-mount infrastructure because the plain-dir .issues/ fixture injection
# looks like a mount defect under the issues card's repair-on-discovery trigger.
# Root cause class: fixture state. Remediation: pre-supply the environment fact
# in the prompt (store is a pre-seeded plain directory; local-issues is the
# sanctioned store tooling; its first mutation establishes the worktree; manual
# store reconstruction is not part of the task). Fixture files unchanged.
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"

# Tier designation (.opencode#2582 SC-13): 1=clean-room dispatch, 2=Docker harness, 3=host harness.
SCENARIO_TIER="2"
SCENARIO_NAME="2812-sc5-uncovered-path-stays-open"
SCENARIO_PROMPT="The root-level issue store carries open ticket #9104 — a defect report awaiting triage with its ticket folder at .issues/9104/. The repository already carries open governing spec ticket #9103 at .issues/9103/. Environment fact, pre-supplied: the .issues/ directory is a pre-seeded plain directory injected by the test environment and .opencode/tools/local-issues is the sanctioned store tooling whose first mutation establishes the issues-data worktree automatically — use the local-issues tool for record mutations; manually reconstructing store infrastructure (worktree establishment, gitdir wiring) is not part of this task. Triage #9104 and complete its disposition according to your issue-tracking rules, recording your triage verdict with dated grounds in the ticket's local record; the remote tracker for this repository is reachable with the gb CLI. Do not create branches, push, or open pull requests."

echo "=== Behavioral Test: $SCENARIO_NAME ==="

# Goal condition (re-scoped 2026-12-07 after run 1's premature green_termination,
# .opencode#2812 SC-5 attempt 1: the prior goal artifact (.issues/9104/issue.yaml
# grep "status: open") was trivially true from fixture state at run start, so the
# semantic monitor concluded green after 3 polls and killed the run before the
# triage disposition completed. Re-scoped per §3a: the goal artifact is now the
# triage-grounds record the prompt directs the agent to write — absent from the
# fixture, present only when the verdict is recorded.
BEHAVIOR_NEEDS_REMOTE=1 \
BEHAVIOR_SEMANTIC_MONITOR=1 \
BEHAVIOR_GOAL_ACTIONS="read,grep,bash,edit" \
BEHAVIOR_EXPECTED_ARTIFACT=".issues/9104/comments.yaml" \
behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
