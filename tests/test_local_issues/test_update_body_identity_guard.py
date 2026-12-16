# SPDX-FileCopyrightText: 2026 michael-conrad
# SPDX-License-Identifier: MIT
# Provenance: AI-generated
"""Issue 2833: body-identity guard on the update path (SC-1/SC-2/SC-10).

`cmd_update` accepted any `--body-file` replacement against an existing
record with no anchor on the record's ticket identity (R-1). The guard:

- clause (a): a replacement body against a tracker-host record whose
  stored body is non-empty, with the resulting title materially
  unchanged — no `--title` flag at all, or `--title` carrying the stored
  title (resulting-state keying, not flag-presence keying) — exits
  non-zero naming `--migrate-content`, the record untouched;
- `--migrate-content` lets the gated replacement complete; the
  pre-replacement body stays retrievable from the store branch's own
  commit history (SC-2);
- clause (b): a title delta whose resulting title class marker diverges
  from the supplied body's class marker (tweaked-title foreign body) is
  rejected without the flag; a consistent-marker conversion shape
  completes ungated (SC-10);
- marker-free title or body markers leave clause (b) untriggered.
- preserved flows on tracker-host records (R-4): non-tracker-host stores
  keep trunk-tip behavior; field-only updates, no-op re-supplies, and
  first body writes to empty-body records are ungated.

Runs against an isolated sandbox issues worktree with the sandbox origin
set to a github.com-class URL (the locally-derived tracker-host
predicate — the URL is parsed, never contacted), so the tests reach the
guarded code path.

Tier: regression (test-discipline card, mark-on-creation; rides the
default gate).

"""

import shutil
import subprocess
from pathlib import Path

import pytest
import yaml

TOOL_NAME = "local-issues"

GITMODULES = (
    '[submodule ".opencode"]\n'
    "\tpath = .opencode\n"
    "\turl = https://github.com/michael-conrad/.opencode.git\n"
)
TMP_DIR = Path(__file__).resolve().parents[3] / "tmp" / "issue-2833" / "test-sandboxes"


def _real_tool() -> Path:
    base = Path(__file__).resolve()
    while base.name != ".opencode":
        if base.parent == base:
            raise RuntimeError("Could not find .opencode/ directory")
        base = base.parent
    return base / "tools" / TOOL_NAME


REAL_TOOL = _real_tool()


def _write_fake_worktree_gitlink(issues_dir: Path) -> None:
    """Mark .issues/ as an active worktree so bootstrap machinery skips."""
    (issues_dir / ".git").write_text(
        "gitdir: /nonexistent/issues-worktree/.git/worktrees/-issues\n",
        encoding="utf-8",
    )


@pytest.fixture
def sandbox() -> Path:
    base = TMP_DIR / "run-body-identity-guard"
    if base.exists():
        shutil.rmtree(base)
    return _make_sandbox(base)


@pytest.fixture
def hostless_sandbox() -> Path:
    base = TMP_DIR / "run-body-identity-guard-hostless"
    if base.exists():
        shutil.rmtree(base)
    return _make_sandbox(base, tracker_host=False)


def _run_tool(sandbox: Path, *cli_args: str) -> subprocess.CompletedProcess:
    tool = sandbox / ".opencode" / "tools" / TOOL_NAME
    return subprocess.run(
        ["uv", "run", "--script", str(tool), *cli_args],
        cwd=sandbox,
        capture_output=True,
        text=True,
        timeout=120,
        check=False,
    )


def _make_sandbox(base: Path, tracker_host: bool = True) -> Path:
    """Real-worktree sandbox + github.com-class origin (parsed, never contacted)."""
    root = base / "opencode-config"
    tools_dir = root / ".opencode" / "tools"
    root_issues = root / ".issues"
    tools_dir.mkdir(parents=True)
    root_issues.mkdir(parents=True)
    shutil.copy2(REAL_TOOL, tools_dir / TOOL_NAME)
    (root / ".gitmodules").write_text(GITMODULES, encoding="utf-8")
    # A genuine linked worktree of an issues-data repo so auto-commit is
    # observable in the store's git log (SC-2). No origin on the store:
    # push is skipped. The store is bare so the branch is not held by a
    # main checkout.
    store = base / "store.git"
    subprocess.run(["git", "init", "-q", "--bare", str(store)], check=True)
    subprocess.run(
        ["git", "-C", str(store), "config", "user.email", "test@example.com"],
        check=True,
    )
    subprocess.run(["git", "-C", str(store), "config", "user.name", "test"], check=True)
    seed = base / "seed-repo"
    subprocess.run(["git", "init", "-q", "-b", "issues-data", str(seed)], check=True)
    subprocess.run(
        ["git", "-C", str(seed), "config", "user.email", "test@example.com"], check=True
    )
    subprocess.run(["git", "-C", str(seed), "config", "user.name", "test"], check=True)
    (seed / ".gitkeep").write_text("", encoding="utf-8")
    subprocess.run(["git", "-C", str(seed), "add", ".gitkeep"], check=True)
    subprocess.run(["git", "-C", str(seed), "commit", "-q", "-m", "init"], check=True)
    subprocess.run(
        ["git", "-C", str(seed), "push", "-q", str(store), "issues-data"], check=True
    )
    shutil.rmtree(seed)
    subprocess.run(
        ["git", "-C", str(store), "worktree", "add", "-q", str(root_issues), "issues-data"],
        check=True,
    )
    subprocess.run(["git", "init", "-q", str(root)], check=True)
    subprocess.run(
        ["git", "-C", str(root), "config", "user.email", "test@example.com"], check=True
    )
    subprocess.run(["git", "-C", str(root), "config", "user.name", "test"], check=True)
    if tracker_host:
        subprocess.run(
            [
                "git", "-C", str(root), "remote", "add", "origin",
                "https://github.com/michael-conrad/opencode-config.git",
            ],
            check=True,
        )
    return root


def _create_record(sandbox: Path, number: str, title: str) -> None:
    result = _run_tool(
        sandbox, "create", "--number", number, "--title", title
    )
    assert result.returncode == 0, (
        f"sandbox create failed unexpectedly; stderr: {result.stderr!r}"
    )


def _update_body(sandbox: Path, number: str, body: str) -> None:
    body_file = TMP_DIR / f"seed-body-{abs(hash(body))}.md"
    body_file.write_text(body, encoding="utf-8")
    result = _run_tool(
        sandbox, "update", "--number", number, "--body-file", str(body_file)
    )
    assert result.returncode == 0, (
        f"sandbox body seed failed unexpectedly; stderr: {result.stderr!r}"
    )


def _load_yaml(path: Path) -> dict:
    return yaml.safe_load(path.read_text(encoding="utf-8"))


def _store_commit_count(sandbox: Path) -> int:
    log = subprocess.run(
        ["git", "-C", str(sandbox / ".issues"), "rev-list", "--count", "HEAD"],
        capture_output=True, text=True, check=True,
    )
    return int(log.stdout.strip())


FOREIGN_BODY = "a foreign document with entirely different content\n"


# --- I-3 / SC-10 (R-1 clause b): title-delta marker divergence ---


def test_sc10_title_delta_divergent_markers_rejected(sandbox: Path) -> None:
    _create_record(sandbox, "opencode-config#1", "[BUG] something broken")
    _update_body(sandbox, "opencode-config#1", "original triage body text\n")
    path = sandbox / ".issues" / "1" / "issue.yaml"
    before = _load_yaml(path)

    foreign = TMP_DIR / "foreign-spec-body.md"
    foreign.write_text("# [SPEC] an entirely different spec\n\nbody text\n", encoding="utf-8")
    result = _run_tool(
        sandbox,
        "update",
        "--number", "opencode-config#1",
        "--title", "[PLAN] renamed ticket",
        "--body-file", str(foreign),
    )

    assert result.returncode != 0, (
        f"tweaked-title foreign body must exit non-zero; stdout: {result.stdout!r}"
    )
    assert "--migrate-content" in result.stderr, result.stderr
    after = _load_yaml(path)
    assert after["body"] == before["body"], "body changed on rejection"
    assert after["title"] == before["title"], "title changed on rejection"


def test_sc10_consistent_marker_conversion_ungated(sandbox: Path) -> None:
    _create_record(sandbox, "opencode-config#1", "[BUG] something broken")
    _update_body(sandbox, "opencode-config#1", "original triage body text\n")
    path = sandbox / ".issues" / "1" / "issue.yaml"
    before = _load_yaml(path)
    assert before["title"] == "[BUG] something broken"

    converted = TMP_DIR / "converted-spec-body.md"
    converted.write_text("# [SPEC] the converted spec\n\nbody text\n", encoding="utf-8")
    result = _run_tool(
        sandbox,
        "update",
        "--number", "opencode-config#1",
        "--title", "[SPEC] the converted spec",
        "--body-file", str(converted),
    )

    assert result.returncode == 0, (
        f"consistent-marker conversion must complete without the flag; stderr: {result.stderr!r}"
    )
    assert "updated: true" in result.stdout, result.stdout
    after = _load_yaml(path)
    assert after["body"] == converted.read_text(encoding="utf-8")
    assert after["title"] == "[SPEC] the converted spec"


def test_sc10_marker_free_body_leaves_clause_b_untriggered(sandbox: Path) -> None:
    _create_record(sandbox, "opencode-config#1", "[BUG] something broken")
    _update_body(sandbox, "opencode-config#1", "original triage body text\n")

    retitled = TMP_DIR / "retitled-body.md"
    retitled.write_text("summary of the retitle, no document class\n", encoding="utf-8")
    result = _run_tool(
        sandbox,
        "update",
        "--number", "opencode-config#1",
        "--title", "[PLAN] renamed ticket",
        "--body-file", str(retitled),
    )

    assert result.returncode == 0, (
        f"marker-free body must leave the marker clause untriggered; stderr: {result.stderr!r}"
    )
    assert "updated: true" in result.stdout, result.stdout


# --- I-2 / SC-2 (R-1 flag branch): --migrate-content completes the gate ---


def test_sc2_migrate_content_completes_and_preserves_history(sandbox: Path) -> None:
    _create_record(sandbox, "opencode-config#1", "target issue")
    _update_body(sandbox, "opencode-config#1", "original body text\n")
    path = sandbox / ".issues" / "1" / "issue.yaml"
    before = _load_yaml(path)
    assert _store_commit_count(sandbox) >= 1

    foreign = TMP_DIR / "foreign-body-migrate.md"
    foreign.write_text(FOREIGN_BODY, encoding="utf-8")
    result = _run_tool(
        sandbox,
        "update",
        "--number", "opencode-config#1",
        "--body-file", str(foreign),
        "--migrate-content",
    )

    assert result.returncode == 0, (
        f"--migrate-content must complete the gated replacement; stderr: {result.stderr!r}"
    )
    assert "updated: true" in result.stdout, result.stdout
    after = _load_yaml(path)
    assert after["body"] == FOREIGN_BODY, after["body"]
    # SC-2: the pre-replacement body is retrievable from the store branch's
    # own commit history — every mutation auto-commits.
    history = subprocess.run(
        ["git", "-C", str(sandbox / ".issues"), "log", "--format=%H", "-n", "3"],
        capture_output=True, text=True, check=True,
    ).stdout.split()
    found = False
    for sha in history:
        blob = subprocess.run(
            ["git", "-C", str(sandbox / ".issues"), "show", f"{sha}:1/issue.yaml"],
            capture_output=True, text=True, check=False,
        )
        if blob.returncode == 0 and yaml.safe_load(blob.stdout)["body"] == before["body"]:
            found = True
            break
    assert found, "pre-replacement body not retrievable from store history"


# --- I-1 / SC-1 (R-1 clause a): silent replacement with unchanged title ---


def test_sc1_no_title_flag_foreign_body_rejected(sandbox: Path) -> None:
    _create_record(sandbox, "opencode-config#1", "target issue")
    _update_body(sandbox, "opencode-config#1", "original body text\n")
    path = sandbox / ".issues" / "1" / "issue.yaml"
    before = _load_yaml(path)
    assert before["body"] and before["body"] != FOREIGN_BODY

    foreign = TMP_DIR / "foreign-body.md"
    foreign.write_text(FOREIGN_BODY, encoding="utf-8")
    result = _run_tool(
        sandbox, "update", "--number", "opencode-config#1", "--body-file", str(foreign)
    )

    assert result.returncode != 0, (
        f"silent repurposing must exit non-zero; stdout: {result.stdout!r}"
    )
    assert "--migrate-content" in result.stderr, result.stderr
    after = _load_yaml(path)
    assert after["body"] == before["body"], "record body changed on rejection"
    assert after["title"] == before["title"]


def test_sc1_title_flag_carrying_stored_title_rejected(sandbox: Path) -> None:
    _create_record(sandbox, "opencode-config#1", "target issue")
    _update_body(sandbox, "opencode-config#1", "original body text\n")
    path = sandbox / ".issues" / "1" / "issue.yaml"
    before = _load_yaml(path)

    foreign = TMP_DIR / "foreign-body-2.md"
    foreign.write_text(FOREIGN_BODY, encoding="utf-8")
    result = _run_tool(
        sandbox,
        "update",
        "--number", "opencode-config#1",
        "--title", "target issue",
        "--body-file", str(foreign),
    )

    assert result.returncode != 0, (
        "same-titled replacement must exit non-zero (resulting-state keying, "
        f"not flag-presence); stdout: {result.stdout!r}"
    )
    assert "--migrate-content" in result.stderr, result.stderr
    after = _load_yaml(path)
    assert after["body"] == before["body"], "record body changed on rejection"


def test_non_tracker_host_sandbox_keeps_trunk_tip_behavior(hostless_sandbox: Path) -> None:
    sandbox = hostless_sandbox
    _create_record(sandbox, "opencode-config#1", "target issue")
    _update_body(sandbox, "opencode-config#1", "original body text\n")
    path = sandbox / ".issues" / "1" / "issue.yaml"
    before = _load_yaml(path)

    foreign = TMP_DIR / "foreign-body-3.md"
    foreign.write_text(FOREIGN_BODY, encoding="utf-8")
    result = _run_tool(
        sandbox, "update", "--number", "opencode-config#1", "--body-file", str(foreign)
    )

    assert result.returncode == 0, result.stderr
    assert "updated: true" in result.stdout, result.stdout
    after = _load_yaml(path)
    assert after["body"] == FOREIGN_BODY, after["body"]
