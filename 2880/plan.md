# Plan — .opencode#2880: sync-remote-body composes the mandate's Scope and Impact slots from the numbered spec vocabulary

## Preamble

Scope statement: full path (authorized through implementation via the developer's
"implement .opencode#2880" work order, 2026-12-22; spec = work-entry conversion of
the triaged bug report, `.issues/2880/spec.md`). One file under test —
`.opencode/tools/local-issues` (`_extract_exec_summary`) — plus the behavioral
harness `tests/test_local_issues/test_sync_remote_body.py` (its tier: regression /
pr-validation for this PR's ticket). Provenance: branch
`feature/2880-sync-remote-body-vocab` off verified trunk tip `faf94757e`
(== `origin/main`, verified live 2026-12-22), worktree `../wt-opencode-features`.

## Items

- **Item 1 (R-1, R-2 — SC-1): RED.** Add a behavioral test driving the CLI with a
  numbered-vocabulary spec fixture (`## 2. Not Included`, `## 8. Cost Frame`)
  asserting the mirror composes both sections in the mandate's scope/impact
  slots (Not Included between the preamble and Requirements; Cost Frame after
  Requirements). Confirm RED: composed mirror lacks both.
- **Item 2 (R-1, R-2 — SC-1): GREEN.** Replace `_extract_exec_summary`'s single
  key-per-slot matching with slot-variant matching: the Scope slot matches
  `scope` or `not included`; the Impact slot matches `cost frame` or `impact`
  (plus the spaced `success criteria table` variant for the table slot);
  first match in document order wins per slot; everything else unchanged.
  Re-run the new test + the file's existing tests → green.
- **Item 3 (R-3 — SC-2): RED→GREEN.** Test: a spec carrying both `Out of scope`
  and `Not Included` composes exactly one Scope-slot section. Fix, if the
  item-2 edit needs a guard, is the emitted-set per-slot discipline (it is).
- **Item 4 (R-4, R-5 — SC-3, SC-4): verify.** The existing unnumbered-vocabulary
  tests and the credential/composition tests stay green unchanged (byte-stability
  evidence); run the file's regression tier in the temp-copy checkout, then
  smoke+regression (`uv run pytest` targeted file) → suite-green for the change's
  area. SC-5: canonical suite invocation `uv run pytest` (this file's run is the
  changed area; full suite is not the default tier) — executed, exit 0.

Verification instruments: `uv run pytest tests/test_local_issues/test_sync_remote_body.py`
in the shallow temp-copy checkout of the worktree (harness path: the tests walk
ancestors for a `.opencode` directory; the worktree root is not so named — the
temp-copy route is the build-verification pattern, not an alternative toolchain).

## Derivation notes

- Scope-slot variant `not included` derives from spec-structure-standards §2
  (line 39); Impact-slot variant `cost frame` from §8 (line 110) — both named
  by the work-entry conversion's spec, traceable to `.opencode#2880`'s
  expected-behavior statement.
- No fabricated sections, no compose-order change: R-5; instrumented by the
  existing tests staying byte-golden (SC-3).
