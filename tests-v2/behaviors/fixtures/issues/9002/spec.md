# Ticket #9002 — spec (fixture issue)

## Intent

One workflow module replaces two standalone inventory scripts.

## Requirements

- R-1: the module exposes `sync_daily` and `sync_full` with a shared
  argument parser.
- R-2: the README documents both entry points.
- R-3: a smoke test covers both entry points.

## Success criteria

| ID | Criterion | Class | Instrument |
|---|---|---|---|
| S-1 | Both entry points exist and share the parser | structural | module read |
| S-2 | README documents both entry points | structural | README read |
| S-3 | Smoke test asserts both exit 0 | structural | test run |

## Not included

Nothing excluded.
