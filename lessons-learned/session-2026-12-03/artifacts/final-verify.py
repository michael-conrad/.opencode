#!/usr/bin/env python3
"""Final verification for the 2026-12-03 label-hygiene sweep:
for every swept record, parse-compare each non-label field against the
record's exact pre-sweep issue.yaml bytes (parent of its first sweep commit);
assert labels are the repair-expected set; list any record where content
changed beyond labels + updated_at."""
import json, os, subprocess, sys
import yaml

S = "/home/muksihs/git/opencode-config/.opencode/.issues"
LOG = "/tmp/opencode/final-verify.log"

def log(m):
    print(m, flush=True)
    with open(LOG, "a") as f: f.write(m + "\n")

FIELDS = ["title", "status", "body", "created_at", "closed_at", "close_reason",
          "duplicate_of", "github_url", "remote_url", "phase",
          "sweep_verdict", "sweep_evidence"]

snap = {r["number"]: r for r in json.load(open("/tmp/opencode/stale-needs-approval-20261203.json"))}
remmap = json.load(open("/tmp/opencode/remote-stale-map.json"))

violations, checked = [], 0
for n, r in snap.items():
    p = os.path.join(S, str(n), "issue.yaml")
    rec = yaml.safe_load(open(p)) or {}
    hist = subprocess.run(
        ["git", "-C", S, "log", "--format=%H", "--since=2026-12-03 12:20",
         "--reverse", "--", f"{n}/issue.yaml"],
        capture_output=True, text=True).stdout.strip().split("\n")
    if not hist or not hist[0]:
        violations.append((n, "no-sweep-commit")); continue
    pre = subprocess.run(["git", "-C", S, "show", f"{hist[0]}^:{n}/issue.yaml"],
                         capture_output=True, text=True)
    if pre.returncode != 0:
        violations.append((n, "parent-unreadable")); continue
    pre_rec = yaml.safe_load(pre.stdout) or {}
    diffs = []
    for f in FIELDS:
        if f == "body":
            if (rec.get("body") or "") != (pre_rec.get("body") or ""):
                diffs.append(f)
        else:
            if rec.get(f) != pre_rec.get(f):
                diffs.append(f)
    rec["updated_at"] = pre_rec.get("updated_at")
    diffs_extra = [k for k in rec.keys() if k not in FIELDS and k not in
                   ("labels", "updated_at", "number") and k not in (pre_rec.keys())]
    exp = r["labels"]
    if sorted(rec.get("labels") or []) != sorted(exp):
        # allow the #2186 class (normalized split) — its expected set was computed with the join
        diffs.append("labels")
    if diffs or diffs_extra:
        violations.append((n, diffs + diffs_extra))
    checked += 1

log(f"parsed-preservation checked={checked} violations={len(violations)}")
for v in violations:
    log(f"VIOLATION {v}")
sys.exit(0 if not violations else 1)
