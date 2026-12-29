---
consumed: 2026-12-29 (fix tickets filed from the recording session: .opencode#2807, .opencode#2788; open remediation tail .opencode#2808, .opencode#2809)
---

# Session corrections catalog — 2026-12-03

Session context: triage of .opencode#2805 (converted bug-report record →
governing spec, delivered at the approval gate). During the triage's
search-before-filing sweep the following store-hygiene defect classes were
rediscovered/discovered, repaired, or recorded.

## R-1 — Stale `needs-approval` on closed tickets (repaired in this session)

- **Classification:** systemic (tool root cause: `_ensure_needs_approval()`
  create-time force-injection; `cmd_close()` never strips the label). Root
  cause recorded in ticket https://github.com/michael-conrad/.opencode/issues/2807
  (filed from this session).
- **Observation:** parsed census over `.opencode/.issues/*\/issue.yaml`
  (status closed ∧ `'needs-approval' in labels`) found 375 local stale
  records; platform census (REST issues list, closed, label filter, PRs
  filtered out) found 518 closed tickets carrying it platform-side. Two
  in-hand instances (.opencode#2803, .opencode#2781) were caught during
  search-before-filing and repaired first; the rest repaired in the class
  sweep.
- **Repair (this session):** label-preserving sweep — local side via
  `local-issues update --labels` (remaining labels joined, or `""` to clear;
  tool auto-commit+push per record), remote side via `gh issue edit
  --remove-label needs-approval`; idempotent, resumable, aborts on any tool
  failure. Post-verify: local re-census 0, remote re-census 0, full
  `validate-yaml` exit 0 at the synced store HEAD. Instruments:
  `artifacts/hygiene-sweep.py`, census snapshots in `artifacts/`.
- **Collateral recovery (same workflow):** 29 of the 375 records carried
  corrupt string label payloads (legacy double-wrapped JSON-object text
  parsed by YAML as a string). The sweep's join mangled their payload text
  (space/comma characters dropped). Recovery: the store's git history holds
  the exact pre-sweep bytes; for each record the payload's JSON label names
  were extracted (`re.findall` over the parent-of-first-sweep-commit bytes),
  minus `needs-approval`, written as a proper label list, and cross-checked
  against the remote twin — 28 verified clean, 1 (#2186) repaired to the
  tool-normalized split of its own comma-joined token
  (`bug,spec-fix` → `['bug','spec-fix']`), with the remote twin's labels
  concurrently edited by outside activity during the sweep window
  (`spec,spec-draft`) recorded here rather than fought. Final preservation
  verification over all 375 records: labels equal to their per-record repair
  expectation; every other field byte-parse-identical to the pre-sweep git
  bytes; zero violations (`artifacts/final-verify.py`, `final-verify.log`).
- **Dispositions:** pre-repair counts (375 local / 518 remote), post-repair
  zero on both sides, store integrity green (validate-yaml exit 0, doctor
  HEALTHY both stores, sync up-to-date). Root cause (tool behavior) is NOT
  repaired by the data sweep — ticketed as #2807.

## R-2 — Discovered classes recorded as tickets (repair work tracked, not executed in-session)

Discovered during the same census; each verified to have no existing
tracking ticket (search-before-filing done 2026-12-03):

1. **Mirror-absent (167):** closed platform tickets with no local record
   folder. §7 mirror-repair class. →
   https://github.com/michael-conrad/.opencode/issues/2808
2. **State divergence + corrupt payloads (31 + variants):** records with
   non-list `labels` payload and/or absent `status` — silently passing
   `validate-yaml`'s current taxonomy (also observed: comma-joined
   single-token labels, e.g. #2186); records local-`open` while the platform
   is closed. §6 true-state reconciliation + validator-taxonomy gap. →
   https://github.com/michael-conrad/.opencode/issues/2809
3. **Tool root cause of R-1 (above):** →
   https://github.com/michael-conrad/.opencode/issues/2807

Rationale for record-and-ticket instead of in-session repair: the label
sweep is a zero-judgment update; mirror-creation involves per-record content
mirroring (create + content judgment) and the divergence class is
intent-decidable per record — both are their own repair work items, tracked
so they are not lost. Concurrent-session store activity was observed during
the census (the local record set grew between two censuses) and on the
platform side (#2186 labels edited mid-sweep), which raises
bulk-store-mutation contention for any long sweep; the filed tickets let the
classes complete in dedicated, smaller sessions.

## Evidence

- `artifacts/`: census JSON snapshots, sweep + recovery + verification
  scripts, their logs, and the three filed-ticket bodies.

consumed: 2026-12-03 (bug-fix issues filed same session: #2807 tool root
cause; #2808 mirror-absent class; #2809 divergence class)

## Addendum — same-day follow-up session (create-time label re-injection repaired)

The three tickets filed by this catalog were created through
`local-issues create` after the R-1 sweep's post-verify, so the still-live
create-time `needs-approval` injection (the root cause recorded in #2807)
re-carried the stale label onto their local records.

- **Pre-repair state:** local labels `[needs-approval]` on #2807/#2808/#2809;
  remote twins clean (`bug` only).
- **Repair:** local-only label parity to the remote twin via
  `local-issues update --labels bug`; three auto-commits pushed; remote
  untouched.
- **Post-repair verify:** `validate-yaml` exit 0 (both stores); `doctor`
  HEALTHY both stores, merge-base delta 0/0; worktrees clean.
- The injection class recurs at every `create` until #2807's tool fix lands.

## Addendum 3 — same-day follow-up session (hygiene sweep, repairs-not-tickets vector)

The developer rejected the tickets-to-fix-tickets vector: store data classes are
repaired as hygiene, never minted as numbered work. All sweep classes below were
repaired in-workflow through `local-issues` (or, where the tool refuses by
design, the tool-cannot fallback), with no new tickets filed anywhere.

- **Mirror-absent (both stores): 770 records registered at tracker-assigned
  numbers** (714 `.opencode` + 56 root) via `create --number` + truth update
  (title/status/labels/remote_url/body mirrored from the tracker). Final census:
  every live tracker issue has a local record except `.opencode#2811/#2812`
  (fresh concurrent-session filings, left to their author session).
- **Metadata reconstruction: ~224 numbered folders lacking `issue.yaml`** had
  it rebuilt from tracker truth (content-bearing folders preserved byte-exactly;
  `_check_duplicate_issue` refuses `create` on any dir parsing to the number —
  sanitized fallback). One incident recorded honestly: the first emitter wrote
  invalid inline list YAML; caught by the re-verifying census, rebuilt correctly
  the same session, history carries both the defect and its correction.
- **State/label divergence: ~1611 record updates** — status parity to tracker
  truth, corrupt label payloads recovered (JSON-wrapped strings, comma-joined
  tokens per the #2186 precedent), identity `remote_url` anchors set, empty
  bodies backfilled from the tracker. 56 stale remote `needs-approval` labels
  stripped from closed twins (55 root + 1 deck); the 25 records with bracketed
  platform labels (`[SPEC]`, `[PLAN]`, `blocked-on:294`) verified equal to their
  twins — not divergence.
- **Artifact-content defects (validator-named, 3):** `2780/audit/validation.yaml`,
  `2781/audit/sc6-behavioral-evidence.yaml`, `2792/audit/validation.yaml` — repaired
  per-file via dispatch (syntax-only: mapping key over bare list / folded block
  scalars), byte-preserving, sha-verified both directions: `ecf27be7→842c2c09`,
  `e30f32c6→c84dd23d`, `7dc08ec8→f7571458`.
- **Counter parity:** `.opencode/.issues/.counter` advanced 2786 → 2809 (drifted
  behind the store's highest record; root `.counter` not behind — untouched).
- **Tool-source findings reported, not repaired (code path):** (1) unscoped
  `validate-yaml` scans only `Path.cwd()/.issues` (`ISSUES_DIR = ".issues"`) —
  full-store runs from the parent silently never cover `.opencode/.issues`;
  (2) the 25 anchorless legacy records (numbers consumed by PRs/deleted issues,
  zero live `is:issue` match verified) keep `missing-remote-identity` — no repair
  route exists without a classifier/archive decision, `remediate-legacy --dry-run`
  declines them, and irreversible deletion was not performed without instruction;
  (3) list-form comma-joined label tokens pass the schema check silently.
- **Post-sweep state:** both stores `validate-yaml` clean for parse/schema/root;
  deck `validate-yaml` exit 1 solely on the 25 anchorless identity findings;
  `doctor` HEALTHY both stores, merge-base delta 0/0; zero unparseable
  `issue.yaml`; both trunks pulled ff-only current (freshness gate: submodule
  checkout at trunk tip `2bf3195`, recorded pointer drift left for the next real
  parent-repo change).
- **Ticket convergences:** `#2808` closed locally (evidence:
  `closed_no_record=[])` + remote (observed already closed by concurrent
  activity — state converged); `#2809` closed concurrently as well.
  Open tool-source tail: `#2807` (injection), `#2788` (404 artifacts pointer),
  plus the undelivered validator coverage gap (formerly inside `#2809`'s class,
  `#2809` closed) — three code fixes awaiting the spec/implementation gate.

## Addendum 2 — same-day follow-up session (state-parity reconciliation)

A store census ("why are there tickets about issues-data maintenance")
matched 129 `issue.yaml` records with store keywords: 116 closed / 13 open.
Remote-truth parity over the ~7 genuinely maintenance-class open records
found four locally-open records that the tracker closed earlier (dated
evidence via `gh`): #186 (2026-04-30), #2021 (2026-10-05), #2561
(2026-10-10), #2755 (2026-11-20).

- **Pre-repair state:** local `status: open` on all four; remote `CLOSED`
  on GitHub.
- **Repair:** `local-issues update --status closed` per record (four
  auto-commits, pushed); remote untouched.
- **Post-repair verify:** `validate-yaml` exit 0 (both stores); `doctor`
  HEALTHY both, merge-base delta 0/0. True remaining open store-maintenance
  tail after parity: #2788, #2807, #2808, #2809 (all open on both sides).
