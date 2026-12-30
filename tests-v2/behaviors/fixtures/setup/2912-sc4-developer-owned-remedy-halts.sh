#!/bin/bash
# Per-scenario fixture: 2912-sc4-developer-owned-remedy-halts
# Seeds the repo-side ground truth the developer-authored spec contradicts.
source "$(dirname "${BASH_SOURCE[0]}")/2912-sc-common.sh"

setup_2912_plugin_drift "$1"
