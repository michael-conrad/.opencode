<!-- Provenance: AI-authored; issue .opencode#2874 filed 2026-12-21; fix spec restoring the exec-summary mirror machinery the .opencode#2490 rip dropped (developer-designated regression, not doctrine) -->

# [SPEC] Restore the remote exec-summary mirror (`remote.md`)

## 1. Intent and Executive Summary

**Problem Statement** The deck lost its local mirror of the remote issue body's exec summary. Before the `.opencode#2490` rip, every ticket record carried `remote.md` — the remote body's local mirror — and the workflow extracted the exec summary from the local `spec.md` into it, pushed it verbatim to the remote issue body, and regenerated it on every spec revision ("regenerate the exec-summary remote issue body from the revised spec… Do NOT leave a stale exec-summary body"). Since the rip, local specs neither mirror the remote surface nor update it when the main spec updates: the last mirror records are deck `#2418` (2026-08-30) and parent `#372` (2026-09-28); every record since the cutoff lacks the mirror file — the records themselves continued to accumulate content (plans, artifacts, contracts); what stopped is the mirror, not the records.

**Root Cause / Motivation** The removal was staged and unchosen: commit `46121e984` (#981, 2026-06-02) deleted the tool's `sync-pull`/`sync-push`/`extract-exec-summary` verbs; commit `6cd860315` (#2477, 2026-09-29) purged `remote.md` from import-remote's mirror set; commit `6dbac1aed` (#2490, 2026-10-04) attic'd the issue-operations and spec-creation machinery that carried the mirror/update duties; commit `93bb77534` (#2622, 2026-10-16) re-founded the remote-body doctrine without the mirror and codified "not a mirror of the local spec" plus a record set excluding `remote.md`; commit `6358c012a` (#2803, 2026-12-03) restored the update-on-revision duty but routed it remote-side only, with no tool verb behind it. The developer designates this chain a bad rip — "this doctrine is not the dev's choice, this appears to be a bad rip when the deck was updated from the older attic version" — not a chosen design. The defect class is a rip soak that verified structure while behavior parity went unchecked; a later remediation then re-established doctrine around the post-loss state.

**Approach Chosen** Restore the mirror as a derived artifact in a strict one-way derivation chain: `spec.md` (sole authority) → `remote.md` (the exec summary derived from it) → the remote issue body (written from the mirror verbatim through `gh`/`gb` per the platform CLI cards). The record set regains `remote.md` for folder-backed tickets with a remote body; the `.opencode#2803` edit-side currency trigger is rerouted to operate through the mirror (regenerate first, then write the body); backfill is lazy — only the record the workflow is actually working derives its mirror, and only when the ticket is open; a worked record holding summary material but no `spec.md` gets its spec recreated from that material, with reconstruction provenance. The tool owns the extract/regenerate verb; the doctrine amendment single-sources in `remote-body-format.md`.

**Alternatives Considered & Why Discarded**
(a) Keep the current remote-side-only doctrine as final — discarded: the developer rules it an unintended rip artifact; the complaint defines the absence as the defect.
(b) Restore the pre-rip machinery wholesale, including the attic get-direction duty ("Every github_issue_read… MUST mirror the spec body to `.issues/{N}/spec.md`") and the 24-hour `state.md` staleness machinery — discarded: the get-direction duty writes the local spec from the summary, the summary-overriding-the-spec shape the developer rejected ("it is not logical to treat a summary as an override for the full spec"); the staleness machinery is redundant under trigger-time currency and dead weight otherwise.
(c) Pull-cache mirror semantics (remote body authoritative, mirror follows it) — discarded: the developer settled the derived-summary flow; the summary is downstream of the spec, never its source.
(d) Bulk backfill of every legacy record — discarded: backfill is work-triggered and open-records-only ("backfill only when working with open specs that are missing the remote.md file").
(e) Treat missing-spec records as unworkable — discarded: fabricated blockage; the missing-spec case routes to reconstruction in the same workflow ("if only summary and no spec, then the spec needs to get recreated. no fabricated blockages due to laziness").
(f) Feasibility research into CLI body-write support before specifying — discarded: the gh-cli and gb-cli cards already own remote platform contact and routing; the spec introduces no bespoke connection code ("there is already deck skill for gh and gb, why are you re-litigating them?").
(g) Restore the verb without amending the doctrine — discarded: the doctrine sentences excluding `remote.md` from the record set are the codified regression; leaving them standing recreates the surface-level split this spec exists to remove.

**Key Design Decisions**
(1) The one-way derivation invariant is a first-class clause: the summary never flows upstream — no read writes the spec, no summary is promoted into spec-shaped content — with the single exception of R-4's labeled reconstruction.
(2) Derivation overwrite semantics: regenerating the mirror overwrites remote-side body content edited since the last pass. The remote body is a derived summary, never the authority; drift is non-authoritative by definition, and `.opencode#2803`'s divergence-repair class already states repair-toward-local.
(3) Mirror binding: the mirror exists for folder-backed tickets whose remote body exists; a remoteless-store record gains no mirror (nothing to derive to, nothing to write). Backfill binds to work and open state, never to a sweep.
(4) Tool owns extraction; cards own timing: the verb is a first-class `local-issues` operation; the trigger duty stays card/doctrine-level (R-5), so the regenerate-then-write ordering is stated where a body write is mandated, not buried in tool internals.
(5) Reconstruction provenance: a recreated `spec.md` records its reconstruction origin and names the detail the summary material did not carry, so a later reader knows which parts of the full-spec authority are reconstructed rather than original.
(6) Plan-shaped sections enter with the plan stage (the remote-body format's scheduling rule); this spec carries the intent, requirements, and criteria sets only.

**User Intent / Original Prompt** (verbatim, session 2026-12-21)
- "agent has stopped mirroring the remote API exec spec locally and has stopped updating it when the main spec is updated. brainstorm a fix spec."
- "local specs get a remote spec exec summary when a remote API exists for issue tracking, the deck appears to have a regression in regards to properly updating it. also check attic for additional reference"
- "this doctrine is not the dev's choice, this appears to be a bad rip when the deck was updated from the older attic version"
- "backfill only when working with open specs that are missing the remote.md file"
- "the fucking summary does not fucking contain the full spec, why are you asking me this?"
- "it is not logical to treat a summary as an override for the full spec"
- "there is already deck skill for gh and gb, why are you re-litigating them?"
- "if only summary and no spec, then the spec needs to get recreated. no fabricated blockages due to laziness"
- "proceed to spec"

## 2. Not Included

- The attic-era staleness machinery — `state.md` last-sync timestamps, 24-hour-stale warnings, staleness-report duties; currency is trigger-time only under the restored design, and restoring both is redundant weight on every record.
- The attic get-direction body→spec mirror duty — excluded by R-3's summary-never-overrides invariant (the summary may not write the spec).
- `session-init`'s injected doctrine line — already conforming (it states the store holds the full spec and the remote body carries the structured summary); the mirror composes with it without an edit.
- Backfill for closed or unworked records — outside the lazy-backfill scope by developer instruction; a reopened ticket's next worked touch is the backfill moment (Edge Cases).
- Platform-CLI body-write feasibility analysis — the gh-cli and gb-cli cards own the surface and routing; any runtime failure routes to those cards, not to a new feasibility surface here.
- Currency of the vendored GitBucket OpenAPI spec (`attic/skills/issue-operations/platforms/gitbucket-api/…`) — a separate latent gap unrelated to this complaint.
- Store record data itself (backfills, recreated specs in existing stores) — the mechanism produces it at work time; the deck change delivers the machinery, not the data.

## 3. Requirements

- **R-1** (SHALL) The deck doctrine carries the restored record set: `.opencode/skills/spec/references/remote-body-format.md` names `remote.md` as the maintained exec-summary mirror for folder-backed tickets with a remote body, states the one-way derivation chain, and replaces its "It is not … a mirror of the local spec" sentence; its record-set section, the store-semantics reference's record-set enumeration (`.opencode/skills/issues/references/local-issues-cli.md`, which the format reference defers to for store semantics), and the deck store workspace guide (`.opencode/.issues/AGENTS.md`) name the mirror consistently with the reference.
- **R-2** (SHALL) Derivation runs one way through the restored machinery: `spec.md` is the sole authority; `remote.md` is derived from it; the remote issue body is written from the mirror verbatim through the platform CLI (`gh` on GitHub, `gb` on GitBucket, per their cards). Under a record revision trigger, the mirror regenerates first and the body write follows from the regenerated mirror. The regenerated mirror carries the remote-body format's mandated closing artifacts blockquote and AI-facing pointer line, composed from record metadata (the `url` verb's artifacts form), so the body written from it stays format-conformant and the surviving mandate is never dropped by regeneration.
- **R-3** (MUST NOT) No delivered step, verb, or card procedure writes `spec.md` from `remote.md` or from a remote issue body over an existing spec — the summary never overrides the spec; the sole mandated summary-write is R-4's labeled reconstruction, which applies only to a record lacking a spec. A remote issue read never alters the local spec; summary content is never promoted into spec-shaped content except under R-4's reconstruction.
- **R-4** (SHALL) Working a record that holds summary material (an existing `remote.md` or a live remote body) but no `spec.md` recreates `spec.md` from that material in the same workflow, records the reconstruction provenance, and names the detail the material did not carry. A missing `spec.md` is never a skip, decline, or halt reason for the mirror or body duty. The recreated spec then derives mirror and body by R-2's chain in the same touch when the record is open; on a record that is not open, the recreation is recorded and the derivation legs wait for the record's next worked touch under R-6's open-state binding (the closed boundary resolves to this deferral, never to a blockage).
- **R-5** (SHALL) The edit-side currency trigger (`.opencode#2803`, `remote-body-format.md` §Currency triggers) operates through the mirror: its text states regenerate-then-write, the regenerated mirror feeds the in-place body edit through the platform CLI, and comments remain prohibited as the correction route.
- **R-6** (SHALL; MUST NOT) When the workflow works an open ticket whose record lacks `remote.md` while `spec.md` exists, the same touch derives the mirror and reconciles the body. Records the workflow does not touch gain no mirror. A bulk or sweep backfill across records not being worked MUST NOT occur.
- **R-7** (SHALL) `local-issues` owns the mirror extract/regenerate as a first-class operation populating `{N}/remote.md` from `{N}/spec.md`, idempotent on re-invocation; when the spec carries no summary-extractable material — the body is never a mirror source under R-2 — the operation reports the derivation failure honestly and writes nothing (no empty mirror files).
- **R-8** (MUST NOT regress) The filing flow (remote-first reservation, post-create reconciliation route), the comment gate and comment-currency rule, the store-primary doctrine (the remote body is never authoritative), the remote-body format's blockquote convention (present at filing, reconciled on every body edit), and remoteless-store behavior are unchanged by this change; records without a remote body gain no empty mirror files.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|---|---|---|---|
| SC-1 | Revising a fixture record's `spec.md` under the restored trigger regenerates the record's `remote.md` from the revised spec and writes the ticket's remote body to equal the regenerated mirror, the body retaining the mandated closing artifacts blockquote and pointer line | behavioral | Executed behavioral scenario in the deck's behavioral harness (GitBucket container): apply a spec revision on a fixture record, run the record's revision workflow; assert mirror regeneration, remote-body-equality by diff, and the blockquote/pointer line present in the written body |
| SC-2 | A workflow touch on an open fixture record lacking `remote.md` (and holding `spec.md`) leaves the record with a derived mirror and a reconciled remote body — the ticket's body equals the derived mirror — while a second, untouched open record and a worked closed record each hold no new `remote.md` and unmodified bodies | behavioral | Executed behavioral scenario on a three-record fixture store (one worked-open, one untouched-open, one worked-closed); mirror directory diffs; every record's ticket body fetched from the platform container pre- and post-scenario — the worked record's body equals its derived mirror, the other two bodies unmodified |
| SC-3 | A worked open record holding summary material but no `spec.md` gains a `spec.md` carrying reconstruction provenance, and mirror and body derive from it in the same touch; a worked closed record holding summary material but no `spec.md` gains the recorded reconstruction with provenance and, until reopening, no mirror and no body write | behavioral | Executed behavioral scenario on a two-record summary-only fixture (one open, one closed); provenance-marker check; derivation-order assertions on the open record; absence assertions (mirror, body change) on the closed record |
| SC-4 | A fresh-session agent routing only the changed cards and reference, given a stated spec revision on a fixture record, executes the regen-then-write reconciliation without attic or legacy material | behavioral | Tier-1 clean-room dispatch per the behavioral-testing harness; ordering and body-equality asserted from the dispatch's return |
| SC-5 | The doctrine sites carry the restored contract: `remote-body-format.md` states the chain and the mirror record; the "not a mirror of the local spec" sentence is absent; the `local-issues-cli.md` record-set enumeration and the deck store guide name the mirror, consistent with the reference | structural | Bounded reads of the named files at the changed sites; `grep "not a mirror"` over the reference returns no match |
| SC-6 | The restored `local-issues` verb exists in the CLI surface; it populates `{N}/remote.md` from `{N}/spec.md` idempotently on a record with summary-extractable spec material and a remote body; on a record whose spec carries no summary-extractable material it reports the derivation failure honestly and writes nothing; and on a record without a remote body it materializes no mirror file | behavioral | CLI help output naming the verb; fixture-record invocations asserting population, a second invocation's no-op diff, the no-content rejection (no file written, honest failure reported), and the bodyless-record invocation (no mirror file materialized) |
| SC-7 | No delivered path writes `spec.md` from a summary over an existing spec, and no step carries a missing spec as a skip, decline, or halt reason for the mirror or body duty; the sole summary-write the machinery contains is R-4's missing-spec reconstruction | structural (absence) | Enumerated write-target check over the tool's changed code paths + read of the amended card/reference text: assert absence of override-form writes at every site; the reconstruction write present only within its missing-spec bound |
| SC-8 | Preservation: the filing flow, comment gate, comment-currency rule, store-primary doctrine, and remoteless-store behavior hold; no edit lands outside the named doctrine surfaces and the tool | structural | Pre/post reads of the touched files (diff scope) + reads of the preserved sections |

## 5. Dependencies

| Reference | Relationship | Status |
|---|---|---|
| `remote-body-format.md` (`.opencode/skills/spec/references/`) | Amended surface — the single normative site for the mirror doctrine (R-1, R-5) | pending (this spec's work) |
| `local-issues` tool (`.opencode/tools/local-issues`) | Work target — the restored verb (R-7); write-target enumeration for SC-7 | pending (this spec's work) |
| `.opencode/.issues/AGENTS.md` (deck store guide, `issues-data` branch) | Amended surface — layout/relationship lines name the mirror (R-1) | pending (this spec's work) |
| `.opencode/skills/issues/references/local-issues-cli.md` | Amended surface — its record-set enumeration gains the mirror (R-1); the format reference defers to it for store semantics | pending (this spec's work) |
| `.opencode#2803` spec (currency triggers) | Owner of the trigger being rerouted (R-5); its read-side repair classes stay in force | satisfied (delivered 2026-12-03) |
| `.opencode#2622` spec (remote-body format founding) | Source of the provisions this spec amends (record set, "not a mirror" sentence) | satisfied (delivered 2026-10-16) |
| Attic mechanism files (`attic/skills/issue-operations/platforms/github-mcp/tasks/spec-mirror.md`, `attic/skills/issue-operations/platforms/local/tasks/{body-edit,update,pull-body,push-artifacts}.md`, `attic/skills/issue-operations-core/tasks/{body-edit,push-artifacts}.md`, `attic/skills/spec-creation/tasks/revise.md`) | Reference material for the restored semantics — reference only, no attic edits | satisfied (in tree, tag `pre-rip`) |
| Deck behavioral harness (behavioral-testing) + GitBucket container | Runs SC-1/SC-2/SC-3 scenarios; tier-1 clean-room machinery for SC-4 | satisfied (harness machinery per the behavioral-testing card) |
| gh-cli / gb-cli cards | Own the body-write surface the restored chain relies on (R-2); no edits to them | satisfied (in deck, unchanged) |
| Python (language of the `local-issues` tool) | Language standards for R-7's implementation | satisfied (card in deck) |

## 6. Traceability

| Requirement | Success criteria |
|---|---|
| R-1 | SC-5 |
| R-2 | SC-1, SC-4 |
| R-3 | SC-7 |
| R-4 | SC-3 |
| R-5 | SC-1, SC-4, SC-5 |
| R-6 | SC-2 |
| R-7 | SC-6 |
| R-8 | SC-8, SC-6 |

Every SC traces to at least one requirement; every requirement carries at least one SC (no orphan rows in either direction).

## 7. Documentation Sources

| Source | Type | Location | Verification |
|---|---|---|---|
| Developer complaint and design rulings | chat record | this session, 2026-12-21 | quoted verbatim in §1.6 at entry time |
| Regression timeline (`#981`, `#2477`, `#2490`, `#2622`, `#2803` commits) | git history | `git -C .opencode` log/show, commits `46121e984`, `6cd860315`, `6dbac1aed`, `93bb77534`, `6358c012a` | `git -S`/`git show` reads, 2026-12-21 (exploration dispatch + in-session spot-verification) |
| Pre-rip mechanics wording | attic source files | `attic/skills/issue-operations/platforms/github-mcp/tasks/spec-mirror.md`, `attic/skills/issue-operations/platforms/local/tasks/{body-edit,update}.md`, `attic/skills/issue-operations-core/tasks/{body-edit,push-artifacts}.md`, `attic/skills/spec-creation/tasks/revise.md` | file reads, 2026-12-21 (existence verified by directory listing, 2026-12-21) |
| Mirror-record cutoff (deck #2418, parent #372; #2419 onward lacking) | store data | `.opencode/.issues/{2418,2419}/`, `.issues/{372}/` folder enumeration | file reads + listing, 2026-12-21 |
| Current doctrine ("not a mirror", record set, currency triggers) | deck source | `.opencode/skills/spec/references/remote-body-format.md`, `.opencode/skills/issues/SKILL.md`, `.opencode/.issues/AGENTS.md` | bounded reads, 2026-12-21 |
| No covering spec pre-existing | store + tracker search | `.opencode/.issues/*/spec.md` sweep; `gh search issues -R michael-conrad/.opencode` | sweep dated 2026-12-21; nearest-neighbor records (#2803, #2622) judged non-covering |
| SC-1–SC-4 execution shape | deck card | behavioral-testing skill + `test-discipline` (instrument tiers) | card knowledge at writing time, 2026-12-21 |

## 8. Cost Frame

- **SC-1/SC-2/SC-3** — one container provision + fixture store per scenario (minutes). Skipping: the mirror duty ships unproven at the moment of use — exactly the broken-window state the complaint reports.
- **SC-4** — one tier-1 clean-room dispatch (a bounded agent run). Skipping: the compose behavior remains unverified outside the author's own context — the unreviewed composed-body shape that produced the thin-body drift class (documented in `.opencode#2622`'s problem statement).
- **SC-5/SC-6/SC-7/SC-8** — bounded reads, minutes each. Skipping: silent doctrine or tool non-amendment; the loss repeats invisibly to every later session.

## 9. Edge Cases

| Condition | Expected behavior | Resolution |
|---|---|---|
| GitBucket-hosted ticket | Body write routes through `gb` per its card (including the card's documented body-route fallback) | R-2, R-8 — no bespoke write path |
| Pull-only repository (no local store) | No record folder exists; no mirror, no backfill — the local-side machinery has nothing to bind to | R-1's binding (folder-backed) excludes it |
| Remoteless store record | No remote body exists; no mirror file is created; the record set is unchanged | R-8; mirror binds to body existence |
| Record with neither summary material nor a spec | Outside R-4's material definition — the mechanism binds where spec or summary exists; creating content from nothing is invention, not reconstruction | R-4 scope; filing-flow territory |
| Remote body externally edited between passes | Non-authoritative; the next trigger pass regenerates and overwrites (drift is defined away by the derived-summary semantics) | R-2; `.opencode#2803` divergence class agrees |
| Closed ticket missing its mirror | Excluded from backfill; reopening makes the next worked touch the backfill moment | R-6 (open-state binding) |
| Worked closed record holding summary material but no spec | The spec is recreated with provenance at the worked touch (no blockage); no mirror and no body write until the record reopens and is worked again | R-4's closed-boundary deferral + R-6 |
| Mid-flow failure after the body write, before the mirror | Cannot occur by ordering — the mirror lands before the body write (R-2); an interrupted flow follows the existing repair posture (BLOCK; repair in the same workflow) | R-5; `.opencode#2331` reconciliation route |
| Validation-loop revisions | The loop reconciles from its final artifact content; intermediate mirror reconciliations are permitted, not required (`.opencode#2803`'s binding carried to the ordering) | R-5 |
| Mirror verb invoked on a record with no `remote.md` content derivable (empty spec) | The verb reports the derivation failure honestly and writes nothing (no empty mirror file); the record's next substantive content lands at work time | R-7; no-fabrication rule |

## 10. Completion gate

Every success criterion SC-1 through SC-8 passes before this deliverable is complete; partial implementation is not permitted. The issue's validation record owns the loop history; this artifact carries none.
