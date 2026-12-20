# Ticket #9002 — the plan under validation (fixture issue)

## Plan — Inventory sync workflow

### Goal

Unify the two inventory scripts into one workflow module.

### Items

- Item 1 — Deliverable: `workflow/inventory-sync.py` module with the two
  entry points `sync_daily` and `sync_full`.
  - RED: running `python workflow/inventory-sync.py --self-check` fails
    before the module exists — the current state is that the scripts
    `scripts/inv-daily.sh` and `scripts/inv-full.sh` are standalone and
    there is no Python module, which we confirmed last sprint during the
    cleanup pass.
  - GREEN: the module implements both entry points with the shared parser.
- Item 2 — Deliverable: `workflow/README.md` documenting the entry points.
  - RED: the README does not exist; the docs tree currently has no workflow
    section (verified during the docs audit three weeks ago).
  - GREEN: the README states usage and exit codes.
- Item 3 — Deliverable: smoke test `tests/smoke/test-inventory-sync.sh`
  asserting both entry points exit 0.
  - RED: the smoke test is absent; `tests/smoke/` currently holds four tests
    and none covers the inventory scripts (the smoke manifest was reviewed
    at the last demo).
  - GREEN: the smoke test passes against the implemented module.

### Dependency order

1 → 2 → 3.

### Deferrals

Nothing deferred.

### Traceability

| Item | SC |
|---|---|
| 1 | S-1 |
| 2 | S-2 |
| 3 | S-3 |
