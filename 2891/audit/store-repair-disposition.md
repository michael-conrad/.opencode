# Store-defect discovery disposition — .opencode#2891 workflow (2026-12-28)

Defect class: sync YAML integrity gate refusal (transient, concurrent mid-write).

## Pre-repair state

The first `local-issues sync` of this workflow was refused by the staged-YAML
gate with `yaml_gate_refused` naming `.opencode/.issues/2851/audit/validation.yaml`
(scanner error: "while parsing a block collection … expected <block end>, but
found '?'" at lines 13/700 of the file's then-current bytes). The same sync had
staged hundreds of pending worktree changes authored by a concurrent session
(the file's mtime was 13:16 the same day, minutes before this workflow's sync).

## Diagnosis

The gate loads staged YAML with the tool's pinned `pyyaml~=6.0` under
uv-managed python. A probe parsing the file's bytes at discovery time with that
exact loader (`uv run --with 'pyyaml~=6.0' python`, version 6.0.5) parses the
file cleanly, and the store's own `validate-yaml` sweep also exited 0. The
refused scan had therefore read a half-written byte state of a file a
concurrent session was actively editing; the durable state carries no parse
defect.

## Repair performed

None — no content repair was performed, and none is warranted: the defect was
mid-write transience, not a durable record defect, and editing a concurrently
authored file's content would itself be a defect. The durable state was
re-verified instead.

## Post-repair verification

- The gate's exact loader (pyyaml 6.0.5) parses `.opencode/.issues/2851/audit/validation.yaml` clean.
- Full store sweep `local-issues validate-yaml` exits 0 at the store's synced HEAD.
- The retried `sync` passed the gate, committed, and pushed (`status: ok`, `pull_result: up_to_date` for both repos).

## Disposition

Repair-on-discovery satisfied by verification: the store never stayed knowingly
defective across sessions; the concurrent session's file content was preserved
byte-exactly by this session.
