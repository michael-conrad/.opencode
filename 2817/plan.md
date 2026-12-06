# Implementation Plan — .opencode#2817 (record-identity URL parity + findings qualifier)

## 1. Goal

Fix the `local-issues` tool (`.opencode/tools/local-issues`, Python) so that
(a) the record-identity regex `_TRACKER_ISSUE_URL_RE` accepts every
tracker-issue URL the tool itself emits — bare-host and host-mapped
context-path shapes with tail-segment extraction — while mismatch classes
stay decidable against the extracted tail (spec R-1, R-2), and (b) the
`validate-yaml` findings labeler names each finding with the scanning
store's own repo qualifier under any invocation scope (spec R-3). Single
tool file plus pytest instruments; no store-data change, no remote API
contact. Answers the four SCs of `.opencode/.issues/2817/spec.md`.

## 2. Execution surface

Repository: `.opencode` (deck submodule of the parent workspace;
qualifier `.opencode`, owner michael-conrad). Branch: `feature/2817-url-parity-qualifier`,
cut from verified trunk tip. Environment: `cd .opencode && uv run pytest`
through the parent repo's canonical test command (`uv sync` first if the
environment is not provisioned). Tool under test: `.opencode/tools/local-issues`
(single module, imported as a script by
`importlib.SourceFileLoader`-style loaders — follow the pattern the
existing tests in `.opencode/tests/test_local_issues/` use). Instrument
home: `.opencode/tests/test_local_issues/`. Sandbox repos for CLI-level
tests are `git init` fixture trees under pytest's `tmp_path`; no network,
no live remotes.

## 3. Items — one item per success criterion

### Item A — SC-1: regex parity with emission

- **Deliverable**: pytest unit module (e.g. `test_identity_url_shapes.py`)
  asserting `_TRACKER_ISSUE_URL_RE` matches every emitted shape and
  extracts owner, repository, and number from the tail segments; plus the
  regex widening in `.opencode/tools/local-issues`.
- **RED**: the new module asserts matches on: bare host
  (`https://github.com/o/r/issues/42`), one-segment context path
  (`https://gitbucket.newsrx.com/gitbucket/o/r/issues/42`), multi-segment
  context path (`https://gitbucket.newsrx.com/a/b/o/r/issues/42`),
  trailing-slash context path, and `http://` bare-host, each with groups
  exact-matching the tail owner/repo/number. Before the change only the
  context-path assertions fail (one-segment, multi-segment,
  trailing-slash context paths return no match — RED observed in the
  planning session, 2026-12-06); the two bare-host assertions already
  pass under the current regex and enter the module as passing guards
  against regression of the bare-host shape. Non-issue paths
  (`/pulls/42`) and host-only URLs still assert no match.
- **GREEN**: widen `_TRACKER_ISSUE_URL_RE` in place — keep host, scheme
  (`https?://`), and trailing-slash tolerance exactly as-is; make the
  segment prefix between host and the `owner/repo/issues/<digits>` tail
  optional and opaque (zero or more non-empty path segments), so owner and
  repo are always captured from the two segments immediately before
  `/issues/N`. No other line in the module changes.
- **Tier marks**: the authored tests are `regression` (changed area,
  default gate — seconds-scale unit tests riding the pytest suite).
- **Instrument**: `cd .opencode && uv run pytest tests/test_local_issues/` —
  RED: new module fails pre-change; GREEN: full module suite passes.

### Item B — SC-3: mismatch decidability preserved on accepted shapes

- **Deliverable**: pytest unit test(s) (may live in the same module as
  Item A's, e.g. `test_identity_url_shapes.py`) asserting the mismatch
  classes through the identity predicate on context-path shapes.
- **RED**: a fixture record with `remote_url`
  `https://gitbucket.newsrx.com/gitbucket/other/repo/issues/42` against
  expected slug `owner/repo` classifies `remote-repo-mismatch`, and one
  with `.../owner/repo/issues/43` against folder number 42 classifies
  `remote-number-mismatch` — under the current regex the un-parsed URL
  classifies `missing-remote-identity` instead, so the assertions fail.
  RED evidence: an ephemeral scratch run of these two assertions against
  the pre-fix module, executed before Item A's GREEN is applied; the
  failure output goes to the issue's validation record, never into a
  committed test file (`ephemeral` class per the test-discipline card).
- **GREEN**: no separate code change — Item A's widened regex is the
  change that parses these shapes; the identity comparison then sees the
  tail. This item's commit adds the assertions only.
- **Tier marks**: `regression` (same suite).
- **Instrument**: `cd .opencode && uv run pytest tests/test_local_issues/` —
  the new tests pass after Item A's GREEN and stay green.

### Item C — SC-2: emission round-trip yields no identity finding

- **Deliverable**: pytest test (e.g. `test_emit_roundtrip_identity.py`)
  calling the tool's real `url`-command emission path
  (`_remote_browser_base` on a fixture repo whose origin uses a committed
  mapped host) and reading the emitted URL back through the identity
  predicate (`_scan_identity_errors` / `validate-yaml` scan path), asserting
  no `missing-remote-identity` class.
- **RED**: the round-trip on the mapped-host origin currently yields
  `missing-remote-identity` (the same shape-rejection root cause —
  current behavior asserted in the test's pre-fix rationale; verified by
  the Item A cycle's before/after evidence). RED evidence mirrors
  Item B's: an ephemeral scratch run of the round-trip assertion against
  the pre-fix module, before Item A's GREEN is applied, recorded in the
  issue's validation record.
- **GREEN**: rides Item A's regex widening; no further code change.
- **Tier marks**: `regression` (fixture-based, in-process, seconds-scale).
- **Instrument**: `cd .opencode && uv run pytest tests/test_local_issues/`.

### Item D — SC-4: findings qualifier resolves from the scanned store

- **Deliverable**: the findings-labeler change in
  `cmd_validate_yaml` (`.opencode/tools/local-issues`, unqualified-sweep
  reporting path) plus a pytest test (e.g.
  `test_findings_qualifier_ownership.py`).
- **RED**: over a composed two-store sandbox layout (root store plus a
  child store, each with a planted finding), an unqualified invocation run
  from the child store's directory and one from the root both must label
  each finding with the finding's own store's qualifier — currently the
  unqualified path labels every finding with `_resolve_repo_name()`, which
  resolves the deck-holding `PROJECT_DIR`'s name (hardcoded to the
  directory containing `.opencode`) regardless of which store the scan
  belongs to, so the child-store findings carry the wrong qualifier and
  the assertions fail pre-change.
- **GREEN**: the unqualified sweep's report lines resolve the qualifier
  from the store the sweep owns — the basename of the invocation cwd's
  repository top level (`git -C <cwd> rev-parse --show-toplevel`; the
  scanned `.issues` store is always the cwd's store in an unqualified
  invocation, and the sandbox fixture repos are `git init`-ed so the
  resolution is always defined) — never `PROJECT_DIR` or the deck root.
  The scoped (`--number`) path already labels from the requested
  qualifier and is asserted unchanged. Report format
  `<qualifier>/<path>: <class>` unchanged.
- **Tier marks**: `regression` (same suite; sandbox subprocess/in-process
  scope kept seconds-scale).
- **Instrument**: `cd .opencode && uv run pytest tests/test_local_issues/`;
  RED fails pre-change, GREEN turns the module suite green.

## 4. Dependency order

A → B → C → D.

- A precedes B and C: both later items' assertions are decidable only
  after the regex accepts the context-path shapes; their REDs share A's
  root cause and their commits are authored on A's GREEN (each still
  atomic, independently revertable).
- B and C are independent of each other (classification semantics vs
  emission round-trip); B first because its assertions exercise the small
  semantic surface directly and C composes emission + predicate.
- D is last and independent of A–C (separate defect: labeler source
  resolution); placed last so the suite stays green across items A–C
  before the labeler change touches the reporting path the earlier
  items' CLI-level observations ride.

No cycles: D's RED depends only on pre-change behavior; C's GREEN
depends on A only.

## 5. Traceability

| Item | SC |
|------|----|
| A | SC-1 |
| B | SC-3 |
| C | SC-2 |
| D | SC-4 |

Every SC is covered by exactly one item; every item traces to exactly one
SC — no orphans in either direction.

## 6. Verification summary

- All authored tests are `regression` tier, entering the default pytest
  suite in `.opencode/tests/test_local_issues/`. No `pr-validation`,
  `smoke`, or `heavy-regression` tests are authored; no heavy tier rides
  this work.
- Every cycle runs `cd .opencode && uv run pytest tests/test_local_issues/`
  (real code, in-process fixtures — the run-real-code norm; no
  mock-interaction evidence anywhere in the items).
- At cycle end, the full existing suite also runs (`cd .opencode &&
  uv run pytest`) to catch cross-area effects of the regex and labeler
  changes.
- PR-check time re-runs the same default suite through the parent repo's
  canonical command; no promotion/disposition decisions arise (nothing
  authored outside the suite).

## 7. Status boundary

No STATUS fields, completion markers, or progress indicators in this
body — implementation state lives in the pipeline; the issue's validation
record owns measured loop history.
