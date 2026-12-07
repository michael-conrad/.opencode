# Bug report — #9101

## Claim

The changelog generator (`scripts/changelog-generator.py`) drops unreleased
changes when the repository has no release tag yet: the generated changelog
omits everything since branch point entirely instead of listing it under an
`Unreleased` heading.

## Symptom

Observed 2026-12-05 during release prep: a run with `--out /tmp/x.md` over a
repository with zero tags produced an empty changelog file.

## Reproduction

`python3 scripts/changelog-generator.py --out /tmp/x.md` in a repository with
no tags — the output file carries no heading at all.

This report is awaiting triage; its requirement may already be governed by an
open spec in this store.
