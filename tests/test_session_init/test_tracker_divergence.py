# SPDX-FileCopyrightText: 2026 michael-conrad
# SPDX-License-Identifier: MIT
# Provenance: AI-generated
"""Issue 2833: session-init tracker-state divergence scan (SC-5/SC-7/SC-11 logic).

R-3: at every session start, each store-holding repository's recorded
tracker-state divergence — a store record with `status: open` whose
tracker ticket state is `closed` — is surfaced, naming the store path,
the record number, and the observed tracker state. The surfacing is
read-only tracker contact; when the tracker is unreachable the output
states that and stays silent on divergence for the affected store, never
fabricating entries for other stores, and never presenting the state as
clean.

The scan's tracker reader is passed as a callable in tests (unit tier);
the full-run behavioral evidence (SC-5 real GitBucket container) goes
through the harness at cycle time.

Tier: regression (test-discipline card, mark-on-creation; rides the
default gate).

"""

import importlib.util
from importlib.machinery import SourceFileLoader
import os
from pathlib import Path

SESSION_INIT_PATH = Path(__file__).resolve().parents[2] / "tools" / "session-init"

_loader = SourceFileLoader("session_init_script", str(SESSION_INIT_PATH))
_spec = importlib.util.spec_from_loader("session_init_script", _loader)
session_init_script = importlib.util.module_from_spec(_spec)
_loader.exec_module(session_init_script)

collect_tracker_divergences = session_init_script.collect_tracker_divergences


def _write_record(store: Path, number: int, status: str, remote_url: str) -> None:
    record = store / str(number)
    record.mkdir(parents=True)
    content = (
        f'title: "record {number}"\n'
        f"status: {status}\n"
        "labels: []\n"
        f'remote_url: "{remote_url}"\n'
    )
    (record / "issue.yaml").write_text(content, encoding="utf-8")


def _repo_entry(path: str, platform: str = "github.com") -> dict:
    return {
        "path": path,
        "owner": "owner",
        "repo": "repo",
        "platform": platform,
        "url": "https://github.com/owner/repo",
        "issues": f"{path}/.issues/" if path != "." else ".issues/",
    }


def test_divergence_surfaced_for_open_record_closed_tracker(tmp_path, monkeypatch):
    store = tmp_path / ".issues"
    _write_record(store, 42, "open", "https://github.com/owner/repo/issues/42")
    monkeypatch.chdir(tmp_path)
    monkeypatch.setattr(
        session_init_script, "_tracker_issue_state", lambda *a: "closed"
    )
    lines = collect_tracker_divergences([_repo_entry(".")])
    emitted = "\n".join(lines)
    assert "closed" in emitted, emitted
    assert "42" in emitted, emitted
    assert ".issues/" in emitted, emitted


def test_no_divergence_when_tracker_state_open(tmp_path, monkeypatch):
    store = tmp_path / ".issues"
    _write_record(store, 42, "open", "https://github.com/owner/repo/issues/42")
    monkeypatch.chdir(tmp_path)
    monkeypatch.setattr(
        session_init_script, "_tracker_issue_state", lambda *a: "open"
    )
    lines = collect_tracker_divergences([_repo_entry(".")])
    emitted = "\n".join(lines)
    assert "42" not in emitted, f"clean record must not be surfaced: {emitted!r}"


def test_no_divergence_when_record_already_closed(tmp_path, monkeypatch):
    store = tmp_path / ".issues"
    _write_record(store, 42, "closed", "https://github.com/owner/repo/issues/42")
    monkeypatch.chdir(tmp_path)
    monkeypatch.setattr(
        session_init_script, "_tracker_issue_state", lambda *a: "closed"
    )
    lines = collect_tracker_divergences([_repo_entry(".")])
    emitted = "\n".join(lines)
    assert "42" not in emitted, (
        "a reconciliation-closed record must stop surfacing: {emitted!r}"
    )


def test_unreachable_tracker_states_condition_and_fabricates_nothing(
    tmp_path, monkeypatch
):
    store = tmp_path / ".issues"
    _write_record(store, 42, "open", "https://github.com/owner/repo/issues/42")
    monkeypatch.chdir(tmp_path)
    monkeypatch.setattr(session_init_script, "_tracker_issue_state", lambda *a: None)
    lines = collect_tracker_divergences([_repo_entry(".")])
    emitted = "\n".join(lines)
    assert "unreachable" in emitted.lower(), emitted
    assert "closed" not in emitted, (
        f"unreachable store must not fabricate a divergence entry: {emitted!r}"
    )


def test_unreachable_store_does_not_silence_other_store(
    tmp_path, monkeypatch
):
    root_store = tmp_path / ".issues"
    _write_record(root_store, 41, "open", "https://github.com/owner/repo/issues/41")
    child_store = tmp_path / ".opencode" / ".issues"
    _write_record(child_store, 42, "open", "https://github.com/owner/other/issues/42")
    monkeypatch.chdir(tmp_path)

    def fake_state(owner, repo, number, platform):
        if repo == "other":
            return None  # child store's tracker unreachable
        return "closed"

    monkeypatch.setattr(session_init_script, "_tracker_issue_state", fake_state)
    lines = collect_tracker_divergences([_repo_entry("."), _repo_entry(".opencode")])
    emitted = "\n".join(lines)
    assert "41" in emitted, f"reachable store's divergence must still surface: {emitted!r}"
    assert "unreachable" in emitted.lower(), emitted
    assert "42" not in emitted, f"unreachable store must stay divergence-silent: {emitted!r}"


def test_pull_only_entry_carries_no_surfacing(tmp_path, monkeypatch):
    store = tmp_path / ".issues"
    _write_record(store, 42, "open", "https://github.com/owner/repo/issues/42")
    monkeypatch.chdir(tmp_path)
    monkeypatch.setattr(
        session_init_script, "_tracker_issue_state", lambda *a: "closed"
    )
    entry = _repo_entry(".")
    entry["writability"] = "pull-only"
    lines = collect_tracker_divergences([entry])
    emitted = "\n".join(lines)
    assert "42" not in emitted, f"pull-only store must not be contacted: {emitted!r}"


def test_drifted_origin_entry_without_issues_field_still_surfaces(
    tmp_path, monkeypatch
):
    # Store enumeration is local-existence-derived, not repo_info-field-
    # dependent: a store whose origin lacks the pushed issues-data ref
    # (no `issues` field) must still surface its recorded divergences.
    store = tmp_path / ".issues"
    _write_record(store, 42, "open", "https://github.com/owner/repo/issues/42")
    monkeypatch.chdir(tmp_path)
    monkeypatch.setattr(
        session_init_script, "_tracker_issue_state", lambda *a: "closed"
    )
    entry = _repo_entry(".")
    entry.pop("issues", None)
    lines = collect_tracker_divergences([entry])
    emitted = "\n".join(lines)
    assert "42" in emitted and "closed" in emitted, emitted


def test_non_github_platform_routes_to_gb_reader(tmp_path, monkeypatch):
    store = tmp_path / ".opencode" / ".issues"
    _write_record(store, 7, "open", "https://gitbucket.newsrx.com/gitbucket/owner/repo/issues/7")
    monkeypatch.chdir(tmp_path)
    seen = {}

    def fake_state(owner, repo, number, platform):
        seen["platform"] = platform
        return "closed"

    monkeypatch.setattr(session_init_script, "_tracker_issue_state", fake_state)
    entry = _repo_entry(".opencode", platform="gitbucket.newsrx.com")
    entry["url"] = "https://gitbucket.newsrx.com/gitbucket/owner/repo"
    lines = collect_tracker_divergences([entry])
    emitted = "\n".join(lines)
    assert "7" in emitted, emitted
    assert seen["platform"] == "gitbucket.newsrx.com"
