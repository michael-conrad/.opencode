# SPDX-FileCopyrightText: 2026 michael-conrad
# SPDX-License-Identifier: MIT
# Provenance: AI-generated
"""Behavioral tests for the needs-approval label lifecycle (issue 2807,
michael-conrad/.opencode) — the tool's data model tracks issues card §5.

Create applies `needs-approval` only when the caller passed no approval-state
label (an approval-state label being `needs-approval` itself or any
`approved-for-*` label); when approval-state labels are passed, the passed
label list is written verbatim. Close removes `needs-approval` for every
close reason. Runs against an isolated sandbox issues worktree, never the
live worktree.

Tier: smoke/regression behavioral unit test.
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
TMP_DIR = Path(__file__).resolve().parents[3] / "tmp" / "issue-2807" / "test-sandboxes"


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
    base = TMP_DIR / "run-needs-approval-lifecycle"
    if base.exists():
        shutil.rmtree(base)
    root = base / "opencode-config"
    tools_dir = root / ".opencode" / "tools"
    root_issues = root / ".issues"
    child_issues = root / ".opencode" / ".issues"
    tools_dir.mkdir(parents=True)
    root_issues.mkdir(parents=True)
    child_issues.mkdir(parents=True)
    shutil.copy2(REAL_TOOL, tools_dir / TOOL_NAME)
    (root / ".gitmodules").write_text(GITMODULES, encoding="utf-8")
    _write_fake_worktree_gitlink(root_issues)
    _write_fake_worktree_gitlink(child_issues)
    subprocess.run(["git", "init", "-q", str(root)], check=True)
    return root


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


def _create_issue(
    sandbox: Path, labels: list[str] | None = None, number: int = 1
) -> None:
    args = [
        "create",
        "--number",
        f"opencode-config#{number}",
        "--title",
        "target issue",
    ]
    if labels is not None:
        args += ["--labels", *labels]
    result = _run_tool(sandbox, *args)
    assert result.returncode == 0, (
        f"sandbox create failed unexpectedly; stderr: {result.stderr!r}"
    )


def _load_issue_yaml(sandbox: Path, number: int = 1) -> dict:
    import yaml

    path = sandbox / ".issues" / str(number) / "issue.yaml"
    return yaml.safe_load(path.read_text(encoding="utf-8"))


# ---- SC-1 (E-1, E-2): create with an approval-state label in the list ----


@pytest.mark.parametrize(
    "labels",
    [
        ["approved-for-spec", "fix"],
        ["needs-approval", "fix"],
        ["fix", "approved-for-implementation"],
    ],
    ids=["approved-for-spec", "needs-approval-itself", "approved-at-end"],
)
def test_create_with_approval_state_label_writes_list_verbatim(
    sandbox: Path, labels: list[str]
) -> None:
    _create_issue(sandbox, labels)
    issue = _load_issue_yaml(sandbox)
    assert issue["labels"] == labels, (
        f"create altered the passed label list; expected {labels!r}, "
        f"record: {issue['labels']!r}"
    )


# ---- SC-2 (E-3): create with no approval-state label ----


def test_create_without_approval_label_applies_needs_approval_first(
    sandbox: Path,
) -> None:
    _create_issue(sandbox, ["fix"])
    issue = _load_issue_yaml(sandbox)
    assert issue["labels"] == ["needs-approval", "fix"]


def test_create_with_no_labels_applies_needs_approval_first(sandbox: Path) -> None:
    _create_issue(sandbox, None)
    issue = _load_issue_yaml(sandbox)
    assert issue["labels"][0] == "needs-approval"


# ---- SC-3 (E-4, E-6): close removes the label for every close reason ----


@pytest.mark.parametrize(
    "reason", ["completed", "not_planned", "duplicate"], ids=["completed", "not-planned", "duplicate"]
)
def test_close_removes_needs_approval(sandbox: Path, reason: str) -> None:
    _create_issue(sandbox, ["needs-approval", "fix"])
    result = _run_tool(
        sandbox, "close", "--number", "opencode-config#1", "--reason", reason
    )
    assert result.returncode == 0, f"close failed; stderr: {result.stderr!r}"
    issue = _load_issue_yaml(sandbox)
    assert issue["labels"] == ["fix"], (
        f"close kept needs-approval (reason={reason}); "
        f"record: {issue['labels']!r}"
    )


def test_close_preserves_remaining_label_order(sandbox: Path) -> None:
    _create_issue(sandbox, ["needs-approval", "fix", "docs"])
    result = _run_tool(
        sandbox, "close", "--number", "opencode-config#1", "--reason", "completed"
    )
    assert result.returncode == 0, f"close failed; stderr: {result.stderr!r}"
    issue = _load_issue_yaml(sandbox)
    assert issue["labels"] == ["fix", "docs"]


# ---- SC-4 (E-5): close on a record without the label ----


def test_close_without_needs_approval_is_clean_noop(sandbox: Path) -> None:
    _create_issue(sandbox, ["approved-for-spec"])
    result = _run_tool(
        sandbox, "close", "--number", "opencode-config#1", "--reason", "completed"
    )
    assert result.returncode == 0, f"close failed; stderr: {result.stderr!r}"
    issue = _load_issue_yaml(sandbox)
    assert issue["labels"] == ["approved-for-spec"]
