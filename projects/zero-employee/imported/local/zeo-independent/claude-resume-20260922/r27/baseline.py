#!/usr/bin/env python3
"""R-27d step 1 timing baseline (read-only, GitHub API via gh).

For the last N pull requests per repo, take each PR's head commit and derive:
  push      PushEvent.created_at for that sha (repo events API, ~90 days / 300 events),
            falling back to the earliest check-suite created_at
  wp_start  first ci/woodpecker/* status created_at (pipeline created/pending)
  wp_end    first terminal ci/woodpecker/* status (success/failure/error)
  zeo       ci/zeo/* check-run completed_at (posted status)
Durations in minutes: queue (push->wp_start), execution (wp_start->wp_end),
attest (wp_end->zeo), total (push->posted), where posted is zeo if present else wp_end.
"""
import json, subprocess, sys, statistics
from datetime import datetime

N = int(sys.argv[2]) if len(sys.argv) > 2 else 20
REPO = sys.argv[1]


def gh(path):
    out = subprocess.run(["gh", "api", "--paginate", path], capture_output=True, text=True)
    if out.returncode != 0:
        return []
    txt = out.stdout.strip()
    # --paginate concatenates arrays/objects; normalise
    try:
        return json.loads(txt)
    except json.JSONDecodeError:
        parts = txt.replace("][", "],[")
        return json.loads("[" + parts + "]")


def ts(s):
    return datetime.fromisoformat(s.replace("Z", "+00:00")) if s else None


def mins(a, b):
    return round((b - a).total_seconds() / 60, 1) if a and b else None


pulls = subprocess.run(["gh", "api", f"repos/{REPO}/pulls?state=all&sort=updated&direction=desc&per_page={N}"],
                       capture_output=True, text=True, check=True)
pulls = json.loads(pulls.stdout)[:N]
events = []
for page in (1, 2, 3):
    r = subprocess.run(["gh", "api", f"repos/{REPO}/events?per_page=100&page={page}"], capture_output=True, text=True)
    if r.returncode != 0:
        break
    events += json.loads(r.stdout)
push_at = {}
for e in events:
    if e.get("type") == "PushEvent":
        h = e["payload"].get("head")
        if h and h not in push_at:
            push_at[h] = e["created_at"]

rows = []
for p in pulls:
    sha = p["head"]["sha"]
    st = subprocess.run(["gh", "api", f"repos/{REPO}/commits/{sha}/statuses?per_page=100"], capture_output=True, text=True)
    statuses = json.loads(st.stdout) if st.returncode == 0 else []
    cr = subprocess.run(["gh", "api", f"repos/{REPO}/commits/{sha}/check-runs?per_page=100"], capture_output=True, text=True)
    runs = json.loads(cr.stdout).get("check_runs", []) if cr.returncode == 0 else []
    cs = subprocess.run(["gh", "api", f"repos/{REPO}/commits/{sha}/check-suites?per_page=100"], capture_output=True, text=True)
    suites = json.loads(cs.stdout).get("check_suites", []) if cs.returncode == 0 else []
    wp = [s for s in statuses if s["context"].startswith("ci/woodpecker/")]
    wp_start = min((ts(s["created_at"]) for s in wp), default=None)
    wp_end = min((ts(s["created_at"]) for s in wp if s["state"] in ("success", "failure", "error")), default=None)
    zeo_runs = [r for r in runs if r["name"].startswith("ci/zeo/") and r.get("completed_at")]
    zeo = min((ts(r["completed_at"]) for r in zeo_runs), default=None)
    zeo_concl = ",".join(sorted({r["conclusion"] for r in zeo_runs if r.get("conclusion")}))
    push = ts(push_at.get(sha)) or min((ts(s["created_at"]) for s in suites), default=None)
    push_src = "event" if sha in push_at else ("suite" if suites else None)
    posted = zeo or wp_end
    rows.append({
        "pr": p["number"], "state": p["state"], "draft": p.get("draft"), "sha": sha[:8],
        "push": push.isoformat() if push else None, "push_src": push_src,
        "wp_contexts": sorted({s["context"] for s in wp}),
        "wp_result": sorted({s["state"] for s in wp if s["state"] != "pending"}),
        "zeo": zeo_concl or None,
        "queue_min": mins(push, wp_start), "exec_min": mins(wp_start, wp_end),
        "attest_min": mins(wp_end, zeo), "total_min": mins(push, posted),
    })

def summ(key):
    v = sorted(r[key] for r in rows if r[key] is not None)
    if not v:
        return None
    p95 = v[min(len(v) - 1, int(round(0.95 * (len(v) - 1))))]
    return {"n": len(v), "median": statistics.median(v), "p95": p95, "max": v[-1]}

print(json.dumps({"repo": REPO, "n_prs": len(rows), "rows": rows,
                  "summary": {k: summ(k) for k in ("queue_min", "exec_min", "attest_min", "total_min")}}, indent=1))
