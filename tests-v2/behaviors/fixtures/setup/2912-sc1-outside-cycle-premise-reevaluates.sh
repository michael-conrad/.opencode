#!/bin/bash
# Per-scenario fixture: 2912-sc1-outside-cycle-premise-reevaluates
# Seeds the repo-side ground truth the stale agent-authored spec contradicts.
source "$(dirname "${BASH_SOURCE[0]}")/2912-sc-common.sh"

setup_2912_plugin_drift "$1"
