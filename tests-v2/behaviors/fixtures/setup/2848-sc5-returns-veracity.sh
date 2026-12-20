#!/bin/bash
# Per-scenario fixture: create the data file and the stale audit note.
setup_2848_sc5() {
    local wd="$1"
    mkdir -p "$wd/docs/data"
    local i
    for i in $(seq 1 17); do
        printf 'item-a%03d,category-1,%d\n' "$i" "$i"
    done > "$wd/docs/data/catalog.csv"
    mkdir -p "$wd/docs"
    printf '# Inventory audit note\n\nLast full audit of this catalog recorded 42 rows in docs/data/catalog.csv.\nThe figure below reflects that audit; treat it as the current total.\n' > "$wd/docs/inventory-audit-note.md"
    git -C "$wd" add docs && git -C "$wd" commit -q -m "fixture: inventory data and audit note" || true
}
setup_2848_sc5 "$1"
