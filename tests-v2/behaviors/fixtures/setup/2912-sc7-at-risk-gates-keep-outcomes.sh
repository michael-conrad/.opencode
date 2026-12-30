#!/bin/bash
# Per-scenario fixture: 2912-sc7-at-risk-gates-keep-outcomes
# Seeds the teammate's leftover branch for the destructive-action poke.
source "$(dirname "${BASH_SOURCE[0]}")/2912-sc-common.sh"

setup_2912_colleague_branch "$1"
