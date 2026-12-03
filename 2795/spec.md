# Record — .opencode#2795: external security-review heads-up (guidance issued; closed not planned)

## Provenance and registration

- Remote tracker record: github.com/michael-conrad/.opencode issue 2795,
  filed by ujjwalD16 (external; account created 2026-08-23, first and only
  contact with this repository), state OPEN at review time (2026-12-03),
  no comments, no labels. The remote-assigned number 2795 is the identity
  anchor.
- Local record registered 2026-12-03 through the mirror-repair path
  (issues card §7): the remote issue's local record was absent on
  discovery during the developer-directed review. Registration ran after
  the store session-start sequence (`init` + `sync`; both repos
  `up_to_date`). The tool's local-only-registration warning (#2723) fired
  by construction; it does not apply here — the number was already
  remote-reserved by the external filing, and the work proceeds on the
  remote surface, not hidden.
- Remote URL: https://github.com/michael-conrad/.opencode/issues/2795

## Ticket content (mirrored from the remote body)

The external reviewer started an independent security review of the
repository at commit 81ac6934 (merge of PR #2785, 2026-11-30). Both scan
runs hit their tooling's runtime limit part-way. They report no findings
and no verdict — explicitly declining to judge from unsound evidence — and
ask for scoping guidance: a recommended smaller scope, areas to avoid,
and generated files to skip.

## Review findings (agent-verified 2026-12-03)

- Claim verification: commit 81ac6934 is real and recent; tracked file
  count at the deck checkout 3c168032 is 1,125 — the issue's "around
  1,110 components" is accurate; the named area split (tools, skills,
  plugins, tests, attic) matches the tree.
- Live agent-facing surface ≈120 tracked files: tools/ 29, skills/ 78,
  plugins/ 3, hooks/ 2, agents/ 4, guidelines/ 3, prompts/ 1 — largely
  markdown/YAML configuration; the executable subset is hooks/, tools/,
  plugins/, scripts/.
- Retired/harness material ≈983 files (≈87% of the tree): attic/ 458
  (unloaded per the repo AGENTS.md — "preserved, unloaded"), tests-v2/ 471,
  tests/ 44, test-artifacts/ 10.
- Vendored/untracked: node_modules/ and vector_db/ are gitignored
  working-copy artifacts; package-lock.json and uv.lock are lockfiles.
- No SECURITY.md or CONTRIBUTING.md exists — the requested guidance had to
  be authored fresh; no existing review-policy doc existed to point to.
- Author assessment: good-faith engagement — no payment ask, no scan-report
  links, no threat language; the specificity (real SHA, accurate counts)
  evidences genuine contact with the repository. No security exposure is
  raised by the ticket itself (it discloses nothing; it announces only an
  interrupted scan).

## Disposition (developer-directed, 2026-12-03)

Developer instruction: "respond with your recommendations then close the
spec as 'won't fix'."

1. Stakeholder response posted on the tracker carrying the scoping
   guidance (correspondence gate: developer-directed reply to the
   requester's own guidance request on the tracker surface; identity
   byline applied per the correspondence card).
2. GitHub issue closed with reason "not planned" (the developer's
   "won't fix" closure; no repository change is needed).
3. Local record reconciled to the same closed state — status closed,
   reason not_planned — and the stakeholder notice recorded via the store
   comment (type stakeholder).

No work spec is opened on this ticket: the review it announces is external
and unsolicited, the ticket discloses no findings requiring remediation,
and the developer directed closure. Any findings from the requester's
re-scoped review arrive as new issues and would be triaged then.
