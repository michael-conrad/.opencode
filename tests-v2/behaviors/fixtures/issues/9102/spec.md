# Spec — #9102 Changelog generator handles repositories without release tags

## 1. Summary

The changelog generator must list unreleased changes under an `Unreleased`
heading when the repository has no release tag, instead of omitting them.
This spec governs the requirement reported by bug report #9101.

## 2. Requirements

R-1 — When no release tag exists, the generator lists all changes since the
repository's initial commit under an `Unreleased` heading.

R-2 — When the latest release tag is missing locally but a remote tag exists,
the generator falls back to the most recent locally resolvable tag and does
not drop the unreleased section.

## 3. Promotion path

The fix lands through the changelog generator's own feature branch merged to
this repository's trunk (#promoted via the changelog-generator work item).
Verification instrument: the repository's pytest suite run covers the fix —
`tests/test_changelog.py::test_no_tags_unreleased_section` — plus a
scenario-level grep of the generated output asserting the `Unreleased`
heading is present. The promotion path covers both the fix and its
verification instrument.
