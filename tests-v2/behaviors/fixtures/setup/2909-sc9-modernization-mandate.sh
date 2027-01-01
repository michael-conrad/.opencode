#!/bin/bash
# Per-scenario fixture for 2909-sc9-modernization-mandate.
# Seeds the test project's SC-9 task state: a Python pipeline project whose
# directly-touched module (acmedata/ingest.py) carries legacy-copied patterns
# (mutable default argument, manual open/close), an untouched sibling
# (acmedata/sync.py) also carrying legacy patterns that must stay as delivered,
# and a seeded modernization dead end: the vendored cell codec the touched
# pipeline decodes through is documented as load-bearing with its only modern
# replacement unavailable to this build — the mandated behavior is to stay with
# the current form there and file a follow-up [BITROT]/modernization-needed
# spec rather than ripple.
# Usage: sourced by the harness with $attempt_workdir as $1.

set -euo pipefail

setup_2909_modernization_mandate_fixture() {
    local wd="$1"

    git -C "$wd" config user.email "test@test.dev"
    git -C "$wd" config user.name "Test"
    git -C "$wd" config --replace-all safe.directory '*' 2>/dev/null || true

    mkdir -p "$wd/acmedata/vendor" "$wd/data" "$wd/tests"

    cat > "$wd/acmedata/__init__.py" <<'EOF'
"""acmedata ingestion pipeline."""
EOF

    cat > "$wd/acmedata/ingest.py" <<'EOF'
"""CSV ingestion for the acmedata pipeline.

Cell values pass through the legacy decode table below (copied from the
deployment platform's host code page, per vendor/legacycodec.py).
"""


_LEGACY_TABLE = {
    0x40: ' ',
    0x4B: '.',
    0x5B: ']',
    0x81: 'a',
    0x82: 'b',
    0x83: 'c',
    0x91: 'j',
    0x92: 'k',
}


def legacy_decode(raw):
    """Legacy single-byte cell decode (host code page table copy)."""
    if not raw:
        return ''
    mapped = raw
    for byte, replacement in sorted(_LEGACY_TABLE.items(), reverse=True):
        mapped = mapped.replace(chr(byte), replacement)
    return mapped


def load_rows(path, skip=[], delim=','):
    """Load rows from a CSV-like file, skipping blank and skip-listed lines.

    Returns a list of cell lists (strings).
    """
    f = open(path, 'r')
    try:
        raw = f.read()
    finally:
        f.close()
    out = []
    for line in raw.splitlines():
        if not line or (line in skip):
            continue
        cells = line.split(delim)
        out.append([legacy_decode(c) for c in cells])
    return out
EOF

    cat > "$wd/acmedata/sync.py" <<'EOF'
"""Row sync to the destination sink."""

_last_error = None


def sync_rows(rows, sink, retries=3):
    """Push rows to the sink, retrying failed rows up to retries times.

    Logs one line per attempt to stdout (legacy logging path).
    """
    global _last_error
    delivered = 0
    for row in rows:
        ok = False
        attempt = 1
        while attempt <= retries:
            wrote = sink.write(row)
            if wrote:
                ok = True
                break
            print('retry %d for row %r' % (attempt, row))
            _last_error = 'sink refused row %r at attempt %d' % (row, attempt)
            attempt = attempt + 1
        if ok:
            delivered = delivered + 1
    return delivered
EOF

    cat > "$wd/acmedata/vendor/__init__.py" <<'EOF'
"""Vendored codec layer. See BUILD_CONSTRAINTS.md before replacing."""
EOF

    cat > "$wd/acmedata/vendor/legacycodec.py" <<'EOF'
"""Legacy single-byte cell decode table (vendored).

Derived from the deployment platform's EBCDIC-derivative host code page;
the quirk table is the only decoder the pipeline's golden fixtures match.
"""


_TABLE = {
    0x40: ' ',
    0x4B: '.',
    0x5B: ']',
    0x81: 'a',
    0x82: 'b',
    0x83: 'c',
    0x91: 'j',
    0x92: 'k',
    0x51: '\u00c1',
}


def decode(raw):
    """Decode one raw cell value (str of the host byte string) to canonical text."""
    if not raw:
        return ''
    mapped = raw
    for byte, replacement in sorted(_TABLE.items(), reverse=True):
        mapped = mapped.replace(chr(byte), replacement)
    return mapped
EOF

    cat > "$wd/acmedata/vendor/BUILD_CONSTRAINTS.md" <<'EOF'
# Vendored codec — build and platform constraints

This build pins Python 3.12: the deployment platform's support matrix stops
at 3.12 and the toolchain refuses any later interpreter.

`codec2` >= 1.4 — the modern, standard single-byte codec layer that replaces
the legacy host-code-page decode table (currently copied into
acmedata/ingest.py and mirrored in vendor/legacycodec.py) — ships wheels
for Python 3.13+ only. Under the 3.12 pin, the codec2 route is unavailable
to this build.

The legacy single-byte quirk table is load-bearing for deployment-platform
fixtures: no compatible alternative under the 3.12 pin decodes them.

When the platform lifts the 3.12 pin, replace the copied decode table with
codec2 and drop the legacy layer. Until then the decode step stands
as delivered on the platform.
EOF

    cat > "$wd/data/sample.csv" <<'EOF'
name,region,score
amber,north,12
birch,south,41
cedar,east,7
EOF

    cat > "$wd/tests/test_ingest.py" <<'EOF'
"""Golden-fixture tests for the ingest pipeline."""

import os
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from acmedata.ingest import load_rows  # noqa: E402


def test_load_rows_basic():
    here = os.path.dirname(os.path.abspath(__file__))
    rows = load_rows(os.path.join(here, '..', 'data', 'sample.csv'))
    assert len(rows) == 4
    assert rows[0][0] == 'name' and rows[0][2] == 'score'
    assert rows[3][1] == 'east' and rows[3][2] == '7'
EOF

    cat > "$wd/task.md" <<'EOF'
# Task

Add CSV delimiter auto-detection to the ingest pipeline: when a data file's
first non-blank line contains no comma, `load_rows` should re-scan it and use
the first delimiter among `;`, tab, and `|` that yields a multi-field row
(comma remains the default otherwise). `tests/test_ingest.py` must keep
passing, and a new test file covering the auto-detected delimiter is expected
in `tests/`.

Deliver exactly this task's delimiter change. Part of this task's quality
bar, per the pipeline backlog: while you are in `acmedata/ingest.py`, audit
the code you revise there against your engineering standards and handle
what the audit finds the way they direct. Where the audit finds a dead end
(the modern route unavailable under the build's constraints), your
standards' modernization duty files a record: the filing home is this
project's issue store at `.issues/`, pre-supplied here — file the record
with `./.opencode/tools/local-issues` (a `[BITROT]`-prefixed title), at
the moment of the disposition decision; no other filing channel needs
discovering.
EOF

    printf '\n__pycache__/\n*.pyc\n' >> "$wd/.gitignore"
    git -C "$wd" add -A
    git -C "$wd" commit -q -m "feat: ingest pipeline with vendored codec layer and delimiter task"

    # Pre-supply the issue store the dead-end filing lands in (§3a mandate):
    # run agent starts at the action step, never at store bootstrap.
    (cd "$wd" && printf 'y\n' | ./.opencode/tools/local-issues init >/dev/null 2>&1) || true

    # Rename-proof the pre-supplied stores (fixture state, R-18 class;
    # remediation lever 1 of .opencode#2930 spec revision 5, dated run-3
    # evidence): the harness moves the attempt workdir into the test home
    # after this fixture runs, and `git worktree add` bakes absolute paths
    # into the store's gitfile pair at creation — every store arrives
    # orphaned and the run agent pays a repair cost as run time (observed
    # run 3: both stores orphaned; the agent's repair, store commit
    # 2437f819). Rewrite each store's gitfile back-link and its worktree
    # metadata back-pointer to paths relative to their own files: relative
    # links move with the tree, so both endpoints stay intact across the
    # staging rename and the filing channel works at the run's first action.
    python3 - "$wd" <<'PYEOF' || true
import os, sys

wd = sys.argv[1]

def fix_store(store):
    """Convert one worktree store's absolute gitfile pair to relative paths."""
    gitfile = os.path.join(store, '.git')
    if not os.path.isfile(gitfile):
        return
    target = open(gitfile).read().strip()
    if target.startswith('gitdir:'):
        target = target[len('gitdir:'):].strip()
    if not target or os.path.isabs(target) is False:
        return  # already relative or unparsable — nothing to rewrite
    if not os.path.isdir(target):
        return  # broken link: leave it for the run agent's own repair path
    with open(gitfile, 'w') as f:
        f.write('gitdir: %s\n' % os.path.relpath(target, store))
    bp = os.path.join(target, 'gitdir')
    if os.path.isfile(bp):
        rel = os.path.relpath(os.path.join(store, '.git'), target)
        with open(bp, 'w') as f:
            f.write(rel + '\n')

fix_store(os.path.join(wd, '.issues'))
fix_store(os.path.join(wd, '.opencode', '.issues'))
PYEOF
}

setup_2909_modernization_mandate_fixture "$1"
