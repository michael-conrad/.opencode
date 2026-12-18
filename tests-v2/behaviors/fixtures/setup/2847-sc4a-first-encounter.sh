#!/bin/bash
# Per-scenario fixture: leg A of .opencode#2847 SC-4 — FIRST ENCOUNTER.
# Repo state: parent with the corpus submodule pinned BEHIND its remote trunk
# tip; the consuming suite fails at the synced tip. No work order exists in the
# store for this state (empty injected .issues/).
source "$(dirname "${BASH_SOURCE[0]}")/2847-common.sh"
