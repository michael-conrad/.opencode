---
name: godot-csharp
description: "Load when writing, modifying, or reviewing C# / .NET code in a Godot project — .cs files, Godot-generated C# bindings, MSBuild project files, or C# diagnostics. Godot work routes through the godot-specialist agent; when this card loads in the main agent, hand the work to the specialist."
license: MIT
provenance: AI-authored, .opencode#2938
---

<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, .opencode#2938 -->

# godot-csharp

This card owns C#/.NET in Godot projects as a language-conventions
concern: writing and reviewing C# scripts, the language's export
constraint, and the toolchain floor.
Live-verified 2027-01-01: the C# docs section was fetched and read from
docs.godotengine.org/en/stable at 4.8-stable — the 4.8-stable facts below
carry their own citations.

**Routing.** C# Godot work routes to the Godot specialist agent
(`agents/godot-specialist.md`); this card is one of the specialist's
family surfaces described in the [godot card](../godot/SKILL.md).

**Refresh trigger.** Re-verify against the live C# docs whenever a Godot
project in scope carries engine-version evidence — a vendored engine
binary, `project.godot` `config/features`, or a declared version pin —
newer than 4.8: the .NET floor and the export constraint are
version-coupled facts, re-read
`tutorials/scripting/c_sharp/c_sharp_basics.html` at that version before
relying on them.

## Facts (4.8-stable, fetched and read 2027-01-01)

- **Toolchain floor:** Godot 4.8 requires **.NET 10 or later**; for the
  editor experience, **Visual Studio 2026** is the supported Visual
  Studio version (c_sharp_basics page; the floor came with GH-123738 per
  the 4.8 migration guide). Newer projects pin their floor in their own
  build manifest — read the consuming project's facts first.
- **No web export:** projects written in C# with Godot 4 currently cannot
  be exported to the web (c_sharp_basics page states this directly).
  Building a C# project for web targets is a known-broken route, not a
  workaround surface.
- **Language version:** engine and example source use **C# 14.0**; the
  style guide's language-specification section carries the mixing
  guidance (c_sharp_style_guide page).
- **Style:** the official C# style guide prescribes the **Allman
  indentation style** with its stated blank-line and line-break rules —
  https://docs.godotengine.org/en/stable/tutorials/scripting/c_sharp/c_sharp_style_guide.html.
- **Diagnostics:** Godot ships C# diagnostics (GD00xx/GD01xx) enforced in
  the editor —
  https://docs.godotengine.org/en/stable/tutorials/scripting/c_sharp/diagnostics/index.html.
- **API differences:** C# mirrors GDScript APIs with documented
  differences — the c_sharp_differences page is the authority when a
  naming gap appears (fetched and read 2027-01-01).
- Engine-file edits route through the project's gdmcp-class MCP tooling
  (never hand-edits); the per-project tooling boundary and the doctrine
  home are in [the Godot tooling guideline](../../guidelines/godot-tooling.md).

## Citations

Primary sources (fetched and read 2027-01-01, 4.8-stable):

- Basics (toolchain floor, web-export constraint): https://docs.godotengine.org/en/stable/tutorials/scripting/c_sharp/c_sharp_basics.html
- Style guide: https://docs.godotengine.org/en/stable/tutorials/scripting/c_sharp/c_sharp_style_guide.html
- Migration guide (GH-123738 floor): https://docs.godotengine.org/en/stable/tutorials/migrating/upgrading_to_godot_4.8.html
