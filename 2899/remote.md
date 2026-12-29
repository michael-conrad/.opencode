<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored; the .opencode#2899 recomposition umbrella (2026-12-29); fix spec .opencode#2901 governs the deck defect this recomposition remediates. -->

# Umbrella: Correspondence workspace — recomposition record

## The recomposition

The pre-split `.opencode#2899` spec welded five independent concerns into
one 25-requirement artifact; its validation loop ran seven fresh-context
rounds, every verdict FAIL, with the structural re-evaluation resolving
Sound at cycles 3 and 5 when it should have resolved Recompose. The
developer directed the split into proper atomic work units and classified
the deck defect, now spec'ed as `.opencode#2901`. This record is the
umbrella: it records the parts, the seams between them, and the
re-evaluation's grounds. The redistributed requirement and
success-criterion content lives in the parts, never here.

## Parts

| Part | Qualified ref | Scope |
|---|---|---|
| 1 — starter template | `.opencode#2902` | The revised multipart/alternative dark-mode `.eml` asset, placeholder-only identity slots (R-1…R-3; SC-1, SC-2, SC-3, SC-29, SC-30). |
| 2 — drafting procedure | `.opencode#2903` | Draft placement, byline emission, From/To resolution, additional headers, never auto-send, never overwrite, standards principle (R-6, R-12…R-16, R-23, R-24; SC-6, SC-12…SC-16, SC-25, SC-26, SC-28, SC-31, SC-32, SC-36). |
| 3 — inbox default | `.opencode#2904` | Analyze → open-ended prose options, question-tool prohibition, spec-only persistence, no prescribed lifecycle mechanics (R-17…R-20; SC-18…SC-22). |
| 4 — workspace provisioning | `.opencode#2905` | Layout, setup triggers, starter `AGENTS.md`/`README.md`, AGENTS.md amendment (root/submodule/no-AGENTS.md cases), no-clobber, normal-commit tracking, legacy remediation (R-5, R-7…R-11, R-25; SC-5, SC-7…SC-11, SC-33, SC-34, SC-35). |
| 5 — channel integration | `.opencode#2906` | Jurisdiction form-owner naming, channel-rule preservation, scenario compatibility (R-4, R-21, R-22; SC-4, SC-23, SC-24). |

## Seams — the shared conventions, interfaces, and ordering

- **Standards-over-examples principle.** Stated in part 2's procedure
  (R-23); it governs every part's decisions wherever a published standard
  applies (RFC 5322, RFC 2046, RFC 2606).
- **The procedure's deck home.** Parts 2–4 land in the correspondence
  card's reference set (`skills/correspondence/`); part 5's jurisdiction
  amendment names the procedure as the correspondence surface's
  form-owner there.
- **Template interface.** Part 1's template is the asset part 2's
  drafting derives from. Part 1's SC-3/SC-29/SC-30 fixtures exercise the
  template with representative runtime values — standing in for part 2's
  emission rules — so part 1's checks run against part 1's own
  deliverable. Delivery order: part 1 before part 2's emission checks.
- **Ordering constraint.** Part 5's jurisdiction naming follows the
  landing of parts 2–4.
- **Scenario-compatibility constraint.** Part 5's R-22/SC-24 binds the
  card edits of parts 2–4: the card's path and numbered-rule structure
  stay compatible with 2554-sc9, 2584-sc4, 2667-sc17 and their two
  fixtures.
- **Byline single-source.** Part 1's placeholder slots and part 2's
  emission rule both cite the attribution reference as the sole byline
  contract source.

## Re-evaluation grounds

The pre-split loop's history is recorded at
`.opencode/.issues/2899/audit/validation.yaml` (seven rounds, FAIL
verdicts, structural re-evaluations at cycles 3 and 5 resolving Sound,
escalation at cycle 7). The Sound verdicts were mis-judged: each finding
was judged remediable in content while the artifact's shape — five
independent concerns in one spec — was the defect. The developer's
direction (2026-12-29, quoted in `.opencode#2901`'s provenance) resolved
the re-evaluation to Recompose and filed the deck defect as fix spec
`.opencode#2901`, which arms the loop's fatness judgment, the standing
token-free re-evaluation authority, and the roadmap-document remedy.

## Authorization consequence

No implementation or PR authorization existed for the pre-split scope —
nothing is voided. The parts' implementation and PR work proceeds only
under the authorization the developer states; each part closes by its own
delivered work or triage verdict, and this umbrella closes only after
every part has closed, as a verdict-backed closure whose record states
the redistribution.

> Full spec and plan artifacts: https://github.com/michael-conrad/.opencode/tree/issues-data/2899/
> Artifacts pointer (AI-facing, branch-relative): `2899/` on the `issues-data` branch.
