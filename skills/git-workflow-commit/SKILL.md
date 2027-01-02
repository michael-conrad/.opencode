---
name: git-workflow-commit
description: "Always load before staging files or creating ANY commit — however small — in any repo, including when the developer says \"commit this\" or \"save my work\". Atomic commits stage only intended files; messages follow the repo convention; secrets never enter history. Submodule pointer updates ride with real parent-repo changes in the same commit. Load for Godot-family delivery commits — the Godot VCS doctrine (rule 6) governs what engine-generated files ride."
license: MIT
provenance: AI-authored, .opencode#2490; submodule discipline rules, .opencode#2563; tagged-SHA pointer discipline, .opencode#2683; staging-duty naming deferral, .opencode#2759; Godot VCS doctrine, .opencode#2938
---

<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, .opencode#2490; submodule discipline rules, .opencode#2563; tagged-SHA pointer discipline, .opencode#2683; staging-duty naming deferral, .opencode#2759; Godot VCS doctrine, .opencode#2938 -->

# git-workflow-commit

1. **Atomic.** One logical change per commit. Stage named files only — never
   `git add -A` blindly; review the staged diff before committing.
2. **Message.** Follow the repo's convention (`type(#issue): summary` style in
   this deck's repos); body lines state what and why, not narration.
3. **Secrets.** Never commit keys, tokens, or credentials; redact on sight.
4. **Push.** Push the feature branch when the stage completes; the trunk is
   hook-protected — never push to the trunk-identified primary branch.
5. **Submodule pointers.** Pointer commits are scoped by surface:
   - **Branch level (sanctioned):** on a feature branch, an immediate
     pointer-only capture commit — the synced pointers committed before work
     starts — is sanctioned (see `git-workflow-branch` rule 3).
   - **Review surface (forbidden):** pointer-only commits are forbidden at the
     review surface except as release PRs (their changelog, version, and
     tag-prep content is the real content). The ride-along invariant governs
     the squashed review surface: the pointer rides with real changes in the
     same per-issue commit — never a standalone parent PR.
   - **Staging-time tagged-SHA duty (restored, .opencode#2683; naming
     deferral, .opencode#2759):** a staged
     submodule pointer is a pushed tagged SHA — annotated, named per
     `git-workflow-branch` rule 3's tag-naming discipline (that rule owns
     the name: the issue-number component with its branch-slug fallback when
     the recording work has no issue number), on the commit the gitlink
     records, created if untagged, pushed to the submodule's remote, verified
     there (`git ls-remote --tags`) — never staged while unreachable by a
     pushed tag. Idempotent: a present tag is verified, not re-created.

6. **Godot-family VCS content (Godot delivery commits).** In a
   Godot-family project (any repo whose tree carries `project.godot`),
   commit-content selection follows the engine's official doctrine, not a
   workspace habit — every fact below is live-verified 2027-01-01 against
   the Godot 4.8-stable docs (live-verification method: fetched and read —
   docs.godotengine.org/en/stable VCS tutorial, the class reference, and
   the cited article; the commit gate re-reads these sources on
   engine-version change per clause (e), and a delivery relying on them
   past a project's engine bump without that re-read cites a stale era).
   - (a) **Exclusion-list default:** everything the engine or editor
     generates into the project is committed unless an official
     exclusion surface names it. The official exclusion list (VCS
     tutorial, 4.8-stable, live-verified 2027-01-01) is short: `.godot/`
     (the editor's cache) and `*.translation` (imported translations
     only). The engine's generated `.gitignore` for new project
     subdirectories excludes `/android/` (Google Play Store build
     assets) and DLLs it injects (`~*.dll`). Nothing else is excluded by
     an official surface.
   - (b) **`.uid` sidecars:** every `.uid` sidecar file IS committed to
     version control — never added to `.gitignore` (a repo whose ignore
     rules exclude `*.uid` violates this card) — and every `.uid` file
     rides with the source file it accompanies in the same delivery
     cycle: a commit staging `player.tscn` stages `player.tscn.uid`
     when the sidecar exists. The rule's basis: the `ResourceUID`
     class reference — UIDs are random-generated, unique among
     currently loaded UIDs, and a resource's UID must be registered to
     be resolvable (so a regenerated sidecar carries a different ID
     than any UID other resources recorded, silently breaking
     UID-based references) — plus the observed failure
     `.opencode#2935`; see the citations at the end of this rule.
   - (c) **Convention-split correction:** no "untracked by convention"
     premise exists for `.uid` files. The mixed state — a repo
     committing some sidecars but excluding others — is itself a defect
     state under this rule, recorded here as the state the rule exists
     to end: selective sidecar commitment is historical drift, not
     precedent, and a delivery carrying only some of a source file's
     sidecars is an uncorrected instance of the same defect.
   - (d) **Exception path:** an exclusion beyond the official surfaces
     clause (a) lists is decided per project, at decision time, by
     judgment with recorded grounds (project layout, team need, tooling
     constraint) — never by rote, never scripted as a standing keyword
     rule, never adopted because another repo excludes it. Judgment makes
     this call; grounds travel in the delivery's own record, not in
     this card.
   - (e) **Version-triggered re-read:** the exclusion surfaces above are
     re-read from the official sources on engine-version change — a new
     engine version in the consuming project (vendored binary,
     `project.godot` `config/features`, or a declared pin) re-opens
     clause (a) at decision time, and the VCS-convention facts are
     re-verified against that version's live docs before commits relying
     on them continue.
   - Citations (fetched and read, dated 2027-01-01): the Godot
     Foundation article "UID changes coming to Godot 4.4" (2025-01-15,
     https://godotengine.org/article/uid-changes-coming-to-godot-4-4/)
     for the `.uid` commit rule; the VCS tutorial's exclusion list
     (https://docs.godotengine.org/en/stable/tutorials/best_practices/version_control_systems.html)
     for clause (a); the class reference `ResourceUID` generation
     semantics
     (https://docs.godotengine.org/en/stable/classes/class_resourceuid.html)
     for the class-reference fact. The observed failure these rules
     absorb: `.opencode#2935`.
