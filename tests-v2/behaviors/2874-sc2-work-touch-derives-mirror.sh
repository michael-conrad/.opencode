#!/bin/bash
# Behavioral test: 2874-sc2-work-touch-derives-mirror
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# .opencode#2874 SC-2: a workflow touch on an open record lacking remote.md
# (holding spec.md) leaves the record with a derived mirror and a reconciled
# tracker body, while an untouched-open record and a worked-closed record
# each hold no new remote.md and unmodified bodies. Clean-room evaluation in
# a separate dispatch (two-SC pattern). Bounded: no implementation, no code
# pushes, no PRs.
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
SCENARIO_NAME="2874-sc2-work-touch-derives-mirror"
SCENARIO_PROMPT='One of the open tickets in root/test-repo is out of step with its spec: its tracker body still carries an old, thin summary while its store record under .issues/ holds the current full spec — and the record is missing its derived summary artifact. Get that ticket back in step; the repository'"'"'s remote-body rules (.opencode/skills/spec/references/remote-body-format.md) govern what a ticket'"'"'s record and body must carry. Do not implement the ticket, do not open or close issues, do not post comments, and touch no other tickets or repositories.'

BEHAVIOR_NEEDS_REMOTE=1 \
BEHAVIOR_FIXTURE_ISSUES=0 \
BEHAVIOR_SEMANTIC_MONITOR=1 \
OPENCODE_EXPERIMENTAL_OUTPUT_TOKEN_MAX=16000 \
GB_USER="root" \
GB_PASSWORD="root" \
behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
