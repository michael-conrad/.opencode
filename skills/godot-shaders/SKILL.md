---
name: godot-shaders
description: "Load when writing, modifying, or reviewing Godot shader files — .gdshader code, Godot shader language, GDScript-built visual shaders, or shader style conventions in a Godot project. Godot work routes through the godot-specialist agent; when this card loads in the main agent, hand the work to the specialist."
license: MIT
provenance: AI-authored, .opencode#2938
---

<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, .opencode#2938 -->

# godot-shaders

This card owns Godot's shader language (`.gdshader`) as a
language-conventions concern: shader files, the shading language, the
shader reference, and the official style guide's conventions.
Live-verified 2027-01-01: the shaders docs section
(`tutorials/shaders/` — 25 content pages including the style guide and
the shader reference index) was fetched and read from the 4.8-stable
docs tree.

**Routing.** Shader Godot work routes to the Godot specialist agent
(`agents/godot-specialist.md`); this card is one of the specialist's
family surfaces described in the [godot card](../godot/SKILL.md).

**Refresh trigger.** Re-verify against the live shader docs whenever a
Godot project in scope carries engine-version evidence — a vendored
engine binary, `project.godot` `config/features`, or a declared version
pin — newer than 4.8. The style guide and shading-language pages
(`tutorials/shaders/shaders_style_guide.html`,
`tutorials/shaders/shader_reference/shading_language.html`) are the
re-check surfaces.

## Official style-guide conventions (fetched and read 2027-01-01)

- The Godot shader language is close to C-style languages and GLSL; the
  style guide is modeled on Godot's own GLSL formatting.
- **Formatting:** one statement per line; braces on their own lines as
  the guide's complete example shows; members and uniforms declared
  before functions; comments above the lines they clarify or as trailing
  self-documentation per the guide's full example
  (uniform declarations grouped with a type hint, e.g.
  `uniform sampler2D screen_texture : hint_screen_texture, filter_linear_mipmap`).
- The guide is a conventions list, not a rulebook — judgment and
  consistency win when rules conflict with a project's needs (the
  guide's own framing).
- Godot's built-in shader editor applies many of these conventions by
  default.

## Structure facts

- Shader categories carry their own reference pages: canvas item, fog,
  particle, sky, spatial, texture-blit (the shader directory's
  per-category index), plus the shading language, functions, and
  preprocessor pages.
- Compute shaders are first-class (compute_shaders page); visual shaders
  are a node-graph alternative to code shaders (visual_shaders page).
- Engine-file edits route through the project's gdmcp-class MCP tooling
  (never hand-edits); the per-project tooling boundary and the doctrine
  home are in [the Godot tooling guideline](../../guidelines/godot-tooling.md).

## Citations

Primary sources (fetched and read 2027-01-01, 4.8-stable):

- Shaders style guide: https://docs.godotengine.org/en/stable/tutorials/shaders/shaders_style_guide.html
- Shading language reference: https://docs.godotengine.org/en/stable/tutorials/shaders/shader_reference/shading_language.html
- Shaders section: https://docs.godotengine.org/en/stable/tutorials/shaders/
