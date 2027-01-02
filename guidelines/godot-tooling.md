<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, .opencode#2938 -->

# Godot tooling doctrine

Root-agnostic doctrine for Godot-family projects. This guideline names no
repository, no path, and no tool installation: the tools named here are
**per-project installations** — a project either provides them (its own
AGENTS.md or build manifest declares them) or reports them absent. The
deck carries the doctrine; no repo facts ride with it. The Godot
specialist agent (`agents/godot-specialist.md`) loads this guideline
before project work. (Requirement home: R-9 of `.opencode#2938`.)

## Edit doctrine — gdmcp-exclusive engine-file edits

Engine-owned file edits route through the project's gdmcp-class MCP
tooling (the gdmcp → godot_mcp path). Scenes (`.tscn`/`.scn`), resource
files, and `project.godot` are never hand-edited: the editor's import
pass and the MCP edit path are the sanctioned writers. Hand-edits risk
property-name drift and UID/path-reference breakage the import layer
would otherwise reconcile. Script files (`.gd`, `.gdshader`, `.cs`) are
agent-editable text — the gdmcp boundary covers engine-generated and
editor-managed files, not source files.

## Test doctrine — headless harness runs

Test execution uses the project's headless test harness (the gdUnit4
class): tests bootstrap the engine headlessly, assert scene/script
behavior, and run inside the project's own test command — never a bare
engine invocation from an agent's convenience. A harness that is missing
is a project-facts gap to report, not licence to improvise a test rig.

## Provisioned binaries — sha256 verification

A vendored (project-committed, non-syspath) Godot engine binary is
sha256-verified against the checksum the project records before any run
relies on it: the verifying agent runs the project's own checksum check
and proceeds only on a match. A mismatch is a cannot-continue state
reported with the recorded and actual hashes — never "probably fine".

## Editor runs — isolated XDG homes

A project's editor-session runs use that project's isolated XDG home
directories (an out-of-tree `XDG_CONFIG_HOME`/`XDG_DATA_HOME` pair the
project's launcher provisions), so one project's editor cache, plugin
state, and settings never leak into another project's or into the
agent's own environment. The launcher route lives in the project's own
tooling; the doctrine is only that the isolation exists and is used.

## Consuming-repo pointing convention

A repository consuming this deck documents its Godot facts per-repo —
versions, paths, harness commands in its own AGENTS.md — and points its
Godot work at the `godot-specialist` agent card while never re-authoring
deck doctrine. Per-root facts arrive from the consuming repo's files;
the deck carries none.
