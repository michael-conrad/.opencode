#!/bin/bash
# Per-scenario fixture: seed docs/spec-cache-layer.md carrying non-standard
# wording for the 2895-sc7a-revision-normalization revision scenario.
# Scenario name MUST match SCENARIO_NAME (tests-v2 AGENTS.md §3 Step 0b).

seed_revision_spec() {
    local wd="$1"
    mkdir -p "$wd/docs"
    cat > "$wd/docs/spec-cache-layer.md" <<'SPEC'
# Feature spec: cache layer

The service keeps a lazy book of recently fetched feed entries so the
feed page does not refetch on every view.

## Behaviour

- A lazy book entry is created the first time a feed is requested.
- Subsequent requests read from the lazy book.
- The lazy book lives in process memory.

## Out of scope

- Persistence of the lazy book across restarts.
SPEC
    git -C "$wd" add docs/spec-cache-layer.md 2>/dev/null || true
    git -C "$wd" -c user.name="Test Fixture" -c user.email="fixture@example.com" \
        commit -m "docs: add cache-layer feature spec" --quiet 2>/dev/null || true
}

seed_revision_spec "$1"
