# Spec — Harness GitBucket provisioning: fresh-default store semantics with opt-in persistent store

**Provenance.** Triage conversion of bug report .opencode#2915 (work-entry conversion, triage classified actionable 2026-12-29); terminal approval `approved for pr` (developer, 2026-12-29) carries the item through spec, plan, implement, and PR.

## 1. Intent and Executive Summary

1. **Problem Statement** — `__ensure_gitbucket()` in `tests-v2/docker/docker-harness.sh` reuses an existing `tests-v2-gitbucket` container without clearing `tmp/gitbucket-data`; only the explicit reset path (`__reset_gitbucket()`) clears forge state. A PR filed under one run therefore persists into later runs' forges that are believed provisioned-fresh (observed .opencode#2897 SC-4, 2026-12-29: attempt 1's PR #1 resurfaced in attempt 2's forge as pre-existing state). Silent evidence poisoning: a run observes stale forge state that looks clean and alters decision paths (e.g. resume-instead-of-file) and non-representative evidence.
2. **Root Cause / Motivation** — the ensure path and the reset path disagree on what "fresh" means: ensure-time provisioning with no running container recreates the container but mounts whatever data dir still stands on disk (including a prior run's token and created repos/PRs), while only the reset path removes the data directory. There is no declared mode knob, so persistence is never deliberate — it is an accident of container lifecycle.
3. **Approach Chosen** — a single store-semantics knob (`TESTS_V2_GITBUCKET_FRESH`, default `1` = fresh) governs both paths. Fresh mode (default): every ensure-time container creation wipes the data dir and token file before provisioning, and every scenario boundary is provably clean. Persistent mode (`TESTS_V2_GITBUCKET_FRESH=0`): the store persists across container recreation as a documented, deliberate opt-in for scenarios needing carry-over. Both modes are supported by the same framework at the same time (developer requirement, below); the idempotent always-reuse-and-re-export path for an already-running container is unchanged in both modes.
4. **Alternatives Considered & Why Discarded** — (a) Reset-only remediation (call `__reset_gitbucket()` from every scenario): rejected — it makes persistence accidental in the opposite direction and pushes correctness duty onto every scenario author, repeating the defect class. (b) Uniquely-named data dir per run (no reuse ever): rejected — it removes a deliberate persistent-store capability the framework should support (developer requirement) and wastes WAR/image reprovisioning. (c) Document persistence as the sanctioned default with reset as the only clear: rejected — leaves the silent-poisoning failure mode in place as the default path.
5. **Key Design Decisions** — (a) Fresh is the default because the failure mode of an accidental stale store (silent evidence poisoning) is worse than the cost of the default wipe (a reprovision of an empty repo; the WAR and image are already staged and not re-fetched). (b) One knob read by both `__ensure_gitbucket` and `__reset_gitbucket` — a single freshness semantics, never two divergent ones. (c) The already-running-container idempotent path is never data-clearing under either mode: a running forge is a live decision, and killing it mid-cycle would destroy deliberate carry-over scenarios; stale-state risk under persistent mode is the documented tradeoff the opt-in accepts.
6. **User Intent / Original Prompt** — developer, 2026-12-29: "`.opencode#2915` approved for PR. be sure the test framework supports both persistent gitbucket store and fresh gitbucket store at the same time." Bug report record, 2026-12-29: "`__ensure_gitbucket` (tests-v2 helpers) reuses an existing `tests-v2-gitbucket` container without clearing `tmp/gitbucket-data`" (quoted verbatim above in §1.1).

## 2. Not Included

- The Docker isolation contract, base-tool baseline, and the container tier's network posture (§5, tests-v2 AGENTS.md) — unchanged; this spec adds no tier-2 surface change beyond the GitBucket provisioner's own data semantics.
- `BEHAVIOR_NEEDS_REMOTE` / `BEHAVIOR_SET_BARE_REMOTE` mutual-exclusion semantics — unrelated remote-strategy flags, unchanged.
- Host-tier GitBucket fallback (non-Docker provisioning), if any — this spec covers the containerized provisioner only.

## 3. Requirements

- **R-1** — `__ensure_gitbucket()` SHALL read the store-semantics knob `TESTS_V2_GITBUCKET_FRESH` at every provisioning path; the knob's default (unset) SHALL be fresh (`1`).
- **R-2** — In fresh mode, `__ensure_gitbucket()` SHALL remove the GitBucket data directory (`tmp/gitbucket-data`) and the persisted token file (`tmp/.gitbucket.token`) before any container creation it performs, so a provisioned forge starts empty of prior-run state (repos, PRs, issues, token).
- **R-3** — In persistent mode (`TESTS_V2_GITBUCKET_FRESH=0`), `__ensure_gitbucket()` SHALL preserve any existing data directory and token across container recreation, and SHALL NOT clear forge state at ensure time.
- **R-4** — `__ensure_gitbucket()` SHALL NOT clear the data directory or token when the container is already running (the idempotent re-export path), in either mode.
- **R-5** — `__reset_gitbucket()` SHALL use the same knob for its own clearing semantics: in fresh mode it clears as it does today (full reset), and in persistent mode it removes the container but preserves the data directory and token, so the modes agree on one freshness semantics.
- **R-6** — `tests-v2/AGENTS.md` §12 SHALL document the knob: its default, the two modes, and the stale-state tradeoff a persistent-mode scenario deliberately accepts.
- **R-7 (negation)** — In fresh mode, `__ensure_gitbucket()` MUST NOT mount a data directory that contains any prior-run forge state into a container it creates.
- **R-8 (preservation)** — The idempotent re-export behavior of an already-running container (same `GB_*` values re-exported, no recreation) MUST remain unchanged in both modes.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|----|-----------|-------|------------|
| SC-1 | Fresh mode (default, unset): with a prior-run forge state planted in `tmp/gitbucket-data` (a test repo and a PR created via the API on a previous provision) and no running container, `__ensure_gitbucket()` provisions a forge whose API shows the seeded repo absent — the prior state is gone, the repo's PRs gone with it. | behavioral | Direct harness execution: source `docker-harness.sh`, provision fresh, seed a repo+PR via API, drop the container, re-run `__ensure_gitbucket()`, query the GitBucket API for the seeded repo (and its PR list — must not resolve) — repo absent (HTTP 404) passes. |
| SC-2 | Persistent mode (`TESTS_V2_GITBUCKET_FRESH=0`): the same sequence (seeded repo+PR, container dropped, ensure re-run) provisions a forge whose API still returns the seeded repo — carry-over holds. | behavioral | Same direct harness execution under the override env var; seeded repo present (HTTP 200) passes. |
| SC-3 | Idempotent path: with the container running and forge data present, a second `__ensure_gitbucket()` invocation in either mode leaves the seeded repo present and recreates nothing. | behavioral | Direct harness execution: seed, re-run ensure without touching the container, query API — repo present; the data directory's seeded content unchanged on disk. |
| SC-4 | Both provision paths read one knob: `__ensure_gitbucket` and `__reset_gitbucket` each reference `TESTS_V2_GITBUCKET_FRESH` (default fresh, any value other than the persistent literal selects fresh) for their clearing semantics, with no second freshness literal. | structural | Fact-decidable content check: grep `docker-harness.sh` for the knob in both functions and for unguarded `rm -rf` of the data dir outside the clear helper. |
| SC-5 | `tests-v2/AGENTS.md` §12 documents `TESTS_V2_GITBUCKET_FRESH` (default, both modes, stale-state tradeoff) in the state table and lifecycle section. | structural | Content check: grep §12 for the knob name, its default value, and both mode descriptions. |

## 5. Dependencies

| Reference | Relationship | Status |
|-----------|--------------|--------|
| `tests-v2/docker/docker-harness.sh` | The deliverable's target — `__ensure_gitbucket()`, `__reset_gitbucket()` | satisfied (read, 2026-12-29) |
| `tests-v2/AGENTS.md` §12 | R-6's documentation target; owns the provisioning lifecycle contract | satisfied (read, 2026-12-29) |
| Docker daemon (`docker info`) | Behavioral instruments run the real provisioner | satisfied (verified, 2026-12-29) |

## 6. Traceability

| Requirement | SCs |
|-------------|-----|
| R-1 | SC-1, SC-2, SC-4 |
| R-2 | SC-1, SC-4 |
| R-3 | SC-2, SC-4 |
| R-4 | SC-3, SC-4 |
| R-5 | SC-4 |
| R-6 | SC-5 |
| R-7 | SC-1 |
| R-8 | SC-3 |

## 7. Documentation Sources

| Source | Type | Location | Verification |
|--------|------|----------|--------------|
| Provisioner and reset functions | code | `tests-v2/docker/docker-harness.sh` (lines 133–283) | bounded read, 2026-12-29 |
| GitBucket lifecycle contract | deck doc | `tests-v2/AGENTS.md` §12 | bounded read, 2026-12-29 |
| Observed stale-forged-state failure | issue record | `.opencode/.issues/2915/issue.yaml` + remote #2915 | read, 2026-12-29 |

## 8. Cost Frame

SC-1/SC-2/SC-3 each cost one container-provision cycle (seconds to minutes: image rebuild skipped when the staged WAR image exists, plus HTTP-wait and token mint); skipping them leaves the exact silent-poisoning defect the issue reports in the default path — unmeasurable evidence cost per future behavioral run. SC-4/SC-5 are cheap greps; skipping either lets a mode divergence or documentation drift reach every future fixture author.

## 9. Edge Cases

| Condition | Expected behavior |
|-----------|-------------------|
| Knob set to a value other than `1`/`0` (e.g. `2`) | Treated as unset-adjacent → fresh default (fresh mode is the default; only the literal `0` selects persistent). |
| `tmp/gitbucket-data` present but no container exists (host rebuilt between sessions) | Fresh mode wipes at ensure-time before creation (R-2); persistent mode preserves (R-3). |
| Token file present from a prior forge but data dir missing | Token is regenerable (`__mint_gb_token`); fresh mode clears the stale token with the data dir so a minted token always matches the provisioned forge. |
| Ensure invoked while another scenario's forge is deliberately persisting (persistent mode, container running) | Idempotent re-export runs; no clearing (R-4, R-8). |

## 10. Completion gate

Every success criterion (SC-1 … SC-5) passes before the deliverable is complete; partial implementation is not permitted.

<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, .opencode#2915 -->
