# Plan (.opencode#2887): Hosted-remote origin mandate

## Goal

Implement spec `.issues/2887/spec.md` (validated round 3, PASS): amend the
deck so that any recorded repository/submodule origin (`.gitmodules` url,
`remote.*.url`) SHALL resolve to a hosted remote, local-filesystem
cross-links are prohibited absent a special developer instruction, the
`git-workflow-branch` freshness pass classifies a non-hosted recorded origin
as a reported defect (a successful fetch from it is not freshness evidence),
and no deck guidance demonstrates a local-path origin add as sanctioned.
Surfaces: `floor.md` (environment/safety guidance) and
`skills/git-workflow-branch/SKILL.md` (the single file carrying the
freshness mechanics). PR opens against `michael-conrad/.opencode`.

## Execution surface

- Repository: the `.opencode` submodule checkout at the parent repo's
  `.opencode/` (upstream `github.com/michael-conrad/.opencode`, SSH origin).
- Branch: `2887-hosted-remote-origin-mandate` (submodule-work naming,
  `<issue>-<slug>`), created from the verified `origin/main` tip.
- Spec artifact: `.issues/2887/spec.md` on the `.opencode` store's
  `issues-data` branch (authoritative for R-1…R-6 / SC-1…SC-6).
- Fixture environment for behavioral instruments: disposable git fixture
  trees under `/tmp/opencode/` (ephemeral; parent + submodule, one with a
  `~/…` local-path origin, one with a forge-URL origin).

**Boundary exclusions:**
- No consuming-repository files (the spec's Scope states deck-only).
- No hook, plugin, or session-init script change (spec §2 "Not Included").
- No forge-specific requirement — "any hosted remote" (spec §2).
- No migration of existing local-path-origin workspaces (spec §2).
- No edits to guidance files beyond the two named surfaces — R-4's
  guidance-tree mandate is a statement verified by a bounded search, not an
  edit set (spec Scope).

## Items

### Item 1 — Hosted-remote mandate in floor.md and the card (R-1, SC-1)

- **Deliverable:** A mandate paragraph in `floor.md`'s Environment/safety
  guidance and in `skills/git-workflow-branch/SKILL.md`: an origin recorded
  in tracked config (`.gitmodules` url, `remote.*.url`) for a repository or
  submodule the deck manages SHALL resolve to a hosted remote (a forge URL);
  a local-filesystem cross-link (a `url` pointing at a sibling checkout or
  any `~/…`/`/home/…` path, `file://` included — the spec's §9 edge case)
  MUST NOT be created or left in tracked config absent a special developer
  instruction in the session.
- **RED:** Grep both files with the mandate's vocabulary
  (`.gitmodules`/`remote.*.url`/hosted remote/special.*instruction) — today
  neither carries it; both greps return no mandate paragraph.
- **GREEN:** Add the mandate paragraph to each file, worded to the two
  audiences (floor: environment/safety rule; card: branch-work rule),
  naming the tracked-config carriers and the escape-hatch phrase.
- **Tier marks:** No authored tests; instrument class = fact check (grep).
- **Instrument:** Grep both files for the tracked-config vocabulary and the
  escape-hatch phrase; a mandate paragraph exists in each (SC-1).
- **Guard:** Pre-existing floor and card content unchanged by this edit
  beyond the added paragraph — verified by reading the edit diff (only
  additive context lines); the deck's no-identity-constant rule holds (no
  byline baked into deck content; attribution stays runtime).

### Item 2 — Freshness-pass defect classification in the card (R-3, SC-2, SC-3)

- **Deliverable:** In `skills/git-workflow-branch/SKILL.md`'s rule 2
  (trunk-freshness), the executed freshness pass gains an origin-hostedness
  classification: a repository or submodule whose recorded origin does not
  resolve to a hosted remote is a **recorded defect surfaced on the
  freshness pass** — the pass's output names the repo/submodule, the
  offending origin value, and the remediation (repoint to a hosted remote)
  — and the pass continues (no halt). `file://` and other filesystem URLs
  are stated as non-hosted (spec §9 edge case). Hosted-origins trees
  produce no origin-defect report (absence), and no existing duty of rule 2
  is removed.
- **RED:** The card's rule 2 today carries no non-hosted-origin
  classification (grep rule 2 for "hosted" — absent); a fixture run of the
  pass against a `~/…`-origin tree yields no defect report.
- **GREEN:** Add the classification sentence (with the report's three
  components and the continues-not-halts posture) to rule 2, keyed on
  tracked config only.
- **Tier marks:** No authored tests; instrument class = executed fixture
  runs (real git commands), recorded as behavioral evidence.
- **Instrument:** Fixture run A (SC-2): disposable parent + child tree whose
  tracked config records a `~/…` origin; execute the card's rule-2 pass
  commands against it; executed output names the repo, the origin value,
  and the remediation, and the pass completes. Fixture run B (SC-3): same
  shape with a forge-URL origin; executed output contains no
  origin-defect report.
- **Guard:** The pass's existing duties (parent trunk pull, `git submodule
  status`, per-submodule remote-tip comparison) still run and report on
  both fixtures — fixture runs state the whole check set, not only the new
  line (SC-5's pre-side observation).

### Item 3 — Not-freshness-evidence statement beside the classification (R-6, SC-6)

- **Deliverable:** Beside Item 2's classification in rule 2, the statement
  that a successful fetch from a non-hosted origin is never freshness
  evidence — the evidence question is answered by the classification, never
  by fetch success. Negation-form statements already carried by Item 1
  (R-1's MUST NOT) are not restated.
- **RED:** The amended rule 2 (post-Item-1/2) lacks the
  not-freshness-evidence statement (grep the section — absent before this
  item's commit).
- **GREEN:** Add the one-statement clause directly beside the R-3
  classification text.
- **Tier marks:** No authored tests; instrument class = fact check.
- **Instrument:** Structural content check (SC-6): the statement sits
  adjacent to the classification in the amended rule 2, in negation form;
  the runtime counterpart is already observed by Item 2's fixture run A
  (defect report issued on a pass whose fetch succeeded — attributed there,
  not re-run here).
- **Guard:** No rewording of the classification sentence itself beyond
  inserting the adjacent statement — diff read confirms Item 2's text is
  untouched.

### Item 4 — Guidance-tree absence sweep (R-2, R-4, SC-4)

- **Deliverable:** Executed verification that no tracked file under
  `floor.md`, `guidelines/`, and `skills/` presents a local-absolute-path
  submodule add (or any non-hosted origin wiring) as sanctioned without the
  adjacent workstation-portability warning. Expected: no such passage
  exists post-amendment (the spec's dated bounded search found none; this
  item's GREEN is that the state holds — with the amendment's own examples
  worded so they never read as a sanctioned pattern, e.g. counterexamples
  are marked as such).
- **RED:** Bounded search of the guidance tree for local-path add / non-
  hosted origin wiring patterns pre-amendment (expected empty; the RED is
  the absence of a swept, recorded verification — the check has not been
  executed against the amended tree in this cycle).
- **GREEN:** A recorded sweep post-amendment; the expected result is the
  clean one (sweep finds no sanctioned-pattern passage, grounded in the
  spec's dated bounded search finding none). If a hit is discovered, it is
  recorded in the run's validation record and routed to developer direction
  or a follow-on ticket per the record it needs — it is NOT remediated in
  this item, keeping the item's reach inside the declared boundary.
- **Tier marks:** No authored tests; instrument class = fact check (grep
  sweep).
- **Instrument:** Grep the tracked guidance tree (`floor.md`,
  `guidelines/**`, `skills/**`) for local-absolute-path submodule-add and
  `file://`/`~/…`/`/home/…` origin-wiring patterns; every hit read in
  context and classified (prohibition statement / counterexample with
  warning); executed result recorded in the run's validation record (SC-4).
- **Guard:** The sweep is read-only over all touched files — no
  drive-by edits escape the two named surfaces.

### Item 5 — Behavior-preservation run on a hosted-origins fixture (R-5, SC-5)

- **Deliverable:** Executed evidence that the freshness pass on a
  hosted-origins fixture reports an identical check set pre- and
  post-amendment. The pre-side observation is Item 2's fixture run B
  (recorded before the classification text could affect the executed
  procedure); the post-side run repeats it after all deck text is in place,
  against an unchanged fixture procedure.
- **RED:** No identical-check-set comparison exists pre-amendment (the
  runs recorded in Item 2 are single-sided; this item's RED is the missing
  comparison).
- **GREEN:** The post-amendment fixture run B rerun; the two outputs'
  check sets compared identical.
- **Tier marks:** No authored tests; instrument class = executed fixture
  run.
- **Instrument:** Diff of the two executed runs' reported check sets on the
  same forge-URL fixture (SC-5).
- **Guard:** A differing check set halts this item for triage — an added
  check on hosted trees would mean the classification keyed on something
  other than tracked config (corrective: re-word to track-only, rerun).

## Dependency order

Item 1 → 2 → 3 (the card's text is edited in that order — the mandate must
exist before the classification cites it; the classification must exist
before the evidence statement sits beside it). Item 2's fixture runs are
its own instrument and execute within the item. Item 4 depends on all text
edits being final (1–3) because it sweeps the amended tree. Item 5 depends
on 1–3 (post-side run) and consumes item 2's recorded pre-side run. No
cycles.

## Deferrals

- Hook-side enforcement of the rule — follow-on work, explicitly out of
  scope per spec §2; owned by the spec's design decisions (none planned).
- A sweep-discovered passage (Item 4's unexpected branch) — routed to
  developer direction or a follow-on ticket per the record it needs; never
  remediated in Item 4, per the declared boundary exclusion.
- Remediation of any existing local-path-origin workspace outside this
  checkout — remediation work on the affected workspace, spec §2; owned by
  developer direction in that workspace, not by this plan.
- The recorded local-issues `sync-remote-body` composition gap (validation
  record R1-F5) — tool-side repair, owned by a separate tool ticket; not
  this plan's item.

## Traceability

| Item | SC(s) | Requirement(s) |
|------|-------|-----------------|
| 1 | SC-1 | R-1, R-2 |
| 2 | SC-2, SC-3 | R-3, R-5 |
| 3 | SC-6 | R-6 |
| 4 | SC-4 | R-2, R-4 |
| 5 | SC-5 | R-5 |

Every SC covered; every item traces.

## Verification summary

- Fact checks (grep/executed): Items 1, 3, 4.
- Executed fixture runs (real git commands, evidence recorded in the run's
  validation record): Items 2 (A & B), 5 (B rerun).
- No authored test files exist — the change is deck prose; scratch fixture
  trees live under `/tmp/opencode/` (ephemeral, outside the repo).
- Cycle-time runs: all instruments above, before the PR is declared ready.
- Unobserved failure modes and their routes: (a) prose that later readers
  misread as sanctioning a local pattern — caught by Item 4's in-context
  read of every grep hit and by the `verify` fresh-context reviewer; (b)
  ambiguity between a defected origin and an unreachable hosted remote —
  caught by reviewer judgment (spec §9's distinct-failure-class edge case);
  (c) wording drift between the two mandate paragraphs — caught by the
  verify dispatch.

## Status boundary

No status fields in this body; implementation state lives in the pipeline
and the issue's validation record.
