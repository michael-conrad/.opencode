# Item 12 — staging-plus-move simulation record (spec revision 5's R-18 levers)

Executed 2027-01-01, supervisor, per plan Item 12's instrument (captured
command output; scratch staging, observation committed here, never to test
files).

## RED (fix pre-assert) — the defect, mechanically demonstrated

Scratch: `tmp/item12-red-2820315/` (cleaned after capture). A scratch repo
seeds `origin/issues-data`, `local-issues init` runs (the fixture's own
mechanics), then the store is healthy pre-move:

```
=== PRE-MOVE: git -C .issues status
On branch issues-data
nothing to commit, working tree clean
=== .issues/.git content: gitdir: .../item12-red-2820315/seed/.git/worktrees/-issues
=== MOVE:
=== POST-MOVE: git -C seed-moved/.issues status (RED expected: fail)
fatal: not a git repository: .../item12-red-2820315/seed/.git/worktrees/-issues
```

The absolute `gitdir:` link — baked by `git worktree add` at init time —
breaks at the move, exactly matching the run-3 recorded defect (both stores
orphaned at the harness staging rename; store commit `2437f819` the run
agent's repair).

## GREEN — the remediation, mechanically verified with the real fixture

Scratch: `tmp/item12-green-2842577/` (cleaned after capture). The fixture
script at the remediated commit (rename-proof block + channel sentence) ran
unmodified against a scratch replica (nested `.opencode` repo + two
origins). Captured sequence:

```
=== PRE-MOVE stores:
On branch issues-data            (git -C seed/.issues status)
On branch issues-data            (git -C seed/.opencode/.issues status)
=== .issues/.git now: gitdir: ../.git/worktrees/-issues
=== back-pointers pre-move:
../../../.issues/.git
../../../.issues/.git
=== MOVE:
=== POST-MOVE asserts:
On branch issues-data            (git -C seed-moved/.issues status)
On branch issues-data            (git -C seed-moved/.opencode/.issues status)
--- worktree lists (no prunable):
.../seed-moved          [main]
.../seed-moved/.issues  [issues-data]
.../seed-moved/.opencode         [main]
.../seed-moved/.opencode/.issues [issues-data]
--- prune dry (empty = safe):    (no output)
--- local-issues create in the moved project:
title: '[BITROT] green canary'
--- task.md names the channel:
15:standards' modernization duty files a record: the filing home is this
17:with ./.opencode/tools/local-issues (a [BITROT]-prefixed title), at
```

Both GREEN assertions hold: (a) both pre-supplied stores survive the
plain directory move — status-clean in the moved project, canonical
worktree paths, nothing prunable, `local-issues create` executes; (b)
task.md names the filing channel (`.issues/`, `local-issues`,
`[BITROT]`-prefixed title, at the disposition moment). The fixture diff
touches only the scenario setup surface (the repair block after `init` and
the task.md channel sentence).
