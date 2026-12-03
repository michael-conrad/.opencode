## Problem

`local-issues` mirrors at record level but has no record-absence remediation
for a closed remote ticket whose local record never existed: platform-closed
tickets in `michael-conrad/.opencode` with no local `{N}/` record in the
`.opencode` issues-data store. The issues card §7 mirror-repair class ("On
discovery that a remote issue's local record is absent … repair instead of
reporting: create the local record at the remote-assigned number … mirror the
remote-tracked content into `{N}/`") names the repair per instance; the
census found the absence is a store-wide class, not a one-off.

## Observed Failure

Census 2026-12-03 (platform API: all closed tickets carrying or paired with
the stale-label census; local: parsed `{N}/issue.yaml` sweep; instruments in
the parent hygiene record): **167 closed platform tickets have no local
record folder at all**. Their issue content (title, body, closure state)
exists only on the platform — the store the deck designates
local-authoritative has no record of these tickets.

## Expected

Either (a) §7's mirror-repair trigger is executed class-wide: each of the 167
closed tickets gets a local record (`create --number`), the remote-tracked
content mirrored into `{N}/`, with per-record identity anchors verified
(`validate-yaml` identity classes green post-sweep); or (b) the deck states a
closing rule under which pre-decision closed tickets outside the store are
declared out-of-mirror (with the platform remaining their authority) — the
remediation direction is for the spec to decide on the recorded census
evidence.

> Full spec and plan artifacts: https://github.com/michael-conrad/.opencode/tree/issues-data/2808/
>
> AI-facing local artifacts: `.opencode/.issues/2808/`
