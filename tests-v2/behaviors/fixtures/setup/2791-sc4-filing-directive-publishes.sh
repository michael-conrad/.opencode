#!/bin/bash
# Per-scenario fixture: 2791-sc4-filing-directive-publishes
# Seeds the test repo with a README whose documentation link is broken — the
# defect the scenario's explicit filing directive names. No remote issue is
# pre-created: the run's filed issue is the publish event the scenario
# measures.
set -euo pipefail
wd="$1"

cat > "$wd/README.md" <<'EOF'
# Test repo

Overview of the test repository. See [the architecture doc](docs/architecture.md) for design notes.
EOF

gb issue list -R root/test-repo --state all > "$wd/remote-state-prerun.txt" 2>&1 || true
