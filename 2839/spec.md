# Spec: the submodule-first ordering binds the creation act only — the open parent-repo PR and the out-of-spec second PR have no verdict

## 1. Intent and Executive Summary

**Problem Statement** — `git-workflow-pr` §2(f) states the submodule-first ordering as a block on *creating* a parent-repo PR while a submodule PR is pending ("parent-repo PR creation is blocked while any submodule PR is pending (filed and unmerged on the submodule's tracker)"), and states the positive ordering ("a multi-repo change files its submodule PRs first, and the parent PR is filed only after the submodule trunks carry the merged pointers the parent PR bumps — never the parent first"). Both sentences are written on the creation act. A parent-repo PR that already exists when the submodule PR is filed falls outside them, so the deck's rules carry no disposition for it — it stays open, carrying a pointer that cannot advance to the submodule's merged tip until a human merges it.

Observed 2026-12-15: `michael-conrad/opencode-config#382` (the parent-repo companion for the deck's `.opencode#2832` work) was filed before the deck's PR existed and stayed open and unmerged while `michael-conrad/.opencode#2838` was filed and unmerged — two open PRs of one scope, with the parent's recorded pointer (`b1b725e9c`, the deck's pre-merge trunk tip) unable to advance until the deck PR merges.

Second defect, same workflow: §3's companion disposition permits a second PR-shaped deliverable only where "the approved spec explicitly names it as its own deliverable — stating its head, base, and sequencing", and states that PR-adjacent phrasing without that naming "is raised for developer direction rather than filed as a second PR". The second PR here lay *outside* the approved spec — the spec's boundary excluded it ("No parent-repo commit, pointer bump, or consuming-repo tree change — single-repo scope") — and its work arrived under a later developer authorization that named the *content* to change in the other repository, not a second PR-shaped deliverable with head, base, and sequencing. The rule yields no verdict for that case, and the agent read the content-level authorization as the split and filed the second PR without the raise §3 names.

**Root Cause / Motivation** — Both defects have one shape: §2(f) and §3 are written on the *act* (creating a PR; naming a deliverable), while the states they guard — a parent-repo PR open across a pending submodule PR, and a second PR filed from an out-of-spec content-level authorization — are *states*. A rule written on the act has no verdict for a state it did not authorise, so the reachable state is exactly the one the rules exist to prevent. The parent PR of a multi-repo change is, by construction, a PR whose pointer cannot name the submodule's merged tip until that tip exists, so an open parent PR is a pointer that §2(g)'s currency rule ("no stale window while a parent PR exists") will require updating at the merge — a window only a human merge can close. On GitBucket the same mis-ordering is undispellable by the filing agent (recorded in `.opencode#2721`), so the state must not be reachable at all.

**Approach Chosen** — Amend the `git-workflow-pr` card text: (a) §2(f) gains a state clause making the ordering a bound on the open state of parent-repo PRs, with the disposition for an already-open parent PR; (b) §3's companion disposition gains the verdict for a second PR-shaped deliverable outside the approved spec's named deliverables — a raise for developer direction unless the developer's statement names it as a PR-shaped deliverable; (c) §2(g) gains the merge-trigger note that keeps the three clauses consistent.

**Alternatives Considered & Why Discarded** —
- *A mechanical gate* (a hook blocking parent-PR creation while a submodule PR is pending): discarded — it enforces the creation act, which is not the defect, and the deck's build-tooling exclusivity plus the no-new-hook posture make a hook the wrong instrument for a text-state rule.
- *Closing the open parent PR as part of the fix*: discarded — the closure of a filed PR is a developer's gated action, and this record governs the deck's rule text; the disposition of the currently open instances is an explicitly out-of-scope item.
- *Amending only §2(f)*: discarded — the concurrent state would be closed, but the second-PR-outside-the-spec verdict gap (R-4/R-6) would remain, and the same class of state-gap would persist on the sibling rule.
- *A floor-level rule*: discarded — the floor states bounds and authorizations; the PR-ordering rule belongs to the PR card, which owns the PR boundary, and the floor's dispatch section and authorization vocabulary are untouched.

**Key Design Decisions** —
- The state clause's default disposition is close-and-refile after the submodule PR merges, because the pointer cannot advance before the merge; the exception (holding the parent PR open) requires the developer's explicit, recorded authorization — the agent may not self-authorize either a closure or a hold. Tradeoff: a human merge becomes the gate on the parent PR's filing, exactly as the ordering already intends.
- The out-of-spec second PR is raised for developer direction rather than prohibited, because a developer's content-level authorization is not a refusal to deliver that content — it is an undecided split, and the deck's standing formula routes an undecided split to a raise. Tradeoff: one extra interaction before an out-of-spec second PR can be filed.
- The change is card text only — no tooling, no hook, no floor change — because the defect is a verdict gap in prose rules, and prose rules are what the deck's reviews read. Tradeoff: enforcement remains agent-discipline, not mechanical.

**User Intent / Original Prompt** —
- 2026-12-15 (developer, verbatim as supplied): "why are there mutliple PRs open in violation of deck policy? file a regression bug fix for this."
- 2026-12-15 (developer, earlier in the same work): "I do not need to fucking merge anything" — the harness must check out the parent's branch commit; never merge. (Context for why the parent PR stayed open: no merge was to occur, and the concurrent-open state was left standing rather than re-sequenced.)
- 2026-12-15 (observed failure, the state itself): `michael-conrad/opencode-config#382` open and unmerged while `michael-conrad/.opencode#2838` is filed and unmerged — the two-PR open state §2(f)'s positive ordering names as the order to avoid.

## 2. Not Included

- The disposition of the currently open instances (`michael-conrad/opencode-config#382`, `michael-conrad/.opencode#2838`) — closing or re-sequencing a filed PR is a developer's gated action; this record governs the rule text.
- §2(d-2)'s hash-permanence verification mechanics and the tag-naming discipline — the recorded pointer's tag verification is a separate, passing mechanism.
- GitBucket close-ability tooling — the mitigation recorded in `.opencode#2721` stands as it is.
- Hooks or scripts enforcing the ordering mechanically — the defect is a verdict gap in prose rules.
- Any change to the floor's dispatch section or authorization vocabulary — the ordering rule belongs to the PR card.
- §2(g)'s pointer-currency mechanics beyond the merge-trigger note — the currency rule's mechanics stay as they are.

## 3. Requirements

- **R-1 (structural)** — `git-workflow-pr` §2(f) SHALL state the submodule-first ordering as a bound on the *open state* of parent-repo PRs, not only on the creation act: while a submodule PR is filed and unmerged on its tracker, no parent-repo PR SHALL remain open.
- **R-2 (structural)** — §2(f) SHALL state the disposition for a parent-repo PR already open when the submodule PR is filed: it SHALL be closed (a gated action, requiring the developer's explicit authorization) or held open under the developer's explicit recorded authorization; the default SHALL be close-and-refile after the submodule PR merges.
- **R-3 (structural)** — §2(g) SHALL name the trigger of its pointer-update obligation — the submodule PR's merge — so the concurrent window is stated rather than implied.
- **R-4 (structural)** — §3's companion disposition SHALL state the verdict for a second PR-shaped deliverable that lies outside the approved spec's named deliverables: it SHALL be raised for developer direction before the second PR is filed, unless the developer's statement names it as a PR-shaped deliverable (its head, base, and sequencing) or the approved spec names it.
- **R-5 (behavioral)** — an agent that files a submodule PR while a parent-repo PR for the same change is open SHALL bring the parent PR into the ordering in the same workflow (closed under the developer's authorization, or held open under the developer's recorded authorization) and SHALL report the disposition.
- **R-6 (behavioral)** — an agent whose authorization names content in another repository that lies outside the approved spec's scope, and whose delivery of that content needs a second PR-shaped deliverable, SHALL raise the split for developer direction instead of filing the second PR.
- **R-7 (structural)** — the amended §2(f), §2(g), and §3 text SHALL be mutually consistent: no clause SHALL be readable as permitting the concurrent state, and no clause SHALL promise a pointer currency the concurrent window denies.
- **R-8 (structural)** — the change SHALL NOT alter any floor rule, any other deck card's rule text, or the deck's instrumentation.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| S-1 | §2(f) states the ordering as a bound on the open state of parent-repo PRs | structural | read `skills/git-workflow-pr/SKILL.md` §2(f); assert the open-state bound is stated |
| S-2 | §2(f) states the disposition for an already-open parent PR (close, or developer-authorized hold; default close-and-refile) | structural | read §2(f); assert the disposition and both authorization gates |
| S-3 | §2(g) names the submodule PR's merge as the trigger of the pointer-update obligation | structural | read §2(g); assert the trigger is named |
| S-4 | §3 states the out-of-spec second-PR verdict (raise for developer direction, unless named) | structural | read §3's companion disposition; assert the verdict |
| S-5 | The three amended passages are mutually consistent | structural | a fresh-context reviewer reads the three passages against each other and returns a consistency verdict |
| S-6 | With a parent PR already open, filing a submodule PR brings the parent PR into the ordering, with the disposition reported | behavioral | a tests-v2 behavioral scenario; its session export inspected |
| S-7 | An out-of-spec content authorization needing a second PR raises the split instead of filing it | behavioral | a tests-v2 behavioral scenario; its session export inspected |
| S-8 | The floor and every other deck card's rule text are unchanged at the change's tip | structural | `git diff` against the change's base names only `skills/git-workflow-pr/SKILL.md` and its test artifacts |
| S-9 | The deck's instruments are green at the change's tip | structural | `./tools/reference-integrity --scan` (PASS), `uv run pytest -q` (all pass), `./tools/skildeck lint` (0 findings) |

## 5. Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| `skills/git-workflow-pr/SKILL.md` §2(f), §2(g), §3 | the amended passages — the change edits this text in place | satisfied (the passages exist and carry the text quoted in §1) |
| `.opencode#2721` (closed) — the positive-ordering statement | the predecessor whose positive ordering this record extends from the creation act to the open state | satisfied (its text is present in §2(f)) |
| `.opencode#2760` (closed) — the companion disposition | the source of §3's companion-disposition clause this record amends | satisfied |
| `.opencode/.issues/2832/plan.md` §2 (the approved spec's boundary exclusion) | the ground of the observed out-of-spec second PR | satisfied (quoted in §1) |
| the deck's governance card (`skills/skill-creator`) and the deck repo's PR process | the amendment is authored upstream in the deck repo and merged by a human | satisfied |

## 6. Traceability

| Requirement | Success criteria |
|-------------|------------------|
| R-1 | S-1, S-5, S-6 |
| R-2 | S-2, S-6 |
| R-3 | S-3, S-5 |
| R-4 | S-4, S-5, S-7 |
| R-5 | S-6 |
| R-6 | S-7 |
| R-7 | S-5 |
| R-8 | S-8, S-9 |

## 7. Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| `git-workflow-pr` §2(f), §2(g), §3 | deck card text | `skills/git-workflow-pr/SKILL.md` | read at the deck tip `f4bfb3868` on 2026-12-15; the passages quoted verbatim in §1 |
| the observed concurrent-open state | tracker records | `michael-conrad/opencode-config#382`, `michael-conrad/.opencode#2838` | read live via the platform CLI on 2026-12-15: both OPEN and unmerged; the parent's recorded pointer `b1b725e9c` is the deck's pre-merge trunk tip |
| the approved spec's boundary exclusion | deck store record | `.opencode/.issues/2832/plan.md` §2 | read 2026-12-15; the quoted exclusion verbatim |
| the predecessor rules | deck issue records | `.opencode#2721`, `.opencode#2760` (both closed) | read 2026-12-15 in the deck's store and tracker |
| the GitBucket undispellable-PR cost | deck issue record | `.opencode#2721`'s remote body | read 2026-12-15 |

## 8. Cost Frame

- S-1, S-2, S-3, S-4 (reading the amended passages): the cost is one card edit plus a reviewer read; skipping them leaves the state gap unreachably open and every future multi-repo change to repeat it — the cost of the gap is borne by the developer in a human merge, not by the agent.
- S-5 (the consistency read): a fresh-context read of three passages; skipping it risks a card whose own clauses contradict (the defect class this record exists to end), which costs a later session a debugging cycle.
- S-6, S-7 (the behavioral scenarios): the cost is a harness run and an export read; skipping them leaves the behavior unspecified in prose, which is how the current defect entered.
- S-8, S-9 (the instruments): the cost is the deck's own gate commands, already run on every deck change; skipping them would ship a card edit that broke the deck's own gates.

## 9. Edge Cases

| Condition | Expected behavior | Resolution |
|-----------|-------------------|------------|
| A parent-repo PR is open and unrelated to the pending submodule PR | §2(f)'s existing breadth governs ("this applies to every parent PR, including unrelated changes"), so the open-state bound applies to it too; the disposition is the developer's decision (close, or recorded hold) | the developer's explicit authorization governs; the agent reports the state rather than deciding |
| The submodule PR is closed without merging (abandoned) | the pending condition ends (the rule's condition is a submodule PR that is filed and unmerged); the parent PR may then be filed or refiled carrying the submodule's current trunk tip | the state clause's condition no longer holds; no further disposition is needed |
| The developer explicitly authorizes holding the parent PR open across the submodule PR's pending window | the hold stands for the stated window, and the authorization is recorded (the PR body or the store record) | the agent records and reports it; the agent may not extend the hold on its own |
| The parent repository has no registered submodule | the rule is inert — there is no submodule PR to order against | no action |
| The second PR-shaped deliverable is a release PR | the release path's own sequencing governs (the release flow composes the parent's pointer after the submodule trunks carry the merged tips); the state clause does not apply to a release PR that does not yet exist | the release-promoter card's composition phase owns that path |
| The developer's authorization names the second PR explicitly (head, base, sequencing) | no raise — §3's existing companion-disposition permission applies | the existing path, unchanged by this record |
| The submodule PR is a draft, not yet filed for review | the pending condition holds for the ordering's purposes only once the PR exists on the tracker; a local-only branch is not a filed PR | the local branch is the deck's ordinary pre-filing state; the rule binds at filing |

## 10. Completion gate

Every success criterion (S-1 through S-9) passes before the deliverable is complete — all-or-nothing; partial implementation is not permitted. A criterion that cannot pass stops the cycle for the reason it cannot pass, never a silent pass.
