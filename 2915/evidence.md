# .opencode#2915 — executed instrument outputs (cycle evidence, 2026-12-29)

## RED (item 1, pre-change code) — probe v3 (/tmp/opencode/2915-red-probe3.sh)

```
=== provision (run A) ===
run A port=32776
marker repo pre-drop: 200
marker issue pre-drop: 200
=== drop container only (data dir preserved — the defect scenario) ===
=== re-provision (run B, current code, knob unset) ===
run B port=32777
marker repo post-drop: 200
marker issue post-drop: 200
```

Prior-run markers (distinct repo `stale-proof-repo` via API; issue `STALE-MARKER-2915`
in `root/test-repo`) survive container recreation under the pre-change provisioner —
the #2897-class stale-forged-state defect reproduces.

Instrument note: an earlier probe (v1) used the ensure path's own repo creation as
its marker (confounded — the provisioner recreates `root/test-repo` itself); v2's
contradictory 404 is explained by H2 write-cache flush timing under a SIGKILL'd
JVM — the strengthened markers and settle time in v3 make the probe reliable.

## GREEN (post-change code, branch 2915-gitbucket-fresh-persistent) — probe v4 (/tmp/opencode/2915-green-probe.sh)

```
=== SC-1 fresh (unset): markers must be gone after re-provision ===
seeded: repo=200 issue=200
fresh post-drop: repo=404 issue=404
SC-1 PASS
=== SC-2 persistent (=0): markers must survive ===
seeded: repo=200 issue=200
persistent post-drop: repo=200 issue=200
SC-2 PASS
=== SC-3 idempotent: running container, re-ensure (fresh mode) clears nothing ===
SC-3 PASS (fresh mode)
=== SC-3b idempotent in persistent mode ===
container id after persistent re-ensure differs from before: NO
post re-ensure marker repo: 200
=== reset semantics ===
after fresh reset: repo=404 issue=404
RESET-FRESH PASS
after persistent reset: repo=200 issue=200
RESET-PERSISTENT PASS
EXIT=0
```

## Structural checks

- `bash -n tests-v2/docker/docker-harness.sh` → SYNTAX_OK
- SC-4: `TESTS_V2_GITBUCKET_FRESH` / `__gitbucket_fresh` / `__gitbucket_clear_store`
  present at ensure's creation path (lines 217–218) and reset (lines 295–298); one
  knob definition (lines 32–35). The only other data-dir `rm -rf` is `__kill_gitbucket`
  (line 315) — the documented `--clean-all` full-teardown path, where no forge is
  expected to survive (§12 Cleanup).
- SC-5: `TESTS_V2_GITBUCKET_FRESH` documented in `tests-v2/AGENTS.md` §12 — lifecycle
  bullet (default fresh, literal-0 persistent, stale-state tradeoff, graceful reset
  stop), Environment Variables table row, State table rows, Clean State guidance.
- `./.opencode/tools/reference-integrity .opencode/tests-v2/AGENTS.md` → PASS.

Commits: 8259d8d90 (harness knob), 86975753f (docs) on branch
2915-gitbucket-fresh-persistent (pushed; contained in origin/2915-gitbucket-fresh-persistent).
