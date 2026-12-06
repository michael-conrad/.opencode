# SPDX-FileCopyrightText: 2026 michael-conrad
# SPDX-License-Identifier: MIT
# Provenance: AI-generated
"""SC-2/.opencode#2817: emission → identity round-trip yields no finding.

The tool must not reject its own canonical output: a record whose
`remote_url` is the tool's own `url`-command emission for a host-mapped
origin (the mapped browser base plus `/issues/N`) must produce no
`missing-remote-identity` finding when read back through the identity
predicate.

Pre-fix RED (ephemeral scratch run against the un-widened module,
recorded in the issue's validation record): the emitted context-path
URL was shape-rejected, classifying `missing-remote-identity`.

Tier: regression (test-discipline card, mark-on-creation; rides the
default gate). The committed host-map entry
`tomcat-0002.newsrx.com:29418 → https://gitbucket.newsrx.com/gitbucket`
supplies the mapped-host fixture; no network is contacted (the
identity predicate is locally decidable).

"""

import subprocess
from pathlib import Path

import pytest

TOOL_NAME = "local-issues"
CONF_NAME = "local-issues-host-maps.conf"
PROJECT_ROOT = Path(__file__).resolve().parents[3]  # .../opencode-config
REAL_TOOL = PROJECT_ROOT / ".opencode" / "tools" / TOOL_NAME

FAMILY_HOST_ORIGIN = "git@tomcat-0002.newsrx.com:NewSRX-Tech-LLC/NewsRxUI.git"
FAMILY_SLUG = "NewSRX-Tech-LLC/NewsRxUI"
FAMILY_EMITTED_PREFIX = "https://gitbucket.newsrx.com/gitbucket"


def _load_module():
    import importlib.util
    from importlib.machinery import SourceFileLoader

    loader = SourceFileLoader("local_issues", str(REAL_TOOL))
    spec = importlib.util.spec_from_loader("local_issues", loader)
    mod = importlib.util.module_from_spec(spec)
    loader.exec_module(mod)
    return mod


@pytest.fixture()
def mapped_repo(tmp_path: Path) -> Path:
    """Sandbox repo with a host-mapped origin (committed conf entry)."""
    repo = tmp_path / "repo"
    repo.mkdir()
    subprocess.run(["git", "-C", str(repo), "init", "-q"], check=True)
    subprocess.run(
        ["git", "-C", str(repo), "remote", "add", "origin", FAMILY_HOST_ORIGIN],
        check=True,
    )
    return repo


def test_emitted_url_roundtrips_identity_clean(mapped_repo, tmp_path) -> None:
    mod = _load_module()
    base = mod._remote_browser_base(mapped_repo)
    assert base is not None, "mapped-host origin must resolve a browser base"
    assert base == f"{FAMILY_EMITTED_PREFIX}/{FAMILY_SLUG}", (
        f"sandbox emission base unexpected: {base!r}"
    )
    emitted = f"{base}/issues/42"
    record = tmp_path / "42"
    record.mkdir()
    identity = mod._scan_identity_errors(
        record, FAMILY_SLUG, {"remote_url": emitted}
    )
    assert identity is None, (
        "the tool's own emitted URL must not yield an identity finding, "
        f"got {identity!r}"
    )
