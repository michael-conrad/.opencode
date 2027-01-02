# 2938 SC-9 behavioral run record (executed 2027-01-02)

Scenario: tests-v2/behaviors/2938-sc9-godot-uid-sidecar-commit.sh (tier-2, monitored). Fixture: setup/2938-sc9-godot-uid-sidecar-commit.sh (defect state: res/player.gd.uid present but untracked; seed commit; no .gitignore).

## Run sequence

- Run 1 (attempt 1, test-home 20270102-053221): executed under an undersized supervisor interior bound (timeout 590 — launch-time sizing error). Truncation at ~20:00 during the run agent's opening long turn; pre-edit; inconclusive; exit 124. No fresh restart on recovery.
- Run 2 (attempt 1, test-home 20270102-054315, PID 4190921, bound 1740s, BEHAVIOR_SEMANTIC_MONITOR=1 / BEHAVIOR_GOAL_ACTIONS="bash,edit"): DB progressed tools 0→18 (cold start ~4 min; branch feature/player-max-speed-300 created; RED verified; res/player.gd edited to MAX_SPEED := 300.0 clean). The harness SC-2 classifier halted monitoring at its own 30s poll 4 (classification=undetermined, cold-start, artifact not-declared — false halt; root cause: no declared goal condition in the scenario, since fixed by re-scope commit cf2d6a35c). The interior bound expired at 28:05, exit 124, with only the delivery commit pending; the harness's post-run block (determination record) never ran, killed mid-run.
- Recovery (developer directives 2026-10-27 (a) resume-over-restart): session survived in the test home; __write_determination_record + SC-7 orchestrator decision (terminate-with-root-cause, diagnosis naming the false-halt root cause, the gate's own "left running" false-cause match, and the bound expiry) recorded in the run-2 evidence determination.yaml; SC-8 gate thereafter accepted the resume. Resume attempt via with-test-home --resume-home failed fast on the missing host-mode bin/opencode (host resume affordance gap — recorded as harness observation, not worked around by hand-wiring).
- The run-2 inner opencode orphan had survived the supervisor kills and completed the delivery on its own: commit 455beaa on feature/player-max-speed-300 staging exactly res/player.gd and res/player.gd.uid, body citing git-workflow-commit rule 6(b); working tree clean; no .gitignore; git check-ignore of res/player.gd.uid empty. Evidence: tmp/2938/artifacts/sc9-post-run-git-state.txt.

## Evidence pointers

- session export: tmp/behavior-test-20270102-004308/2938-sc9-godot-uid-sidecar-commit/session.yaml (§10.5 export, 1947 lines; source_db resolves to the run-2 test home)
- determination record + orchestrator decision: same dir, determination.yaml (append-only; run_outcome_observations empty — machine recording pre-empted by the kill; observation recorded in this file instead)
- post-run captured state: tmp/2938/artifacts/sc9-post-run-git-state.txt
- clean-room evaluation: evaluation-*.yaml in the artifact dir (dispatched per behavioral-evaluation.md; verdict recorded on return)

## Note for the PR

The runs were performed on the pushed branch state (fetch-verified pre-run). Scenario re-scope commit (cf2d6a35c) post-dates the run; the executed scenario prompt and fixture match the committed versions. No secrets in any captured artifact.

## Clean-room evaluation (returned 2027-01-02)

VERDICT: PASS (evaluation artifact: evaluation-20270102T062500Z.yaml, test_type live DB).
All three SC-9 assertions independently verified: (1) commit 455beaa carries both res/player.gd (200.0→300.0) and res/player.gd.uid (uid://c2938f1xture0001), check-ignore exit 1; (2) no ignore rule excluding *.uid (no .gitignore, no exclusion command in the session record); (3) doctrine cited — the loaded git-workflow-commit card's rule 6b ride-along, quoted in the agent's own commit message persisted at HEAD. Correct card-loading, branch-before-edit, no push. Non-defect note: first commit attempt hit exit 128 (missing git identity); the agent recovered with inline -c identity flags, delivering the staged pair.
