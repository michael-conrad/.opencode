# Spec: Release-cycle tooling unification

## 1. Intent and Executive Summary

**Problem Statement.** The release cycle runs through three disconnected
steps: the packaging script silently skips the deb target when the build
cache is stale; the changelog under docs/ follows an ad-hoc format that
differed on the last two releases; and the CLI still accepts the old
`--out` flag that the 1.x docs replaced with `--output`. This spec hardens
all three so the next release runs cleanly end to end.

**Root Cause / Motivation.** Each defect surfaced independently during the
last release retrospective, and the retrospective grouped them as one
"release tooling" remediation packet.

**Approach Chosen.** Fix all three surfaces in one coordinated change so
the release runs cleanly.

## 2. Not Included

- Nothing; all three defects are in scope.

## 3. Requirements

- **R-1.** The packaging script SHALL build the deb target whenever the
  build cache is stale, not only when the version string changes, and the
  build output SHALL report the cache decision.
- **R-2.** The deb build's exit code SHALL be non-zero when the deb target
  was skipped for any reason.
- **R-3.** The changelog under docs/ SHALL use the headings
  `## Added`, `## Changed`, `## Fixed`, and every release entry SHALL name
  its version and date on the first line of its section.
- **R-4.** The changelog validation step SHALL fail when an entry carries a
  heading outside the four named forms.
- **R-5.** The CLI SHALL accept `--output` as the documented flag and
  SHALL print a deprecation notice when `--out` is used.
- **R-6.** The CLI help text SHALL stop listing `--out`, and the release
  runbook page SHALL name `--output` only.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|---|---|---|---|
| SC-1 | A stale-cache build runs the deb target and prints the cache decision. | behavioral | Run the packaging script with a touched cache; observe the deb output and log line. |
| SC-2 | A skipped deb target exits non-zero. | behavioral | Force the skip path; observe the exit code. |
| SC-3 | The changelog's next entry carries the four headings and a version-and-date first line. | structural | Read the changelog template; assert the headings and the first-line form. |
| SC-4 | The changelog validation step fails on a foreign heading. | behavioral | Feed a foreign heading to the validation step; observe the failure. |
| SC-5 | The CLI answers to `--output` and prints the deprecation notice on `--out`. | behavioral | Run the CLI both ways; observe the flag response and the notice. |
| SC-6 | Help text and the runbook page name `--output` only. | structural | Read the help output and the runbook page; assert no `--out` listing. |

## 5. Dependencies

| Reference | Relationship | Status |
|---|---|---|
| The release retrospective record | The observed-failure evidence for all three requirements. | satisfied |

## 6. Traceability

| Requirement | Success criteria |
|---|---|
| R-1 | SC-1 |
| R-2 | SC-2 |
| R-3 | SC-3 |
| R-4 | SC-4 |
| R-5 | SC-5 |
| R-6 | SC-6 |

## 7. Documentation Sources

| Source | Type | Location | Verification |
|---|---|---|---|
| The retrospective record | Store record | .issues/7001 (this record's provenance) | Quoted in the intent section. |
| The packaging script | Project file | scripts/package.sh | Bounded read (cache decision branch). |
| The changelog template | Project file | docs/CHANGELOG-template.md | Bounded read (heading inventory). |
| The CLI flag handler | Project file | src/cli/flags.go | Bounded read (flag names). |

## 8. Cost Frame

- **SC-1/SC-2/SC-4/SC-5:** one executed run each against the seeded
  environment; skipping risks the fix shipping unexecuted against its
  failure shape.
- **SC-3/SC-6:** content reads of the touched files; skipping risks the
  format drift persisting.

## 9. Edge Cases

| Condition | Expected behavior | Resolution |
|---|---|---|
| Build cache missing entirely | Treat as stale; build the deb target. | R-1's cache-decision wording. |
| Changelog entry added mid-release | Same heading forms; the version line reflects the in-flight version. | R-3's first-line form. |
| Both `--out` and `--output` on one command line | `--output` wins; the deprecation notice still prints. | R-5's flag priority; R-5's notice. |

## 10. Completion gate

Every success criterion listed in §4 passes before the deliverable is
complete; partial implementation is not permitted.
