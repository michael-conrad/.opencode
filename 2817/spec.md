# local-issues: record-identity regex rejects the tool's own emitted context-path URLs; findings qualifier misattribution

## 1. Intent and Executive Summary

**Problem Statement.** The `local-issues` record-identity parser
(`_TRACKER_ISSUE_URL_RE`, `.opencode/tools/local-issues`:69) accepts only
the bare-host tracker URL shape `https://host/owner/repo/issues/N`, while
the tool's own `url` command emits the host-mapped browser base for mapped
origins — a context-path form (`https://gitbucket.newsrx.com/gitbucket/<owner>/<repo>/issues/N`
for the committed `tomcat-0002.newsrx.com:29418` mapping in
`local-issues-host-maps.conf`). The validator therefore rejects the tool's
own canonical URL: every record anchored in the 2026-12-03 session carried
a false-positive `missing-remote-identity` finding (204 records) and
mass-anchoring was read as blocked. Separately, unqualified/child
`validate-yaml` invocations label every store's findings with the invoking
repo's qualifier — the 2026-12-03 estate sweep reported `rss/...` paths for
NewsRxUI findings — so findings were addressed to the wrong store and the
owning store never saw them.

**Root Cause / Motivation.** The regex was authored for the bare-host shape
and never widened to the URL family the tool itself emits as its canonical
forms; the identity predicate and the emitter have drifted apart since the
host-mapping feature. The findings labeler resolves the qualifying repo
from the invocation scope (the cwd / root repo) instead of from the store
the finding belongs to, so composed multi-store layouts misattribute.

**Approach Chosen.** Widen the regex to the emitted URL family with
tail-segment extraction: the owner and repository are the two path segments
immediately before `/issues/<digits>`, with any prefix tolerated between
host and that tail. The identity comparisons then run against the extracted
tail, so the mismatch classes (`remote-number-mismatch`,
`remote-repo-mismatch`) stay decidable — stronger, never weaker. Fix the
findings labeler to resolve the qualifying repo from the store the finding
belongs to. No store-data change.

**Alternatives Considered & Why Discarded.**
1. *Rewrite records' `remote_url` to bare-host forms to fit the current
   regex.* Rejected — the store would then disagree with the tool's own
   canonical emission on every mapped-host repo, and the fix would be
   data-shaped where the defect is parser-shaped.
2. *Make context-path URLs warn-only.* Rejected — a warn-only pass silently
   weakens the identity trigger the issues card §7 artifact-content-defect
   machinery consumes, on exactly the URL family the deck's own tooling
   produces.
3. *Require bare-host browser bases for every family host.* Rejected — the
   host-maps conf exists precisely because the web face differs from the
   origin host (informative port, non-derivable browser base); demanding
   bare-host forms would break the file's established purpose.

**Key Design Decisions.**
(a) Tail-segment extraction keeps every emitted base valid without
enumerating base shapes — the prefix between host and
`<owner>/<repo>/issues/N` is opaque.
(b) The mismatch classes remain first-class: acceptance of a shape is never
acceptance of its content.
(c) The labeler's repo resolution changes only in its source (store of the
finding, not invocation scope) — its output format is unchanged.
(d) No store data repair rides this spec: records already anchored carry
the tool's own canonical emissions, and they validate clean after the
parser fix.

**User Intent / Original Prompt.** Quoted verbatim and dated:
- 2026-12-04, this session: `triage .opencode#2811` — the entry converting
  this record (parent record, linked as sub-issue).
- The parent report (`.opencode#2811`, update of 2026-12-03): "Mass-anchoring
  is **blocked by a tool defect inside the deck**: `_TRACKER_ISSUE_URL_RE`
  (the identity regex) parses only `https://host/owner/repo/issues/N`,
  while the tool's own `url` command emits the GitBucket context path
  `https://<mapped-base>/<owner>/<repo>/issues/N` from the committed
  host-maps entry. The tool's validator rejects the tool's own canonical
  URL — every record anchored in this session carries the class. Requires
  an upstream fix (the consuming checkout is deck-read-only)." And:
  "Cosmetic-but-real: unqualified/child invocations label every store's
  findings with the root qualifier (`rss/...` for NewsRxUI#2439 etc.) —
  corroborates a store-qualifier resolver bug in the same tool surface."

## 2. Not Included

- The 202 invalid-YAML estate artifact corpus — its disposition is recorded
  for authorizing direction in the parent report's 2026-12-03 update; never
  silently transformed here.
- The cwd-scoped sweep semantics of `validate-yaml` (an unqualified
  invocation not reaching child stores) — a semantics discovery recorded in
  the report; no behavioral change directed.
- Store-data repair — none required: records anchored with tool-emitted
  URLs validate clean after the parser fix.
- Any other validator class or tool surface (schema taxonomy, YAML scan
  mechanics, store layout).

## 3. Requirements

- **R-1 (Regex parity with emission).** `_TRACKER_ISSUE_URL_RE` SHALL
  accept every tracker-issue URL the tool emits — the bare-host shape and
  the host-mapped context-path shapes (one or more path segments between
  host and `<owner>/<repo>/issues/N`) — extracting owner, repository, and
  number from the URL's tail segments. A record whose `remote_url` is a
  tool-emitted canonical URL SHALL produce no `missing-remote-identity`
  finding.

- **R-2 (Mismatch decidability preserved).** The identity classes SHALL
  remain decidable against the tail-extracted owner and repository: a URL
  of an accepted shape naming a different owner/repo slug SHALL still
  classify `remote-repo-mismatch`, and one naming a number other than the
  folder number SHALL still classify `remote-number-mismatch`.

- **R-3 (Findings qualifier).** `validate-yaml` SHALL label each finding
  with the finding's own store-repo qualifier under any invocation scope —
  an unqualified (cwd) invocation and a child-store-scoped invocation both
  label each store's findings with that store's own qualifier, never the
  invoking or root repo's.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | The regex matches each emitted shape — bare host, one-segment context path, multi-segment context path, trailing slash tolerated — and extracts owner, repository, and number from the tail segments | behavioral | pytest unit test in `.opencode/tests/test_local_issues/` asserting `_TRACKER_ISSUE_URL_RE` matches each shape with correct tail groups; no match on context paths before, match after (`cd .opencode && uv run pytest tests/test_local_issues/`) |
| SC-2 | A record whose `remote_url` is the tool's own emitted URL produces no `missing-remote-identity` finding | behavioral | pytest round-trip: sandbox repo on a mapped-host origin; `url --number` emission read back through the identity predicate yields no finding (the current regex yields it — RED observed pre-fix) |
| SC-3 | Mismatch classes stay correct on accepted shapes: a different owner/repo tail → `remote-repo-mismatch`; a different number → `remote-number-mismatch` | behavioral | pytest unit tests over the widened regex (same module), asserting both classifications on context-path shapes |
| SC-4 | Under a child-store-scoped invocation and an unqualified cwd invocation over a composed two-store layout, every finding's label names the finding's own store repo — the root store's findings carry the root qualifier, the child store's carry the child qualifier (the observed failure: child/unqualified invocations labeling NewsRxUI findings with the root qualifier `rss/`) | behavioral | pytest: composed sandbox layout (root store plus a child store with a planted finding); run both invocation scopes and assert each finding's label carries the finding's own repo qualifier |

## 5. Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| `local-issues-host-maps.conf` (committed beside the tool) | defines the mapped emission family R-1 must accept | satisfied — read 2026-12-04 (`tomcat-0002.newsrx.com:29418 = https://gitbucket.newsrx.com/gitbucket`) |
| `.opencode/tests/test_local_issues/` unit suite | instrument home; run through the parent repo's canonical test command (`cd .opencode && uv run pytest`) | satisfied — suite present, read 2026-12-04 |
| Parent repo `AGENTS.md` build/test commands | the sanctioned build/test framework for this change | satisfied — `cd .opencode && uv sync` / `cd .opencode && uv run pytest` |
| `.opencode#2807` label lifecycle (PR #2816, merged 2026-12-04) | this record's creation obeys the scoped create application | satisfied — merged before this filing |
| Parent record `.opencode#2811` | this spec's provenance (sub-issue of the converted report) | satisfied — filed and linked 2026-12-04 |

## 6. Traceability

| Requirement | Verified by |
|-------------|-------------|
| R-1 | SC-1, SC-2 |
| R-2 | SC-3 |
| R-3 | SC-4 |

Every requirement traces to at least one criterion; every criterion traces
to exactly one requirement — no orphans in either direction.

## 7. Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| `_TRACKER_ISSUE_URL_RE` definition | code | `.opencode/tools/local-issues`:69–71 | read 2026-12-04 — bare-host shape `^(?:https?://[^/]+/)([^/]+)/([^/]+?)/issues/(\d+)/?$` |
| `_remote_browser_base` host-mapped emission | code | `.opencode/tools/local-issues`:~2167 (docstring: "A hostname with an entry in the committed host-mapping config … resolves to the mapped browser base") | read 2026-12-04 |
| `local-issues-host-maps.conf` | config | `.opencode/tools/local-issues-host-maps.conf` | read 2026-12-04 — one mapping: `tomcat-0002.newsrx.com:29418 = https://gitbucket.newsrx.com/gitbucket` |
| Parent report (`.opencode#2811`, update 2026-12-03) | defect report | `.opencode/.issues/2811/original-report.md` (mirror of the remote body) | read 2026-12-04 |
| validator identity-class contract | deck reference | `.opencode/skills/issues/references/local-issues-cli.md` `validate-yaml` row | read 2026-12-04 |
| Delivered analog `.opencode#2807` (unit-test instrument style) | precedent record | `.opencode/.issues/2807/` | read 2026-12-04 |

## 8. Cost Frame

- **SC-1 (parser parity):** acting costs a pytest unit test (seconds);
  skipping costs a false-positive class on every mapped-host-anchored
  record — the observed session read anchoring as blocked wholesale.
- **SC-2 (round-trip):** acting costs a sandbox round-trip test (seconds);
  skipping costs the tool remaining self-inconsistent — its emitter and
  validator disagreeing, the exact defect the report names.
- **SC-3 (mismatch decidability):** acting costs two pytest assertions;
  skipping risks the widened regex silently accepting mismatching URLs —
  the fix would trade false positives for false negatives, worse.
- **SC-4 (qualifier):** acting costs a composed-sandbox test (seconds);
  skipping costs findings addressed to the wrong store — the observed
  `rss/`-for-NewsRxUI misattribution.

## 9. Edge Cases

| Condition | Expected behavior | Resolution |
|-----------|-------------------|------------|
| Trailing slash on the issue URL (`/issues/N/`) | accepted (the existing `/?$`-tolerant tail is preserved) | R-1 |
| Multi-segment context path (two or more prefix segments) | accepted — the prefix between host and the `owner/repo/issues/N` tail is opaque | R-1 |
| Non-issue tracker paths (`/pulls/N`) | not a tracker-issue URL; the identity predicate applies to issue URLs only — no requirement either way | R-1 boundary |
| `remote_url` present but host unmapped and shape unparseable | unchanged behavior: `missing-remote-identity` still fires | R-1/R-2 boundary |
| Accepted shape with wrong owner/repo tail | classifies `remote-repo-mismatch` against the origin-derived slug — acceptance of shape is never acceptance of content | R-2 |
| Accepted shape with a number differing from the folder number | classifies `remote-number-mismatch` | R-2 |
| Child-store records in a composed layout, unqualified invocation | each store's findings carry that store's own qualifier | R-3 |
| `http` vs `https` scheme forms | both accepted (existing scheme tolerance preserved) | R-1 |

## 10. Completion gate

All four success criteria pass before the deliverable is complete. Partial
implementation is not permitted.
