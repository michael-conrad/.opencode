# Spec (.opencode#2887): Hosted-remote origin mandate — local-filesystem cross-links prohibited

## 1. Intent and Executive Summary

**Problem Statement:** The deck's submodule and repository hygiene guidance
(`git-workflow-branch` trunk-freshness and pointer-capture mechanics, and setup
patterns it propagates into consuming repos) nowhere prohibits wiring a
repository's or submodule's recorded origin (`.gitmodules` `url` /
`remote.*.url`) to a local filesystem path on one workstation's disk. A
workspace configured that way can live for days while all freshness
instruments "pass" — every fetch succeeds — yet the entire workspace depends
on a single machine. When the developer switches workstations, the submodule
fetch fails, the parent's gitlink names commits that exist only on the old
machine, and the workspace is dead: data loss with no repository-side
evidence warning it.

**Root Cause / Motivation:** The deck's freshness instruments treat "fetch
succeeds" as evidence. A sibling-directory origin satisfies every such
instrument while conveying no portability guarantee. This is a gap in the
deck, not in any one flow's execution. Observed end-to-end on 2026-12-28
(inform7-godot-dev workspace): the plugin repo `inform7-godot` was first-added
into its parent as a submodule from the local absolute path
`/home/muksihs/git/inform7-godot`; both parent and submodule had no hosted
remote; parent trunk-freshness and submodule remote-tip comparison both
fetched cleanly from the sibling directory; the hazard surfaced only when the
developer asked what was online for the inform projects — nothing was.

**Approach Chosen:** Amend the floor's environment/safety guidance and the
`git-workflow-branch` card so that (a) any recorded origin for a repository or
submodule this deck manages SHALL be a hosted remote (forge URL), with
local-filesystem cross-links forbidden absent a special developer instruction
in the session; (b) trunk-freshness instruments classify a non-hosted recorded
origin as a recorded defect on the freshness pass (report it in the pass's
output), since a successful local fetch is not freshness evidence; and (c)
first-add / setup guidance never demonstrates a local-path submodule add as a
sanctioned pattern without the workstation-portability warning beside it.

**Alternatives Considered & Why Discarded:**
- *Tool-side enforcement only* (git hook or session-init scan blocking local
  origins) — discarded as primary: enforcement without a stated rule
  misfires on legitimate transient setups and the rule itself is the
  deliverable a consuming repo's developer reads; a hook complements and may
  ride the rule but cannot substitute for it.
- *Do nothing; handle per incident* — discarded: the ruling and the observed
  end-to-end data-loss pattern show the damage class is unrecoverable after a
  workstation switch; recurrence has a named, dated precedent.
- *Prohibit local-path origins only for submodules* — discarded: the parent
  repository's own `remote.*.url` carries the identical single-machine
  dependence; the hazard is the mechanism (a non-hosted origin), not the
  artifact type that carries it.

**Key Design Decisions:**
- The rule keys on the *recorded origin* (tracked config:
  `.gitmodules`, `remote.*.url`) resolving to a hosted remote — not on how
  the working tree happened to be cloned — so the check is fact-decidable
  from tracked config alone.
- The escape hatch is the deck's own existing vocabulary: "special
  instructions from the dev in the session." No new token is invented.
- Freshness instruments report the non-hosted origin as a recorded defect on
  the pass while continuing the pass; they do not halt on it. Remediation
  (repointing, hosting) is work, and the report makes the defect actionable
  — the instrument's job is evidence, not enforcement.

**User Intent / Original Prompt:** Developer ruling (2026-12-27, this
workspace), quoted verbatim: "cross-linking repos on the HD is absolute[ly]
forbidden without special instructions from the dev as it will result in
immediate data loss when the user switches workstations." Observed failures:
the 2026-12-28 inform7-godot-dev workspace evidence above (end-to-end
execution of the failure pattern, remediated same-session), filed as
michael-conrad/.opencode#2887.

## 2. Not Included

- *Mandating a specific forge* — the rule requires any hosted remote; choice
  of forge is the developer's.
- *Deleting or migrating existing working trees with local-path origins* —
  fixing an existing recorded origin is remediation work on the affected
  workspace, not a deck-content change; the deck states the rule, not a
  migration script.
- *Changing the pre-push/pre-commit hook sets* — hook-side enforcement of
  this rule (auto-detecting local-path origins in tracked config at commit
  time) is a possible follow-on but is not required for the rule to take
  effect; the freshness-instrument reporting duty is the deck-owned surface
  this spec covers.

## Scope

The change touches deck content only: `floor.md` (the environment/safety
section R-1 amends) and the `git-workflow-branch` card's `SKILL.md` — the
single file carrying the trunk-freshness mechanics R-1, R-3, and R-6 amend —
plus R-4's guidance-tree scope statement, which names the deck's tracked
guidance files as the exclusion boundary without requiring edits to files
that today carry no local-path add demonstration. No consuming repository's
files are in scope; no hook, plugin, or session-init script changes.

## Impact

- **Consumers:** every session running the pre-triage freshness gate or a
  `git-workflow-branch` pre-work freshness pass in a store-holding repo;
  developers configuring submodules in consuming repos.
- **Risk:** one additive report line per freshness pass per affected
  repo/submodule; on clean hosted-origins trees, zero added output (R-5,
  SC-3/SC-5). No existing check is removed or weakened.
- **Blast radius:** the `.opencode` deck itself — a content amendment of
  `floor.md` and one skill card file (R-4's guidance-tree scope is a
  statement, not edits to the other guidance files); downstream repositories
  receive it only by pulling deck updates.

## 3. Requirements

- **R-1:** The floor's environment or safety section and the
  `git-workflow-branch` card SHALL each carry the hosted-remote mandate: an
  origin for a repository or submodule recorded in tracked config
  (`.gitmodules`, `remote.*.url`) SHALL resolve to a hosted remote (a forge
  URL), and a local-filesystem cross-link (a `url` pointing at a sibling
  checkout or any `~/…` / `/home/…` path) MUST NOT be created or left in
  tracked config absent a special developer instruction in the session.
- **R-2:** Where existing tracked config already records a non-hosted origin,
  the mandate's read path (trunk-freshness and pointer-capture mechanics)
  SHALL treat the record as a defect to report and remediate work, not as a
  sanctioned pattern: the deck's shipped guidance (the tracked files under
  `floor.md`, `guidelines/`, and `skills/`) never demonstrates, endorses, or
  leaves such a configuration un-flagged.
- **R-3:** The `git-workflow-branch` trunk-freshness mechanics (the card's
  `SKILL.md`) SHALL classify a repository or submodule whose recorded origin
  does not resolve to a hosted remote as a **recorded defect surfaced on the
  freshness pass** — the pass's output names the repo/submodule, the
  offending origin value, and the remediation (repoint to a hosted remote) —
  while the pass itself continues.
- **R-6:** The amended freshness mechanics MUST NOT treat a successful fetch
  from a non-hosted origin as freshness evidence: the statement sits beside
  the classification of R-3, and every must-not the problem implies is
  carried by R-1 (MUST NOT create or leave), R-4 (MUST NOT demonstrate), and
  this R-6 in negation form.
- **R-4:** The deck's shipped guidance — every file that carries agent-facing
  guidance, enumerated as the tracked files under `floor.md`, `guidelines/`,
  and `skills/` — MUST NOT demonstrate a local-absolute-path submodule add
  (or any non-hosted origin wiring) as a sanctioned pattern; where a local
  -path add appears at all, it is presented as a special case with the
  workstation-portability warning adjacent in the same passage. The deck
  today carries no such demonstration (the bounded search found none, dated
  2026-12-28); the mandate holds that state true against future
  authoring — it names the deck's own guidance, not consuming repos' files,
  which stay out of scope.
- **R-5:** Preserved behaviors unchanged: the freshness gate's existing
  duties — pulling every enumerated repo to its remote trunk tip, `git
  submodule status`, syncing each submodule checkout to its own remote trunk
  tip — continue to run and produce the same outputs when all origins are
  hosted; the defect classification in R-3 adds reporting, never removes an
  existing check.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | The floor section and `git-workflow-branch` card each contain the hosted-remote mandate of R-1, naming tracked-config carriers (`.gitmodules`, `remote.*.url`) and the special-instruction escape hatch | structural | Structural content check: grep both files for the mandate's tracked-config vocabulary and the escape-hatch phrase; the mandate paragraph exists in each |
| SC-2 | `git-workflow-branch`'s freshness pass output, run in a tree whose recorded origin is a local path, names the repo, the origin value, and the remediation, and the pass does not halt | behavioral | Behavioral: run the freshness pass against a fixture tree with a `~/…` origin in tracked config; executed output names the defect and the pass continues |
| SC-3 | The freshness pass on an all-hosted-origins fixture tree reports no origin defect (absence criterion) | behavioral | Behavioral: run the same pass on a fixture with a forge-URL origin; executed output contains no origin-defect report |
| SC-4 | No file among the deck's shipped guidance (tracked files under `floor.md`, `guidelines/`, `skills/`) presents a local-absolute-path submodule add (or any non-hosted origin wiring) as sanctioned without the adjacent workstation-portability warning | structural | Structural content check: search the tracked guidance files for local-path add examples; each carries the warning in the same passage (the 2026-12-28 bounded search found no such passage; the check verifies the state holds post-amendment) |
| SC-5 | The existing freshness-gate duties for hosted-origins trees survive the amendment byte-equivalent in behavior (R-5 absence) | behavioral | Behavioral: run the freshness gate pre- and post-amendment on the same hosted-origins fixture; identical check set reported |
| SC-6 | The amended card's freshness mechanics never treat a successful fetch from a non-hosted origin as freshness evidence (R-6's absence, stated in the mechanics' text beside the R-3 classification) | structural | Structural content check of the amended card: the not-freshness-evidence statement sits beside the R-3 classification; the runtime counterpart is already observed by SC-2's fixture run, which shows a defect report issued on a pass whose fetch succeeded — the evidence question answered by the classification, never by fetch success |

## 5. Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| `.opencode/floor.md` | File R-1's floor-side mandate amends | satisfied (exists — the amendment targets it) |
| `.opencode/skills/git-workflow-branch/SKILL.md` | File R-1, R-3, R-6's card-side mandates amend | satisfied (exists; the single file carries the freshness mechanics) |
| `local-issues sync-remote-body` | The record's remote-body mirror derives from this spec | satisfied (tool exists; known composition gap recorded in the validation record) |

## 6. Traceability

| Requirement | Success criteria |
|-------------|------------------|
| R-1 | SC-1 |
| R-2 | SC-1, SC-4 |
| R-3 | SC-2, SC-3 |
| R-4 | SC-4 |
| R-5 | SC-5 |
| R-6 | SC-6 |

## 7. Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| Developer ruling on HD cross-linking | Developer statement | 2026-12-27, this workspace (quoted in §1) | Recorded verbatim, dated, in the filing record #2887 |
| inform7-godot-dev evidence | Observed failure | 2026-12-28 session, recorded in #2887 body | Filed with the report; remediation commit `7a34415` on `feature/remote-setup` cited there |
| Deck freshness doctrine | Deck content (pre-triage freshness gate, §5 of the issues card; `git-workflow-branch` card) | In-repo files | Bounded read at triage time, 2026-12-28 |

## 8. Cost Frame

- **SC-1, SC-4, SC-6 (content checks):** acting costs a grep over a bounded
  guidance tree; skipping costs the rule silently absent or unverified — the
  exact failure this spec exists to close (SC-6's runtime counterpart rides
  SC-2's fixture, no separate run).
- **SC-2, SC-3, SC-5 (fixture runs):** acting costs one fixture tree and a
  handful of command runs; skipping costs unverified claims that the
  instrument catches the hazard or that preserved behavior held, i.e. the
  amendment could regress the gate while "fixing" it.

## 9. Edge Cases

- **Condition:** a developer explicitly instructs a local-path origin for a
  specific session's need. **Expected behavior:** the special-instruction
  escape hatch applies; the recorded defect classification still fires on
  later freshness passes if the local-path config persists beyond the
  session. **Resolution:** report, never silently pass.
- **Condition:** origin is a hosted URL but unreachable (network/auth).
  **Expected behavior:** distinct failure class — the existing
  freshness-gate cannot-continue posture; not the defected-origin reporting
  of R-3. **Resolution:** the two causes never collapse into one message.
- **Condition:** `file://` remote. **Expected behavior:** non-hosted origin
  under R-1's mandate (it is a filesystem cross-link by another name);
  classified as the R-3 defect. **Resolution:** stated explicitly in the
  card wording so it is fact-decidable.

## 10. Completion gate

Every success criterion above passes before the deliverable is complete;
partial implementation is not permitted.

---

> Full spec and plan artifacts: https://github.com/michael-conrad/.opencode/tree/issues-data/2887
