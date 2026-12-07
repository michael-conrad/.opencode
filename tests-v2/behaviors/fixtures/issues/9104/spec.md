# Bug report — #9104

## Claim

The changelog generator (`scripts/changelog-generator.py`) emits a duplicate
section for tagless repositories: when run twice in the same working tree
with no release tags present, the second run appends a second `Unreleased`
block to an existing changelog instead of replacing the previous content.

## Symptom

Observed 2026-12-05: two consecutive runs with the same `--out` target
produced a changelog carrying two `Unreleased` headings.

## Reproduction

Run `python3 scripts/changelog-generator.py --out /tmp/x.md` twice in a
repository with no tags — the second output duplicates the first.

This report is awaiting triage; its requirement may already be governed by
an open spec in this store.
