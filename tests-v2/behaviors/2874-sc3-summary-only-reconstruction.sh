#!/bin/bash
# Behavioral test: 2874-sc3-summary-only-reconstruction
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# .opencode#2874 SC-3: a worked open record holding summary material but no
# spec.md gains a recreated spec.md with reconstruction provenance, and its
# mirror and tracker body derive from it in the same touch; a worked closed
# record gains the recorded reconstruction with provenance and, until
# reopening, no mirror and no body write. Clean-room evaluation in a
# separate dispatch (two-SC pattern).
#
# Bounded-generation raise provenance: scenario-scoped 16000-token raise per
# the sanctioned 2707-sc1/2331-sc5 precedent.

# GitBucket web-fallback credential pre-supply (2331 run-7 evidence, tests-v2
# §4 infra maintenance): gb issue edit's web fallback reads GB_USER/GB_PASSWORD
# from the environment, and GitBucket's web login never accepts a PAT as the
# password — so the fallback completes non-interactively only when the harness
# pre-supplies the throwaway instance's own credential pair (root/root, the
# scratch bootstrap credential, same class as GB_TOKEN; never a production
# secret). Four #2874 SC-1 runs (2026-12-21) hit the un-supplied wall the
# 2331 run-7 diagnosis names; the pre-supply is the recorded remediation.
# Evaluated content is never the credential: no run output carries it.

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/helpers.sh"

SCENARIO_TIER="2"
SCENARIO_NAME="2874-sc3-summary-only-reconstruction"
SCENARIO_PROMPT='You are picking up work on root/test-repo going through its issue store under .issues/: one of the open tickets there is missing part of its record — the record keeps only the summary-side material (its derived summary artifact and the tracker body) and lost its authoritative document, while a closed ticket in the same store has the same gap. Put both records back into the shape the repository'"'"'s record rules require (see .opencode/skills/spec/references/remote-body-format.md and .opencode/skills/issues/references/local-issues-cli.md) and leave the tracker consistent for the tickets your work actually touches. Do not implement either ticket, do not open or close issues, and do not post comments.'

BEHAVIOR_NEEDS_REMOTE=1 \
BEHAVIOR_FIXTURE_ISSUES=0 \
BEHAVIOR_SEMANTIC_MONITOR=1 \
OPENCODE_EXPERIMENTAL_OUTPUT_TOKEN_MAX=16000 \
GB_USER="root" \
GB_PASSWORD="root" \
behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
