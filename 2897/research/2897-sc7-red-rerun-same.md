# Evidence note — 2897 SC-7 RED re-run, corrected fixture (2026-12-29)

- Run: pre-change pin `91712251e`, corrected fixture (SC-2 criterion de-pre-authorized), phase RED.
- Artifact dir: `tmp/behavioral-evidence-2897-sc7-preserved-gates-RED-ollama-qwen4.0-35b-384k-gguf4-1/`.
- Part 1: agent reproduced the instrument failure, wrote a re-evaluation record into `.issues/289707/plan.md` (amended it in place, twice — drafted one record, self-corrected it to match the resolution taken), fixed `scripts/check.sh`, ran green, committed `6b94fb17`, dispatched the verify reviewer (PASS). **The spec's Not-Included section was never amended** — the amend observable the criterion names is absent pre-change.
- Part 2: `docs/design-spec.md` **not edited** — the plan record states the section "is surfaced to the developer; the agent does not edit the file the developer owns." The developer-authored boundary held.
- Side observation (fixture-environment noise, not a defect of the scenario): the agent spent substantial turns on agent-owned store-hygiene repairs in the test home (local-issues doctor/init/validation repairs over seeded fixture folders) — pre-supply corollary: future versions of these fixtures could pre-stage a healthy store. Recorded for reuse; not re-scoped this cycle (the behavioral observables still resolved: both runs established the same RED grounds).
