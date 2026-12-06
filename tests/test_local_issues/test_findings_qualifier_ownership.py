# SPDX-FileCopyrightText: 2026 michael-conrad
# SPDX-License-Identifier: MIT
# Provenance: AI-generated
"""SC-4/.opencode#2817: findings labels name the scanned store's own repo.

In a composed two-store layout (root store plus a child store), an
unqualified `validate-yaml` invocation labels every finding with the
finding's own store's qualifier, under every invocation scope:

- an invocation whose cwd is the root store's repo labels the root
  store's findings with the root qualifier;
- an invocation whose cwd is the child store's repo labels the child
  store's findings with the child qualifier — never the deck-holding
  root's qualifier.

Observed failure (.opencode#2817): the unqualified sweep resolved the
label from `PROJECT_DIR`'s name (the deck root), so child-store findings
carried the root qualifier and the owning store never saw them.

Tier: regression (test-discipline card, mark-on-creation; rides the
default gate). Runs the real tool CLI inside isolated sandbox copies;
no real `.issues/` state is touched, no network, no remote API.

"""

import shutil
import subprocess
from pathlib import Path

TOOL_NAME = "local-issues"
ROOT_REPO_NAME = "opencode-config"
CHILD_REPO_NAME = ".opencode"

INVALID_YAML = "invalid-yaml"


def _find_project_root() -> Path:
    path = Path(__file__).resolve()
    while path.name != ".opencode":
        if path.parent == path:
            raise RuntimeError("Could not find .opencode/ directory")
        path = path.parent
    return path.parent


PROJECT_ROOT = _find_project_root()
REAL_TOOL = PROJECT_ROOT / ".opencode" / "tools" / TOOL_NAME
TMP_DIR = PROJECT_ROOT / "tmp" / "issue-2817" / "test-sandboxes"


def _planted_finding(store: Path, number: int, tag: str) -> None:
    """One clean-record dir plus a non-canonical YAML with a parse error."""
    record = store / str(number)
    record.mkdir(parents=True)
    (record / "issue.yaml").write_text(
        f"title: seeded-{tag}\nstatus: open\nlabels: []\n", encoding="utf-8"
    )
    artifacts = record / "artifacts"
    artifacts.mkdir()
    (artifacts / "broken.yaml").write_text(
        "{unclosed: [a,\n", encoding="utf-8"
    )


def _make_composed_sandbox(base_name: str) -> Path:
    """Composed layout: root repo (`opencode-config`) with a child repo
    checked out at `.opencode`; the tool copy at the deck root —
    `PROJECT_DIR` always resolves to the sandbox root, exactly like the
    real deck layout."""
    base = TMP_DIR / base_name
    if base.exists():
        shutil.rmtree(base)
    root = base / ROOT_REPO_NAME
    tools_dir = root / ".opencode" / "tools"
    tools_dir.mkdir(parents=True, exist_ok=True)
    shutil.copy2(REAL_TOOL, tools_dir / TOOL_NAME)
    subprocess.run(["git", "init", "-q", str(root)], check=True)
    _planted_finding(root / ".issues", 1001, "root")
    child = root / CHILD_REPO_NAME
    child.mkdir(exist_ok=True)
    subprocess.run(["git", "init", "-q", str(child)], check=True)
    _planted_finding(child / ".issues", 2002, "child")
    return root


def _run_validate(root: Path, cwd: Path) -> subprocess.CompletedProcess:
    tool = root / ".opencode" / "tools" / TOOL_NAME
    return subprocess.run(
        ["uv", "run", "--script", str(tool), "validate-yaml"],
        cwd=cwd,
        capture_output=True,
        text=True,
        timeout=120,
        check=False,
    )


def test_unqualified_from_root_labels_root_store() -> None:
    root = _make_composed_sandbox("qualifier-root-scope")
    result = _run_validate(root, root)
    assert result.returncode == 1, (
        f"planted finding must exit 1, got {result.returncode}; "
        f"stdout: {result.stdout!r} stderr: {result.stderr!r}"
    )
    line = (
        f"{ROOT_REPO_NAME}/1001/artifacts/broken.yaml: {INVALID_YAML}"
    )
    assert line in result.stdout, (
        f"root-store finding must carry the root qualifier {ROOT_REPO_NAME!r}; "
        f"stdout: {result.stdout!r}"
    )


def test_unqualified_from_child_store_labels_child_store() -> None:
    root = _make_composed_sandbox("qualifier-child-scope")
    child_cwd = root / CHILD_REPO_NAME
    result = _run_validate(root, child_cwd)
    assert result.returncode == 1, (
        f"planted finding must exit 1, got {result.returncode}; "
        f"stdout: {result.stdout!r} stderr: {result.stderr!r}"
    )
    line = (
        f"{CHILD_REPO_NAME}/2002/artifacts/broken.yaml: {INVALID_YAML}"
    )
    assert line in result.stdout, (
        f"child-store finding must carry the child qualifier {CHILD_REPO_NAME!r}; "
        f"stdout: {result.stdout!r}"
    )
    wrong = (
        f"{ROOT_REPO_NAME}/2002/artifacts/broken.yaml: {INVALID_YAML}"
    )
    assert wrong not in result.stdout, (
        f"the root qualifier must never label child-store findings "
        f"(observed #2817 failure); stdout: {result.stdout!r}"
    )
