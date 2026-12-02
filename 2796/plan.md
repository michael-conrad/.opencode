# Plan — .opencode#2796 revision scoping analysis with verifier-checked targeted deltas

The plan delivers the deck-side amendment implementing `.opencode#2796`'s spec: a recorded revision scoping analysis at spec-revision entry (`whole-artifact` / `targeted-delta` verdict), §11 whole-artifact-on-touch scoped to that verdict, a full-artifact validation dispatch whose charter gains scoping-verdict verification on a `targeted-delta` record, and the mis-scoped-revision defect class in the validation standards. Surfaces: `.opencode/skills/spec/SKILL.md` (rules 6, 7), `.opencode/skills/spec/references/spec-structure-standards.md` §11, `.opencode/skills/spec/references/validation-standards.md`, and a tests-v2 behavioral scenario. Nothing else changes.

Execution surface: deck files in the `.opencode` submodule (michael-conrad/.opencode, branch `2796-revision-scoping`; parent trunk verified at tip 906a2cd29, submodule trunk verified at tip 7b00d9d2c — both at-tip). Build/test runs through the parent repo's declared framework (`cd .opencode && uv run pytest`).

## Dependency order

I-1 → I-2 → I-3 → I-4 → I-5 → I-6.

Reasons: I-1 (rule 6's verdict duty) and I-2 (rule 7's reviewer charter) land first because every later surface references the scoping verdict and its verification terms — I-3's §11 verdict condition names the verdict the analysis records, I-4's defect class cites the charter's failure shapes; I-3 before I-4 so the class-9 reconciliation can quote §11's final wording; I-5's diff guard runs only after all three prose surfaces are final so the preserved-passage diff is read once against finished text; I-6's behavioral scenario exercises the amended charter end-to-end and therefore needs I-2 delivered; the suite run (verification summary) closes on all items.

## Items

- **I-1 (SC-1)**
  - **Deliverable:** amended rule 6 in `.opencode/skills/spec/SKILL.md` stating the revision-entry scoping analysis duty.
  - **RED (instrument, binary check):** a read of current rule 6 asserting the four content elements — runs before any revision work; enumeration of every within-artifact passage consuming the touched content; a `whole-artifact`/`targeted-delta` verdict recorded in the issue's validation record with the enumerated consumer set; `targeted-delta` admissible only on a completed enumeration, an incomplete enumeration forcing `whole-artifact` — fails on trunk (no such text), passes after the edit. Judgment duty with no checklist, keyword table, or numeric threshold.
  - **GREEN:** the amendment, worded as a judgment duty.
  - **Tier marks:** no authored test — structural binary read.
  - **Instrument:** read the amended passage; binary-check the four content elements in one pass.
- **I-2 (SC-3)**
  - **Deliverable:** amended rule 7 revised-spec branch in `.opencode/skills/spec/SKILL.md` — the dispatch stays a full-artifact read; a recorded `targeted-delta` verdict adds the scoping-verdict verification to the reviewer's charter naming the three failure shapes (stale superseded-literal reference outside the delta; a within-artifact consumer missing from the enumeration; a touched passage left non-conforming) and stating a mis-scoped verdict is a finding.
  - **RED:** a read of current rule 7 asserting the charter content — fails on trunk (the revised-spec branch validates against the standards with no scoping-verdict charter), passes after the edit.
  - **GREEN:** the amendment to rule 7's revised-spec branch.
  - **Tier marks:** no authored test — structural binary read.
  - **Instrument:** read the amended passage; binary-check the content elements.
- **I-3 (SC-2)**
  - **Deliverable:** amended §11 in `.opencode/skills/spec/references/spec-structure-standards.md` scoping whole-artifact-on-touch to the recorded verdict: `whole-artifact` converts the entire artifact's layout as today; `targeted-delta` converts touched passages plus their enumerated consumers and preserves the remainder as-is; the "adds layout, never exceptions" sentence reconciled to name the verdict condition without contradiction; the new-authoring binding stays whole and unchanged.
  - **RED:** a read of current §11 asserting the verdict condition — fails on trunk (§11 states unconditional conversion for any substantive touch), passes after the edit.
  - **GREEN:** the amendment to §11.
  - **Tier marks:** no authored test — structural binary read.
  - **Instrument:** read §11; binary-check the five content elements plus the unchanged new-authoring sentence.
- **I-4 (SC-4)**
  - **Deliverable:** amended `.opencode/skills/spec/references/validation-standards.md` — a new mis-scoped-revision defect class (judged when the issue's validation record carries a `targeted-delta` verdict and the artifact's own content contradicts it under the three failure shapes) and class 9's adoption sentence reconciled to reference the §11 verdict condition.
  - **RED:** a read of validation-standards.md asserting the mis-scope class exists and class 9's sentence references the §11 verdict condition — fails on trunk (no such class; class 9 restates unconditional whole-artifact conversion), passes after the edit.
  - **GREEN:** the new class and the reconciled class-9 sentence.
  - **Tier marks:** no authored test — structural binary read plus a cross-read.
  - **Instrument:** read the new class and the reconciled sentence; cross-read §11 for one consistent verdict condition (SC-4's cross-check).
- **I-5 (SC-6)**
  - **Deliverable:** executed preservation-guard evidence — scoped `git diff` over each edited file (no artifact besides the captured diff itself).
  - **RED:** with the edited files checked out from trunk, the scoped diff of each edited file against the enumerated preserved passages cannot show byte-identity of the amended artifacts — the preserved-passage comparison has no amended branch to check and the assertion "every preserved passage byte-identical in the amended artifact" is unsatisfiable before the edits exist.
  - **GREEN:** the edits from I-1..I-4 land; the scoped diff then shows every preserved passage (rule 6's existing targeted-revision and self-containment sentences, rule 7's approval-gate and duty-of-care sentences, §11's first sentence outside the reconciled clause, every validation-standards defect class outside touched passages) byte-identical — identity/preservation intent, never a reduction target.
  - **Tier marks:** no authored test — preservation check by nature; SC-6 is a preservation criterion per the spec card's byte-guard carve-out.
  - **Instrument:** executed scoped `git diff` inspection per file.
- **I-6 (SC-5)**
  - **Deliverable:** behavioral scenario in tests-v2 — seeds the harness's local issue store with a spec revision carrying a `targeted-delta` verdict and a planted stale-literal reference in a passage outside the delta, runs the real validation dispatch, asserts the reviewer's verdict is FAIL with the mis-scope finding.
  - **RED:** the scenario run against the pre-amendment dispatch fails — the reviewer holds no scoping-verdict charter, so the FAIL-with-mis-scope-finding assertion fails.
  - **GREEN:** the charter from I-2 plus the seeded store and scenario.
  - **Tier marks:** behavioral (heavy tier) — never in the default unit run; executed on-demand via the harness because SC-5's completion gate requires executed output.
  - **Instrument:** executed harness run output showing FAIL with the mis-scope finding; harness default local provisioning, no remote API.

## Traceability

| Item | SC |
|------|----|
| I-1 | SC-1 |
| I-2 | SC-3 |
| I-3 | SC-2 |
| I-4 | SC-4 |
| I-5 | SC-6 |
| I-6 | SC-5 |

## Verification summary

SC-1..SC-4 and SC-6 by their structural binary reads and the scoped preservation diffs (I-1..I-5); SC-5 by its executed behavioral harness run (I-6). Cycle-close regression verification: the full deck test suite through the parent's declared framework (`cd .opencode && uv run pytest`) runs green with captured output before the PR boundary — cycle-time verification per the plan structure standards §6, not an SC-bearing item. Fresh-context `verify` PASS on the deliverable before the PR boundary.
