# SPDX-FileCopyrightText: 2026 michael-conrad
# SPDX-License-Identifier: MIT
# Provenance: AI-generated
"""Behavioral matrix for the `sync-remote-body` verb (.opencode#2874 SC-6).

Covers the criterion set from the #2874 spec:

- A record with a summary-extractable spec and a remote identity has its
  ``{N}/remote.md`` populated from ``{N}/spec.md`` and the emitted mirror
  closes with the mandated artifacts blockquote + AI-facing pointer line
  composed from the record's artifacts URL.
- Re-invocation with unchanged input is idempotent (no diff).
- A record whose spec carries no summary-extractable material fails
  honestly (nonzero exit, error text) and writes nothing.
- A record without a remote body (no ``remote_url`` identity) materializes
  no mirror file, exiting 0 with an explanatory line.

Runs the tool CLI inside an isolated sandbox repo with an origin set and a
fixture store, mirroring the #2623 matrix's harness.

"""

import shutil
import subprocess
from pathlib import Path

import pytest

TOOL_NAME = "local-issues"

BLOCKQUOTE = "> Full spec and plan artifacts:"
POINTER = "> Artifacts pointer (AI-facing, branch-relative): `7/` on the `issues-data` branch."


def _find_project_root() -> Path:
    path = Path(__file__).resolve()
    while path.name != ".opencode":
        if path.parent == path:
            raise RuntimeError("Could not find .opencode/ directory")
        path = path.parent
    return path.parent


PROJECT_ROOT = _find_project_root()
REAL_TOOL = PROJECT_ROOT / ".opencode" / "tools" / TOOL_NAME
TMP_DIR = PROJECT_ROOT / "tmp" / "issue-2874" / "test-sandboxes"


def _git(*args: str, cwd: Path) -> None:
    return subprocess.run(
        ["git", *args],
        cwd=cwd,
        capture_output=True,
        text=True,
        timeout=30,
        check=False,
    )


@pytest.fixture
def sandbox() -> tuple[Path, Path]:
    """Sandbox repo 'repo' with a tool copy and a fixture store."""
    base = TMP_DIR / "run-2874"
    if base.exists():
        shutil.rmtree(base)
    root = base / "workspace"
    repo = root / "repo"
    tools_dir = root / ".opencode" / "tools"
    tools_dir.mkdir(parents=True)
    repo.mkdir(parents=True)
    shutil.copy2(REAL_TOOL, tools_dir / TOOL_NAME)
    tool_copy = tools_dir / TOOL_NAME
    tool_copy.chmod(0o755)
    _git("init", "-q", cwd=repo)

    # Standing mutation contract: the store mutates through an issues-data
    # worktree, whose branch must exist on origin — provide a local bare
    # remote seeded with that branch.
    origin = base / "origin.git"
    origin.mkdir()
    _git("init", "-q", "--bare", cwd=origin)
    seed = base / "seed"
    seed.mkdir()
    _git("init", "-q", "-b", "issues-data", cwd=seed)
    (seed / "7").mkdir(parents=True)
    (seed / "7" / "issue.yaml").write_text(
        "title: 'Fixture fix'\n"
        "status: open\n"
        "body: ''\n"
        "created_at: '2026-12-21T00:00:00+00:00'\n"
        "updated_at: '2026-12-21T00:00:00+00:00'\n"
        "remote_url: https://github.com/octocat/repo/issues/7\n"
    )
    (seed / "7" / "spec.md").write_text("")
    _git("add", "-A", cwd=seed)
    _git("-c", "user.email=t@e.st", "-c", "user.name=t", "commit", "-q", "-m", "seed", cwd=seed)
    _git("push", "-q", str(origin), "issues-data:issues-data", cwd=seed)
    shutil.rmtree(seed)

    record = repo / ".issues" / "7"
    _git("remote", "add", "origin", str(origin), cwd=repo)
    # Establish the issues-data worktree (the tool's first-mutation pattern)
    # so per-test writes land inside the mounted store.
    prime = _run(root, "sync-remote-body", "--number", "workspace#7")
    assert (repo / ".issues" / "7" / "issue.yaml").is_file(), prime.stderr
    return root, repo


def _run(root: Path, *args: str):
    return subprocess.run(
        [
            "uv",
            "run",
            "--script",
            str(root / ".opencode" / "tools" / TOOL_NAME),
            *args,
        ],
        cwd=root / "repo",
        capture_output=True,
        text=True,
        timeout=60,
        check=False,
    )


def _spec_with_summary() -> str:
    return """# [SPEC] Fixture fix

## 1. Intent and Executive Summary

**Problem Statement** The fixture is broken and the break matters because
consumers depend on it working.

**Root Cause / Motivation** A regression in the fixture assembly path.

**Approach Chosen** Fix the assembly and add a regression check.

**Alternatives Considered & Why Discarded**
(a) Leave it — discarded: consumers break.

**Key Design Decisions**
(1) Fix in place.

**User Intent / Original Prompt** (verbatim)
- "fix the fixture"

## 2. Not Included

Nothing is explicitly excluded.

## 3. Requirements

- **R-1** (SHALL) The fixture assembles successfully.
"""


# --- SC-6: population + blockquote/pointer compose ---


def test_populates_mirror_from_spec(sandbox):
    root, repo = sandbox
    (repo / ".issues" / "7" / "spec.md").write_text(_spec_with_summary())
    result = _run(root, "sync-remote-body", "--number", "workspace#7")
    assert result.returncode == 0, result.stderr
    mirror = repo / ".issues" / "7" / "remote.md"
    assert mirror.is_file(), "mirror not written"
    content = mirror.read_text()
    assert "Problem Statement" in content
    assert "Fix the assembly" in content
    assert f"{BLOCKQUOTE} https://github.com/octocat/repo/tree/issues-data/7/" in content
    assert POINTER in content


def test_idempotent_on_reinvocation(sandbox):
    root, repo = sandbox
    (repo / ".issues" / "7" / "spec.md").write_text(_spec_with_summary())
    first = _run(root, "sync-remote-body", "--number", "workspace#7")
    assert first.returncode == 0, first.stderr
    mirror = repo / ".issues" / "7" / "remote.md"
    sha_first = mirror.read_bytes()
    second = _run(root, "sync-remote-body", "--number", "workspace#7")
    assert second.returncode == 0, second.stderr
    assert mirror.read_bytes() == sha_first


# --- SC-6: no summary-extractable material → honest failure, no write ---


def test_contentless_spec_fails_honestly_writes_nothing(sandbox):
    root, repo = sandbox
    (repo / ".issues" / "7" / "spec.md").write_text("")
    result = _run(root, "sync-remote-body", "--number", "workspace#7")
    assert result.returncode != 0
    assert "sync-remote-body" in (result.stdout + result.stderr)
    assert not (repo / ".issues" / "7" / "remote.md").exists()


# --- SC-6: record without a remote body → no mirror materialized ---


def test_bodyless_record_materializes_no_mirror(sandbox):
    root, repo = sandbox
    record = repo / ".issues" / "7"
    (record / "issue.yaml").write_text(
        "title: 'Fixture fix local'\n"
        "status: open\n"
        "body: ''\n"
        "created_at: '2026-12-21T00:00:00+00:00'\n"
        "updated_at: '2026-12-21T00:00:00+00:00'\n"
    )
    (record / "spec.md").write_text(_spec_with_summary())
    result = _run(root, "sync-remote-body", "--number", "workspace#7")
    assert result.returncode == 0, result.stderr
    assert not (record / "remote.md").exists()
    assert "remote body" in (result.stdout + result.stderr).lower()


# --- Revision 2 RED (behavioral-run findings): mandate-section composition
# --- and credential-free artifact URLs (.opencode#2874 R-2) ---


def _spec_intent_only_preamble() -> str:
    """A spec whose §1 carries only intent preamble — the mandate content
    lives in the record's own Problem/Scope/Requirements/Impact sections
    (the attempt-2 run's ticket-#12 shape)."""
    return """# [SPEC] Fixture fix

## 1. Intent and Executive Summary

**Problem Statement** This preamble slice says almost nothing on its own.

## Problem

The fixture is broken and the break matters because consumers depend on it working.

## Scope

Fix the assembly path and add a regression check.

## Requirements

- **R-1** (SHALL) The fixture assembles successfully without the legacy path.

## Impact

Consumers of the assembly path; low blast radius.

## Out of scope

Rewriting the assembler.
"""


def test_mandate_sections_extracted_not_section1_slice(sandbox):
    """RED (Defect A): the mirror must carry the spec's own mandate sections
    (Problem/Scope/Requirements/Impact/Out of scope) even when its §1 is only
    a short intent preamble — the §1-slice shape under-produced the
    remote-body mandate's Universal minimum in behavioral attempt 2."""
    root, repo = sandbox
    (repo / ".issues" / "7" / "spec.md").write_text(_spec_intent_only_preamble())
    result = _run(root, "sync-remote-body", "--number", "workspace#7")
    assert result.returncode == 0, result.stderr
    mirror = repo / ".issues" / "7" / "remote.md"
    assert mirror.is_file(), "mirror not written"
    content = mirror.read_text()
    assert "## Problem" in content, "Problem heading absent from the mirror"
    assert "consumers depend on it working" in content
    assert "## Scope" in content, "Scope heading absent from the mirror"
    assert "## Requirements" in content, "Requirements heading absent from the mirror"
    assert "R-1" in content
    assert "## Impact" in content
    assert "## Out of scope" in content
    # the §1 slice must not exclude the later sections: the intent preamble
    # material may open the mirror, but the full mandate set follows it
    assert content.index("## Problem") < content.index("## Requirements")


def test_credentials_stripped_from_artifacts_url(sandbox):
    """RED (Defect B): a record whose remote_url carries embedded userinfo
    (https://user:token@host/…) must yield a credential-free blockquote URL —
    published bodies never carry embedded git credentials (attempt 1 and 2
    runs both evidenced the leak)."""
    root, repo = sandbox
    record = repo / ".issues" / "7"
    yaml = (record / "issue.yaml").read_text()
    yaml = yaml.replace(
        "remote_url: https://github.com/octocat/repo/issues/7",
        "remote_url: https://root:tokensecret@github.com/octocat/repo/issues/7",
    )
    (record / "issue.yaml").write_text(yaml)
    (record / "spec.md").write_text(_spec_with_summary())
    result = _run(root, "sync-remote-body", "--number", "workspace#7")
    assert result.returncode == 0, result.stderr
    content = (record / "remote.md")
    mirror = repo / ".issues" / "7" / "remote.md"
    assert mirror.is_file(), "mirror not written"
    body = mirror.read_text()
    assert "tokensecret" not in body, "credential leaked into the mirror"
    assert "root:" not in body, "userinfo persisted in the blockquote URL"
    assert f"{BLOCKQUOTE} https://github.com/octocat/repo/tree/issues-data/7/" in body
    assert "tokensecret" not in (result.stdout + result.stderr)


def test_numbered_spec_headings_compose_mandate_sections(sandbox):
    """RED (attempt-3 finding): deck-format specs number their sections
    (`## 3. Requirements`, `## 4. Success criteria`); the mandate matcher
    must resolve the numbered forms — a spec carrying only numbered
    mandate sections must still yield all of them in the mirror."""
    root, repo = sandbox
    (repo / ".issues" / "7" / "spec.md").write_text(
        """# [SPEC] Fixture fix

## 1. Intent and Executive Summary

**Problem Statement** Preamble only.

## 2. Not Included

Nothing excluded here.

## 3. Requirements

- **R-1** (SHALL) The fixture assembles successfully.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|---|---|---|---|
| SC-1 | assembles | structural | build log |

## 5. Impact and consumers

Consumers of the assembly path.

## Out of scope

Rewriting the assembler.
"""
    )
    result = _run(root, "sync-remote-body", "--number", "workspace#7")
    assert result.returncode == 0, result.stderr
    mirror = repo / ".issues" / "7" / "remote.md"
    assert mirror.is_file(), "mirror not written"
    content = mirror.read_text()
    assert "## 3. Requirements" in content, "numbered Requirements absent"
    assert "## 4. Success criteria" in content, "numbered Success criteria absent"
    assert "R-1" in content
    assert "Consumers of the assembly path" in content, "Impact section body absent"


def test_numbered_scope_and_impact_slots_compose_from_not_included_and_cost_frame(sandbox):
    """RED (.opencode#2880): a numbered-vocabulary spec carries its
    Scope-slot content as `## 2. Not Included` and its Impact-slot content
    as `## 8. Cost Frame` (the spec structure standard's own heading
    vocabulary); the mandate matcher must compose both into the mirror —
    a three-section mirror (preamble, Requirements, Success criteria)
    drops the Universal-minimum Scope and Impact sections."""
    root, repo = sandbox
    (repo / ".issues" / "7" / "spec.md").write_text(
        """# [SPEC] Fixture fix

## 1. Intent and Executive Summary

**Problem Statement** The fixture is broken and the break matters because
consumers depend on it working.

## 2. Not Included

Rewriting the assembler is not part of this change.

## 3. Requirements

- **R-1** (SHALL) The fixture assembles successfully.

## 4. Success criteria

| ID | Criterion | Class | Instrument |
|---|---|---|---|
| SC-1 | assembles | structural | build log |

## 8. Cost Frame

Running the SC-1 check costs one build; skipping it risks shipping the broken
assembly.
"""
    )
    result = _run(root, "sync-remote-body", "--number", "workspace#7")
    assert result.returncode == 0, result.stderr
    mirror = repo / ".issues" / "7" / "remote.md"
    assert mirror.is_file(), "mirror not written"
    content = mirror.read_text()
    assert "## 2. Not Included" in content, (
        "Scope-slot section (Not Included) absent from the mirror"
    )
    assert "## 8. Cost Frame" in content, (
        "Impact-slot section (Cost Frame) absent from the mirror"
    )
    # mandate order: preamble < Scope slot < Requirements < Impact slot
    assert (
        content.index("## 1. Intent and Executive Summary")
        < content.index("## 2. Not Included")
        < content.index("## 3. Requirements")
        < content.index("## 8. Cost Frame")
    ), "Scope/Impact slots not composed in the mandate's order"


def test_duplicate_scope_slot_composes_once(sandbox):
    """(.opencode#2880 R-3/SC-2): a spec carrying both `Out of scope` and
    `Not Included` composes exactly one Scope-slot section — the first in
    the mandate's document order — never two Scope sections."""
    root, repo = sandbox
    (repo / ".issues" / "7" / "spec.md").write_text(
        """# [SPEC] Fixture fix

## 1. Intent and Executive Summary

**Problem Statement** The fixture is broken.

## Out of scope

First-in-document: rewriting the assembler.

## 2. Not Included

Nothing is explicitly excluded.

## 3. Requirements

- **R-1** (SHALL) The fixture assembles successfully.
"""
    )
    result = _run(root, "sync-remote-body", "--number", "workspace#7")
    assert result.returncode == 0, result.stderr
    content = (repo / ".issues" / "7" / "remote.md").read_text()
    scope_slot = [
        heading
        for heading in ("## Out of scope", "## 2. Not Included")
        if heading in content
    ]
    assert len(scope_slot) == 1, (
        f"exactly one Scope-slot section expected, got {scope_slot}"
    )
    assert "## Out of scope" in content, (
        "first-in-document Scope-slot section not the composed one"
    )
    # no duplicated section blocks: the Out of scope section must not be
    # re-emitted by the later out-of-scope slot match
    assert content.count("## Out of scope") == 1, (
        "Scope-slot section composed more than once"
    )
    assert content.count("rewriting the assembler") == 1, (
        "Scope-slot content duplicated in the mirror"
    )


def test_credential_free_base_over_https_origin_with_userinfo(sandbox):
    """RED (attempt-3 finding): the origin fallback path must strip embedded
    userinfo too — a repo whose https origin URL carries `user:token@` (the
    harness-wired form) yields a credential-free browser base."""
    root, repo = sandbox
    cred_origin = "https://root:harnesssecret@localhost:32789/git/root/test-repo.git"
    _git("remote", "set-url", "origin", cred_origin, cwd=repo)
    record = repo / ".issues" / "7"
    yaml = (record / "issue.yaml").read_text()
    # remote_url without the /issues/N tail — the record-metadata regex
    # declines and the origin fallback composes the base.
    yaml = yaml.replace(
        "remote_url: https://github.com/octocat/repo/issues/7",
        "remote_url: http://localhost:32789/git/root/test-repo",
    )
    (record / "issue.yaml").write_text(yaml)
    (record / "spec.md").write_text(_spec_with_summary())
    result = _run(root, "sync-remote-body", "--number", "workspace#7")
    assert result.returncode == 0, result.stderr
    mirror = repo / ".issues" / "7" / "remote.md"
    assert mirror.is_file(), "mirror not written"
    body = mirror.read_text()
    assert "harnesssecret" not in body, "credential leaked via the origin fallback"
    assert "root:" not in body, "userinfo persisted in the fallback-composed URL"
