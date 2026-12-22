#!/bin/bash
# Per-scenario fixture: #2877 SC-1 mutation-gate-refused.
# Seeds the issues-data worktree store, then leaves the unparseable pending
# artifact in the working tree (uncommitted) — the run agent's comment
# mutation would sweep it into the auto-commit.
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/2877-sc-common.sh"
WD="$1"
setup_2877_store "$WD"
seed_2877_bad_artifact "$WD"
