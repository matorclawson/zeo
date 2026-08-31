#!/usr/bin/env python3
"""Render the fleet org chart from the seat-registry journal (org issue #182).

THE TRUTH IS THE ISSUE, NOT A FILE. Claims, releases, and snapshots are
enveloped comments on the standing registry issue; this renderer folds them, in
server-time order, into the current seat map + handle ledger and prints a
markdown view. Nothing here is committed or merged — views are local and
disposable (the board precedent: STATE.md is generated, never fought over).

Fold rules (append-only journal semantics, same shape as `zeo organization`):
- SNAPSHOT comments (```registry-snapshot fenced JSON) replace the whole state
  at their timestamp — used exactly once to seed from the legacy markdown.
- CLAIM lines in OCCUPANCY comments upsert one handle row (later wins).
- RELEASE lines flip a handle's status (rows never deleted).

Claim/release line grammar inside any registry-issue comment (one line each,
so seats write them by hand inside their envelope without JSON ceremony):

    REGISTRY-CLAIM: handle=<h> seat=<seat> project=<p> binding=<full-id> provider=<runtime> subject=<login/id> status=ACTIVE
    REGISTRY-RELEASE: handle=<h> status=<ENDED|TERMINATED|SUPERSEDED> note=<free text>

Usage:
    render_orgchart.py [--repo rodriveracom/org-zeroemployeeorg] [--issue 182]
                       [--write PATH]   # default: print to stdout

Native replacement: 2D-II's SQLite projection (`zeo organization status`);
this renderer retires with it. No database service is introduced — prohibited
by the Unit 2D charter, and unnecessary: the journal is the issue.
"""

from __future__ import annotations

import json
import pathlib
import re
import subprocess
import sys

CLAIM_RE = re.compile(r"^REGISTRY-CLAIM:\s*(.+)$", re.MULTILINE)
RELEASE_RE = re.compile(r"^REGISTRY-RELEASE:\s*(.+)$", re.MULTILINE)
SNAPSHOT_RE = re.compile(r"```registry-snapshot\s*\n(.*?)```", re.DOTALL)
KV_RE = re.compile(r"(\w+)=((?:\"[^\"]*\")|(?:\S+(?:\s+(?!\w+=)\S+)*))")


def _kv(line: str) -> dict[str, str]:
    return {k: v.strip('"') for k, v in KV_RE.findall(line)}


def fetch_comments(repo: str, issue: int) -> list[dict]:
    proc = subprocess.run(
        ["gh", "api", f"repos/{repo}/issues/{issue}/comments", "--paginate"],
        capture_output=True,
        text=True,
    )
    if proc.returncode != 0:
        print(f"render_orgchart: gh failed: {proc.stderr.strip()[:200]}", file=sys.stderr)
        sys.exit(1)
    raw = proc.stdout.strip()
    return json.loads(raw.replace("][", ",")) if raw else []


def fold(comments: list[dict]) -> dict[str, dict]:
    rows: dict[str, dict] = {}
    for c in sorted(comments, key=lambda c: c.get("created_at", "")):
        body, at = c.get("body") or "", c.get("created_at", "")
        for snap in SNAPSHOT_RE.findall(body):
            try:
                data = json.loads(snap)
            except json.JSONDecodeError:
                print(f"render_orgchart: bad snapshot at {at} ignored", file=sys.stderr)
                continue
            rows = {r["handle"]: dict(r, last_event=at) for r in data.get("rows", [])}
        for line in CLAIM_RE.findall(body):
            kv = _kv(line)
            if "handle" not in kv:
                continue
            rows.setdefault(kv["handle"], {})
            rows[kv["handle"]].update(kv, last_event=at)
        for line in RELEASE_RE.findall(body):
            kv = _kv(line)
            h = kv.get("handle")
            if h and h in rows:
                rows[h].update(status=kv.get("status", "ENDED"), note=kv.get("note", ""), last_event=at)
            elif h:
                rows[h] = dict(kv, last_event=at)
    return rows


def render(rows: dict[str, dict], source: str) -> str:
    out = [
        "# ORG CHART — generated view",
        "",
        f"> GENERATED from {source} — DO NOT EDIT, DO NOT COMMIT. The journal is",
        "> the truth; re-run `tools/seat-registry/render_orgchart.py` for a fresh",
        "> view. Claim/release per `roles/ORG-CHART.md`.",
        "",
        "## Seat map (ACTIVE bindings)",
        "",
        "| Project | Seat | Handle | Provider | Subject |",
        "| --- | --- | --- | --- | --- |",
    ]
    active = [r for r in rows.values() if r.get("status") == "ACTIVE"]
    for r in sorted(active, key=lambda r: (r.get("project", ""), r.get("seat", ""))):
        out.append(
            f"| {r.get('project', '?')} | {r.get('seat', '?')} | {r.get('handle', '?')} "
            f"| {r.get('provider', '?')} | {r.get('subject', '?')} |"
        )
    out += [
        "",
        "## Handle ledger (all bindings, append-only)",
        "",
        "| Handle | Seat | Project | Binding | Provider | Subject | Status | Last event |",
        "| --- | --- | --- | --- | --- | --- | --- | --- |",
    ]
    for h in sorted(rows):
        r = rows[h]
        out.append(
            f"| {h} | {r.get('seat', '?')} | {r.get('project', '?')} | {r.get('binding', '?')} "
            f"| {r.get('provider', '?')} | {r.get('subject', '?')} | {r.get('status', '?')} "
            f"| {r.get('last_event', '?')} |"
        )
    return "\n".join(out) + "\n"


def main(argv: list[str]) -> int:
    repo, issue, write = "rodriveracom/org-zeroemployeeorg", 182, None
    it = iter(argv)
    for flag in it:
        if flag == "--repo":
            repo = next(it)
        elif flag == "--issue":
            issue = int(next(it))
        elif flag == "--write":
            write = pathlib.Path(next(it))
        elif flag in ("-h", "--help"):
            print(__doc__)
            return 0
    rows = fold(fetch_comments(repo, issue))
    view = render(rows, f"{repo}#{issue}")
    if write:
        write.parent.mkdir(parents=True, exist_ok=True)
        write.write_text(view, encoding="utf-8")
        print(f"render_orgchart: wrote {write} ({len(rows)} rows)", file=sys.stderr)
    else:
        print(view)
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
