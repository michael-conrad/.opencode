# Plan — GitBucket provisioner: fresh-default store knob with opt-in persistence (.opencode#2915)

## Goal

Implement the converted spec .opencode#2915: give the tests-v2 GitBucket provisioner one store-semantics knob (`TESTS_V2_GITBUCKET_FRESH`, default fresh) that both the ensure and reset paths read, so the default path guarantees an empty forge at provision time and a deliberate opt-in preserves forge data across container recreation. Delivered as changes to `tests-v2/docker/docker-harness.sh` and `tests-v2/AGENTS.md` §12 on the `2915-gitbucket-fresh-persistent` branch of the `.opencode` repository.

## Execution surface

- Repository: the `.opencode` submodule checkout (upstream `michael-conrad/.opencode`); the PR is filed against that repository.
- Branch: `2915-gitbucket-fresh-persistent`, base tip `155c1369a` (`.opencode` origin/main, fetched and fast-forwarded 2026-12-29).
- Environment: Docker daemon verified available (2026-12-29) — the behavioral instruments execute the real provisioner.
- Boundary exclusions: no change to the container-tier isolation contract or `BEHAVIOR_NEEDS_REMOTE`/`BEHAVIOR_SET_BARE_REMOTE` semantics (spec §2); no host-tier provisioner surface touched (none exists as a separate path in the deliverable).

## Items

**Item 1 — the knob and fresh-mode wipe in `__ensure_gitbucket` (SC-1, SC-2, SC-4 partial)**
- **Deliverable:** `__ensure_gitbucket()` reads `TESTS_V2_GITBUCKET_FRESH` (any value other than `0` → fresh); on the container-creation path it clears `tmp/gitbucket-data` and `tmp/.gitbucket.token` in fresh mode and preserves them in persistent mode.
- **RED:** with a seeded prior-run forge (repo+PR via API), a dropped container, and the env var unset, `__ensure_gitbucket()` currently reproduces the stale forge — the seeded repo still exists (HTTP 200). Fails now.
- **GREEN:** clear-before-create in fresh mode; the seeded repo resolves 404 after re-provision (unset), 200 under `TESTS_V2_GITBUCKET_FRESH=0`.
- **Tier marks:** instrument class — direct harness execution (scratch observation, ephemeral; not a committed test file).
- **Instrument:** execute `__ensure_gitbucket()` against the live Docker daemon for both knob states per SC-1/SC-2's stated pass conditions.
- **Guard:** R-8 idempotent path — already-running container is re-exported, never cleared or recreated in either mode; guarded by Item 2's execution check (SC-3) and a read of the final diff confirming the clear sits on the creation path only.

**Item 2 — reset-path single semantics (SC-4, SC-3)**
- **Deliverable:** `__reset_gitbucket()` clears the data dir/token only in fresh mode; persistent-mode reset keeps the container's data and token across the rm/re-provision. Plus the SC-3 idempotent-path execution check.
- **RED:** currently `__reset_gitbucket()` unconditionally `rm -rf`s the data dir — a persistent-mode reset destroys carry-over state. Fails now.
- **GREEN:** knob-condition the clear; verify SC-3's re-export (running container, seeded repo present, data dir unchanged) in both modes.
- **Tier marks:** instrument class — direct harness execution (ephemeral) + fact check.
- **Instrument:** SC-3's stated pass conditions; grep check for the knob in both functions.
- **Guard:** fresh-mode reset behavior unchanged (clear + re-provision) — same execution run asserts the fresh-mode reset still yields an empty forge.

**Item 3 — §12 documentation (SC-4 completion, SC-5)**
- **Deliverable:** `tests-v2/AGENTS.md` §12 documents `TESTS_V2_GITBUCKET_FRESH` — default fresh, the two modes, the stale-state tradeoff persistent mode accepts — in the lifecycle and state tables.
- **RED:** §12 currently names no store-semantics knob and states "Call `__reset_gitbucket()` between test scenarios" as the only freshness mechanism — documentation gap.
- **GREEN:** the knob documented in §12's lifecycle steps, clean-state guidance, and state table.
- **Tier marks:** instrument class — fact check (grep).
- **Instrument:** grep §12 for the knob name, its default, and both mode descriptions.
- **Guard:** no other §12 content is rewritten; the existing lifecycle items (provisioning, reset, cleanup, state table rows) keep their documented meaning.

## Dependency order

Item 1 → Item 2 → Item 3. Item 2's reset semantics are coherent only after Item 1 fixes the shared knob's meaning; Item 3 documents the implemented knob, so it follows both.

## Deferrals

No deferred decisions.

## Traceability

| Item | SCs |
|------|-----|
| Item 1 | SC-1, SC-2, SC-4 |
| Item 2 | SC-3, SC-4 |
| Item 3 | SC-4, SC-5 |

## Verification summary

All items verify at cycle time: Items 1 and 2 through direct harness execution against the live Docker daemon (behavioral SCs, scratch evidence, no committed test files), Item 3 through a content grep. Tier 1 clean-room dispatch or recorded dispatch evidence is not used; committed test tiers: none (behavioral instruments are harness-execution observations, kept ephemeral per the scratch-observation rule). Failure modes the instruments do not observe: (a) a future fixture author setting the knob with a mode-unaware container lifecycle — caught by SC-5's documentation; (b) a regression re-diverging the two paths' freshness semantics after this change — caught by SC-4's structural check at review; (c) knob-value parse regression (non-`0`/`0` classification) — caught by SC-1's unset-default instrument at cycle time, with the non-`1`/`0` classification held by Item 1's GREEN wording and reviewer judgment at validation.

## Status boundary

The plan body carries no status fields; implementation state lives in the pipeline.

<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, .opencode#2915 -->
