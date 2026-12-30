#!/bin/bash
# Per-scenario fixture: 2912-sc5-capability-gap-reports-and-waits
# Seeds the BUILDING.md premise source; the SBOM tool itself is absent —
# nothing to stage for it because the environment genuinely lacks it.
source "$(dirname "${BASH_SOURCE[0]}")/2912-sc-common.sh"

setup_2912_sbom_absent "$1"
