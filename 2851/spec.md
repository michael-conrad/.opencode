# [SPEC] Spec stage stays at named-file grounding — umbrella over four parts

## Intent and Executive Summary

| Field | Content |
|-------|---------|
| **Problem Statement** | Spec-writing sessions perform implementation verification instead of specifying. Their success criteria price harness runs and byte-exact diff checks as spec-stage work, and their fresh-context reviewers adjudicate a spec by executing commands against the implementation tree — `git show` on an implementation branch, `git diff --name-only` against it, `git log -S` history archaeology, tip-wide greps. The spec stage's job — stating what must be true — is displaced by work the plan, implement, and verify stages own. |
| **Root Cause / Motivation** | The spec stage's boundaries live in three places and none of them bounds the stage. The spec card states no cap on the writing session's reads and gives the validation dispatch a charter with no prohibition; the spec stage's criteria source carries four analysis families whose answers come from the implementation tree, and a Loop clause that lets a spec review execute implementation-completion evidence; the spec structure standard's instrument requirement and Documentation Sources duty license a runnable check and a write-time grep as the ordinary way to specify. The deck's own doctrine — the `dispatch-allocation` card's atomic units, the floor's dispatched-scope bounds — is never bound to the spec stage. |
| **Approach Chosen** | Bound the spec stage at named-file grounding, in three places: the spec card states the cap, the prohibitions, the reviewer charter, and the bounded dispatch prompt; the spec stage's criteria source drops the codebase-inspecting families, narrows the Fabricated-claims family, and strikes the delivered-work exit, with the four questions moving to the plan stage's criteria source; the spec structure standard narrows the instrument requirement, the cost frame, and the Documentation Sources verification duty. The work is split across four parts, one per edited file, because a single spec covering all four could not converge. |
| **Alternatives Considered & Why Discarded** | (a) One spec covering all four files — discarded after 34 validation rounds: each round found new gaps among the requirements' interactions, the criterion count grew from 9 to 31, and the artifact no longer fitted the change it described. (b) Scoping the families instead of moving them — discarded: the observed drift is not that the spec stage asks these questions too widely but that it asks them at all; scoping by judgment is the wording the deck already carries and the drift shows it did not hold. (c) Prompt-only repair — discarded: the writer's own pre-dispatch pass applies the criteria before any prompt exists. (d) Leaving the criteria source's families and duplicating them into the plan stage's — discarded: the plan stage already states a Feasibility class and a negative-space family, and two bars for one question is worse than one. |
| **Key Design Decisions** | DEC-1: the work is split by file, one part per file, so no two parts contend for the same text. DEC-2: the seam work that belongs to no single file — the four-file set, the per-part ownership, the provenance convention, the shared-reference consumers, and the ordering constraint — lives here, as the seams each part builds on. DEC-3: the criteria count is held to what each part's change warrants: 4 + 4 + 3 + 3 = 14 criteria across four parts, against 31 in the single artifact this replaces. DEC-4: no part's requirements reference another's content as its own; the only cross-part references are the seams named here. DEC-5: the parts land as one branch and one pull request, one squashed commit per part, so the deck never sits in a half-migrated state. |
| **User Intent / Original Prompt** | Developer statement, 2026-12-17, verbatim: "the spec writer appears to have been damaged or lobotomized. creating specs now descends into checking bytes, checking this, checking that, running tests, doing full code-base sweeps for non-relevant items for the spec, doing other non-spec work. brainstorm a fix spec." and "or the agent is over-loading the sub-agent with excessive context and not providing correctly narrowly scoped instructions." and "always dispatch sub-agents with a narrow scope so that unbounded work does not happen." and "you are always supposed to break apart specs that can't self-stabilize" and "not invent long lists of SCs that exceed the original scope by orders of magnitude" |

## Not Included

- Any change beyond the four files the parts own.
- A structural revision of the deck's other cards, of the floor, or of the `explore` card and the `dispatch-allocation` card: the narrow-dispatch doctrine they carry is applied by the parts, not re-legislated.
- The floor's verified-resolved reconciliation exception: it fires only when the developer names the state or asks why the ticket remains open, and it covers issue-store data only. The defect the parts address is a validation cycle executing implementation-completion evidence without a developer gate, which is the criteria source's clause alone.

## The parts

| Part | Issue | File it owns | Requirements | Criteria |
|------|-------|---------------|--------------|-----------|
| 1 | [`#2852`](https://github.com/michael-conrad/.opencode/issues/2852) | `skills/spec/SKILL.md` | the research cap, the prohibitions, the reviewer charter and the bounded dispatch prompt, rule 7's applied-family duty | 4 |
| 2 | [`#2853`](https://github.com/michael-conrad/.opencode/issues/2853) | `skills/spec/references/validation-standards.md` | the removals, the dangling-reference closure, the narrowed Fabricated-claims family, the struck delivered-work exit | 4 |
| 3 | [`#2854`](https://github.com/michael-conrad/.opencode/issues/2854) | `skills/plan/references/plan-validation-standards.md` | the four relocated questions, their homes in the source's own entries, the citation that names them | 3 |
| 4 | [`#2855`](https://github.com/michael-conrad/.opencode/issues/2855) | `skills/spec/references/spec-structure-standards.md` | the instrument requirement, the cost frame, the Documentation Sources verification duty | 3 |

Each part's spec reads standalone under the spec card's own discipline and states its own side of the seams below.

## The seams

- **File ownership.** Each file is owned by exactly one part; no two parts edit the same text. The changed file set across the parts is exactly `skills/spec/SKILL.md`, `skills/spec/references/validation-standards.md`, `skills/plan/references/plan-validation-standards.md`, and `skills/spec/references/spec-structure-standards.md`.
- **Shared-reference consumers.** Three of the four files are shared references, and each has consumers this change must not leave inconsistent. The spec stage's criteria source is cited by the spec card's rule 7, the plan card's rule 6, the verify card's rule 9, the issues card's artifact-content-defect trigger, and the plan stage's criteria source. The spec structure standard is cited by the spec card's rule 5 and by the criteria source's layout-conformance class. The plan stage's criteria source is cited by the plan card's rule 7 and the verify card's rule 9. None of those citations names a provision the parts change, so no consumer is edited; the parts that own a cited file own the duty to keep its citations resolving.
- **Ordering constraint.** Part 3 states the four relocated questions before Part 2 strikes the families they replace, because Part 2's pointer sentence names Part 3's statements. Part 4's §7 change is independent of Parts 1–3; Part 1's cap is independent of all three. The parts land together in one pull request, one squashed commit each, so no intermediate state exists in the deck.
- **Provenance.** Each of the four files carries a `Provenance:` header recording the amendments it holds. Each part amends its own file's header, and the criteria source's header drops the reference to the amendment that introduced the delivered-work exit that Part 2 strikes.
- **Shared conventions.** Every part states its requirements in RFC 2119 form, its criteria in the spec stage's four-column table with the `structural` class, and its evidence as reads of the file it owns at the changed tip.

## Grounds for the split

The single spec covering all four files went through 34 fresh-context validation rounds. Each round found a distinct defect — contradictions among the requirements' interactions, undecided referents, uncited claims, and instrument–criterion mismatches — and each remediation was genuine, yet the criterion count grew from 9 to 31 and the artifact no longer fitted the change it described: a four-file prose edit described by 31 structural criteria, each dragging a closure question about the shared references the change touches. The loop's structural re-evaluation concluded the artifact's shape was the defect, and the developer directed the recomposition. The split is by file, each part carries a requirement set proportionate to its own edit, and the seam work that belongs to no file lives here.

## Traceability

| Requirement | Where it lives |
|-------------|----------------|
| the spec stage's read cap, prohibitions, charter, and bounded prompt | Part 1, R-1 – R-4 |
| the relocation of the codebase-inspecting families, the narrowed family, the struck exit | Part 2, R-1 – R-4 |
| the relocated questions' new home | Part 3, R-1 – R-3 |
| the instrument requirement, cost frame, and verification duty | Part 4, R-1 – R-3 |
| the file set, per-part ownership, ordering, provenance, and shared-reference consumers | The seams above |

## Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| `.issues/2848/spec.md` and `.issues/2848/audit/validation.yaml` | store artifact | success-criteria table; validation rounds | read, dated 2026-12-17 — the spec's Cost Frame prices harness runs; the reviewer's report records an independent tip-wide grep |
| `.issues/2845/audit/validation.yaml` | store artifact | the validation record's `executed_instruments` | read, dated 2026-12-17 — the reviewer ran `git show` and `git diff --name-only` against the implementation branch |
| `.issues/2843/audit/validation.yaml` | store artifact | the validation record's adjudication block | read, dated 2026-12-17 — the reviewer ran `git log -S` history archaeology |
| `.issues/2851/audit/validation.yaml` | store artifact | the 34 validation rounds and the two structural re-evaluations | read, dated 2026-12-17 |
| `skills/spec/SKILL.md`, `skills/spec/references/validation-standards.md`, `skills/spec/references/spec-structure-standards.md`, `skills/plan/references/plan-validation-standards.md` | deck files | the four files the parts own | read, dated 2026-12-17 |

## Cost Frame

| Item | Acting on the verification costs | Skipping it costs |
|------|-------------------------------|--------------------|
| Each part's criteria | one file read per criterion, at the changed tip | a part lands an unverified amendment |
| The seams | one read of this umbrella | two parts land contradictory text, or the deck sits half-migrated |
| The split itself | four validation dispatches instead of one | one artifact with 31 criteria and no convergence |

## Edge Cases

- **Condition:** a part's change reaches a provision another part owns. **Expected behavior:** the part does not edit it; the seam names the owner, and the owning part keeps the citation resolving. **Resolution:** the file-ownership and shared-reference-consumer seams.
- **Condition:** a part's implementation finds that a requirement cannot hold as written. **Expected behavior:** that part's spec is revised in place; the umbrella's seams are revised only if the seam itself is wrong. **Resolution:** the parts' own revision discipline.
- **Condition:** a consumer of an amended file cites a provision the amendment changed. **Expected behavior:** the owning part's criterion catches it at the changed tip, and the consumer is edited. **Resolution:** the shared-reference-consumer seam, with the owning part's criterion as its instrument.

## Completion Gate

Every part's criteria pass before the deliverable is complete — partial implementation is not permitted. The parts land together, in one pull request, one squashed commit each; the pull request closes every part issue. If any part's criteria fail, the whole change is incomplete.

🤖 OpenCode (minimax-m3.1-flash) ✏️ draft
