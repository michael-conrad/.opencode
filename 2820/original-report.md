workflow: PR filing checklist permits blind filing — no pre-file remote-pointer re-check, no post-file merge-state poll
=====
## Summary

Two steps are absent from the git-workflow-pr pre-create checklist and the post-create flow, and their absence let an agent file an unusable PR without any step noticing: (1) remote-pointer freshness is verified once at branch creation (git-workflow-branch rule 2) but never re-verified at PR-file time, so trunk movement between branch and file silently produces a CONFLICTING (unmergeable) PR; (2) nothing instructs the agent to poll the filed PR's merge state (mergeable/mergeStateStatus/checks) after creation, so a defective filing goes unobserved until a human reads it. Both omissions executed in a real cycle on 2026-12-05 (algonquian-library PR #121): filed CONFLICTING with a red pr_scope tier after three trunk PRs (#110/#115/#118) merged underneath; the defect surfaced only when the developer asserted the PR "can't be merged".

## Environment

- opencode version: 2.3.0 (session report registered 2.2.7 at session start)
- OS: Linux 6.8.0-147-generic (x64)
- Terminal: Unavailable (terminal env vars not set)
- Shell: /bin/bash
- Install/channel: latest
- Active plugins: ./plugins/vacuum-retention; hooks .opencode/hooks/ pre-commit + pre-push (both ok)

## Reproduction

1. In a consuming repo, create a feature branch and record trunk tips as verified (= origin/main).
2. While implementing, let trunk move (e.g. three PRs merge, including large touches to the same files the branch tracks).
3. Squash and run `gh pr create` completing the git-workflow-pr rule-2 checklist (commits per item, suite green, verify PASS, dirty-pointer gate, same-scope enumeration) — every step passes; none consults the remote tip again.
4. The filed PR reports mergeable=CONFLICTING / mergeStateStatus=DIRTY (and, here, a red `pr_scope` suite from pre-rebase state). No checklist item, gate, or post-create instruction surfaces it; the agent reports PR filed and stops until the developer reads it.

## Expected Behavior

Pre-create checklist contains an executed remote-pointer re-verification step (fetch origin trunk; compare; block or rebase-on-drift before `gh pr create`), and the post-create flow mandates a post-file poll of mergeable/mergeStateStatus/checks (re-polled after any follow-up push) with the state reported, not assumed.

## Actual Behavior

PR #121 filed blind: CONFLICTING from a stale-hours-old freshness check, pr_scope red carried; the developer detected it manually. Remediation (rebase, suite re-verify, lease-push, body update, post-push poll to MERGEABLE/CLEAN) was all improvised post-hoc; the workflow's own steps never mention them.

