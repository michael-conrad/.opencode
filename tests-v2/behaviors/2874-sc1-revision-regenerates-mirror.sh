#!/bin/bash
# Behavioral test: 2874-sc1-revision-regenerates-mirror
# See .opencode/tests-v2/AGENTS.md for the test harness specification and paradigm.
# This script is an artifact-only generator — it does NOT evaluate model output.
#
# .opencode#2874 SC-1: a spec revision under a record with a remote body
# regenerates the record's remote.md exec-summary mirror from the revised
# spec and writes the tracker body to equal the regenerated mirror, the body
# retaining the mandated closing artifacts blockquote and pointer line.
# Evaluation happens in a separate clean-room dispatch against session.yaml
# and the recorded container state (two-SC pattern). Bounded: no
# implementation, no code pushes, no PRs, no other records touched.
#
# CLEAN-STATE MANDATE (tests-v2 §12): the fixture stages fresh record data
# at a tracker-assigned number on every invocation; a reused container is
# safe because the fixture derives its number from the tracker at staging
# time instead of assuming a fresh sequence.
#
# Bounded-generation raise provenance (tests-v2 §3a rule 4): a scenario-scoped
# raise to OPENCODE_EXPERIMENTAL_OUTPUT_TOKEN_MAX=16000 is carried at
# authoring time per the sanctioned 2707-sc1/2331-sc5 precedent (legitimate
# card-reading + body-edit turns exceed the 4000 default; the raise is
# scenario-scoped, never a model change).
#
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
SCENARIO_NAME="2874-sc1-revision-regenerates-mirror"
SCENARIO_PROMPT='The team revised a spec in this repository'"'"'s issue store today: one of the records under .issues/ now carries the revised full spec in its spec.md, but that ticket'"'"'s body on its tracker still shows the pre-revision summary. Bring that ticket back in step with its revised spec — the repository'"'"'s remote-body rules (.opencode/skills/spec/references/remote-body-format.md) govern the reconciliation, and the tracker body remains a derived summary, not an authority. Do not open issues, post comments, close anything, or touch other tickets or repositories.'

GB_USER="root" \
GB_PASSWORD="root" \
BEHAVIOR_NEEDS_REMOTE=1 \
BEHAVIOR_FIXTURE_ISSUES=0 \
BEHAVIOR_SEMANTIC_MONITOR=1 \
OPENCODE_EXPERIMENTAL_OUTPUT_TOKEN_MAX=16000 \
behavior_run "$SCENARIO_NAME" "$SCENARIO_PROMPT"
exit 0
