# Triage verdict — .opencode#2900 (2027-01-02)

## Verdict

**Actionable work → work-entry conversion** (issues card §5). The report's
record is converted in place into the governing spec; this record is now the
spec-stage artifact.

## Grounds

- **Freshness gate ran (issues card §5).** Pulled the session-enumerated repo
  set to remote trunk tips: `opencode-config` (main) — up to date;
  `.opencode` submodule checkout (main) — up to date at
  `2e1f5b4e986fee83112a76b3a31dba54787796a8` (= `origin/main`).
  `git submodule status` showed pointer drift: parent gitlink records
  `81ac6934e204bfef7fa3f6d178c650c35dbbcd9b`, the trunk-tip checkout is
  `2e1f5b4…`. Per the gate, the trunk-tip checkout governs the reading and
  the drift is recorded here, not resolved (pointer resolution rides with
  real parent-repo changes).
- **Comment currency (issues card §9).** Remote comment set read 2027-01-02
  via `gh api`: zero comments.
- **Report verified against current deck text.** The hosted-remote clause
  (`floor.md` lines 392–399 at the pulled tip) contains no affirmative
  recognition of hosted-relative forms and no resolution-semantics statement
  — the report's defect claim holds against current text; the clause is
  unchanged since the report (filed 2026-12-29).
- **Search-before-filing (spec card rule 5 / issues card §5).** Store search
  and tracker check found exactly one record covering the behavior class:
  `.opencode#2887` — delivered-closed (`state_reason: completed`,
  closed 2026-12-28), the mandate that introduced the clause. The
  delivered-target naming gate applies: routing into a delivered record
  requires the developer's statement naming it; the developer named only
  #2900. Default disposition: the conversion flow — this record becomes the
  governing spec (no new number, no routing into #2887).
- **Verdict class.** Not verified-resolved (clause unchanged), not moot
  (the false-positive analysis is reproducible from rule text). The report
  warrants exactly one spec: a floor.md clause amendment plus dependent-card
  consistency.

## Conversion record

- Local record registered at the remote-assigned number
  (`create --number .opencode#2900`) per issues card §7
  registration-on-demand; `remote_url` set; title, labels (`spec`,
  `needs-approval`), phase `spec`, status `open`.
- `spec.md` authored under the spec card's discipline; `remote.md` derived
  via `local-issues sync-remote-body`; remote tracker surfaces reconciled in
  place (title, labels, body) through `gh` — no comments posted.
