---
name: gb-cli
description: "Load before any command or code that contacts GitBucket — using the gb CLI, GitBucket API calls, or anything needing GitBucket credentials for issues, pull requests, releases, or repository operations. Also load when authoring or running test-harness scenarios, scripts, or automation that will invoke gb or GitBucket endpoints at runtime, and when any GitBucket operation fails or behaves unexpectedly. Authentication is built into gb; never hand-roll GitBucket API code or hunt for credentials. One load does not carry across operation classes: before your first GitBucket contact in a new class (issues ↔ pull requests ↔ API passthrough), load this card again — even though it is already in context."
license: MIT
provenance: AI-authored, .opencode#2490; .opencode#2564; .opencode#2589; .opencode#2547; .opencode#2382; closing-keyword contract, .opencode#2658; web-fallback reality + attempt-first rule, .opencode#2722; label/body deviation completion, .opencode#2331
---

<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, .opencode#2490; .opencode#2564; .opencode#2589; .opencode#2547; .opencode#2382; closing-keyword contract, .opencode#2658; web-fallback reality + attempt-first rule, .opencode#2722; label/body deviation completion, .opencode#2331 -->

# gb-cli — GitBucket operations

1. **Auth first.** Verify gb authentication before operations; credentials are
   the CLI's job — no bespoke auth code, no credential hunting.
2. **Prefer native commands.** Issues, PRs, labels, milestones, releases have
   gb subcommands; `gb api` is the passthrough for gaps. Pass content-bearing
   arguments from files — the preferred pattern is
   `--long-option="$(cat file.md)"` (e.g. `gb issue comment 12
   --body="$(cat msg.md)"`, `gb pr create --body="$(cat body.md)"`); `gb api`
   JSON payloads go via `--input <file|->`.
3. **Construct carefully, inspect output.** Verify command shape; inspect real
   output rather than assuming success. `gb <cmd> --help` before guessing.
   Before every gb contact, run the class check —
   - last gb class contacted: issues / PRs / API / none
   - class of the command about to run
   - different class → load this card again first (one load does not carry
     across classes).
4. **Platform awareness.** GitBucket API differs from GitHub's — consult the
   gb help, not GitHub assumptions, when behavior surprises. Known gaps:
   plain-issue state mutation is absent from GitBucket's GitHub-compatible
   API (`PATCH .../issues/{n}` → 404) — the body case included: a title/body
   edit through REST `PATCH` hits the same 404. The sanctioned body (and
   title) edit route is the native `gb issue edit <N>` with `-t/--title` /
   `-b/--body`, passing content from files via
   `gb issue edit <N> --body="$(cat file.md)"` (evidenced 2026-11-20,
   `.opencode#2761`). Its label/assignee flags (`--add-label`,
   `--remove-label`, `--add-assignee`, `--remove-assignee`) are not a working
   label-mutation path on GitBucket — the web fallback cannot edit labels
   (evidenced failing 2026-10-05, `.opencode#2331`, tomcat-0002.newsrx.com);
   labels mutate only through the object-form PUT label route above, and on
   instances without label-fallback evidence the flags remain attempt-first
   subjects under rule 7. When REST issue edit is unavailable on the
   instance,
   `gb issue edit` falls back on its own; the fallback completes
   non-interactively in a no-tty shell under stored token credentials
   ("Notice: REST issue edit is unavailable on this GitBucket instance; using web fallback.")
   — an agent-runnable success path, not a developer handoff. PR state
   mutation is conditional:
   the raw `PATCH .../pulls/{n}` endpoint accepts `state`, but `gb pr close`
   fails with HTTP 404 on GitBucket in every condition observed
   (.opencode#2382, pinned by reproduction: head branch deleted, base branch
   deleted, both deleted, and even with branches intact). Close a PR with
   `gb pr edit <N> --state closed --web` instead. The `--web` fallback
   completes non-interactively in a no-tty shell under stored token
   credentials — observed 2026-11-06 (.opencode#2722: stdin closed, no tty,
   exit 0, `✓ Updated pull request #N`): attempt it in the session's own
   shell first; it is an agent-runnable route, not a developer handoff.
   `gb pr edit` without `--web` reports "REST PR edit is unavailable" on
   GitBucket.
   GitBucket's issue-label REST routes, by contrast, work through the `gb api`
   passthrough — evidenced 2026-11-18 (NewSRX-Tech-LLC/CrossrefAbstracts#78):
   `GET repos/{owner}/{repo}/issues/{n}/labels` lists an issue's labels, and
   object-form `PUT repos/{owner}/{repo}/issues/{n}/labels` replaces the label
   set via the `--input` JSON payload pattern (e.g. `--input <file|-` holding
   `{"labels":["spec"]}`) — the sanctioned label-mutation route. The remaining
   payload forms carry dated deviation evidence (2026-10-05, `.opencode#2331`,
   xBaseJ#62): object-form
   `POST repos/{owner}/{repo}/issues/{n}/labels` is rejected with HTTP 500,
   and a raw-array body (`["label-a", ...]`) silently wipes all existing
   labels off the issue — no error surfaced; the loss surfaced only via label
   readback, wiped set including the issue's `needs-approval` authorization
   label, restored only because readback caught it immediately.
   Read-back-after-write is mandatory for every GitBucket label mutation:
   read the issue's labels back after each write, before any dependent step —
   readback is what keeps the agent's view of remote label state true.
   Do not generalize the plain-issue state-mutation gap
   (`PATCH .../issues/{n}` → 404) to the label endpoints. Label-endpoint
   methods other than the two evidenced above are attempt-first
   subjects under rule 7 — attempt them and report only evidenced results;
   they are asserted-working never.
   The merge itself is a human gate — the agent merges nothing; read the
   human-merge-gate statements in this deck's PR card and its instruction
   floor. Closing a pull request is not merging
   it: the raw `PATCH .../pulls/{n}` endpoint with `state: closed` closes
   the PR without merging and produces no closing-keyword closure of the
   linked issues. GitBucket's issue API reports `state` but not
   `closed_at`.
5. **Non-interactive issue state changes.** Close/reopen an issue in scripts
   via the comments route's `action` parameter:
   `gb api -X POST repos/{owner}/{repo}/issues/{number}/comments?action=close --input <file|->`
   (`?action=reopen` to reopen). The JSON body must be
   non-empty (e.g. `{"body":"closing"}`); token auth; each change writes the
   same system comment the web UI button writes. Never implement this with
   session cookies or account passwords.
6. **Failures are information.** Diagnose from stderr; never retry blind.
7. **Attempt-first (authenticated tooling).** A can't-run conclusion about an
   authenticated tool (`gb`, and the same discipline wherever the floor lists
   authenticated access) is never made from a card premise or a documented
   limitation — the sanctioned command is attempted in the session's own
   shell first, and work routes to the developer (report-with-halt) only on
   an evidenced failure. (.opencode#2722: a false "prompts for password"
   premise stood behind two run-vs-handoff misdecisions in one session.) A
   capability conclusion about an endpoint class *different* from the one that
   failed — or whose failure came from a web fallback — requires an attempted
   `gb api` passthrough call in the session's own shell before any
   "unsupported"/"cannot edit" report: the generalization from one unavailable
   endpoint to its sibling endpoints is the observed fabrication shape
   (.opencode#2751).

🤖 Co-authored with AI: OpenCode (huggingface/zai-org/GLM-5.3-Flash)
