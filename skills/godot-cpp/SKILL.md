---
name: godot-cpp
description: "Load when writing, modifying, or reviewing C++ code for Godot via godot-cpp — GDExtension bindings, extension_api.json, SCons/CMake godot-cpp builds, or C++ engine-module questions in a Godot project. Godot work routes through the godot-specialist agent; when this card loads in the main agent, hand the work to the specialist."
license: MIT
provenance: AI-authored, .opencode#2938
---

<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, .opencode#2938 -->

# godot-cpp

This card owns C++ in Godot projects as the **C++ / godot-cpp** surface —
the official GDExtension bindings — not "Godot C++ modules": current
official framing (the docs' C++ section is titled "C++ (godot-cpp)" and
documents godot-cpp as the official C++ GDExtension bindings, maintained
as part of the Godot project).
Live-verified 2027-01-01: the C++ docs section `tutorials/scripting/cpp/`
(about_godot_cpp, GDExtension example, build system) was fetched and read
from the 4.8-stable docs tree.

**Routing.** C++ Godot work routes to the Godot specialist agent
(`agents/godot-specialist.md`); this card is one of the specialist's
family surfaces described in the [godot card](../godot/SKILL.md).

**Refresh trigger.** Re-verify against the live C++/godot-cpp docs
whenever a Godot project in scope carries engine-version evidence — a
vendored engine binary, `project.godot` `config/features`, or a declared
version pin — newer than 4.8. The docs section's pages under
`tutorials/scripting/cpp/` and the godot-cpp repository README are the
re-check surfaces.

## Facts (fetched and read 2027-01-01, 4.8-stable track)

- **godot-cpp** = the official C++ GDExtension bindings
  (https://github.com/godotengine/godot-cpp), built with the GDExtension
  system: it accesses Godot almost the same way engine modules do, with
  access to everything GDScript and C# have plus lower-level engine
  APIs.
- **GDExtension vs C++ modules:** godot-cpp requires compiling only the
  library, not the engine; the same compiled library works in the editor
  and exported projects; modules require recompiling export templates.
  High-performance add-on code and third-party library integration are
  godot-cpp's strengths; engine-source-level changes are the modules
  route, documented under engine details (the docs carry that material
  thinly — treat module-level work as research-before-write).
- **Build systems:** godot-cpp projects build with SCons or CMake
  (the docs' build-system section documents both; the SCons route is the
  godot-cpp examples' route).
- **Example + docs system:** the official GDExtension C++ example and the
  automatic extensions-api docs generation are the section's two worked
  surfaces.
- Engine-file edits route through the project's gdmcp-class MCP tooling
  (never hand-edits); the per-project tooling boundary and the doctrine
  home are in [the Godot tooling guideline](../../guidelines/godot-tooling.md).

## Citations

Primary sources (fetched and read 2027-01-01, 4.8-stable track):

- About godot-cpp: https://docs.godotengine.org/en/stable/tutorials/scripting/cpp/about_godot_cpp.html
- C++ section home: https://docs.godotengine.org/en/stable/tutorials/scripting/cpp/
- godot-cpp repository: https://github.com/godotengine/godot-cpp
