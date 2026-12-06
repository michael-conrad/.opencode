# SPDX-FileCopyrightText: 2026 michael-conrad
# SPDX-License-Identifier: MIT
# Provenance: AI-generated
"""SC-1/.opencode#2817: `_TRACKER_ISSUE_URL_RE` parity with tool emission.

The tool's record-identity regex must accept every tracker-issue URL the
tool's own `url` command emits:
- the bare-host shape (`https://host/owner/repo/issues/N`, `http` too);
- one-segment context-path shape (host-mapped browser base, e.g.
  `https://gitbucket.newsrx.com/gitbucket/owner/repo/issues/N`);
- multi-segment context-path shapes (opaque prefix tolerated);
- trailing-slash tolerance on all shapes;
- owner, repository, number extracted from the tail segments.
Non-issue tracker paths (`/pulls/N`) and host-only URLs never match.

Pre-fix RED: only the bare-host shapes match; the context-path shapes
return no match (`.opencode#2817` — the tool rejected its own canonical
emission). The bare-host assertions are already-passing guards against
bare-host regression.

Tier: regression (test-discipline card, mark-on-creation; rides the
default gate).

"""

import importlib.util
from importlib.machinery import SourceFileLoader
from pathlib import Path

TOOL_NAME = "local-issues"
PROJECT_ROOT = Path(__file__).resolve().parents[3]  # .../opencode-config
REAL_TOOL = PROJECT_ROOT / ".opencode" / "tools" / TOOL_NAME


def _load_module():
    loader = SourceFileLoader("local_issues", str(REAL_TOOL))
    spec = importlib.util.spec_from_loader("local_issues", loader)
    mod = importlib.util.module_from_spec(spec)
    loader.exec_module(mod)
    return mod


# --- Accept: every emitted shape, correct tail groups ----------------------


def test_bare_host_https_matches() -> None:
    match = _load_module()._TRACKER_ISSUE_URL_RE.match(
        "https://github.com/owner/repo/issues/42"
    )
    assert match is not None, "bare-host tracker URL must parse"
    assert match.groups() == ("owner", "repo", "42")


def test_bare_host_http_matches() -> None:
    match = _load_module()._TRACKER_ISSUE_URL_RE.match(
        "http://github.com/owner/repo/issues/5"
    )
    assert match is not None, "http bare-host tracker URL must parse"
    assert match.groups() == ("owner", "repo", "5")


def test_one_segment_context_path_matches() -> None:
    match = _load_module()._TRACKER_ISSUE_URL_RE.match(
        "https://gitbucket.newsrx.com/gitbucket/owner/repo/issues/42"
    )
    assert match is not None, "host-mapped context-path URL must parse"
    assert match.groups() == ("owner", "repo", "42")


def test_multi_segment_context_path_matches() -> None:
    match = _load_module()._TRACKER_ISSUE_URL_RE.match(
        "https://host.example/a/b/owner/repo/issues/42"
    )
    assert match is not None, "multi-segment context-path URL must parse"
    assert match.groups() == ("owner", "repo", "42")


def test_context_path_trailing_slash_matches() -> None:
    match = _load_module()._TRACKER_ISSUE_URL_RE.match(
        "https://host.example/a/b/owner/repo/issues/42/"
    )
    assert match is not None, "trailing slash on accepted shape must parse"
    assert match.groups() == ("owner", "repo", "42")


def test_bare_host_trailing_slash_matches() -> None:
    match = _load_module()._TRACKER_ISSUE_URL_RE.match(
        "https://github.com/owner/repo/issues/42/"
    )
    assert match is not None, "trailing slash on bare host must parse"
    assert match.groups() == ("owner", "repo", "42")


# --- Reject: not tracker-issue URLs ----------------------------------------


def test_pulls_path_never_matches() -> None:
    assert (
        _load_module()._TRACKER_ISSUE_URL_RE.match(
            "https://github.com/owner/repo/pulls/42"
        )
        is None
    )


def test_host_only_never_matches() -> None:
    assert (
        _load_module()._TRACKER_ISSUE_URL_RE.match(
            "https://gitbucket.newsrx.com/gitbucket/issues/42"
        )
        is None
    )
