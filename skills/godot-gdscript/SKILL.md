---
name: godot-gdscript
description: "Load when writing, modifying, or reviewing GDScript code in a Godot project — scripts (.gd), autoloads, signals, exports, or GDScript naming and style conventions. Godot work routes through the godot-specialist agent; when this card loads in the main agent, hand the work to the specialist."
license: MIT
provenance: AI-authored, .opencode#2938
---

<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, .opencode#2938 -->

# godot-gdscript

This card owns GDScript — the engine's first-class language — as a
language-conventions concern: writing and reviewing `.gd` scripts, the
official style guide's conventions, and the static-typing surface.
Live-verified 2027-01-01: the GDScript docs section and this card's facts
were fetched and read from docs.godotengine.org/en/stable at 4.8-stable
(the docs section carries the style guide page plus a static-typing page
and a warning-system page — fetched tree of the section on
`.opencode#2938`).

**Routing.** GDScript work routes to the Godot specialist agent
(`agents/godot-specialist.md`); this card is one of the specialist's
family surfaces described in the [godot card](../godot/SKILL.md).

**Refresh trigger.** Re-verify against the live GDScript docs whenever a
Godot project in scope carries engine-version evidence — a vendored
engine binary, `project.godot` `config/features`, or a declared version
pin — newer than 4.8. The official style guide page is
`tutorials/scripting/gdscript/gdscript_styleguide.html` in the stable
docs.

## Official style-guide conventions (fetched and read 2027-01-01)

- **Formatting:** LF line endings, UTF-8 without BOM, one trailing line
  feed every file; indentation is **tabs**, not spaces (editor default).
- **Naming:** file names `snake_case` (`yaml_parser.gd`); classes
  `PascalCase` (`class_name YAMLParser`); node names `PascalCase`
  (`Camera3D`, `Player`); functions and variables `snake_case`; signals
  `snake_case` (`signal door_opened`); constants `CONSTANT_CASE`
  (`const MAX_SPEED = 200`); enum names `PascalCase`, enum members
  `CONSTANT_CASE`. These follow the engine's built-in style — breaking
  them clashes with the engine's own naming.
- **Code order** (per the style guide): `class_name` first, then
  `extends`, then docstrings, then signals, constants, `@onready`
  variables, `@export` variables, public variables, private variables,
  then the virtual methods, public methods, private methods. Keep this
  grouping visible in new code; do not interleave sections.
- **Static typing:** typed GDScript is available and encouraged for
  clarity; untyped lines carry their own editor warnings (the docs'
  typed-GDScript and warning-system pages, fetched 2027-01-01). Prefer
  typed signatures where they add clarity; a `Variant` annotation must be
  deliberate, not an omission.

## Facts

- GDScript is one of the three officially supported languages (GDScript,
  C#/.NET, C++ via GDExtension) — per the official scripting-languages
  page, fetched 2027-01-01.
- Signals, exports, `@onready`, and autoload singletons follow the
  GDScript basics page semantics —
  https://docs.godotengine.org/en/stable/tutorials/scripting/gdscript/gdscript_basics.html.
- Engine-file edits route through the project's gdmcp-class MCP tooling
  (never hand-edits); the per-project tooling boundary and the doctrine
  home are in [the Godot tooling guideline](../../guidelines/godot-tooling.md).

## Citations

Primary sources (fetched and read 2027-01-01, 4.8-stable):

- Style guide: https://docs.godotengine.org/en/stable/tutorials/scripting/gdscript/gdscript_styleguide.html
- Basics: https://docs.godotengine.org/en/stable/tutorials/scripting/gdscript/gdscript_basics.html
- Other-languages support framing: https://docs.godotengine.org/en/stable/tutorials/scripting/other_languages.html
