---
name: playwright-cli
description: "Load before any browser automation — navigating pages, filling forms, capturing snapshots, verifying web UIs, scraping rendered content, or recording browser traces. Load proactively whenever the web work needs a full browser: any searching task whose result surfaces are browser-rendered (search-result pages included — whether JS-heavy, bot-walled, or login-gated) and any remote site needing a full browser; the browser-session posture matrix decides the launch. A search/fetch response returning shell HTML is escalation evidence, not the entry point: render it with this card and observe what the page actually shows. Close managed browser sessions when done."
license: MIT
provenance: AI-authored, .opencode#2490
---

<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, .opencode#2490; posture doctrine corrected to developer-in-the-loop scoping + agent-solo matrix, .opencode#2858; mechanics live-verified against upstream @playwright/cli v0.1.27 docs, 2026-12-18 -->

<!-- Currency row (R-5, .opencode#2836): this card's browser-session and CLI
mechanics are live-verified against upstream @playwright/cli v0.1.27
documentation, 2026-12-18. Refresh trigger: before work relies on or extends a
mechanic stated here after the stated verification date, re-read the current
@playwright/cli documentation; a reliance without the re-verification states
the verified version it relies on. -->

# playwright-cli — browser automation

**Provisioning duty.** The first browser need for a search task or remote
site triggers the provisioning runbook — a fresh checkout with no
`<project-root>/.tools/node/` never justifies dropping the task to curl or
raw fetches. The CLI is vendored per-project at `<project-root>/.tools/node/`
(gitignored; a fresh checkout has none) — invoke it PATH-prefixed:
`PATH=<project-root>/.tools/node/bin:$PATH playwright-cli …`. Full setup
runbook, including the Xvfb virtual-display recipe and the login-once flow
(planting saved logins in the profile): Read [the provisioning runbook](references/install.md).

## Browser-session posture

The **developer-in-the-loop posture** — Microsoft Edge channel plus the
durable saved profile plus a headed window on the main desktop —
`--browser msedge --persistent --profile ~/.cache/ms-playwright/daemon/ud-bl-persist --headed` —
is the pattern of record for login-once flows and interactive verification
where a human participates in the window. It is not a blanket default launch
for all browsing.

**Posture matrix.** Entry condition — two legs: session display availability
and participation class.

- **A display is present and the user interacts in the window** → the
  developer-in-the-loop posture above (headed, msedge, durable profile).
- **Agent-solo** (no human in the loop, with or without a display) →
  headless with the durable profile is the default attempt for any
  searching task or remote site needing a full browser. Where a headless
  attempt is defeated by observation — wall clearance headless cannot pass,
  a display-bound capability — escalate to the Xvfb virtual-display run
  (recipe in the runbook), still under the durable profile.
- **Interaction need with no display available** — a login-once or
  interactive step arising in an agent-solo session is not a
  developer-in-the-loop posture: the non-headed branch serves the browsing,
  and the interaction need is reported back for the developer to perform
  when a display is available.

**Channel.** Agent-solo browsing carries no blanket channel default — the
channel is selected per site (or site class) by observed result, the same
observation-bound shape as the per-site exception below. **Per-site
exception (retained):** msedge is the developer-in-the-loop pairing of
record, not a per-site mandate — where a particular site demonstrably works
better under a different browser, that browser serves that site. The
exception is site-scoped and observation-bound: it is a named deviation
backed by an observed result, never an improvised alternate channel and
never a wholesale channel downgrade.

**Durable saved profile.** The profile is the posture-independent blanket
requirement for bot-walled and login-gated sites — it is load-bearing under
every sanctioned launch posture: headed with the user on the main desktop,
virtual display, or headless.

Provisioning mechanics, launch recipes, and the Xvfb escalation:
Read [the provisioning runbook](references/install.md).

1. **Snapshot first.** Capture the page state before acting; navigate by
   observed structure, not by guessed selectors.
2. **Act, then verify.** Each interaction (fill, click, submit) is followed by
   a snapshot or assertion of the resulting state.
3. **Sessions.** Manage browser lifecycle deliberately — reuse a session for
   related steps, close it when done; never leave orphan browsers.
4. **Storage state** (cookies/local storage) is saved and restored for login
   flows instead of re-authenticating per step.
5. **Evidence.** Snapshots and traces are the verification artifacts for
   UI-work claims.

