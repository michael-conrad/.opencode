<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->

# Original report evidence — .opencode#2792 (captured 2026-12-01, pre-conversion provenance)

The bug report `.opencode#2792` was filed 2026-11-30 as an AI-authored bug
report. On 2026-12-01 the developer-directed triage converted the record in
place into the governing spec under the issues card's work-entry conversion;
the conversion replaced the remote body, so this research artifact preserves
the pre-conversion report body verbatim — the evidence surface the remote
tracker no longer carries. The governing spec's Documentation Sources row
cites this file as the live-evidence location.

The original report body, as filed and read via `gh issue view 2792`
immediately before the conversion body edit:

---

## Problem

The deck's pre-push trunk-protection hook (`.opencode/hooks/pre-push`, installed by session-init into each repo's git-dir `hooks/`) misclassifies the issue-store branch `issues-data` as the trunk whenever the remote's HEAD resolves to it. Every `local-issues` mutation and `sync` push is then rejected by the hook itself — "BLOCKED: push updates trunk branch 'issues-data' directly" — and the store wedges in `push_failed` with local commits accumulating but never reaching upstream.

## Trigger condition

A repository whose **only** pushed branch is `issues-data`. This happens on a fresh repo: the store's remote-first provisioning pushes `issues-data` before any parent-trunk commit exists, so the forge sets the repo's default branch to `issues-data`. The hook's trunk derivation then produces `issues-data`:

1. `git symbolic-ref --short refs/remotes/origin/HEAD` — when the local clone has no `origin/HEAD` symref, this fails ("not a symbolic ref"); observed live.
2. Fallback `git remote show origin` resolves the HEAD branch from the forge — which is the default branch, i.e. `issues-data` when it is the only branch.
3. The refspec `refs/heads/issues-data` then matches `refs/heads/$trunk` → BLOCKED, hook exit 1, push rejected.

The hook's own fallthrough for a missing origin shows the intent (no origin → allow), but the store branch case has no exemption anywhere in the hook.

## Expected behavior vs observed

Expected (per the store's own contract — `.opencode` issues card / sync-mirroring mechanics): mutation commands auto-commit in the `.issues/` worktree and **auto-push `issues-data` to `origin`**; `sync` = commit pending + `pull --rebase origin issues-data` + push. Observed instead: six consecutive store mutations each push-rejected with status `push_failed` (create ×2 flags, update ×2 flags, one `sync`), local branch ahead of upstream, `sync` exits non-zero as designed. The store is fully blocked for any store-first repo until a parent-trunk branch exists and becomes the default.

## Why the design collides

- The store branch is an orphan metadata branch ("not trunk content"): only `{N}/` records live there.
- The trunk-protection hook is property-based on `origin/HEAD` alone and has no concept of the deck's own `issues-data` store branch.
- So any store-first repo — a repo provisioned before its main branch ever gets a commit — bricks the store pushes while the hook thinks it is protecting the trunk.

## Reproduction sequence

1. Create a fresh GitHub repo (no branches).
2. In any session whose project_root is that repo: the store provisions `issues-data` and pushes it → forge default branch becomes `issues-data` (only branch).
3. `gh api repos/<owner>/<repo> --jq .default_branch` → `issues-data`; `.branches[].name` → `[issues-data]`.
4. session-init installs the trunk-protection pre-push hook.
5. Any `local-issues mutation`/`sync` push → stdout: `BLOCKED: push updates trunk branch 'issues-data' directly.` / `Trunk changes land only through PRs merged by humans.`; tooling reports `push_failed`; `sync` exits non-zero.

## Live evidence (2026-11-30)

- Repository: `Brothertown-Language/mukunum-akisuwok-mayuk` (public), fresh repo, zero tracked content commits in the working branch; remote carries exactly one branch: `issues-data`; default branch: `issues-data` (both verified via `gh api`).
- Hook source read: trunk derived from `refs/remotes/origin/HEAD` (symref missing here) with `git remote show origin` fallback → yields `issues-data`; the BLOCK match then fires on the store's own refspec.
- Tooling output across six mutations: `warn: push issues branch failed: BLOCKED: push updates trunk branch 'issues-data' directly.` … `error: failed to push some refs to 'github-mconrad:Brothertown-Language/mukunum-akisuwok-mayuk.git'`.
- Local store: `.issues/` worktree on orphan `issues-data`, ahead of origin with all records committed (worktree git log shows the auto-commits); origin behind.

## Suggested fix directions (triage's call)

1. **Exempt the store branch in the hook** — `issues-data` is the deck's own metadata branch; skipping it (like `refs/tags/*` already is) restores the store contract without weakening trunk protection.
2. **Fix the derivation** rather than the symptom — when the resolved HEAD branch is `issues-data`, treat trunk as unresolvable from the forge default (fall back to the repo convention, or allow as the missing-origin case does).
3. **Setup-contract route** — session-init could establish/verify a primary branch + `origin/HEAD` symref before/at hook installation, so a store-first repo never reaches this state (needs a documented trunk-creation step or documented prohibition on provisioning stores in branchless repos).

Direction 1 is the minimal deck-side fix and is consistent with the hook's existing tag exemption; directions 2–3 change setup semantics and may deserve their own admission review.

🤖 Co-authored with AI: OpenCode (huggingface/zai-org/GLM-5.3-Flash)

---

End of verbatim pre-conversion body. The governing spec is
`.opencode/.issues/2792/spec.md`; the remote tracker body now carries the
remote-format spec summary (converted in place 2026-12-01).
