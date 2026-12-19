<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, .opencode#2587; developer-in-the-loop scoping + Xvfb escalation mechanics, .opencode#2858; mechanics live-verified against upstream @playwright/cli v0.1.27 docs, 2026-12-18 -->

<!-- Currency row (R-5, .opencode#2836): this reference's install and
escalation mechanics are live-verified against upstream @playwright/cli
v0.1.27 documentation, 2026-12-18. Refresh trigger: before work relies on or
extends a mechanic stated here after the stated verification date, re-read
the current @playwright/cli documentation; a reliance without the
re-verification states the verified version it relies on. -->

# playwright-cli — provisioning runbook

The CLI is vendored per-project at `<project-root>/.tools/node/`. That path is
gitignored (matches the vendored-tooling pattern of `formal-tooling`'s
`.tools/z3/`), so a fresh checkout has no toolchain — provision it on first
use.

## 1. Check

```sh
PATH=<project-root>/.tools/node/bin:$PATH playwright-cli --version
```

A version string on stdout (observed: `0.1.21`) means the toolchain is
present and working — stop here.

## 2. Install

Unpack an official Node.js distribution (v22.x) to `<project-root>/.tools/node/`:

```sh
mkdir -p <project-root>/.tools
tar -xzf node-v22.x.y-linux-x64.tar.xz -C <project-root>/.tools
mv <project-root>/.tools/node-v22.x.y-linux-x64 <project-root>/.tools/node
```

Then install the CLI globally under the vendored toolchain:

```sh
PATH=<project-root>/.tools/node/bin:$PATH npm install -g @playwright/cli
```

## 3. Verify

```sh
PATH=<project-root>/.tools/node/bin:$PATH playwright-cli --version
```

Must print a version string. Cross-check the global install:

```sh
PATH=<project-root>/.tools/node/bin:$PATH npm ls -g
```

lists `@playwright/cli` alongside `npm` and `corepack`.

## Hazard — bare invocation

Never run bare `playwright-cli …`. It resolves the ambient system node (e.g.
Node 18) and dies at Playwright's Node-20 version check:

```
You are running Node.js 18.19.1. Playwright requires Node.js 20 or higher.
```

Always PATH-prefix with `<project-root>/.tools/node/bin:$PATH`.

## 4. Browser channel — msedge presence check

The browser-session doctrine (posture matrix, channel, durable profile) is
owned by the skill card:
Read [the browser-session posture](../SKILL.md).

Check for the Microsoft Edge channel:

```sh
command -v msedge || test -x /opt/microsoft/msedge/msedge && /opt/microsoft/msedge/msedge --version
```

A version string means the channel is present. If the check fails, jump to
[8. Absent channel](#8-absent-channel---provision-a-vendor-build-into-tools-tree).

## 5. Launch commands

The msedge + `--persistent` + `--profile` + `--headed` pairing is the
**developer-in-the-loop posture** — login-once flows and interactive
verification where a human participates in the window. It is not a blanket
default launch for all browsing; agent-solo sessions follow the card's
posture matrix (headless default attempt, Xvfb escalation):
Read [the browser-session posture](../SKILL.md).

Developer-in-the-loop launch (headed window on the main desktop):

```sh
PATH=<project-root>/.tools/node/bin:$PATH \
  playwright-cli open --browser msedge --persistent \
  --profile ~/.cache/ms-playwright/daemon/ud-bl-persist --headed
```

Agent-solo default attempt (headless, same durable profile):

```sh
PATH=<project-root>/.tools/node/bin:$PATH \
  playwright-cli open --browser msedge --persistent \
  --profile ~/.cache/ms-playwright/daemon/ud-bl-persist
```

- `--browser msedge` — the Microsoft Edge channel (developer-in-the-loop
  pairing of record; agent-solo channel selection is per-site, by observed
  result).
- `--persistent --profile …` — the durable saved profile of record; the live
  login-bearing path (`~/.cache/ms-playwright/daemon/ud-bl-persist`). The
  profile is the posture-independent blanket requirement: it serves under
  the headed, virtual-display, and headless postures alike. Never rewrite
  the path here if the daemon cache moves — the card text and this runbook
  change together at that time.
- `--headed` — developer-in-the-loop posture only; the agent-solo branch
  opens headless (Xvfb recipe below when a headless attempt is defeated by
  observation).

The doctrine — the posture matrix, its entry condition, the per-site
channel exception, and the durable-profile requirement — is stated once in
the card; Read [the browser-session posture](../SKILL.md).

## 6. Xvfb virtual display — the observation-backed escalation

The escalation route lives in the card's posture matrix: agent-solo
sessions attempt headless with the durable profile first; the Xvfb run
serves only after a headless defeat is **observed** — a wall the headless
channel cannot pass, or a display-bound capability. Mere absence of a
display never routes here by itself: the non-headed flow (headless
attempt) applies, escalation or not.

**Preconditions.**

1. The headless attempt with the durable profile (§5's second command) was
   tried and defeated by observed result.
2. The host carries the `xvfb` package — check for it before relying on the
   recipe:

   ```sh
   command -v Xvfb || command -v xvfb-run
   ```

   If the check fails, provision it through the host's package route (e.g.
   `apt-get install xvfb`) — the same check-then-provision pattern §1 → §2
   applies for the toolchain. The escalation never fails silently on a
   machine without the package: an unverifiable host (no install route)
   is reported back, not improvised around.
3. Display availability is irrelevant to posture selection for agent-solo
   work — the `$DISPLAY` presence check selects the headed posture only
   when **both** matrix legs hold (a display present **and** the
   developer-in-the-loop participation class); agent-solo sessions follow
   the non-headed flow regardless of `$DISPLAY`.

**Recipe** — wrap the durable-profile launch command in a virtual display:

```sh
# one-shot, xvfb-run (preferred):
xvfb-run -a env PATH=<project-root>/.tools/node/bin:$PATH \
  playwright-cli open --persistent \
  --profile ~/.cache/ms-playwright/daemon/ud-bl-persist --headed

# or manual, against a persistent display:
Xvfb :9 -screen 0 1280x1024x24 &
DISPLAY=:9 PATH=<project-root>/.tools/node/bin:$PATH \
  playwright-cli open --persistent \
  --profile ~/.cache/ms-playwright/daemon/ud-bl-persist --headed
```

The durable-profile path stays exactly the §5 path; the virtual display
changes only how the headed window is hosted, never the profile.

## 7. Login once — plant saved logins in the profile

One developer-performed step per site; the deck never touches credentials:

1. Launch the developer-in-the-loop headed window (§5's first command)
   against the target site. When no display is available in the current
   session, the interaction need is reported back for the developer to
   perform when a display is available — it never substitutes the
   agent-solo non-headed flow for the login window.
2. The developer signs in manually in the browser window.
3. Cookies/session state land in the durable profile and persist across
   sessions — every later launch of the same command reuses them, on any
   site previously signed in.

## 8. Absent channel — provision a vendor build into `.tools/` tree

Only when the presence check (§4) fails on the machine: the sanctioned
target is the gitignored `<project-root>/.tools/` tree (mirroring the
vendored-Node pattern of §2), never a system-package or `/opt` install and
never an improvised alternate channel. Absence is a provisioning trigger —
not a license to switch channels (the card's per-site exception answers
observed site function, not channel absence).

Download the official vendor build (Microsoft Edge for Linux) into the
gitignored tree and unpack it:

```sh
mkdir -p <project-root>/.tools
# fetch the official vendor distribution for the platform and unpack it:
# e.g. microsoft-edge-stable_*_amd64.deb → extracted under <project-root>/.tools/msedge/
```

Then point the channel at the `.tools/` build via the CLI's JSON config
(`--config`, default `.playwright/cli.config.json`), whose `browser`
section takes `launchOptions` (the settings surface for `channel`,
`executablePath`, `headless`, etc.) — the launchOptions point at the unpacked
`.tools/` binary. The profile of record stays unchanged (§5's command,
same `--profile` path).

---

