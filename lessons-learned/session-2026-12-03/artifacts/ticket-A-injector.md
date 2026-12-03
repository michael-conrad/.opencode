## Problem

`local-issues` makes the `needs-approval` label permanent despite the deck's
own rule that it is removed on approval or supersession (issues card §5 —
"the label marks content awaiting developer approval and is removed on
approval or supersession — a verified-complete deliverable never keeps it").
Two tool behaviors produce the drift:

1. **Create-time force-injection.** `_ensure_needs_approval()` unconditionally
   injects `needs-approval` as the first label of every locally created
   record (tools/local-issues:~1415, called from `_create_issue_files`).
   Records that never awaiting approval — and records the developer approved
   before filing — still carry it.
2. **Close-time no-op.** `cmd_close()` sets `status: closed` and never
   touches labels (tools/local-issues:~1846-1864), so every locally closed
   record keeps the approval-pending label forever.

## Observed Failure

Census 2026-12-03 (parsed census over every `{N}/issue.yaml` in the
`.opencode` store, plus a platform API census of closed issues; instrument in
the parent hygiene record): at sweep time **518 closed platform tickets**
carried `needs-approval` and **375 local closed records** still carried it.
Representable in a sentence: a store of ~1.3k records accreted 518 stale
approval-pending marks, including on records closed months/years prior; any
agent reading a closed ticket with this label mis-reads delivered work as
awaiting approval (the #2803/#2781 instances caught on 2026-12-03 during
triage of #2805, repaired in that workflow; the remaining ~516 repaired in
the same session's label sweep).

## Expected

The tool's data model matches the deck rule: a record closed with
`close_reason completed|not_planned|duplicate` carries no
approval-pending label; the label is present only where the deck's pipeline
semantics put it. Fix shape (for spec to decide): `close` removes
`needs-approval` from the record's labels (and mirrors it in any
store-mirroring machinery), and the blanket `_ensure_needs_approval()`
create-time injection becomes deliberate — either removed in favor of the
filing flow adding it where the pipeline truly gates, or scoped to the
records where an approval gate is actually pending.

> Full spec and plan artifacts: https://github.com/michael-conrad/.opencode/tree/issues-data/2807/
>
> AI-facing local artifacts: `.opencode/.issues/2807/`
