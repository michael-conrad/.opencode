## Problem

The deck's Godot-family guidance silently treats Godot's `.uid` sidecar files as untracked artifacts, and the workspace's actual convention follows along: the `inform7-godot` submodule (the pure-GDScript Glulx runtime addon, consumed by its parents as a mounted addon) has committed **zero** `.uid` sidecar files across its history, delivered families record "the untracked Godot-generated `*.gd.uid` sidecars (all previously committed files' sidecars are untracked by convention)" in their delivery plans (e.g. inform7-godot#22's plan §2, 2026-12-31), and delivery items explicitly exclude them from commits.

That convention contradicts the current, documented upstream best practice:

- **Official release guidance (Godot Foundation article, "UID changes coming to Godot 4.4", Jan 2025, fetched 2027-01-01)**: "The most important step is to make sure .uid files are committed to version control. In other words, \*.uid should not be added to .gitignore."
- **The stable docs track `.uid` by omission (4.8 stable docs, fetched 2027-01-01)**: the "Files to exclude from VCS" list on the version-control page names exactly `.godot/` and `*.translation`; `.uid` is not on it. (The class-reference pages note only that a loader may generate a `.uid` alongside the resource file.)
- **Design rationale (PR godotengine/godot#97352, merged 2024-11-11, fetched 2027-01-01)**: sidecars were introduced in 4.4 as the only permanent storage for text-resource UID scripts (.gd/.gdshader/.gdextension), replacing a centralized UID database precisely because sidecars survive VCS transfer, moves, and addon re-downloads without merge-hostility.
- **Addon consumers depend on it (addon FAQ in the 4.4 article + upstream proposal discussion, fetched 2027-01-01)**: consuming a foreign tree whose `.uid` files are not committed is a documented-as-unresolved upstream problem (proposals godotengine/godot-proposals#11464/#11565/#11571; PRs #100973/#100994 unmerged as of 2027-01-01). This workspace's shape IS the addon-consumer shape: `dev/addons/glulxe_gd` mounted into the parent Godot project; the editor generates sidecars into the submodule worktree on every import, currently as untracked churn.
- **Regeneration is deterministic only within a project** (4.5+ `create_id_for_path()` — seed = project name × lowercase res:// path × file md5; ResourceUID class docs, fetched 2027-01-01): the cross-machine guarantee is not documented, and 4.4-era regeneration was random. Untracked sidecars mean per-clone UID churn, reference-fallback warnings, and — per the cited article — a swapped-files hazard "not to be relied upon intentionally".

The parent repo (`inform7-godot-dev`) already tracks the hand-authored bootstrap trio's sidecar (`dev/scripts/dev_player.gd.uid`) — so the workspace's two Godot-family repos carry undocumented, split conventions.

## Scope

Deck-content adjustment only: record the `.uid` tracking rule where the deck's Godot-family guidance lives, with its upstream citations; establish the sidecar-riding delivery convention that replaces the "untracked by convention" premise; correct the premise wherever deck-owned content states it. Placement within the deck (godot card extension vs. a new guideline vs. floor-adjacent surface, plus any label/skill-description effects) follows deck governance at authoring time (skill-creator admission gate) and is not decided here.

## Requirements

- **R-1 (SHALL):** The deck's Godot-family guidance SHALL state that Godot-generated `.uid` sidecar files (script, shader, GDExtension, and loader-generated companions) are committed to version control in every Godot-family repo the deck governs: never added to `.gitignore`, never excluded from delivery commits by convention, never recorded as untracked noise in delivery artifacts. [upstream 4.4 article verbatim; stable docs exclusion-list-by-omission; #97352 rationale]
- **R-2 (SHALL):** The delivery convention SHALL ride sidecars with the content they accompany: a repo's delivered file changes carry their `.uid` sidecars in the same cycle, so any clone (including addon consumers) receives UIDs matched to the source files. [addon-FAQ consumer rationale; workspace parent/submodule shape]
- **R-3 (SHALL):** The workspace-convention split (parent tracks bootstrap sidecars; submodule tracks none) SHALL be recorded as a defect state per this rule in deck guidance, corrected toward R-1 wherever deck-owned content asserts the old premise. [the premise's recorded instances: inform7-godot#22 plan-type statements, reproduced across the family deliveries #19–#22]

## Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | The deck carries the `.uid` VCS rule with its upstream citations (4.4 article; docs exclusion-list omission; PR #97352), conforming to the writing discipline. | structural | After the governance change lands: grep the deck tree for the rule and each citation; assert present and non-contradictory. |
| SC-2 | No deck-owned content states, endorses, or relies on the "`.uid` files are untracked by convention" premise. | behavioral | After the change lands: sweep the deck tree for the premise's phrasing ("untracked by convention", "sidecars are untracked", `.uid` exclusions from delivery content); assert zero hits outside the rule's own negative-space statement. |

## Out of scope

- Repo-local mechanics (each repo's `.gitignore` lines, AGENTS.md edits, and the one-time backfill of historical sidecars) — repo-owned adoption cycles route them; this spec mandates no bulk backfill anywhere: a repo's own adoption decision decides the backfill's shape or absence.
- The upstream engine behavior itself (PR #100973's generation-control options, #100994's addons-dir exclusion, proposals #11464/#11565/#11571) — external, unmerged as of 2027-01-01.
- Any `.import`/serialized-resource UID retention question — adjacent, unresearched here.

## Impact

- Consumers of this workspace's addon (the parent project mount, and any external consumer via the submodule URL) stop receiving per-clone regenerated UIDs and reference-fallback warnings once the submodule's adoption lands.
- The family delivery plans' exclusion statements (inform7-godot#22 precedent, #19–#21 likewise) become stale under the new rule; they sit in closed/delivered records — corrected only under record-repair rules where operative, never via silent rewrite.
- The deck's Godot card currently states "broader language conventions await a dedicated card on evidence" — this finding is the evidence class that route anticipated.

## Sources (fetched and read 2027-01-01)

- https://godotengine.org/article/uid-changes-coming-to-godot-4-4/ — the official 4.4-era article (cited verbatim above; carries its own "may be outdated" banner — the docs-side absence check below covers the supersede question).
- https://docs.godotengine.org/en/stable/tutorials/best_practices/version_control_systems.html — VCS exclusion list (`.godot/`, `*.translation` only).
- https://docs.godotengine.org/en/stable/classes/class_resourceuid.html + per-tag engine source (`core/io/resource_uid.cpp`, `editor/file_system/editor_file_system.cpp` at 4.8-stable, fetched via the authenticated GitHub CLI) — regeneration semantics.
- https://github.com/godotengine/godot/pull/97352 — sidecar introduction and rationale.
- https://github.com/godot-proposals issues #11464/#11565/#11571, PR godotengine/godot#100973/#100994 — the unresolved addon-exclusion surface (all open as of 2027-01-01).
- Docs-absence verification: exhaustive grep of the full godotengine/godot-docs branch-4.8 tree (shallow clone in session temp, deleted after use) — the literal ".uid" occurs in exactly one class page; "commit to version control" wording for `.uid` exists nowhere in the stable docs.

