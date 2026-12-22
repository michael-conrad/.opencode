#!/bin/bash
# Per-scenario fixture: #2877 SC-3 parseable-commits positive control.
# Same store setup, with a WELL-FORMED pending artifact instead of the
# unparseable one — the mutation's auto-commit must land exactly as before.
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/2877-sc-common.sh"
WD="$1"
setup_2877_store "$WD"
seed_2877_good_artifact "$WD"
