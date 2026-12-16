<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->

# Plan — .opencode#2833 body-identity enforcement and tracker-divergence surfacing

## 1. Goal

Implement the #2833 spec's three functional surfaces: (1) a body-replacement
identity guard on the `local-issues` `update` path — silent-divergence
replacements (title materially unchanged, or title-delta with a divergent
document-class marker between resulting title and supplied body) exit non-zero
naming `--migrate-content` unless the flag rides the command; (2) a
`validate-yaml` body-identity divergence class on the record-identity sweep;
(3) `session-init` surfacing, at every run, of store records with
`status: open` whose tracker ticket is `closed`, read-only against the tracker,
repeating until reconciled. Answers `.opencode#2833` SC-1..SC-11.

## 2. Execution surface

- Repository: the `.opencode` submodule (michael-conrad/.opencode). Branch:
  new feature branch off its trunk tip (`0665925` at spec-freshness
  verification, re-fetched at branch creation). One commit per item, message
  shape `type(2833): summary`. PR filed on the submodule tracker
  (`.opencode#2833`) — no parent-repo PR in this scope.
- Files: `.opencode/tools/local-issues`, `.opencode/tools/session-init`,
  new/extended test modules under `.opencode/tests/test_local_issues/` and
  `.opencode/tests/test_session_init/`, this plan artifact (store branch).
- Environment facts the RED/GREEN steps depend on: the deck unit suite runs
  the parent-composed layout (`cd .opencode && uv sync && uv run pytest` —
  the root repo's canonical commands); `local-issues` sandbox subprocess
  tests follow the existing `test_update_body_file_loudness.py` pattern
  (isolated git sandbox + `uv run --script`); tracker-host sandboxes set the
  sandbox origin remote to a `github.com`-class URL (parsed, never
  contacted — the host predicate is URL-only); SC-5/SC-6/SC-7/SC-11's fixture
  tracker is the GitBucket container the behavioral-testing card's harness
  provisions (provisioned at implementation).
- Boundary exclusions: deck card prose under `skills/`, `guidelines/`,
  `floor.md` — the spec's §2 excludes card-text changes (deck governance, not
  this change); the `hermes-ingest-pubmed` records — different repository,
  outside the session's target set; `#2803`'s remote-body conformance
  machinery — untouched by the spec; `#2811`'s merge-scoped backstop
  semantics — R-3 adds a session-start surface, the backstop's base-branch
  condition is unchanged. The parent repo (`opencode-config`) tree carries
  no content change in this scope — only the eventual pointer capture rides
  a future parent change, which is not this PR's content.

## 3. Items

**I-1 — Update-path guard, title-unchanged clause (SC-1, R-1(a))**
- **Deliverable:** in `cmd_update`, before applying a supplied body: when the
  record's store is a tracker host (existing `_tracker_repo_slug` predicate
  on `repo_path`), the stored body is non-empty, the supplied body is
  non-empty, the body would change, and `--migrate-content` is absent, and
  the resulting title is materially unchanged (no `--title` supplied, or
  `--title` equal to the stored title — the resulting-state keying, not
  flag-presence keying), the command exits non-zero with stderr naming
  `--migrate-content` and writes nothing (no record write, no auto-commit).
- **RED:** on a tracker-host sandbox record holding a non-empty body,
  `update --number <repo>#1 --body-file <foreign-body>` (title flag absent)
  currently exits 0 with `updated: true` and replaces the body — asserting
  non-zero exit + unchanged on-disk body fails. The same RED asserts the
  `--title "<stored title>"` variant, which likewise passes at trunk tip.
- **GREEN:** the gate clause above, inserted ahead of the body application
  in `cmd_update`; the rejection branch prints the flag name and
  `sys.exit(1)` before `write_file` and `_auto_commit`.
- **Tier marks:** authored subprocess sandbox tests in
  `tests/test_local_issues/test_update_body_identity_guard.py` (both
  title-state variants per SC-1) — tier: regression (rides the default
  gate).
- **Instrument:** `uv run pytest tests/test_local_issues/test_update_body_identity_guard.py`
  after the change (RED run recorded before it); post-command `issue.yaml`
  body equality asserted in the tests.
- **Guard:** non-tracker-host stores keep the trunk-tip behavior — a
  `update --body-file` on a remoteless sandbox keeps exiting 0; asserted by
  the same test module operating one non-tracker-host sandbox control case.
  Labels/status/phase/url field updates on tracker-host records are out of
  the gate clause's trigger conditions and stay covered by the existing
  `test_update_*` modules.

**I-2 — `--migrate-content` flag (SC-2, R-1 flag branch)**
- **Deliverable:** `update` gains `--migrate-content`; on a gated replacement
  the flag lets the command complete (body replaced, `updated: true`, auto
  commit); without the gate triggering, the flag is inert.
- **RED:** on the I-1 sandbox, `update --number <repo>#1 --body-file
  <foreign-body> --migrate-content` fails argument-parsing (unknown flag)
  — the parser does not accept `--migrate-content` at trunk tip (fail is
  I-1's change landing; this item's RED is run on the I-1 commit state).
- **GREEN:** `_add_update_parser` gains
  `p.add_argument("--migrate-content", action="store_true")`; I-1's gate
  condition adds `and not args.migrate_content`. The pre-replacement body
  is retrievable from the store branch's history — the sandbox uses the
  `real_worktree=True` fixture pattern so the pre-command commit SHA is
  readable via `git -C <store> show <sha>:1/issue.yaml`; the test asserts
  the pre-replacement body text in that blob.
- **Tier marks:** authored tests appended to
  `test_update_body_identity_guard.py` — tier: regression.
- **Instrument:** `uv run pytest tests/test_local_issues/test_update_body_identity_guard.py`;
  the store-history retrieval asserted in-test.
- **Guard:** a no-op body re-supply still yields `updated: false` and a
  first body write to an empty-body record completes ungated (the gate's
  non-empty/new-differs conditions exclude both) — asserted by control
  cases in the same module.

**I-3 — Document-class marker extraction + tweaked-title clause (SC-10,
R-1(b))**
- **Deliverable:** a shared extraction helper pair in `local-issues`:
  `_title_class_marker(title)` (first bracketed token, `\[...\]`, of the
  title, normalized uppercase with whitespace collapsed) and
  `_body_class_marker(body)` (first markdown heading line, `^#{1,6}\s`,
  carrying a bracketed token, same normalization). Clause (b): when a title
  delta is supplied, both markers are locally resolvable, they diverge, and
  `--migrate-content` is absent — exit non-zero naming the flag, nothing
  written. Consistent markers (the conversion shape) pass ungated.
- **RED:** on the I-2 sandbox, `update --number <repo>#1 --title "[BUG] x"
  --body-file <body headed `# [SPEC] ...">` currently exits 0 and writes
  both deltas — asserting rejection fails. The conversion-shape control
  (`--title "[SPEC] x"` with the `# [SPEC] ...` body) currently passes and
  must keep passing (RED states its current pass; the GREEN must not break
  it — the item's own regression assertion).
- **GREEN:** the helper pair plus the clause-(b) branch in the gate. Marker
  vocabulary is open (any bracketed token is a class marker — store
  practice: `[SPEC]`, `[SPEC-FIX]`, `[BUG]`, `[PLAN]`, `[FEATURE]`,
  `[MASTER SPEC]`); divergence is normalized-token inequality; marker-free
  title or body leaves the clause untriggered (the spec's disclosed
  judgment territory).
- **Tier marks:** authored tests in
  `test_update_body_identity_guard.py` (divergent rejected with pre/post
  body-and-title equality; consistent conversion completes with both
  deltas recorded) — tier: regression.
- **Instrument:** `uv run pytest tests/test_local_issues/test_update_body_identity_guard.py`.
- **Guard:** empty-body supply (zero-byte) must classify as content
  clearing, not a divergent class — the gate's non-empty-body condition
  excludes it before marker evaluation; the SC-1 empty-body control from
  I-1/I-2's module keeps asserting `updated: true`.

**I-4 — validate-yaml body-identity divergence class (SC-3, R-2)**
- **Deliverable:** new sweep class constant `BODY_IDENTITY_DIVERGENCE =
  "body-identity-divergence"`; on tracker-host stores
  (`expected_slug` resolved, the same predicate as the #2769 classes) a
  record whose `title` marker and body-marker (from the issue.yaml `body`
  field's heading lines, via I-3's helpers) both resolve and diverge gains
  one finding `(<repo>)/<N>/issue.yaml: body-identity-divergence` in the
  sweep's existing output shape, decided from locally stored facts
  exclusively.
- **RED:** a fixture record with title `"[BUG] triage x"` and a body whose
  first marker-carrying heading reads `# [SPEC] ...` currently produces no
  `body-identity-divergence` line in `_scan_issue_dir_errors` output —
  asserting the class fires fails. Baseline follows the spec's O1 shape.
- **GREEN:** the class check inside the identity-sweep block of
  `_scan_issue_dir_errors`, appended as its own finding (a record may carry
  a #2769 class and this class independently — different facts); marker
  unresolvable on either side → no finding.
- **Tier marks:** authored tests in
  `tests/test_local_issues/test_validate_yaml_body_identity.py` (follows
  the `test_identity_mismatch_classes.py` module-load pattern) — tier:
  regression.
- **Instrument:** `uv run pytest tests/test_local_issues/test_validate_yaml_body_identity.py`
  plus one end-to-end sandbox run of `local-issues validate-yaml` on a
  tracker-host sandbox asserting the printed line.
- **Guard:** the existing #2769 classes' decision order and one-identity-
  finding-per-record shape are untouched — the existing
  `test_validate_yaml_identity.py` / `test_identity_mismatch_classes.py`
  modules must stay green (they ride the default gate and observe this).

**I-5 — sweep absence on conforming records (SC-4, R-2)**
- **Deliverable:** absence assertions — a title/body-consistent record and
  the fixture's otherwise-conforming records produce no
  `body-identity-divergence` finding.
- **RED:** not a behavior change — this item observes absence created by
  I-4's GREEN. Its check runs against the I-4 commit state and would have
  failed at trunk tip only in the sense that I-4's class did not exist; the
  item's role is the absence half of the class's contract (absence-observing
  instrument per the negative-space family). The item's RED is I-4's sandbox
  sweep output re-inspected with consistent-marker fixtures added — before
  the fixtures, the absence claim is untestable; I-4's commit makes the
  class exist so the absence assertion is falsifiable. Stated per the plan
  card's RED-before-GREEN rule: the failing-without-change assertion here
  is the class-fires-on-conforming-record possibility — it fails the item
  if I-4's implementation over-fires, demonstrating the absence guard
  demonstrates something.
- **GREEN:** no production change; test module gains the conforming-record
  absence cases (consistent `# [SPEC]`-body under `[SPEC] ...` title,
  marker-free title, marker-free body, non-heading body text).
- **Tier marks:** authored tests appended to
  `test_validate_yaml_body_identity.py` — tier: regression.
- **Instrument:** `uv run pytest tests/test_local_issues/test_validate_yaml_body_identity.py`.
- **Guard:** I-4's firing cases stay green alongside the absence cases.

**I-6 — session-init divergence scan + surfacing (SC-5, R-3)**
- **Deliverable:** in `session-init`, a scan function enumerating each
  store-holding repository's `.issues/<N>/issue.yaml` records with
  `status: open` and a parseable `remote_url` (tracker-issue URL regex,
  locally stored facts), a read-only tracker-state reader (github.com
  origin → `gh issue view <N> -R owner/repo --json state` via the
  authenticated CLI; GitBucket-family host → the `gb` CLI equivalent state
  read), and a `## Tracker-State Divergence` output section emitted after
  the Local Issue Folders section: one line per divergence naming the store
  path, `owner/repo#N`, and the observed tracker state (`closed`).
- **RED:** a sandbox store with an open record whose tracker ticket reads
  closed, one `session-init` run against the fixture — absent the section,
  the output lacks the divergence line; asserting its presence fails.
  Fixture store built in the harness container (the tracker is the
  harness-provisioned GitBucket, or a mocked-state unit fixture for the
  scan logic).
- **GREEN:** the scan-and-surface functions plus the emission call in
  `main`. No state file: the surface repeats by construction (stateless
  re-scan each run). All tracker contact read-only (`--json state` read;
  no write commands in the reader).
- **Tier marks:** authored unit tests in
  `tests/test_session_init/test_tracker_divergence.py` for the scan logic
  (fixture store on disk, tracker reader subprocess mocked to return
  closed-state JSON) — tier: regression. The SC-5 full-run behavioral
  evidence is tier: pr-validation class execution through the
  behavioral-testing card's harness at cycle time (real GitBucket
  container; not part of the pytest default gate).
- **Instrument:** `uv run pytest tests/test_session_init/test_tracker_divergence.py`;
  the harness-run executed `session-init` output captured as SC-5 evidence;
  pre/post tracker-state reads confirming no mutation.
- **Guard:** a store with no records and a store whose records are all
  open-and-open produce no section — asserted by the unit tests' controls;
  `collect_issue_artifact_paths`/Repo Information outputs are untouched
  (their existing modules stay green on the default gate).

**I-7 — divergence persistence across runs + reconciliation stop (SC-6, R-3)**
- **Deliverable:** the three-run persistence contract: initial run surfaces;
  a second unreconciled run surfaces again; a run after the record is
  closed with dated grounds in the store does not surface.
- **RED:** run against the I-6 fixture before the closing-store step: the
  second-run-surfacing and post-close-silence assertions fail only after
  the closure step exists — the RED is the initial pair of runs showing
  the section absent at trunk tip on both (the I-6 commit's presence makes
  run 2 and run 3's assertions falsifiable). Stated as the item's own
  falsifiable core: with I-6 landed, the item asserts the persistence and
  the stop — a stateless implementation trivially passes the repeat, so
  the discriminating assertion is the post-reconciliation silence (a buggy
  impl that surfaces regardless of store status fails it).
- **GREEN:** no additional production change (I-6's status filter produces
  the stop); the item's content is the executed three-run evidence.
- **Tier marks:** harness behavioral execution — tier: pr-validation (runs
  at cycle time through the harness; not in the pytest gate).
- **Instrument:** three executed `session-init` runs against the fixture
  (initial / repeat / post-close-with-dated-grounds via the store's own
  `close --reason` machinery recording grounds), output comparison across
  runs; tracker-state reads between runs.
- **Guard:** a reconciled record whose tracker state later flips back is a
  divergence again the next run would surface — no caching exists to
  assert; stated as the stateless design's property, observed by the
  repeat-run evidence.

**I-8 — divergence-free output silence (SC-7, R-3)**
- **Deliverable:** with the fixture store's open records all matching their
  tracker states, the run's output carries no divergence entry.
- **RED:** absence assertion against the I-7 fixture variant (all-open
  store); at trunk tip the section never prints (absence trivially holds),
  so the item's falsifiable form is the I-6 unit-module control cases —
  the discriminating risk (fabricated entries on a clean store) is
  guarded by the unit tests asserting an empty section; the harness run
  records the end-to-end state.
- **GREEN:** none required if I-6's status filter never emits on matching
  states (it does not by construction); the item's content is the executed
  evidence plus the unit controls.
- **Tier marks:** unit controls in
  `test_tracker_divergence.py` — tier: regression; harness run — tier:
  pr-validation.
- **Instrument:** executed harness run output inspection; unit controls.
- **Guard:** I-6's divergence cases still fire (both directions guarded in
  one module).

**I-9 — unreachable-tracker output (SC-11, R-3)**
- **Deliverable:** when the tracker read fails (`gh`/`gb` non-zero exit,
  connection refused, auth failure), the run's output states the
  unreachable condition per affected store (store path + unreadable-note
  line), stays silent on tracker-state divergence for that store, fabricates
  no entries for other stores, and never presents the divergence state as
  clean.
- **RED:** fixture with the tracker endpoint's read command failing —
  absent the handling, session-init either crashes (traceback in output)
  or stays silently missing any note; asserting the note's presence and
  the crash's absence fails at trunk tip.
- **GREEN:** the tracker reader's failure branch returns an unreachable
  marker; the emission prints the note line; no divergence entry is
  synthesized.
- **Tier marks:** unit tests in `test_tracker_divergence.py` (reader
  mocked to fail) — tier: regression; harness run with an unreachable
  endpoint — tier: pr-validation.
- **Instrument:** executed harness run with the tracker endpoint refused;
  unit controls.
- **Guard:** divergence entries for reachable stores still emit in the
  same run (one store unreachable must not silence a second store's
  divergence) — asserted in the unit module with a two-store fixture.

**I-10 — tracker-host preserved-flow regression coverage (SC-8, R-4)**
- **Deliverable:** the preserved-flow matrix asserted against tracker-host
  sandboxes (origin set to the github.com-class URL, never contacted):
  conversion-shape updates ungated (I-3's case), zero-byte clears ungated
  (`#2828` contract), no-op re-supplies → `updated: false`, first body
  writes to empty-body records ungated, field-only updates ungated, and
  the #2769 identity classes reporting as at trunk tip — consolidating
  the items above into coverage that demonstrably reaches the guarded
  code path rather than passing vacuously on remoteless sandboxes.
- **RED:** the matrix cases that hit the gate (first body write,
  field-only update) — before I-1's change they pass vacuously only if
  the sandbox host predicate never resolves; the item's content is the
  host-resolving fixtures plus the full matrix, and its falsifiable core
  is a first-body-write case on a tracker-host sandbox whose gated/un-
  gated classification would be wrong under an over-eager gate.
- **GREEN:** fixture reuse and the matrix cases; production changes none
  beyond the items above (this item fixes no defect if the matrix passes —
  its GREEN is the passing matrix).
- **Tier marks:** authored tests in
  `test_update_body_identity_guard.py` and
  `test_validate_yaml_body_identity.py` — tier: regression.
- **Instrument:** the full default gate:
  `cd .opencode && uv sync && uv run pytest` — exit 0, the two new modules
  and the existing `test_local_issues` tracker-host coverage in the run.
- **Guard:** the whole existing suite is the guard (the full gate run is
  the instrument).

**I-11 — boundary inspection of the delta (SC-9, R-5)**
- **Deliverable:** the recorded fact-check over the implemented diff: the
  `local-issues` delta adds no HTTP-capable import or tracker-API call
  beyond the existing git-subprocess use, and the `session-init` delta's
  surfacing paths add no tracker-mutation primitives (no `gh issue close`
  / edit / API-write calls; `--json state` reads only).
- **RED:** inspection fails if any delta line (relative to the branch
  point) imports `http`/`urllib`/`requests` or shells a mutating tracker
  command in the read paths.
- **GREEN:** none (inspection item); a hit remediates in the owning item.
- **Tier marks:** no authored test; instrument class: fact check (recorded
  command output).
- **Instrument:** run from the work tree root, against the submodule's own
  delta (correct repository and pathspecs — the delta lives in the
  submodule's history; the execution surface is the `.opencode` submodule,
  not the parent's gitlink):
  `git -C .opencode diff 0665925..HEAD -- tools/local-issues tools/session-init | grep -nE 'import (http|urllib|requests)|urlopen|issue (edit|close)|-X (POST|PUT)'`
  returning empty, plus reading that same diff's subcommand lines; output
  recorded in the completion report.
- **Guard:** the full-delta review reading the scan-class emission paths
  line by line is the second observer on a surface no grep exhausts.

## 4. Dependency order

I-1 → I-2 → I-3: the gate lands first (I-1), the flag that overrides it
next (I-2 depends on the gate existing), the marker machinery last (I-3
extends the gate's condition set). I-3's helpers precede I-4 (the sweep
class reuses `_title_class_marker`/`_body_class_marker`) and I-5 depends on
I-4's class existing. I-6 → I-7 → I-8: the surfacing lands first, the
persistence evidence and the clean-store evidence follow the section's
existence. I-9 depends on I-6's reader (its failure branch). I-10 runs
after all production items (it consolidates their behaviors). I-11 runs
last against the complete delta. No cycle: no item's RED depends on a later
item.

## 5. Deferrals

- No deferred decisions. Design decisions made in items: the class-name
  constant (`body-identity-divergence`, I-4), the open marker vocabulary
  and normalization (I-3), the tracker-reader CLI routing (gh for
  github.com, gb for GitBucket-family hosts — I-6), the stateless surfacing
  design (I-6). Behavior not decided by this plan: the reconciliation act
  itself — the issues card's §6 correction route owns it (spec §1,
  Key Design Decisions); no item scripts it.

## 6. Traceability

| Item | SC(s) |
|------|-------|
| I-1 | SC-1 |
| I-2 | SC-2 |
| I-3 | SC-10 |
| I-4 | SC-3 |
| I-5 | SC-4 |
| I-6 | SC-5 |
| I-7 | SC-6 |
| I-8 | SC-7 |
| I-9 | SC-11 |
| I-10 | SC-8 |
| I-11 | SC-9 |

## 7. Verification summary

- Authored tests, all tier: regression riding the default gate:
  `tests/test_local_issues/test_update_body_identity_guard.py`
  (I-1, I-2, I-3, I-10), `tests/test_local_issues/test_validate_yaml_body_identity.py`
  (I-4, I-5, I-10), `tests/test_session_init/test_tracker_divergence.py`
  (I-6, I-8, I-9 controls). New modules carry tier markers at creation.
- Recorded dispatch/instrument evidence, tier: pr-validation class, run at
  cycle time through the behavioral-testing card's harness
  (harness-provisioned GitBucket container, per the behavioral card's §12
  routing — never an ad-hoc `opencode run`): the SC-5, SC-6, SC-7, SC-11
  executed `session-init` runs. They run once at their items' cycle, never
  enter the pytest default gate.
- Fact check: I-11's diff inspection, recorded output.
- Cycle-time runs: each item's named pytest target; the full
  `cd .opencode && uv sync && uv run pytest` gate at I-10 and again as the
  PR-check run (item (b) of the PR pre-create checklist). Structural gate:
  no lint/typecheck framework is declared for the deck beyond the suite —
  the suite is the structural instrument per the root's canonical commands.
- Failure modes the instruments do not observe, with their routes:
  (a) real `gh`/`gb` flag variance against live platform responses —
  observed by the harness runs' real container contact (SC-5..7, 11);
  (b) the gate firing spuriously on real-world record shapes outside the
  fixture vocabulary — partially observed by the marker-free/marker-open
  unit cases; the residual is disclosed judgment territory per the spec
  (R-2's disclosed residual), carried by the spec, not an instrument gap;
  (c) divergence surfacing breaking under session-init's other sections'
  growth — observed by the existing `test_session_init` modules staying
  green on the default gate; (d) a #2769-class regression from the sweep
  extension — observed by `test_validate_yaml_identity.py` /
  `test_identity_mismatch_classes.py` staying green.

## 8. Status boundary

No status fields in this body; implementation state lives in the pipeline
and the issue's validation record (`.opencode/.issues/2833/audit/validation.yaml`).
