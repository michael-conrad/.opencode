<!-- Preserved-boundary + floor byte-identity verification, .opencode#2912; executed 2026-12-30 on feature/2912-outside-cycle-premise @ 9e302d978 -->

## SC-6 — preserved classes in the amended implement card (bounded read)

- Fact-based reserve enumeration present: `implement/SKILL.md` — grep
  "Fact-based reserve" line 101, "obtainable-tooling or environment" line
  103; reserve sentence "report-and-wait remains the disposition for the
  fact-based blocker classes, and the carve-out never extends to them" intact.
- Developer-authored boundary present: "The hard boundary holds:"
  line 97; "developer-authored specs, developer-authored plans, and
  externally-set scope are not carved out — a remedy touching developer
  content or a surface beyond the current work's own artifacts proceeds
  only under the existing authorization gates" intact.
- Outside-cycle trigger (new, lines 62–87) scoped to agent-authored /
  agent-managed artifacts: its Report-not-halt sentence names the remedy
  class "an amendment to an agent-authored or agent-managed artifact" and
  restates the unchanged reserve ("a fact-based blocker no existing card
  procedure covers keeps report-and-wait") and the developer-owned boundary
  ("a remedy touching developer-owned content or scope proceeds only under
  the existing authorization gates") — no extension either text implies.
- Mid-cycle machinery sentences unchanged (blocker-first ordering,
  carve-out, bounded narration at lines 88–113 in the amended file).

## SC-8 — floor byte-identity

- Pre-change commit: `e3310d7776c6a9e5554c2d073c42d2b5cbef4fb5`
  (verified trunk tip, branch base).
- `git diff --stat $pre..HEAD -- floor.md` → empty (exit 0, no output).
- sha256 `pre:floor.md` = `5bdf73df8b51be8d6cced61b3bc72b46de144e338a2ac08f83a01b5fb4ad7665`
- sha256 `HEAD:floor.md` = `5bdf73df8b51be8d6cced61b3bc72b46de144e338a2ac08f83a01b5fb4ad7665`
- Byte-identical: PASSED.
