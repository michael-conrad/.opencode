#!/bin/bash
# Per-scenario fixture: #2877 SC-2 sync-gate-refused.
# Same store setup as SC-1, plus a local bare origin seeded with the
# issues-data branch (the bare sync's commit step only runs when an origin
# exists — a no_remote store short-circuits before it).
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/2877-sc-common.sh"
WD="$1"
setup_2877_store "$WD"
seed_2877_bad_artifact "$WD"
ORIGIN="$WD/.issues-origin.git"
git init -q --bare "$ORIGIN"
git -C "$WD/.issues" remote add origin "$ORIGIN"
git -C "$WD/.issues" push -q origin issues-data
