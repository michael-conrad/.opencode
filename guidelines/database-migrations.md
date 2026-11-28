<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, .opencode#2780 (governing spec: upstream ticket .opencode#2780) -->

# Database Migrations — Applied-State Discipline

This document is the deck's canonical guidance for how an agent interacts with
database schema updates (migrations) after they reach a database that keeps
state. It is toolkit-agnostic: the rules name the class — schema update,
applied migration, persistent database. Migration tools (Flyway, Liquibase,
Alembic, Django migrations, and their peers) are named here only as examples of
the class; no tool or toolkit defines the rules' scope.

## The two prohibitions

1. **never modify a database schema update after a persistent database has
   applied it.** Once a persistent database has recorded that it applied a
   schema update, neither action is permitted, in any branch or working tree,
   over any change's life: (a) editing the applied update's file content, and
   (b) re-running the applied update against any database with edited content.
   The prohibition keys on applied state, not on edit time or file age — an
   update file that was committed but never applied anywhere may still be
   edited freely before its first application.

2. **Never execute a schema update against a persistent database from content
   not recorded in any commit.** The content that runs against a persistent
   database must be committed state — captured in a commit first. Dirty
   working-tree content and staged-but-uncommitted content are both outside
   this bar; running either category against a persistent database is
   prohibited.

## Why — the failure class

The prohibitions exist because of how a persistent database records what it
applied. When a migration tool applies a schema update, the database records
apply-time metadata — for example a content checksum, or a row in an
applied-versions table — bound to the exact content present at run time. That
record is never re-validated against anything except the tool's own history:

- Metadata recorded from content that existed only in an uncommitted working
  tree matches content **no commit ever contained**. Even when the schema's
  resulting effects are identical to the final committed version, the recorded
  metadata satisfies no version in the project's history — validation of
  migration state fails permanently, and no future run can pass it.
- Editing the applied file's content cannot reconcile the record either:
  the record binds to the bytes present at apply time, not to any edited
  successor, so re-running or re-validating with edited content fails the same
  way.

The failure is permanent for the database's recorded history. The migration
tool performed as designed both times; the defect is the sequence, which the
prohibitions above prevent.

## Persistence boundary

The prohibitions apply to **persistent databases** — databases whose recorded
apply-time state survives runs, sessions, or environments. Databases that are
ephemeral, throwaway, or in-memory by design — created, used once for
disposable verification, and destroyed (a CI-throwaway instance is the typical
case) — are outside the prohibitions: edits and uncommitted-content runs are
unproblematic there.

Classification uncertainty resolves toward the prohibitions:

- Where it is uncertain whether a database is persistent, treat it as
  persistent — the prohibitions hold.
- Where it is uncertain whether a database has applied an update (recorded
  applies, including partial or failed applies recorded by the tool, count as
  applied), treat it as applied. Re-running unchanged, committed content that
  a tool no-ops or skips as already-applied is outside both prohibitions —
  its content provenance is committed and its content is unmodified.

## The compliant route

Neither prohibition dead-ends schema evolution. The working path is **new,
additive migration content**: to change a schema that any persistent database
has already received updates from, add a new schema update as new content,
committed before it is applied, and apply that new content. Applied updates
become immutable history; new requirements become new additions to that
history.

🤖 Co-authored with AI: OpenCode (huggingface/zai-org/GLM-5.3-Flash)
