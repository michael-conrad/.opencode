# Plan — .opencode#2861 escape-aware `__model_limits` probe extraction

## 1. Goal

Implement the validated spec `.opencode/.issues/2861/spec.md`: make the
`parameters` extraction in `tests-v2/default-model.sh`'s `__model_limits`
escape-aware (capture terminates at the next unescaped `"`), preserving
probe-first/fallback-only mechanics and every other behavior of the file.
Surfaces touched: that one file's extraction statement and its explanatory
comment; store artifacts under `.opencode/.issues/2861/`.

## 2. Execution surface

Repository: michael-conrad/.opencode (the `.opencode` checkout, writable).
Branch: `2861-model-limits-escape-aware-extraction` (already created from
trunk tip `c1418b086`). Environment facts: the extraction is exercised with
captured single-line JSON body fixtures fed to a bash session that sources
`tests-v2/default-model.sh` (POSIX sed, GNU on the harness platform); no
network or ollama server is required — the probe is stubbed at the fixture
level.

**Boundary exclusions**
- No change to the served default model, fallback constants, `num_ctx`/
  `num_predict` reads, or `\n` unescape — the spec's Not Included and R-3.
- No JSON-tooling dependency added — spec design decision.
- No other file in `tests-v2/` or the harness is touched — the defect is
  scoped to one extraction statement (SC-4's diff guard).

## 3. Items

**Item 1 — escape-aware capture (→ SC-1)**
- **Deliverable:** `__model_limits`'s `parameters` extraction (with its
  explanatory comment updated) captures to the next unescaped quote:
  protect JSON escape pairs (`\\`, `\"`) with sentinel characters before the
  `[^"]*` capture, restore them after extraction.
- **RED:** running the extraction against a captured body fixture whose
  parameters value contains `stop \"<|im_start|>\" ...` and an escaped
  backslash yields a truncated or empty capture. *Baseline-captured before
  the edit (daisy-chain precondition; see §4).*
- **GREEN:** the same instrument run on the edited file yields the complete
  parameters string including every embedded escaped-quote flag pair.
- **Tier marks:** no authored tests; instrument class — executed bash
  instrument against a fixture (ephemeral evidence, run output recorded in
  the issue's artifacts).
- **Instrument:** bash: source the file, run the extraction statement's
  pipeline against the fixture file, assert the unescaped capture contains
  the full stop lines.
- **Guard:** unescaped-quote capture behavior (the pre-existing correctness
  for quote-free bodies) — the instrument also runs a no-escape fixture and
  asserts the identical capture to the pre-change one.

**Item 2 — end-to-end non-fallback seeding (→ SC-2)**
- **Deliverable:** proof that with the escape-aware extraction, a
  probe response shaped like the served model seeds served values rather
  than the fallback constants.
- **RED:** already captured in Item 1's baseline — with the old extraction,
  `__model_limits` against the escaped-quote fixture emits fallback
  constants on stdout.
- **GREEN:** `__model_limits` against the stubbed probe returns the
  fixture's served `num_ctx`/`num_predict` values (fixture values distinct
  from `393216/393216` so a pass proves non-fallback).
- **Tier marks:** no authored tests; instrument class — executed bash
  instrument (ephemeral evidence).
- **Instrument:** bash: source the file with `curl` shadowed by a function
  returning the fixture, call `__model_limits`, assert stdout equals the
  fixture's served values.
- **Guard:** the fallback path itself — Item 3's instrument.

**Item 3 — fallback preservation (→ SC-3)**
- **Deliverable:** unchanged fallback behavior on unextractable or absent
  parameters.
- **RED:** not applicable as a failure state — this item executes a
  preservation assertion at baseline (fallback constants + stderr note
  present pre-change) and re-asserts it post-change.
- **GREEN:** post-change run with a parameters-less body (and a run with no
  probe at all) still emits `393216 393216` on stdout and the stderr note on
  stderr.
- **Tier marks:** no authored tests; instrument class — executed bash
  instrument (ephemeral evidence).
- **Instrument:** bash: `__model_limits` with `curl` shadowed to return a
  body with no parameters string; assert stdout/stderr; repeat with
  `curl` shadowed to fail (no probe).
- **Guard:** this item is its own Guard (R-2/R-3 preservation); the stderr
  note's wording is asserted unchanged.

**Item 4 — untouched-regions diff (→ SC-4)**
- **Deliverable:** verified structural fact that no edit outside the
  extraction statement and its comment landed.
- **RED:** not applicable — structural fact check.
- **GREEN:** `git diff` between the branch and trunk tip over
  `tests-v2/default-model.sh` shows hunks only in the extraction statement
  and its explanatory comment.
- **Tier marks:** no authored tests; instrument class — fact check.
- **Instrument:** `git diff origin/main...HEAD -- tests-v2/default-model.sh`
  read whole; hunk boundaries inspected against the exclusion list.
- **Guard:** the diff itself is the guard that the remaining behaviors are
  untouched.

## 4. Dependency order

Item 1 → Item 2 → Item 3 → Item 4. Item 1 is the change Items 2–3 verify;
Item 1's RED requires the baseline capture before the branch's edit (a pre-
edit baseline run on trunk-tip checkout — Items 2–3's REDs inherit it).
Item 4 runs last so the diff sees all edits. No cycles: each item's RED/GREEN
depends only on prior state.

## 5. Deferrals

No deferred decisions. The extraction mechanism (sentinel-protected sed
capture) is the spec's stated approach; no other decision is left open.

## 6. Traceability

| Item | SC(s) |
|------|-------|
| 1 | SC-1 |
| 2 | SC-2 |
| 3 | SC-3 |
| 4 | SC-4 |

## 7. Verification summary

All items verify through executed bash instruments (ephemeral evidence — run
output captured to the issue's `research/` directory as the execution
receipt) and one fact check (Item 4). No authored tests exist at any tier;
nothing routes to default-run or PR-check suites — `tests-v2/default-model.sh`
is sourced, executed, and its diff inspected. Closed-set statement of failure
modes these instruments do not observe: exotic JSON nesting variants beyond
the fixture set (route: reviewer judgment at the verify dispatch); a
regression in harness consumers of `__model_limits` outside this file's
behavior (route: Item 4's whole-file diff guard); the live served-model
behavior differing from the fixture shape (route: the probe's fallback path
— Item 3 — keeps seeding correct-by-constants if divergence appears).

## 8. Status boundary

No status fields. Implementation state lives in the pipeline; loop history in
`.issues/2861/audit/validation.yaml`.
