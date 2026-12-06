# SPDX-FileCopyrightText: 2026 michael-conrad
# SPDX-License-Identifier: MIT
# Provenance: AI-generated
"""SC-3/.opencode#2817: mismatch classes stay decidable on accepted shapes.

Widening `_TRACKER_ISSUE_URL_RE` to the tool-emitted URL family must not
weaken the mismatch classes: on a context-path (host-mapped) shape,
- an owner/repo tail naming a different slug than the store's
  origin-derived slug still classifies `remote-repo-mismatch`;
- a URL number differing from the record's folder number still
  classifies `remote-number-mismatch`.

Pre-fix RED (ephemeral scratch run against the un-widened module,
recorded in the issue's validation record): both context-path URLs were
shape-rejected instead, classifying `missing-remote-identity`.

Tier: regression (test-discipline card, mark-on-creation; rides the
default gate).

"""

import importlib.util
from importlib.machinery import SourceFileLoader
from pathlib import Path

import pytest

TOOL_NAME = "local-issues"
PROJECT_ROOT = Path(__file__).resolve().parents[3]  # .../opencode-config
REAL_TOOL = PROJECT_ROOT / ".opencode" / "tools" / TOOL_NAME

REMOTE_REPO_MISMATCH = "remote-repo-mismatch"
REMOTE_NUMBER_MISMATCH = "remote-number-mismatch"
MISSING_REMOTE_IDENTITY = "missing-remote-identity"


def _load_module():
    loader = SourceFileLoader("local_issues", str(REAL_TOOL))
    spec = importlib.util.spec_from_loader("local_issues", loader)
    mod = importlib.util.module_from_spec(spec)
    loader.exec_module(mod)
    return mod


@pytest.fixture()
def record_dir(tmp_path: Path) -> Path:
    record = tmp_path / "42"
    record.mkdir()
    (record / "issue.yaml").write_text(
        "title: x\nstatus: open\nlabels: []\n", encoding="utf-8"
    )
    return record


def test_context_path_repo_mismatch_on_accepted_shape(record_dir) -> None:
    identity = _load_module()._scan_identity_errors(
        record_dir,
        "owner/repo",
        {"remote_url": "https://gitbucket.newsrx.com/gitbucket/other/repo/issues/42"},
    )
    assert identity == REMOTE_REPO_MISMATCH, (
        "context-path URL naming other/repo in store owner/repo must "
        f"classify {REMOTE_REPO_MISMATCH}, got {identity!r}"
    )


def test_context_path_number_mismatch_on_accepted_shape(record_dir) -> None:
    identity = _load_module()._scan_identity_errors(
        record_dir,
        "owner/repo",
        {"remote_url": "https://gitbucket.newsrx.com/gitbucket/owner/repo/issues/43"},
    )
    assert identity == REMOTE_NUMBER_MISMATCH, (
        "context-path URL naming issue 43 in folder 42 must classify "
        f"{REMOTE_NUMBER_MISMATCH}, got {identity!r}"
    )


def test_bare_host_repo_mismatch_unchanged(record_dir) -> None:
    identity = _load_module()._scan_identity_errors(
        record_dir,
        "owner/repo",
        {"remote_url": "https://github.com/owner/other/issues/42"},
    )
    assert identity == REMOTE_REPO_MISMATCH


def test_unparseable_url_still_missing_identity(record_dir) -> None:
    identity = _load_module()._scan_identity_errors(
        record_dir,
        "owner/repo",
        {"remote_url": "git@host:owner/repo.git"},
    )
    assert identity == MISSING_REMOTE_IDENTITY
