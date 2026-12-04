<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->

# Record — .opencode#2813 (bug report — triaged verified-resolved)

Mirrored from the remote tracker body on triage (2026-12-04 UTC); the report
below is the record's full content, followed by the triage verdict grounds.
Local artifact folder: `.opencode/.issues/2813/`
(<https://github.com/michael-conrad/.opencode/tree/issues-data/2813/>)

---

## Summary

The deck mandates SemVer for release tags (`release-promoter` tag format `v{semver}`, version re-derived from the changelog), but no card states a sanctioned derivation rule for the case where the release repository has **no changelog and no declared version**. Live-run evidence (2026-12-03, ButterLoader release-prep session): the agent had no sanctioned source for the next semver number and fell back to the repository's historical tag convention — pre-SemVer date-based tags (`v-YYYY-MM-DD-<epoch>`) — i.e. cargo-culted old data. The developer classified that fallback as a regression and corrected the version in-session.

## Environment

- opencode version: 2.4.3
- Client: TUI
- Model and provider: huggingface/zai-org GLM-5.3-Flash (agent model)
- OS: Linux 6.8.0-151-generic (linux x64)
- Terminal: TERM=dumb
- Shell: /bin/bash
- Install/channel: latest
- Active plugins: ./plugins/vacuum-retention.ts

## Reproduction

1. Run release promotion (`release-promoter` Phase C-0 onward) in a parent repo that: (a) has no `CHANGELOG*`, (b) declares no project `version` in its build manifest, (c) carries only pre-SemVer date-based tags (`v-2020-09-21-...`).
2. Reach tag-format/version derivation. `release-promoter` says the release number is re-derived "from the changelog, authoritative over the dev base's claim"; `version-manager` derives the semver level "from the changelog category".
3. Observe: no changelog exists, so neither sanctioned source yields a version; the agent had no prescribed resolution and adopted `v-2026-12-03-<epoch>` from the historical tags before the developer corrected it to `v1.0.0`.

## Expected Behavior

The deck supplies a deterministic, sanctioned derivation rule for the next semver number when the changelog source is absent (e.g. initial-semver rule, or an explicit halt-for-direction instead of a historical-data fallback).

## Actual Behavior

No card names this case. The agent improvised from historical non-conforming tag data (a convention the deck's own semver mandate supersedes), producing a non-semver version proposal that the developer had to correct mid-run.

## Additional Context

- Cards observed in play: `release-promoter` (tag format / release conversion steps 1–2), `version-manager` (semver-level-from-changelog dependency), upstream spec #2732 (semver mandate).
- The in-session correction to `v1.0.0` (first semver-conformant release) was developer-provided, not card-derived.
- Related closed spec: #2732 "[SPEC] Mandate semver versioning across release and dev PR tracks for managed repos".

---

## Triage verdict — verified-resolved (evidence-backed closure)

Rendered 2026-12-04 UTC under the `issues` card §5 triage discipline.

**Grounds.**

- **Freshness gate ran before the verdict** (issues card §5 pre-triage freshness gate): root `opencode-config` `main` at `906a2cd2` == `origin/main`; the `.opencode` checkout was synced and confirmed at its own remote `main` trunk tip `2bf3195ef`; `git submodule status` reports `+2bf3195ef…` — the sanctioned pointer-drift state (parent recorded gitlink behind the submodule trunk tip), recorded here in the verdict grounds and left unresolved by the gate per the card (pointer resolution rides with real parent-repo changes, outside the triage moment). Session-init's enumerated repo set (root + the one registered submodule) is the complete target set; no other repo was pulled.
- **The report's requested deliverable exists on trunk and predates the incident.** The expected behavior — "a deterministic, sanctioned derivation rule for the next semver number when the changelog source is absent" — is `version-manager` rule 8 (First-semver adoption): a managed repo without a semver history adopts semver at its next versioned change or release; the agent selects and justifies the first version from repository evidence — `0.x` for initial-development repos, the `1.0.0` family for production-history repos — and an explicit developer version directive overrides the selection; date-based historical tags remain untouched. Companion rules complete the picture: rule 7 (Numbering authority — the agent selects and justifies every version number; a developer directive overrides any derivation) and `programming-principles/practices.md`'s versioning discipline (every managed repo carries semver across both tracks). All delivered by `.opencode#2732` (closed 2026-11-12, `close_reason: completed`) in commit `fec195613` (2026-11-12) — three weeks before the incident session (2026-12-03).
- **Rule 8's trigger matches the report's scenario exactly.** The ButterLoader case (no changelog, no declared version, only `v-YYYY-MM-DD-<epoch>` tags) is "a managed repo without a semver history" — rule 8's own text names date-based historical tags as the recognized non-semver history; the release run is an explicit adoption trigger ("at its next versioned change or release"). The rule's selection bound reproduces the developer's in-session correction: `v1.0.0` is the `1.0.0` family for a production-history repo. The observed historical-tag fallback is non-conforming under these delivered rules themselves; the deck did name the case, and the live agent's improvisation is an application failure of a rule that existed and was reachable (`version-manager`'s load trigger fires on release version work), not a deck-content gap.
- **Search-before-filing ran** (store and remote tracker): no open spec covers a changelog-absent release-version derivation requirement; the only matching record is delivered/closed `.opencode#2732`. Per the delivered-target naming gate, no developer statement names #2732 as a revision target, so #2732 is left unamended and this record closes on the verdict rather than converting into a spec — the requirement it requests is already fulfilled by delivered content.

**Residual observation (recorded, not work-entered).** `release-promoter`'s tag-and-release section states the changelog-dependent re-derivation ("the release number is re-derived from the changelog, authoritative over the dev base's claim") with no absence branch and no cross-reference to `version-manager` rule 8 — grep-verified: no `version-manager` reference anywhere in the `release-promoter` card. An in-card pointer would shorten the path for an agent exercising only the release card. If the developer wants the seam closed, that is a developer-directed deck-governance item, not pending work under this ticket.

**Disposition.** Local store reconciled (this record: content mirrored, labels `bug`, status closed, `close_reason: completed`); remote tracker reconciled to the same closed state in the same workflow (in-place body edit carrying the verdict + artifacts pointer; label; close with verdict comment).
