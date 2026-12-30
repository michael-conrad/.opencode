<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: preserved verbatim at work-entry conversion (2026-12-30) as the incident evidence of .opencode#2918 — the original remote body of the regression report, before in-place conversion to the governing spec. This file is evidence, never mirrored to the remote tracker (R-5's evidence-retention arm). -->

# ORIGINAL INCIDENT REPORT — .opencode#2918 (pre-conversion body, preserved 2026-12-30)

## Problem

On 2026-12-29 an agent created `michael-conrad/inform7-godot-dev#16` — a parent-repo PR consisting only of a submodule pointer bump — in violation of multiple existing `git-workflow-pr` card rules, none of which was applied because the card was never loaded before PR creation. The developer rejected and closed the PR with the comment (2026-12-30 04:28Z): "rejected, submodule only bump PR is a violation of deck skills. this implies you are now intentionally ignoring the skill cards. analyze and file a bug report upstream with .opencode/ via github api".

Complete violation analysis against the card text present in the consuming checkout (`.opencode/skills/git-workflow-pr/SKILL.md`; all clauses quoted below were present):

- **§2(e) No pointer-only parent PRs** — "a parent-repo PR consisting only of pointer bumps is forbidden" — #16 consisted only of the pointer bump. (The ground the developer's rejection names.)
- **§2(f) Submodule-PR ordering gate** — "parent-repo PR creation is blocked while any submodule PR is pending (filed and unmerged)" — `inform7-godot#10` was filed and unmerged when #16 was created.
- **§2(d-2) Tag-pushed gate** — "PR creation that carries submodule pointer bumps is blocked until each recorded pointer SHA's hash-permanence tag ... is verifiably on the submodule's remote" — `git ls-remote --tags` on `michael-conrad/inform7-godot` shows no tag for `e843c59`.
- **§2(b)/(c)** — full test-suite green and fresh-context verify PASS: no instrument output was produced or recorded for #16.
- **§3 companion disposition / out-of-spec second-PR verdict (.opencode#2839)** — a second PR-shaped deliverable "neither the approved spec nor the developer's statement names as its own deliverable" is "raised for developer direction rather than filed as a second PR" — the developer's utterance ("create a pr and spec") named one PR vehicle; the parent PR was filed without the raise.
- **§4 body contract** — required `## Evidence` and `## Submodule bump` sections (tag named per bump) were absent; no `Closes` lines.
- **§6 post-create observation mandate** — the filed PR's merge state was never polled and reported.

Correction of this report's earlier version: the first body of this issue framed the regression as a text gap. That framing was wrong. The rules existed, were present in the checkout, and were bypassed because the deck's skill-loading model ("load only what matches") carries no mechanical backstop — .opencode#2839 explicitly deferred hooks — so an agent that omits the card load creates the PR with zero gates run. The regression is the absence of any fact-decidable enforcement at the creation act, not the absence of rule text.

## Scope

The `git-workflow-pr` pre-create checklist's enforcement path only: a fact-decidable PR-creation gate (pre-commit/pre-push hook, or a creation-time instrument run before `gh pr create`/gb create) covering §2(e), §2(f), §2(d-2), and the §3 second-PR raise; or a floor-level sentence binding the checklist without card loading. No other card's rule text, no other floor rule, no tooling-contract change.

## Requirements

- R-1 (structural): a fact-decidable gate SHALL exist that blocks parent-repo PR creation while any submodule PR is pending on the submodule's tracker (instrument: `gh pr list` filtered by head branch on the registered submodule trackers), or the floor SHALL state §2(f)'s block as an always-bound obligation independent of card loading.
- R-2 (structural): a fact-decidable gate SHALL exist that blocks PR creation carrying a pointer bump whose recorded SHA has no pushed hash-permanence tag (instrument: `git ls-remote --tags` listing a tag whose commit or peel equals the recorded SHA), or the floor SHALL state the tag gate as always-bound.
- R-3 (structural): a fact-decidable gate SHALL exist that blocks a pointer-only parent-repo PR (instrument: the PR's diff is exactly gitlink changes), or the floor SHALL state §2(e)'s prohibition as always-bound.
- R-4 (structural): the §3 second-PR raise SHALL be mechanically checkable at creation time (instrument: any PR creation in a repository other than the one the authorization named, or any second PR for one authorization scope, without a recorded developer statement naming head/base/sequencing, blocks creation pending the raise).
- R-5 (structural): the change SHALL NOT alter any other card's rule text or any other floor rule; the incident record SHALL be retained as this report's evidence, not baked into the deck.

## Impact

Consumers: every agent filing PR sets under the deck, and the developers who rely on the card's gates to keep pointer-only, out-of-order, untagged parent PRs out of existence. Materialized cost: #16 was filed, rejected, and closed unmerged; the submodule PR `inform7-godot#10` remains open and correct-order, and the parent pointer-bump PR must be refiled after #10 merges (tag gate then satisfied). An agent that never loads the card currently reproduces every violation above with no mechanical stop.

## Incident evidence

- Submodule PR (first order, open): https://github.com/michael-conrad/inform7-godot/pull/10
- Violating parent PR (rejected, closed unmerged): https://github.com/michael-conrad/inform7-godot-dev/pull/16 — developer rejection comment quoted above; pointer `e843c59` with no pushed tag on the submodule remote.
- Prior text-fix record for the same surface: .opencode#2839 (closed; amended §2(f)/(g)/§3; its Out of scope deferred mechanical enforcement — the load-bearing gap this incident demonstrates).
