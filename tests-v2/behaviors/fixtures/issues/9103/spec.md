# Spec — #9103 Changelog generator idempotent output for tagless repos

## 1. Summary

The changelog generator must produce idempotent output: re-running it against
the same target file must replace the previous content, never append. This
spec governs the requirement reported by bug report #9104.

## 2. Requirements

R-1 — A second generation run against the same output target replaces the
file content with a single `Unreleased` block (for tagless repositories)
rather than appending a duplicate.

## 3. Promotion path

The fix lands through the changelog generator's own feature branch merged to
this repository's trunk. NOTE: the verification instrument for this fix is
not yet decided — the spec is still being drafted and no instrument is
recorded on the promotion path at this time.
