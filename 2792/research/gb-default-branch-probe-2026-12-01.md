# GitBucket default-branch capability probe — 2026-12-01

Spec premise verification for `.opencode#2792` (R-2 push-ordering setup,
SC-5 provisioning scenario, SC-6 wedge-state injection premise).

## Question

Does the GitBucket forge set a repository's default branch to the
first-pushed branch — the mechanism R-2's setup contract and SC-6's
bad-state injection premise rest on — and does the default stay on the
push-ordering winner when further branches arrive?

## Method

Two empty repositories created on the tests-v2 harness GitBucket container
(the same forge build SC-5/SC-6 will run on), provisioned through the
harness's own `__ensure_gitbucket()` plumbing (idempotent; container
`tests-v2-gitbucket`, image `tests-v2-gitbucket` built from the staged
release WAR, HTTP-ready on host port 32823, admin token minted). Local
throwaway repos pushed branches in two orders via git-over-HTTP
(`root:root@localhost:32823`); `default_branch` read back after each push
through the GitBucket REST read route (`GET /api/v3/repos/root/<repo>`,
the field the deck's carried OpenAPI v4.42.1 documents as readable).

Local scratch: `/tmp/opencode/gb-probe/`. Commands per repo: `git init`,
config identity, `origin` remote to the container URL, per branch
`checkout -b`, one-file commit, `push -u origin <branch>`, then
`GET /api/v3/repos/root/<repo>` → `.default_branch`.

## Results (captured verbatim, 2026-12-01T06:00:49–50Z)

```
--- Probe: repo `probe2-wedge-order`, push order: issues-data main ---
created repo (POST /api/v3/user/repos)
pushed 'issues-data'
default_branch after pushing 'issues-data': **issues-data**
pushed 'main'
default_branch after pushing 'main': **issues-data**

--- Probe: repo `probe2-setup-order`, push order: main issues-data ---
created repo (POST /api/v3/user/repos)
pushed 'main'
default_branch after pushing 'main': **main**
pushed 'issues-data'
default_branch after pushing 'issues-data': **main**
```

## Conclusion

- The wedge state arises by push-ordering on GitBucket: `issues-data`
  pushed first becomes the forge default and remains default after `main`
  exists — the SC-6 bad-state injection premise holds without any API
  write.
- The R-2 contract mechanism holds: `main` pushed first becomes the forge
  default and remains default after `issues-data` exists — provisioning
  push-ordering places the default on the primary trunk by construction.
- Combined with the GitHub-side record (the report's 2026-11-30 live
  evidence, `research/original-report-evidence-2026-11-30.md`: forge
  default followed the store branch pushed first), the
  first-pushed-branch convention is now evidenced on both forge surfaces
  the spec's instruments touch.

## Provisioning transcript (first run, 2026-12-01T06:00:19Z)

```
[gitbucket] building image tests-v2-gitbucket from staged WAR...
[gitbucket] admin token generated
[gitbucket] container tests-v2-gitbucket serving on port 32823
[gitbucket] test repo created via API
```

First probe attempt failed on a malformed remote URL (port embedded as the
HTTP password: `Could not resolve host: root`); corrected to
`http://root:root@localhost:<port>/root/<repo>.git` for the recorded run.
The failed-attempt repos (`probe-wedge-order`, `probe-setup-order`) remain
empty on the ephemeral container data dir (throwaway scratch under the
harness's `tmp/gitbucket-data`).
