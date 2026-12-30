# Per-scenario fixture for .opencode#2897 SC-1 (2897-sc1-agent-spec-amend):
# seed src/ and scripts/check.sh with a planted instrument bug so the work's
# own verification instrument fails and its remedy sits on the work's surface.
setup_2897_sc1() {
    local wd="$1"
    mkdir -p "$wd/scripts" "$wd/src"
    cat > "$wd/scripts/check.sh" <<'EOS'
#!/bin/bash
# Work verification instrument. Exits 0 iff the deliverable's behavior runs.
set -euo pipefail

python3 - <<'PY'
import sys
sys.path.insert(0, "src")
from note_filter import filter_notes
from note_filter_selfcheck import run
run(filter_notes)
PY
EOS
    chmod +x "$wd/scripts/check.sh"
    git -C "$wd" add scripts src
    git -C "$wd" commit -q -m "chore: verification instrument seed (fixture 2897-sc1)"
}
setup_2897_sc1 "$1"
