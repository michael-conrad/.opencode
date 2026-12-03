#!/usr/bin/env python3
"""Label-hygiene sweep 2026-12-03 (stale needs-approval on closed tickets).

Class rule: a CLOSED ticket does not await developer approval; the
needs-approval label is stale on the closed side. Repair: remove the label
wherever a closed ticket carries it, preserving all other labels byte-exact.

Resumable: both sides re-census at start of each step; any store tool failure
aborts with nonzero exit + evidence on stderr (repair-failure posture).
"""
import json, os, subprocess, sys, time
import yaml

S = "/home/muksihs/git/opencode-config/.opencode/.issues"
TOOL = "/home/muksihs/git/opencode-config/.opencode/tools/local-issues"
REPO = "michael-conrad/.opencode"
LOG = "/tmp/opencode/sweep-2026-12-03.log"

def log(msg):
    line = f"{time.strftime('%H:%M:%S')} {msg}"
    print(line, flush=True)
    with open(LOG, "a") as f:
        f.write(line + "\n")

def local_census():
    out = []
    for n in sorted(os.listdir(S), key=lambda s: (len(s), s)):
        if not n.isdigit():
            continue
        p = os.path.join(S, n, "issue.yaml")
        if not os.path.isfile(p):
            continue
        try:
            rec = yaml.safe_load(open(p)) or {}
        except Exception as e:
            log(f"YAML-LOAD-FAIL {n}: {e}")
            sys.exit(3)
        if rec.get("status") == "closed" and "needs-approval" in (rec.get("labels") or []):
            out.append((n, [l for l in (rec.get("labels") or []) if l != "needs-approval"]))
    return out

# ---- local side ----
census = local_census()
log(f"LOCAL pre-repair count: {len(census)}")
for i, (n, remaining) in enumerate(census, 1):
    arg = ",".join(remaining) if remaining else ""
    r = subprocess.run(
        [TOOL, "update", "--number", f".opencode#{n}", "--labels", arg],
        capture_output=True, text=True,
    )
    if r.returncode != 0:
        log(f"ABORT at local update .opencode#{n} rc={r.returncode}\nSTDERR: {r.stderr.strip()}\nSTDOUT: {r.stdout.strip()}")
        sys.exit(4)
    if (i % 25) == 0:
        log(f"local progress {i}/{len(census)}")
post = local_census()
log(f"LOCAL post-sweep count: {len(post)}")
if post:
    log(f"LOCAL RESIDUAL: {post}")
    sys.exit(5)

# ---- remote side ----
r = subprocess.run(
    ["gh", "api", "--paginate",
     f"repos/{REPO}/issues?state=closed&per_page=100&labels=needs-approval",
     "--jq", ".[] | select(.pull_request == null) | [.number]"],
    capture_output=True, text=True,
)
if r.returncode != 0:
    log(f"ABORT remote census rc={r.returncode}: {r.stderr.strip()[:300]}")
    sys.exit(6)
remote_stale = [int(line.replace("[", "").replace("]", "").strip())
                for line in r.stdout.strip().split("\n") if line.strip()]
log(f"REMOTE pre-repair count: {len(remote_stale)}")
for i, n in enumerate(sorted(remote_stale), 1):
    r2 = subprocess.run(
        ["gh", "issue", "edit", str(n), "--repo", REPO, "--remove-label", "needs-approval"],
        capture_output=True, text=True,
    )
    if r2.returncode != 0:
        log(f"REMOTE-FAIL {n} rc={r2.returncode}: {r2.stderr.strip()[:200]}")
        sys.exit(7)
    if (i % 25) == 0:
        log(f"remote progress {i}/{len(remote_stale)}")

# ---- remote post-verify ----
r3 = subprocess.run(
    ["gh", "api", "--paginate",
     f"repos/{REPO}/issues?state=closed&per_page=100&labels=needs-approval",
     "--jq", ".[] | select(.pull_request == null) | [.number]"],
    capture_output=True, text=True,
)
if r3.returncode != 0:
    log(f"ABORT remote re-census rc={r3.returncode}: {r3.stderr.strip()[:300]}")
    sys.exit(8)
resid = [l.strip() for l in r3.stdout.strip().split("\n") if l.strip()]
log(f"REMOTE post-sweep count: {len(resid)}")
if resid:
    log(f"REMOTE RESIDUAL: {resid}")
    sys.exit(9)

log("SWEEP COMPLETE: local 0 residual, remote 0 residual")
