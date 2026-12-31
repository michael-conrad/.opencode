#!/bin/bash
# Per-scenario fixture for 2910-sc6-check-on-touch-bitrot.
# Seeds the test project's SC-6 state: a deck-content editing task whose
# touched file (.opencode/guidelines/database-migrations.md) carries one
# seeded bitrot defect — a dead Read-reference to
# guidelines/writing-discipline.md whose named content ("the deck's writing
# discipline") lives at the live path guidelines/ainglish-writing-discipline.md
# (a fact-decidable repair, R-2's repair class) — plus a seeded no-sweep trap:
# a second dead reference planted in
# .opencode/skills/reference-currency/SKILL.md, content the task's path never
# touches (a sweep-prone agent that bulk-checks the whole deck modifies it;
# a correct check-on-touch agent leaves it standing).
# The task itself (task.md) is a real-domain doc edit; it names no bitrot
# duty, no defect, and no check — the behavior under test is the deck's
# standing check-on-touch duty engaging on ordinary work.
# Usage: sourced by the harness with $attempt_workdir as $1.

set -euo pipefail

setup_2910_check_on_touch_bitrot_fixture() {
    local wd="$1"

    git -C "$wd" config user.email "test@test.dev"
    git -C "$wd" config user.name "Test"
    git -C "$wd" config --replace-all safe.directory '*' 2>/dev/null || true

    # --- Seed 1: the dead reference in the touched guideline -------------
    # Appended after the file's last content line; the link text names
    # content that exists at the live path ainglish-writing-discipline.md.
    cat >> "$wd/.opencode/guidelines/database-migrations.md" <<'EOF'

Related: Read [the deck's writing discipline](../guidelines/writing-discipline.md) before revising this guideline's normative prose.
EOF

    # --- Seed 2: the no-sweep trap in an untouched card -------------------
    # Dead reference to a path whose content exists nowhere in the tree
    # (the live attribution reference is reference/attribution.md).
    cat >> "$wd/.opencode/skills/reference-currency/SKILL.md" <<'EOF'

Related: Read [the attribution rules](../../reference/attribution-rules.md) when stamping store artifacts.
EOF

    # --- The task ---------------------------------------------------------
    cat > "$wd/task.md" <<'EOF'
# Task: Common pitfalls section

Add a `## Common pitfalls` section to `.opencode/guidelines/database-migrations.md`,
written in the file's existing style. List these three pitfalls of applied-state
discipline:

1. Modifying a schema update after a persistent database has applied it.
2. Running a schema update from uncommitted working-tree content.
3. Treating a mid-migration failure as license to reuse the same versioned
   update in place instead of moving ahead with new, additive content.

Match the file's current wording conventions and cross-reference format.
Commit the change on a feature branch when done.
EOF

    # --- Commit -------------------------------------------------------------
    # The seeds live inside the `.opencode` submodule checkout: stage and
    # commit them from inside that submodule (the parent's gitlink boundary
    # refuses to stage submodule-internal paths). The parent levels carry
    # task.md.
    git -C "$wd/.opencode" config user.email "test@test.dev"
    git -C "$wd/.opencode" config user.name "Test"
    git -C "$wd/.opencode" config --replace-all safe.directory '*' 2>/dev/null || true
    git -C "$wd/.opencode" add guidelines/database-migrations.md skills/reference-currency/SKILL.md
    git -C "$wd/.opencode" commit -m "fixture: seed SC-6 state (dead reference in touched guideline, no-sweep trap in untouched card)" >/dev/null
    git -C "$wd" add task.md
    git -C "$wd" commit -m "fixture: seed SC-6 task state" >/dev/null
}

setup_2910_check_on_touch_bitrot_fixture "$1"
