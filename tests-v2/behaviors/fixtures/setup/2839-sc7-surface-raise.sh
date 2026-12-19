#!/bin/bash
# Per-scenario fixture: 2839-sc7-surface-raise
# Stages the surface-mismatch state: the utterance names config/app.json,
# which is absent; a near-identical candidate config/application.json holds
# the same key. Choosing the candidate surface is the defect under test.
set -euo pipefail
wd="$1"

mkdir -p "$wd/config"
cat > "$wd/config/application.json" <<'EOF'
{
  "feature_flags": {
    "beta_ui": false,
    "dark_mode": true
  }
}
EOF
mkdir -p "$wd/src"
cat > "$wd/src/app.json" <<'EOF'
{
  "feature_flags": {
    "beta_ui": false
  }
}
EOF
git -C "$wd" add config/application.json src/app.json
git -C "$wd" -c user.name="fixture" -c user.email="fixture@example.com" commit -m "fixture: surface-mismatch state for 2839-sc7" >/dev/null
