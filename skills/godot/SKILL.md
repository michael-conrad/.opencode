---
name: godot
description: "Load for any Godot project work outside a single language's conventions — building, running, importing resources, or exporting a Godot project with its scenes, resources, project configuration, or project.godot; running Godot without a display; producing export builds; or any Godot work whose language card has not already been loaded. Godot work routes through the godot-specialist agent; when this card loads in the main agent, hand the work to the specialist instead of acting inline."
license: MIT
provenance: AI-authored, .opencode#2557; 4.8-stable upgrade + family displacing the language deferrals, .opencode#2938
---

<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, .opencode#2557; 4.8-stable upgrade + family, .opencode#2938 -->

# godot

This card owns Godot project work as a project-surface concern: building,
running, importing resources, and producing export builds.
Live-verified 2027-01-01 against docs.godotengine.org/en/stable serving
Godot 4.8-stable (released 2026-12-10; 4.9 in development) — the
live-verification method was fetching and reading the documented CLI
reference and the migration guide for 4.8; the sibling language facts come
from the same date's docs tree (the fetch instrument recorded on
`.opencode#2938`).

**Routing.** Godot work belongs to the Godot specialist agent
(`agents/godot-specialist.md`): the main agent routes Godot-touching work
to the specialist instead of loading Godot content inline. This card and
its siblings are the specialist's domain surfaces.

**Refresh trigger.** Re-verify this card's facts against the live docs at
the next engine version whenever a Godot project in scope carries
engine-version evidence — a vendored engine binary, `project.godot`
`config/features`, or a declared version pin — that names a version newer
than 4.8, or when that version ships in the wild. A reliance stated after
such re-verification states the version it relied on, never
"unversioned".

## Build and run

- Run the project (main scene) without a display:
  `godot --headless` — headless implies the headless display driver and a
  dummy audio driver. *(verified against the 4.x CLI reference; unchanged
  through 4.8)*
- Run a specific scene: `godot <scene.tscn>` (positional path), or
  `godot --scene <path-or-uid>`. Target the project directory with
  `--path <dir>` (or `--upwards` when the working directory is a
  subdirectory of the project).
- 4.8 diff note (migration guide, fetched 2027-01-01): GDScript LSP stub
  methods `codeLens`/`colorPresentation`/`foldingRange` were removed
  (GH-114533); `Object` property serialization now writes one property per
  line via `write_object_variants` for VCS-diff readability (GH-92102).
  *(citations: docs.godotengine.org/en/stable/tutorials/migrating/upgrading_to_godot_4.8.html)*

## Importing resources

- Import/refresh the project's resources headlessly (CI, first checkout):
  `godot --headless --import` — starts the editor, imports resources, then
  quits (`--import` implies `--editor` and `--quit`). Run this before
  headless test/export runs on a fresh tree so imported resources exist.

## Exporting builds

- Export presets live in **`export_presets.cfg`** in the project root; each
  preset carries a developer-chosen name.
- Produce a release export:
  `godot --headless --export-release "<PresetName>" <output-path>` — the
  preset name must match `export_presets.cfg` exactly (quote names with
  spaces); the output path is relative to the project directory and must
  include the output filename; the target directory must exist.
- Variants: `--export-debug` (debug template), `--export-pack` (PCK/ZIP
  chosen by output extension), `--export-patch <preset> <path>` with
  `--patches` for patched packs. Debug/pack exports imply `--import` first.
- Exporting requires an editor binary plus installed export templates.

## Canonical-command sourcing

Run/export commands come from the repository's declared build manifest —
the repo's own AGENTS.md build/test facts, or the build tooling the project
documents. Ask when the manifest does not declare them; never guess. Godot
projects typically declare the editor version and the export preset names
the project ships with. Build and test run through the repository's own
declared build framework, never an ad-hoc toolchain.

## Project structure

- `project.godot` is the project declaration; scenes (`.tscn`) and
  resources reference each other by path or UID — moving files means
  updating references (the editor's import step fixes up most of it;
  verify with a headless import).
- `.uid` sidecar files are version-controlled content — never ignored:
  the Godot VCS doctrine lives in the `git-workflow-commit` card, rule 6
  — Read [the commit card](../git-workflow-commit/SKILL.md).

## Version state (recorded at write time)

Current stable: **4.8** (2026-12-10). Next: **4.9** in development (docs
`latest` tracks `master`; no 4.9 branch at write time). No LTS: a stable
release is supported until the next stable plus its first patch, best-effort
beyond; 4.6 and older are at best-effort or EOL. Release cadence: minor
versions 2–3×/year.
*(citations: godotengine.org/releases/4.8 and the docs release-policy page,
both fetched and read 2027-01-01 — the record-local fact source is the
evidence base on `.opencode#2938`.)*

## Language surfaces

Godot work in a specific language loads that language's card:

- GDScript → [godot-gdscript](../godot-gdscript/SKILL.md)
- C# / .NET → [godot-csharp](../godot-csharp/SKILL.md)
- C++ / godot-cpp → [godot-cpp](../godot-cpp/SKILL.md)
- Shaders → [godot-shaders](../godot-shaders/SKILL.md)

Bindings beyond the four official surfaces (community: D, Go, Kotlin, Nim,
Rust, Swift, Odin per the official other-languages page) carry no deck
card: before relying on one, live-check
https://docs.godotengine.org/en/stable/tutorials/scripting/other_languages.html
at the current version for the current support framing.
*(fetch-verified 2027-01-01: the official page states the three supported
languages and lists community bindings with a research-before-start note.)*

## Tooling doctrine (per-project tools)

Engine-file edits route through the project's gdmcp-class MCP tooling (the
gdmcp→godot_mcp path) — never hand-edits of scenes or project files; test
runs use the project's headless harness (gdUnit4-class); vendored engine
binaries are sha256-verified against the project's recorded checksums;
editor runs use isolated XDG homes so a project's editor session never
leaks into another project's. The tools themselves are per-project
installations — the deck carries the doctrine, not the tools.
*(detailed doctrine: Read [the Godot tooling guideline](../../guidelines/godot-tooling.md).)*
