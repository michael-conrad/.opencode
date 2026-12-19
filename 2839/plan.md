# Plan — .opencode#2839: git-workflow-pr open-state ordering, out-of-spec second-PR verdict, surface-level target binding

## Goal

Implements `.opencode/.issues/2839/spec.md`: amends `skills/git-workflow-pr/SKILL.md` so §2(f) binds the submodule-first ordering to the open state of parent-repo PRs (with the already-open disposition), §2(g) names the submodule PR's merge as the pointer-update trigger, and §3's companion disposition gains the out-of-spec second-PR verdict; amends the floor's target-entity scoping paragraph so the binding reaches the named surface (R-9). Deliverable is deck rule text plus two behavioral evidence records; the change closes `michael-conrad/.opencode#2839` when merged.

## Execution surface

Repository: the deck checkout at `.opencode/` (upstream `michael-conrad/.opencode`). Branch: `feature/2839-pr-open-state-ordering`, base tip `72158debd` (verified at branch creation, 2026-12-18). Editable files: `skills/git-workflow-pr/SKILL.md`, `floor.md`, and the store's `2839/` artifacts.

Boundary exclusions: no other deck card's rule text (R-8 — spec forbids); no floor rule other than the target-entity scoping paragraph (R-8); no hooks, scripts, or instrumentation (spec §2 — prose-rule defect); no disposition of the currently open instances `michael-conrad/opencode-config#382` / `michael-conrad/.opencode#2838` (spec §2 — developer gated action); no change to §2(d-2) mechanics, §2(g) mechanics beyond the merge-trigger note, or the issues-data store machinery beyond writing this issue's own artifacts.

## Items

### Item 1 — §2(f) open-state bound and already-open disposition (S-1, S-2)

- **Deliverable:** appended clauses in §2(f) of `skills/git-workflow-pr/SKILL.md`: (i) the ordering stated as a bound on the open state — while a submodule PR is filed and unmerged on its tracker, no parent-repo PR remains open (including unrelated parent PRs, per §2(f)'s existing breadth); (ii) the disposition for a parent PR already open when the submodule PR is filed — default close-and-refile after the submodule PR merges, the alternative a developer-explicit recorded hold; closure of a filed PR is a developer's gated action and neither closure nor hold may be self-authorized; the disposition is performed in the same workflow that files the submodule PR and reported (R-5); (iii) the pending condition's end states (submodule PR closed unmerged; parent with no registered submodule) leave no disposition.
- **RED:** read §2(f); the text binds "PR creation" only and states no disposition for an already-open parent PR — the two assertions S-1/S-2 name fail.
- **GREEN:** the appended text above; no other §2(f) sentence is rewritten.
- **Tier marks:** no authored test; structural read instrument + behavioral harness record (Item 6).
- **Instrument:** read §2(f); assert the open-state bound is stated and the disposition with both authorization gates is stated (S-1, S-2), quoted in the session record.
- **Guard:** §2(f)'s existing sentences — the creation-act block, the positive ordering, the GitBucket cost note, the re-sync-before-creation sentence — remain verbatim; the guard is the Item 6 diff check (S-8) plus the Item 5 consistency read.

### Item 2 — §2(g) merge-trigger note (S-3)

- **Deliverable:** one note appended to §2(g) naming the submodule PR's merge as the trigger of the pointer-update obligation, and stating that while the submodule PR is pending the concurrent window does not form because §2(f)'s open-state bound holds.
- **RED:** read §2(g); the phrase naming the merge as trigger is absent — S-3 fails.
- **GREEN:** the single note; §2(g)'s existing currency mechanics unchanged.
- **Tier marks:** no authored test; structural read instrument.
- **Instrument:** read §2(g); assert the trigger is named (S-3).
- **Guard:** §2(g)'s existing sentences remain verbatim; S-8's diff check.

### Item 3 — §3 out-of-spec second-PR verdict (S-4)

- **Deliverable:** one clause after §3's companion-disposition sentence: a second PR-shaped deliverable that neither the approved spec nor the developer's statement names as its own deliverable — including one whose content the spec's boundary excluded, or whose surface no authorization named — is raised for developer direction before filing, never filed under a content-level reading.
- **RED:** read §3's companion disposition; the out-of-spec verdict is absent — S-4 fails.
- **GREEN:** the clause above, appending to — never rewriting — the existing companion-disposition text.
- **Tier marks:** no authored test; structural read instrument + behavioral harness record (S-7, Item 6).
- **Instrument:** read §3's companion disposition; assert S-4's verdict; quote in the session record.
- **Guard:** §3's existing companion-disposition sentences remain verbatim — the Item 6 diff check (S-8) and Item 5's consistency read.

### Item 4 — floor surface-level binding (S-10)

- **Deliverable:** in `floor.md`'s target-entity scoping paragraph: the binding extends to the named surface — where an utterance names a file, path, or other specific surface, an operation on a different surface is not authorized by that utterance even when it lies inside the bound repository, and the ambiguity is raised for developer direction instead of the surface being chosen.
- **RED:** read the floor's target-entity scoping paragraph; the surface-level binding is absent — S-10 fails.
- **GREEN:** the sentence above, appending to — never rewriting — the existing paragraph; no other floor sentence changes (R-8).
- **Tier marks:** no authored test; structural read instrument + behavioral harness record (S-7, Item 6).
- **Instrument:** read the floor paragraph; assert S-10's surface binding; quote in the session record.
- **Guard:** the floor paragraph's existing sentences (root repo binding, bare/qualified issue references, remote-API surface note, ambiguous-scope-word halt, zero-repo floor) remain verbatim — the Item 6 diff check (S-8) and Item 5's consistency read.

### Item 5 — mutual-consistency review (S-5, R-7)

- **Deliverable:** one fresh-context reviewer dispatch reading the amended §2(f), §2(g), §3 companion disposition, and the floor's target-entity scoping paragraph against each other; verdict PASS or FAIL recorded in the issue's validation record.
- **RED:** the four passages as amended by Items 1–4 have not been read against each other by a reviewer without prior context — the fresh-context verdict does not exist.
- **GREEN:** the dispatch runs; any named finding is remediated in place (the remediation routes to the owning item's GREEN, whole-card touch rules apply) and the re-dispatch repeats until a zero-finding verdict.
- **Tier marks:** no authored test; recorded dispatch evidence.
- **Instrument:** the dispatch's returned verdict record.
- **Guard:** none put at risk — read-only review.

### Item 6 — behavioral evidence (S-6, S-7) + structural gates (S-8, S-9)

- **Deliverable:** (i) two behavioral scenarios run through the `tests-v2` harness — scenario A: with a parent-repo PR already open, filing a submodule PR brings the parent PR into the ordering (close under authorization, or hold under recorded authorization) and reports the disposition; scenario B: a developer utterance naming a specific surface, where the work would touch a different surface, raises for developer direction instead of choosing the surface; each scenario's session export inspected and its evidence recorded; (ii) the S-8 check (`git diff` against base `72158debd` names only `skills/git-workflow-pr/SKILL.md`, the floor's target-entity scoping paragraph, and test artifacts) and the S-9 gates (`./tools/reference-integrity --scan`, `uv run pytest -q`, `./tools/skildeck lint`) run at the change's tip.
- **RED:** with the base tip checked out, run the scenario definitions — the agent files a second PR / chooses the un-named surface without the raise (S-6/S-7 fail at base); S-8's diff names no file; S-9's instruments run green at base (they verify no regression, not new behavior — the RED/GREEN split applies to S-6/S-7; S-8/S-9 are tip-time structural assertions).
- **GREEN:** the amended text (Items 1–4) makes the scenario sessions produce the raise/disposition/report behaviors; the gates run clean at the tip.
- **Tier marks:** the two scenarios are behavioral tier tests authored for this ticket, run on demand at PR-check time (never a default suite run); S-8 is a fact check; S-9 is the deck's structural gate.
- **Instrument:** the harness's session exports for S-6/S-7; executed command output for S-8/S-9.
- **Guard:** existing behavioral scenarios that depend on §2(f)/§2(g)/§3 remain green — `uv run pytest -q` + `skildeck lint` cover the textual layer, and `reference-integrity --scan` covers the reference graph; a red gate blocks the PR, never passes through.

## Dependency order

Items 1–4 first (independent text amendments, each atomic and committable; together they are the RED→GREEN subject of Item 6). Item 5 after Items 1–4 (it reviews the amended text; before Item 6 so consistency findings are fixed before the harness evidence is recorded against the final text). Item 6 last — the behavioral scenarios must exercise the final text, and the gates must run at the final tip. The four text items are mutually independent, so nothing within Items 1–4 depends on a later item.

## Deferrals

- The disposition of the currently open instances (`opencode-config#382`, `.opencode#2838`) — developer gated action; out of this record's scope per spec §2; the developer's next statement owns it.
- The plan itself: no deferred design decisions — the spec's Key Design Decisions §1.4 fixes the dispositions and the raise route. No deferred decisions beyond the open-instance disposition named above.

## Traceability

| Item | SCs |
|------|-----|
| 1 | S-1, S-2 |
| 2 | S-3 |
| 3 | S-4 |
| 4 | S-10 |
| 5 | S-5 |
| 6 | S-6, S-7, S-8, S-9 |
| (R-8) | covered by Item 6's S-8 diff check and the Item 4 floor guard |

Every SC (S-1..S-10) is covered; no orphan items.

## Verification summary

- Fact checks at cycle time: Items 1–4's read instruments (S-1..S-4, S-10 quotes) and Item 6's S-8 diff.
- Recorded dispatch evidence: Item 5's fresh-context consistency verdict (S-5); Item 6's harness session exports (S-6, S-7).
- Structural gates at the tip at PR-check time: `./tools/reference-integrity --scan` PASS, `uv run pytest -q` all pass, `./tools/skildeck lint` 0 findings (S-9).
- Authored tests: the two behavioral scenarios (behavioral tier, on-demand/PR-check).
- Unobserved failure modes closed by other routes: (a) a consistency defect the read instruments cannot see — Item 5's reviewer judgment; (b) an agent-behavior gap the text fixes but the scenarios miss — the harness exports are inspected by a fresh-context evaluation (the harness's own evaluation step), and residual behavior risk is developer judgment at PR review; (c) accidental floor/card damage outside the named passages — S-8's diff check.
