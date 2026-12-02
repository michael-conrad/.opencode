# Deck routing hole: behavioral-SC evidence is harness-only, but tests-v2's Scope Anchor excludes every non-deck repo

## Incident (reported by the affected workflow, for triage)

**A non-opencode-management process — an agent session working in a consuming repo — ran opencode run tests.** On 2026-12-01, the consuming-repo cycle for `Brothertown-Language/mukunum-akisuwok-mayuk` issue #6 (a parent-repo deliverable: `.agents/` tree + root `opencode.jsonc`; nothing under `.opencode/` edited, analyzed, or updated at any point) launched opencode model-session test runs under deck guidance: an `opencode run` probe session driven from an improvised per-probe isolated home (branch-tip clone + deck mount clone, `env -i` XDG/snap-redirected home, per-home service port), under a 60-second supervised-polling cadence with standalone in-chat updates — the supervision shape the deck's behavioral-testing card §9 mandates for model runs. The developer stopped it mid-run and ruled: "this is not the opencode editing repo — only the opencode editing repo does opencode run testing." The run and all its homes/artifacts were killed and wiped (PID-addressed kills, zero survivors verified). The run tested nothing under `.opencode/` and produced no accepted evidence.

The incident's cause is the routing hole below: the deck's wording gave this workflow no other path, and its supervision/scope mandates pushed the harness shape into a repo where the harness itself is out of scope.

## Summary

The deck currently gives **no sanctioned instrument** for behavioral success criteria outside the `.opencode` repo itself. Two deck rules collide for any consuming-repo spec that pins runtime behavior:

- `behavioral-testing` (§1 + §12-adjacent wording): ALL behavioral evidence routes through `.opencode/tests-v2/` — "an ad-hoc `opencode run` is never behavioral evidence"; tier-1 is a recorded clean-room sub-agent dispatch — and the verify card (`verify` §12 Behavioral evidence provenance) makes harness provenance an **acceptance gate**: "Evidence for a behavioral SC is accepted only from the `tests-v2` harness."
- `tests-v2/AGENTS.md` **Scope Anchor**: "This behavioral test harness spec applies to `.opencode`-targeted work ONLY … for any other spec target the harness is out of scope and `.opencode` SHALL NOT be modified."

So: in a consuming repo, a behavioral SC cannot use the harness (out of scope by the anchor), and cannot use any other runtime evidence form acceptably (harness-only per behavioral/verify cards). The agent is squeezed into improvising harness-equivalent machinery (ad-hoc `opencode run` probes, per-probe isolated homes, 60-second supervised polling) that the Scope Anchor excludes, or leaving the behavioral SCs unverified. Both dispositions are defect-shaped, and the session record below shows the developer had to stop the cycle and re-direct after several challenge messages.

## Observed (concrete session record, 2026-12-01)

Consuming repo `Brothertown-Language/mukunum-akisuwok-mayuk`, issue #6 (repo-local game-studio agent layer: `.agents/` + repo-root `opencode.jsonc` registration). Validated spec pinned three behavioral SCs (SC-7/8/10: non-director card closure, per-director allowlist equality, subagent-launch closure) with probe-session instruments.

1. The plan (validated through 3 fresh-context dispatches) routed the probes through an "adapted containment" route — per-probe isolated homes mirroring the harness's env allowlist — because the harness itself was (correctly) recognized as out of scope. That still imported harness-shaped machinery: `opencode run` model sessions (one actually executed, ~7 minutes of generation, killed by the developer's ruling; 13 more were prepared), per-probe test homes, 60-second polled supervision with standalone updates.
2. The developer challenged the polling first ("you are not updating/analyzing/editing .opencode — why are you running polled probes?"), then the sessions entirely ("why in the fuck are you running opencode tests?"), and finally stated the governing rule plainly: **"this is not the opencode editing repo — only the opencode editing repo does opencode run testing."**
3. The session then had to amend the spec's instrument rows mid-implementation (developer-directed): the sanctioned evidence became the permission engine's own resolution output (`opencode debug agents` against the branch tip composed with the deck mount — resolved per-identity rule lists + programmatic last-match evaluation). That instrument is cheap, deterministic, consumes no model sessions, writes nothing under `.opencode/` — and is exactly the class `verify` §11's wording ("reading cannot verify runtime effect") can currently be read to exclude.

## Expected

The deck should scope-match behavioral-evidence routing instead of making one instrument mandatory repo-universally:

1. For `.opencode`-targeted work: unchanged — harness-only acceptance stands.
2. For consuming-repo work (any spec whose deliverable lives outside `.opencode/`): the behavioral-testing and verify cards should name the sanctioned instrument class — engine-resolution outputs (`opencode debug agents` for permission/agent/skill composition), recorded clean-room sub-agent dispatches, or recorded direct executions — and should explicitly prohibit importing harness-run machinery (`opencode run` sessions, test homes, harness supervision cadence) into consuming-repo verification.
3. `verify` §11/§12 wording needs the same carve-out so the reviewer's acceptance bar doesn't reject engine-resolution evidence by rule while the harness route is excluded by scope.

## Requested action

Triage as a deck governance item: amend `.opencode/skills/behavioral-testing/SKILL.md` (§1, §9's applicability posture), `.opencode/skills/verify/SKILL.md` (§11, §12), and/or `tests-v2/AGENTS.md`'s Scope Anchor with the two-sided statement (harness-only in the deck repo; sanctioned non-harness instrument list in consuming repos). Upstream PR through the deck's own change process.

---
🤖 Co-authored with AI: OpenCode (huggingface/zai-org/GLM-5.3-Flash) — filed from the consuming-repo cycle this defect broke.

