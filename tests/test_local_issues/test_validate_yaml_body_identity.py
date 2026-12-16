# SPDX-FileCopyrightText: 2026 michael-conrad
# SPDX-License-Identifier: MIT
# Provenance: AI-generated
"""Issue 2833: validate-yaml body-identity divergence class (SC-3/SC-4).

On a tracker-host store, a record whose locally observable body content
diverges from the record's ticket identity — the O1 shape: a body's
heading carrying `[SPEC]`-class markers under a `[BUG]`-class title —
gains one `body-identity-divergence` finding in the sweep's existing
`<path>: <error-class>` shape, decided from locally stored facts
exclusively (no remote contact). Conforming, marker-free, and
otherwise-conforming records produce no such finding.

Follows the module-load pattern of test_identity_mismatch_classes.py.

Tier: regression (test-discipline card, mark-on-creation; rides the
default gate).

"""

import importlib.util
from importlib.machinery import SourceFileLoader
from pathlib import Path

BODY_IDENTITY_DIVERGENCE = "body-identity-divergence"
TOOL_NAME = "local-issues"
PROJECT_ROOT = Path(__file__).resolve().parents[3]  # .../opencode-config
REAL_TOOL = PROJECT_ROOT / ".opencode" / "tools" / TOOL_NAME


def _load_module():
    loader = SourceFileLoader("local_issues", str(REAL_TOOL))
    spec = importlib.util.spec_from_loader("local_issues", loader)
    mod = importlib.util.module_from_spec(spec)
    loader.exec_module(mod)
    return mod


def _record_dir(tmp_path: Path, title: str, body: str | None) -> Path:
    record = tmp_path / "42"
    record.mkdir()
    if body is None:
        content = f'title: "{title}"\nstatus: open\nlabels: []\n'
    else:
        content = (
            f'title: "{title}"\nstatus: open\nlabels: []\nbody: |-\n'
            + "\n".join(f"  {line}" for line in body.splitlines())
            + "\n"
        )
    (record / "issue.yaml").write_text(content, encoding="utf-8")
    return record


def test_body_identity_divergence_fires_o1_shape(tmp_path: Path) -> None:
    mod = _load_module()
    record = _record_dir(tmp_path, "[BUG] triage x", "# [SPEC] a spec document\n\nspec body")
    errors = mod._scan_issue_dir_errors(record, expected_slug="owner/repo")
    classes = [c for _, c in errors]
    assert BODY_IDENTITY_DIVERGENCE in classes, (
        f"O1-shaped record must carry the divergence class; got {errors!r}"
    )
    assert ("42/issue.yaml", BODY_IDENTITY_DIVERGENCE) in errors


def test_no_class_on_conforming_record(tmp_path: Path) -> None:
    mod = _load_module()
    record = _record_dir(tmp_path, "[SPEC] a spec ticket", "# [SPEC] a spec document\n\nspec body")
    errors = mod._scan_issue_dir_errors(record, expected_slug="owner/repo")
    assert BODY_IDENTITY_DIVERGENCE not in [c for _, c in errors], errors


def test_no_class_when_title_marker_free(tmp_path: Path) -> None:
    mod = _load_module()
    record = _record_dir(tmp_path, "triage x no marker", "# [SPEC] a spec document\n\nspec body")
    errors = mod._scan_issue_dir_errors(record, expected_slug="owner/repo")
    assert BODY_IDENTITY_DIVERGENCE not in [c for _, c in errors], errors


def test_no_class_when_body_marker_free(tmp_path: Path) -> None:
    mod = _load_module()
    record = _record_dir(tmp_path, "[BUG] triage x", "some plain body text\nno headings")
    errors = mod._scan_issue_dir_errors(record, expected_slug="owner/repo")
    assert BODY_IDENTITY_DIVERGENCE not in [c for _, c in errors], errors


def test_no_class_off_tracker_host(tmp_path: Path) -> None:
    mod = _load_module()
    record = _record_dir(tmp_path, "[BUG] triage x", "# [SPEC] a spec document\n\nspec body")
    errors = mod._scan_issue_dir_errors(record, expected_slug=None)
    assert BODY_IDENTITY_DIVERGENCE not in [c for _, c in errors], errors


def test_no_class_with_multiple_consistent_headings(tmp_path: Path) -> None:
    mod = _load_module()
    record = _record_dir(
        tmp_path, "[SPEC] a spec ticket",
        "intro\n\n# [SPEC] a spec document\n\n## [SPEC] details\n",
    )
    errors = mod._scan_issue_dir_errors(record, expected_slug="owner/repo")
    assert BODY_IDENTITY_DIVERGENCE not in [c for _, c in errors], errors


def test_divergence_fires_on_first_marker_carrying_heading(tmp_path: Path) -> None:
    # The class reads the body's first marker-carrying heading; a
    # consistent later heading does not mask an earlier divergent one.
    mod = _load_module()
    record = _record_dir(
        tmp_path, "[BUG] triage x",
        "intro\n\n# [PLAN] foreign doc\n\n## [BUG] consistent later heading\n",
    )
    errors = mod._scan_issue_dir_errors(record, expected_slug="owner/repo")
    assert BODY_IDENTITY_DIVERGENCE in [c for _, c in errors], errors


def test_class_coexists_with_identity_class(tmp_path: Path) -> None:
    mod = _load_module()
    record = _record_dir(tmp_path, "[BUG] triage x", "# [SPEC] a spec document\n\nspec body")
    errors = mod._scan_issue_dir_errors(record, expected_slug="owner/repo")
    # A record may carry a #2769 class and this class independently —
    # different facts, both reported.
    classes = [c for _, c in errors]
    assert ("42/issue.yaml", "missing-remote-identity") in errors
    assert BODY_IDENTITY_DIVERGENCE in classes, errors
