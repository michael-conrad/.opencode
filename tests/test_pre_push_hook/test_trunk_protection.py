"""Pre-push trunk-protection hook fixtures (#2792, SC-1/SC-2).

Tier: regression (deck unit suite). Executes the real hook (.opencode/hooks/
pre-push) inside temp git fixtures — forge-HEAD derivation states exercised
against a bare origin remote.

Fixtures reproduce the misderived state of the 2026-11-30 wedge: a bare
origin whose HEAD symref resolves to `issues-data` (store-first provisioning
made the store branch the forge default), a clone without the
`refs/remotes/origin/HEAD` symref (symref absent, so the hook's derivation
falls through to `git remote show origin`, which yields `references HEAD
branch: issues-data`).
"""

import os as os_env
import subprocess
from pathlib import Path

import pytest

HOOK = Path(__file__).resolve().parents[2] / "hooks" / "pre-push"
SHA = "0123456789abcdef0123456789abcdef01234567"

_GIT_ENV = {
    "GIT_AUTHOR_NAME": "t", "GIT_AUTHOR_EMAIL": "t@t",
    "GIT_COMMITTER_NAME": "t", "GIT_COMMITTER_EMAIL": "t@t",
}


def _git(repo: Path, *args: str, check: bool = True, env=None) -> str:
    result = subprocess.run(
        ["git", *args], cwd=repo, capture_output=True, text=True, check=check,
        env={**os_env.environ, **_GIT_ENV, **(env or {})},
    )
    return result.stdout


def _install_origin(tmp_path: Path, head_branch: str) -> tuple[Path, Path]:
    """Create a bare origin with two branches (`head_branch` and
    `issues-data`, plus the clone convention's `main`) and HEAD pointing at
    `head_branch`, plus a clone that has its origin/HEAD symref stripped
    (derivation must fall through to `git remote show origin`)."""
    origin = tmp_path / "origin.git"
    work = tmp_path / "work"
    clone = tmp_path / "clone"
    _git(tmp_path, "init", "-q", "-b", head_branch, str(work))
    _git(work, "commit", "--allow-empty", "-m", "init")
    _git(tmp_path, "init", "--bare", str(origin))
    _git(work, "push", "-q", str(origin), "HEAD")
    _git(work, "push", "-q", str(origin), "HEAD:refs/heads/issues-data")
    _git(work, "push", "-q", str(origin), "HEAD:refs/heads/main")
    _git(origin, "symbolic-ref", "HEAD", f"refs/heads/{head_branch}")
    _git(tmp_path, "clone", "-q", str(origin), str(clone))
    symref = clone / ".git" / "refs" / "remotes" / "origin" / "HEAD"
    symref.unlink(missing_ok=True)
    hook = clone / ".git" / "hooks" / "pre-push"
    hook.parent.mkdir(parents=True, exist_ok=True)
    hook.write_text(HOOK.read_text())
    hook.chmod(0o755)
    return origin, clone


def _run_hook(clone: Path, remote_ref: str):
    return subprocess.run(
        [str(clone / ".git" / "hooks" / "pre-push")],
        input=f"refs/heads/{remote_ref} {SHA} refs/heads/{remote_ref} {SHA}\n",
        cwd=clone,
        capture_output=True,
        text=True,
    )


def test_sc1_store_branch_refspec_allowed_in_misderived_state(tmp_path):
    """SC-1: trunk derivation resolves `issues-data`; a refs/heads/issues-data
    push exits 0 with no BLOCK output."""
    _install_origin(tmp_path, head_branch="issues-data")
    result = _run_hook(tmp_path / "clone", "issues-data")
    assert result.returncode == 0
    assert "BLOCKED" not in result.stderr


def test_sc2_trunk_protection_intact_in_healthy_state(tmp_path):
    """SC-2: same fixture family with forge HEAD = `main`; a push matching the
    derived trunk still blocks (exit != 0, BLOCK message)."""
    _install_origin(tmp_path, head_branch="main")
    result = _run_hook(tmp_path / "clone", "main")
    assert result.returncode != 0
    assert "BLOCKED" in result.stderr


def test_store_branch_allowed_in_healthy_state(tmp_path):
    """Edge case (spec §9 row 1): healthy repo — the store branch is allowed
    either way; the exemption is belt-and-braces here."""
    _install_origin(tmp_path, head_branch="main")
    result = _run_hook(tmp_path / "clone", "issues-data")
    assert result.returncode == 0
    assert "BLOCKED" not in result.stderr


def test_nontrunk_push_unaffected(tmp_path):
    """A feature-branch push is allowed in both derivation states — the
    change stays scoped to the store-branch exemption."""
    _install_origin(tmp_path, head_branch="main")
    assert _run_hook(tmp_path / "clone", "feature/x").returncode == 0
    (tmp_path / "second").mkdir()
    _install_origin(tmp_path / "second", head_branch="issues-data")
    assert _run_hook(tmp_path / "second" / "clone", "feature/x").returncode == 0
