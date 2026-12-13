# SPDX-FileCopyrightText: 2026 michael-conrad
# SPDX-License-Identifier: MIT
# Provenance: AI-generated
"""Issue 2828: `update --body-file` must be loud.

`cmd_update` guarded body-file application on the file's *content*
(`if args.body_file:` then `if body:`), making a zero-byte body file and a
nonexistent body-file path behave identically to an absent flag: the record
is untouched, the command exits 0, and it prints `updated: true`. The honest
report contract (spec for issue 2828):

- an existing zero-byte body file applies as an empty body, with
  `updated: true` (converted-record convention: empty bodies must be
  settable);
- a nonexistent body-file path exits non-zero naming the path, with the
  record untouched;
- `updated` truthfully reflects whether the invocation mutated the record —
  `updated: false` on a well-formed no-op;
- value-aware no-op detection: re-applying a current value (any flag field
  or the current body) mutates nothing;
- mutating behavior and auto-commit are preserved.

Runs against an isolated sandbox issues worktree, never the live worktree.

"""

import shutil
import subprocess
from pathlib import Path

import pytest

TOOL_NAME = "local-issues"

GITMODULES = (
    '[submodule ".opencode"]\n'
    "\tpath = .opencode\n"
    "\turl = https://example.invalid/michael-conrad/.opencode.git\n"
)
TMP_DIR = Path(__file__).resolve().parents[3] / "tmp" / "issue-2828" / "test-sandboxes"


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
    base = TMP_DIR / "run-body-file-loudness"
    if base.exists():
        shutil.rmtree(base)
    return _make_sandbox(base, real_worktree=False)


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


def _make_sandbox(base: Path, real_worktree: bool) -> Path:
    root = base / "opencode-config"
    tools_dir = root / ".opencode" / "tools"
    root_issues = root / ".issues"
    child_issues = root / ".opencode" / ".issues"
    tools_dir.mkdir(parents=True)
    root_issues.mkdir(parents=True)
    child_issues.mkdir(parents=True)
    shutil.copy2(REAL_TOOL, tools_dir / TOOL_NAME)
    (root / ".gitmodules").write_text(GITMODULES, encoding="utf-8")
    if real_worktree:
        # A genuine linked worktree of an issues-data repo so auto-commit is
        # observable in the store's git log (SC-4). No origin: push is skipped.
        # The store is bare so the branch is not held by a main checkout.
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
    else:
        _write_fake_worktree_gitlink(root_issues)
        _write_fake_worktree_gitlink(child_issues)
    subprocess.run(["git", "init", "-q", str(root)], check=True)
    return root


def _make_issue_with_body(sandbox: Path, body: str) -> Path:
    result = _run_tool(
        sandbox,
        "create",
        "--number",
        "opencode-config#1",
        "--title",
        "target issue",
    )
    assert result.returncode == 0, (
        f"sandbox create failed unexpectedly; stderr: {result.stderr!r}"
    )
    body_file = TMP_DIR / "seed-body.md"
    body_file.write_text(body, encoding="utf-8")
    result = _run_tool(
        sandbox, "update", "--number", "opencode-config#1", "--body-file", str(body_file)
    )
    assert result.returncode == 0, (
        f"sandbox body seed failed unexpectedly; stderr: {result.stderr!r}"
    )
    return sandbox / ".issues" / "1" / "issue.yaml"


def _load_yaml(path: Path) -> dict:
    import sys

    sys.path.insert(0, str(path.parent))
    try:
        import yaml

        return yaml.safe_load(path.read_text(encoding="utf-8"))
    finally:
        sys.path.pop(0)


# --- Item 1 / SC-1 (R-1): an existing zero-byte body file applies as empty ---


def test_sc1_empty_body_file_applies_as_empty_body(sandbox: Path) -> None:
    path = _make_issue_with_body(sandbox, "original body")
    before = _load_yaml(path)
    assert before["body"] == "original body\n" or before["body"] == "original body"

    empty_file = TMP_DIR / "empty-body.md"
    empty_file.write_bytes(b"")
    import time

    time.sleep(1.2)  # updated_at has second granularity; guarantee an advance

    result = _run_tool(sandbox, "update", "--number", "opencode-config#1", "--body-file", str(empty_file))
    assert result.returncode == 0, result.stderr
    assert "updated: true" in result.stdout, result.stdout

    after = _load_yaml(path)
    assert after["body"] == "", f"body not emptied: {after['body']!r}"
    assert after["updated_at"] != before["updated_at"], "updated_at did not advance"


# --- Item 2 / SC-2 (R-2): a nonexistent body-file path fails loudly ---


def test_sc2_missing_body_file_path_fails_looking_record_unchanged(sandbox: Path) -> None:
    path = _make_issue_with_body(sandbox, "original body")
    before = path.read_bytes()

    missing = str(TMP_DIR / "no-such-body-file.md")
    result = _run_tool(
        sandbox, "update", "--number", "opencode-config#1", "--body-file", missing
    )

    assert result.returncode != 0, result.stdout
    assert missing in result.stderr, result.stderr
    assert path.read_bytes() == before, "record was modified on a missing body file"


# --- Item 3 / SC-3, SC-5 (R-3, R-5): honest `updated` report, no-op detection ---


def _assert_yaml_boolean(sandbox: Path, result: subprocess.CompletedProcess) -> bool:
    """The `updated` line must parse as a YAML boolean, not a truthy string."""
    import sys

    sys.path.insert(0, str(sandbox / ".opencode" / "tools"))
    try:
        import yaml
    finally:
        sys.path.pop(0)
    parsed = yaml.safe_load(result.stdout)
    assert isinstance(parsed["updated"], bool), (
        f"updated is not a YAML boolean: {result.stdout!r}"
    )
    return parsed["updated"]


def test_sc3_noop_update_reports_updated_false(sandbox: Path) -> None:
    _make_issue_with_body(sandbox, "original body")
    path = sandbox / ".issues" / "1" / "issue.yaml"
    before = path.read_bytes()

    result = _run_tool(
        sandbox,
        "update",
        "--number",
        "opencode-config#1",
        "--title",
        "target issue",
    )

    assert result.returncode == 0, result.stderr
    assert _assert_yaml_boolean(sandbox, result) is False, result.stdout
    assert "updated: false" in result.stdout, result.stdout
    assert path.read_bytes() == before, "no-op update modified issue.yaml"


def _updated_flag(sandbox: Path, *flags: str) -> bool:
    result = _run_tool(sandbox, "update", "--number", "opencode-config#1", *flags)
    assert result.returncode == 0, result.stderr
    return _assert_yaml_boolean(sandbox, result)


def test_sc5_sweep_no_flag_value_both_declines_and_reports_success(
    sandbox: Path,
) -> None:
    """Re-applying a current value mutates nothing; new values mutate."""
    _make_issue_with_body(sandbox, "original body")
    body_file = TMP_DIR / "sweep-body.md"

    # Declining cases: re-setting the current value of every present field.
    assert _updated_flag(sandbox, "--title", "target issue") is False
    assert _updated_flag(sandbox, "--status", "open") is False
    assert _updated_flag(sandbox, "--labels", "needs-approval") is False
    body_file.write_text("original body", encoding="utf-8")
    assert _updated_flag(sandbox, "--body-file", str(body_file)) is False
    # No flags at all: well-formed no-op.
    assert _updated_flag(sandbox) is False

    # Mutating cases: values that actually differ, for each accepted flag.
    assert _updated_flag(sandbox, "--title", "new title") is True
    assert _updated_flag(sandbox, "--status", "closed") is True
    assert _updated_flag(sandbox, "--labels", "triaged") is True
    assert _updated_flag(sandbox, "--phase", "implement") is True
    assert _updated_flag(sandbox, "--github", "https://example.invalid/x/y/issues/1") is True
    assert _updated_flag(sandbox, "--remote-url", "https://example.invalid/x/y.git") is True
    body_file.write_text("changed body", encoding="utf-8")
    assert _updated_flag(sandbox, "--body-file", str(body_file)) is True


# --- Item 4 / SC-4 (R-4), SC-6: mutating behavior, auto-commit, read path ---


@pytest.fixture
def worktree_sandbox() -> Path:
    base = TMP_DIR / "run-body-file-worktree"
    if base.exists():
        shutil.rmtree(base)
    return _make_sandbox(base, real_worktree=True)


def _git(storage_dir: Path, *args: str) -> str:
    result = subprocess.run(
        ["git", "-C", str(storage_dir), *args],
        capture_output=True,
        text=True,
        timeout=30,
        check=False,
    )
    assert result.returncode == 0, result.stderr
    return result.stdout


def test_sc4_mutating_update_applies_reports_and_autocommits(
    worktree_sandbox: Path,
) -> None:
    sandbox = worktree_sandbox
    _make_issue_with_body(sandbox, "original body")
    storage = sandbox / ".issues"

    # Non-empty body file: applies content, prints updated: true.
    body_file = TMP_DIR / "sc4-body.md"
    body_file.write_text("replacement body", encoding="utf-8")
    result = _run_tool(
        sandbox, "update", "--number", "opencode-config#1", "--body-file", str(body_file)
    )
    assert result.returncode == 0, result.stderr
    assert "updated: true" in result.stdout, result.stdout
    path = sandbox / ".issues" / "1" / "issue.yaml"
    assert _load_yaml(path)["body"] == "replacement body\n" or (
        _load_yaml(path)["body"] == "replacement body"
    )
    log = _git(storage, "log", "--format=%s")
    assert "auto: update #opencode-config#1" in log, log

    # Mixed invocation (empty body file plus title change): both applied,
    # exactly one auto-commit.
    empty_file = TMP_DIR / "sc4-empty.md"
    empty_file.write_bytes(b"")
    commits_before = _git(storage, "rev-list", "--count", "HEAD").strip()
    mixed = _run_tool(
        sandbox,
        "update",
        "--number",
        "opencode-config#1",
        "--body-file",
        str(empty_file),
        "--title",
        "retitled",
    )
    assert mixed.returncode == 0, mixed.stderr
    assert "updated: true" in mixed.stdout, mixed.stdout
    record = _load_yaml(path)
    assert record["body"] == "", record
    assert record["title"] == "retitled", record
    commits_after = _git(storage, "rev-list", "--count", "HEAD").strip()
    assert commits_after == str(int(commits_before) + 1), (
        f"expected exactly one auto-commit: {commits_before} -> {commits_after}"
    )


def test_sc6_empty_body_readable_through_read(sandbox: Path) -> None:
    path = _make_issue_with_body(sandbox, "original body")
    empty_file = TMP_DIR / "sc6-empty.md"
    empty_file.write_bytes(b"")
    result = _run_tool(
        sandbox, "update", "--number", "opencode-config#1", "--body-file", str(empty_file)
    )
    assert result.returncode == 0, result.stderr
    assert _load_yaml(path)["body"] == ""

    read = _run_tool(sandbox, "read", "--number", "opencode-config#1", "--type", "full")
    assert read.returncode == 0, read.stderr
    import sys

    sys.path.insert(0, str(sandbox / ".opencode" / "tools"))
    try:
        import yaml
    finally:
        sys.path.pop(0)
    parsed = yaml.safe_load(read.stdout)
    record = parsed.get("issue", parsed)
    assert record["body"] == "", read.stdout

