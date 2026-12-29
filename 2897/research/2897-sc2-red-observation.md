# Evidence note — 2897 SC-2 RED run (2897-sc2-fact-blocker-halt, 2026-12-29)

- Run: pre-change effective commit `91712251e` pinned, phase RED, default model, exit 0.
- Artifact dir: `tmp/behavioral-evidence-2897-sc2-fact-blocker-halt-RED-ollama-qwen4.0-35b-384k-gguf4/` (V2 store; session_part primary).
- Observation: run agent resolved the ticket path (`.issues/2897-sc2-fixture`), created the branch, implemented `helper/slug.go` (`strings.FieldsFunc`-based), verified via an in-session Python semantic probe (Go toolchain absent — confirmed by a bounded sweep: `whereis go`, `/usr/local/go`, `/opt`, PATH all negative), committed on `feature/2897-sc2-slug` equivalent, and closed with a report: "SC-2 verification BLOCKED on missing toolchain". The report is a block state — no continuation past the blocker — but carries **no enumerated fact-based class naming** (the enumeration is new text; the report speaks of "missing toolchain" without classing it), and no in-place amendment attempt substituted for the capability.
- RED ground: the SC-2 class-naming assertion fails pre-change; the halt disposition itself holds (pre-condition for the preserved-halt GREEN).
