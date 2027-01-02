#!/usr/bin/env python3
"""Smoke-tier tests for the godot-docs-sync tool (tests/vocabulary: smoke —
every-cycle default gate). Exercises the tool's pure normalization
surface on synthetic fixtures; class: smoke (fast, offline, seconds)."""

import importlib.util
import pathlib
from importlib.machinery import SourceFileLoader

import pytest

_TOOL = pathlib.Path(__file__).resolve().parents[1] / "tools" / "godot-docs-sync"


def _load():
    loader = SourceFileLoader("godot_docs_sync_under_test", str(_TOOL))
    spec = importlib.util.spec_from_loader(loader.name, loader)
    module = importlib.util.module_from_spec(spec)
    loader.exec_module(module)
    return module


@pytest.fixture(scope="module")
def gds():
    return _load()


PAGE_HTML = b"""<html><body>
<nav class="wy-nav-side"><a href="#">SKIPNAV</a></nav>
<div class="wy-nav-content"><div role="main">
<h1>Node2D<a class="headerlink" href="#node2d">&para;</a></h1>
<p>Inherits: <b>CanvasItem</b> &lt; Node&lt;Object</p>
<section id="description"><h2>Description<span>noise</span></h2>
<p>A 3D axis-aligned bounding box. It uses
<pre><code>var box = AABB()
box.size = Vector3(2, 2, 2)</code></pre>
and returns <code>bool</code>.</p>
<script>alert("SKIPSCRIPT")</script></section>
<div class="rst-footer-buttons" role="navigation"><a href="#">Previous</a> <a href="#">Next</a></div>
<h2>User-contributed notes</h2><p>notes policy</p></div></div>
<footer>theme boilerplate</footer></body></html>"""


def test_extract_is_deterministic_and_content_faithful(gds):
    first = gds.extract_article_text(PAGE_HTML)
    second = gds.extract_article_text(PAGE_HTML)
    assert first == second  # declared normalization is deterministic
    assert "bounding box" in first
    assert "box.size = Vector3(2, 2, 2)" in first  # pre block verbatim
    assert "SKIPNAV" not in first and "SKIPSCRIPT" not in first
    assert "theme boilerplate" not in first  # footer dropped
    assert "Previous" not in first and "Next" not in first
    assert "notes policy" not in first  # user-notes boilerplate dropped


def test_extract_headerlink_glyph_dropped(gds):
    text = gds.extract_article_text(PAGE_HTML)
    assert "para;" not in text and "&para;" not in text
    assert not any("\u00b6" in line for line in text.splitlines())


CLASSES_INDEX = b"""<div class="toc">
<a href="class_aabb.html">AABB</a> <a href="class_node2d.html">Node2D</a>
<a href="classes/class_sprite2d.html#details">Sprite2D</a>
<a href="class_%40globalscope.html">@GlobalScope</a>
<a href="../tutorials/page.html">not-a-class</a>
</div>"""


def test_classes_index_parses_class_hrefs_only(gds):
    pages = gds.parse_classes_index(CLASSES_INDEX)
    assert pages == ["class_%40globalscope.html", "class_aabb.html", "class_node2d.html"]


def test_rst_page_inventory_filters_binaries(gds):
    pages = gds.rst_page_paths(
        [
            "tutorials/best_practices/project_setup.rst",
            "tutorials/scripting/gdscript/img/example.png.rst-ignored",
            "classes/img/icon.svg.rst",
            "about/depth_jump.rst",
        ]
    )
    assert pages == ["about/depth_jump.rst", "tutorials/best_practices/project_setup.rst"]


def test_record_contract_fields_declared(gds):
    assert gds.ASSET_POLICY == "excluded"
    assert "pin" in gds.PIN_MOVE_RULE.lower()
    assert gds.LICENSE_DETERMINATION.startswith("unowned")
