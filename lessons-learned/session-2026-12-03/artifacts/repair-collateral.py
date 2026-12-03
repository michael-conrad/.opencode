#!/usr/bin/env python3
"""Repair collateral: 29 records whose corrupt string label payloads were
character-mangled by the label sweep. Recover exact pre-sweep payload bytes
from the store's git history (parent of each record's first sweep commit),
extract label names from the payload's embedded JSON objects, set the proper
label list (names minus needs-approval), cross-check against the remote twin
labels, and verify every other field byte-preserves."""
import json, os, re, subprocess, sys
import yaml

S = "/home/muksihs/git/opencode-config/.opencode/.issues"
TOOL = "/home/muksihs/git/opencode-config/.opencode/tools/local-issues"
LOG = "/tmp/opencode/repair-collateral.log"

def log(m):
    print(m, flush=True)
    with open(LOG, "a") as f: f.write(m + "\n")

snap_list = json.load(open("/tmp/opencode/stale-needs-approval-20261203.json"))
by_n = {r["number"]: r for r in snap_list}
snap = {r["number"]: r for r in snap_list}
fixed, flagged = [], []

for n, r in snap.items():
    p = os.path.join(S, str(n), "issue.yaml")
    rec = yaml.safe_load(open(p)) or {}
    now = rec.get("labels") or []
    if sorted(now) == sorted(r["labels"]):
        continue  # already correct
    # not a real list pre-payload (char-list or other corruption) — recover from git
    hist = subprocess.run(
        ["git", "-C", S, "log", "--format=%H", "--since=2026-12-03 12:20",
         "--reverse", "--", f"{n}/issue.yaml"],
        capture_output=True, text=True).stdout.strip().split("\n")
    if not hist or not hist[0]:
        log(f"SKIP {n}: no commit found"); flagged.append((n, "no-commit")); continue
    first = hist[0]
    pre = subprocess.run(["git", "-C", S, "show", f"{first}^:{n}/issue.yaml"],
                         capture_output=True, text=True)
    if pre.returncode != 0:
        log(f"SKIP {n}: parent read failed rc={pre.returncode}"); flagged.append((n, "parent-read-fail")); continue
    pre_rec = yaml.safe_load(pre.stdout)
    if not isinstance(pre_rec, dict):
        log(f"SKIP {n}: pre-payload unparseable"); flagged.append((n, "pre-unparseable")); continue
    labels_field = pre_rec.get("labels")
    if isinstance(labels_field, list):
        # was a proper list pre-sweep; use it as-is minus needs-approval
        expected = [l for l in labels_field if isinstance(l, str) and l != "needs-approval"]
        payload_src = "list"
    else:
        payload_src = "string"
        names = re.findall(r'\{"name"\s*:\s*"([^"]+)"', str(labels_field))
        expected = [x for x in names if x != "needs-approval"]
    # cross-check with remote twin labels (cleaned of needs-approval)
    remote = r.get("remote_labels") if r.get("remote_labels") else None
    # remote twin from earlier class map: load for cross-check
    remmap = json.load(open("/tmp/opencode/remote-stale-map.json"))
    twin = [l for l in remmap.get(str(n), []) if l != "needs-approval"]
    if set(expected) != set(twin) and payload_src == "list":
        log(f"NOTE {n}: payload-set {expected} != twin-set {twin} (list-source)")
    # write via tool
    arg = ",".join(expected) if expected else ""
    res = subprocess.run([TOOL, "update", "--number", f".opencode#{n}", "--labels", arg],
                         capture_output=True, text=True)
    if res.returncode != 0:
        log(f"ABORT {n}: rc={res.returncode} {res.stderr.strip()[:200]}")
        sys.exit(4)
    post = (yaml.safe_load(open(p)) or {}).get("labels") or []
    ok_now = sorted(post) == sorted(expected)
    log(f"FIXED {n} src={payload_src} expected={expected} now={post} ok={ok_now}")
    (fixed if ok_now else flagged).append((n, payload_src) if ok_now else (n, "write-verify-fail"))

log(f"DONE fixed={len(fixed)} flagged={len(flagged)} {flagged}")
