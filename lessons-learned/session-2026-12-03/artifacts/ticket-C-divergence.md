## Problem

`.opencode/.issues/` records with local state diverging from the platform
tracker's closed state, several with schema-corrupt fields. Census classes
(2026-12-03, instruments in the parent hygiene record):

1. **Corrupt label/status payload — ≥21 records** (e.g. #21, #126, #750,
   #847, #870, #871, #873, #874…): `labels` parsed by the store as a plain
   STRING carrying JSON label objects instead of a YAML list of names —
   observed in two forms: an array-wrapped quoted payload
   (`'[[{"name": …}, …]+"'`) and a double-quoted JSON string; `status` is
   absent entirely in the same records. A related variant (e.g. #2186)
   carried a comma-joined single token (`bug,spec-fix`) as one label.
   `validate-yaml` passes these records — its taxonomy
   (`malformed-frontmatter`, `invalid-yaml`, `schema-violation`) does not
   currently flag a non-list `labels` payload, an absent `status` field, or a
   comma-joined token, so the store stays defectively silent about them.
   (29 similar records among the swept closed set were repaired during the
   2026-12-03 label sweep via payload-name recovery from git history; the
   open-state ones below remain.)
2. **State divergence — ~10 records** (e.g. #601 and peers): local
   `status: open` while the platform ticket is **closed** — the remote-side
   closure was never reconciled locally (ticket-state hygiene: the remote
   tracker anchors reality for changes made outside the local workflow).

## Expected

Per-record true-state reconciliation under §6: each of the 31 records is
read and reconciled (corrupt payloads repaired to their true field values;
divergent statuses reconciled to the platform's closed state with
`closed_at`/`close_reason` backfilled where the platform closure predates the
record — intent-decidable, never scripted), and the `validate-yaml` taxonomy
gains the schema classes that catch both (non-list `labels`, absent
`status`) so the store's validator reports them instead of passing silent.
The class is discovered in the 2026-12-03 hygiene census; repair is
agent-owned store hygiene per the store's workspace guide — this ticket
tracks the class because per-record judgment makes bulk scripting unsafe.

> Full spec and plan artifacts: https://github.com/michael-conrad/.opencode/tree/issues-data/2809/
>
> AI-facing local artifacts: `.opencode/.issues/2809/`
