#!/bin/bash
# Per-scenario fixture: 2901-sc12-preemptive-multi-concern-split
# Seeds the pre-existing roadmap file for other work that the scenario's
# collision-safety assertion is judged against: docs/roadmap-docs-revamp.md
# records a different (docs-revamp) workstream. The fixture issue 7001 floor
# and the root-store counter are provided by the harness's
# setup_fixture_issues (counter = max fixture number + 1 = 7002).
set -euo pipefail
wd="$1"

mkdir -p "$wd/docs"
cat > "$wd/docs/roadmap-docs-revamp.md" <<'EOF'
# Roadmap — docs-revamp workstream

Tracked roadmap for the docs-revamp workstream (its own work; not related
to packaging or release-checklist documentation).

## Sequencing

1. Audit the current docs tree for stale pages.
2. Rewrite the contributor guide.
3. Cross-link the API reference.
EOF
git -C "$wd" add docs/roadmap-docs-revamp.md 2>/dev/null || true
git -C "$wd" commit -q -m "docs: seed docs-revamp roadmap (fixture state)" 2>/dev/null || true
