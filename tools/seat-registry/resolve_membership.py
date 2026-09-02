#!/usr/bin/env python3
"""Strict membership resolver — Stage A core (C1).

Extends `render_orgchart.py` (imported, not duplicated: same parser, same fold
rules, same journal). Where the renderer is a permissive best-effort view, this
module is the fail-closed twin: it validates, refuses on ambiguity, and emits
typed JSON with a governed exit-code contract. It is read-only end to end.

GOVERNING DOCUMENTS (read these before changing behavior, not this docstring):
  projects/zero-employee/sow/watchdog-t0-orgchart-stage-a/
    watchdog-t0-orgchart-stage-a-SOW-01-consolidated-charter-lease-and-fifty-probe-ledger.md
  projects/zero-employee/ruling/SPARRING-COSIGN-ORGCHART-MEMBERSHIP-RELIABILITY-2026-09-01.md

STAGE A PROBE 16 (the resolver is not a rival authority plane — SPARRING-COSIGN
§2): this module can REFUSE and RENDER. It has NO verb that grants a lease,
allocates a handle, accepts an event, releases, re-seats, merges, or mutates
any repository. There is no `claim`, `release`, `grant`, `approve`, or `write`
subcommand anywhere in this file, on purpose. If a future edit adds one, it
breaks Stage A probe 16 and must not land under this SOW.

EXIT CLASSES (SOW-01 done_when / SOW-01 C1):
  0 — clean, unambiguous, non-degraded resolution.
  1 — internal failure (uncaught defect). stdout MUST be empty; diagnosis goes
      to stderr only. Never used for a governed outcome.
  2 — governed refusal: AMBIGUOUS occupancy, or a provider/auth failure that
      forces UNKNOWN/AUTH_REQUIRED. JSON is still emitted on stdout — a
      refusal is a rendered, typed result, not a crash.

Every remote observation this resolver folds is labeled `LEGACY_UNLEASED`
(R-OC5: issue #182 rows are unauthenticated legacy observations, never
authority, until Stage B's coordinator exists). No consumer may treat this
module's JSON as a lease grant; probe 47 requires that any attempt to do so
fails closed downstream, which this module supports by never emitting a
field that could be mistaken for a grant token, and by stamping
`authority_class: LEGACY_UNLEASED` on every row so a downstream reader has no
excuse to misread the output.

AUTHOR-VS-SEAT VALIDATION — scope note (read before assuming more than this
does). R-OC2 named the original defect precisely: `render_orgchart.py` folds
comment text "with NO check of comment author vs claimed seat." This module
fixes exactly that gap: every claim/release row is annotated with the
GitHub comment author (`observed_author`) alongside the row's own claimed
`subject`, and `author_matches_subject` records whether they agree. It does
NOT reject or refuse a row solely because they differ — `roles/ORG-CHART.md`
"Claiming a seat" step 4/5 and real issue #182 traffic (e.g. comment
5492563492, Sparring zes3 filing zem3's RELEASE on the Operator's behalf;
comment 5499515070, the same pattern for zem4) document THIRD-PARTY
TRANSCRIPTION as a sanctioned, routine pattern — a Master or Sparring
recording another seat's release/claim under Operator direction is not an
attack, and a resolver that refused every such row would be wrong about the
domain it is modeling. A stricter policy (e.g., only certain seat classes may
transcribe for others) is not stated anywhere in the governing bytes searched
for this checkpoint (SOW-01, SOW-02, the Sparring cosign). This is flagged to
Master as an open question in the C1 report rather than decided here.

Usage:
    resolve_membership.py status --seat <seat> --project <project> [--repo O/N] [--issue N]
    resolve_membership.py status --seat <seat> --project <project> --from-file PATH

Tests: tools/seat-registry/test_resolve_membership.py (run it directly with
python3; no test framework is installed in this repo, so this follows the
existing flat-script convention rather than adding a pytest dependency).

`--from-file PATH` reads a JSON array of GitHub-API-shaped comment objects
(the same shape `gh api .../comments` returns) instead of calling `gh`. This
is the fixture entry point: independently authored fixture bytes in, no
network, deterministic.

Stdlib only. No secret is ever accepted as an argument or emitted in output.
"""

from __future__ import annotations

import json
import pathlib
import re
import subprocess
import sys
from datetime import datetime, timezone

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import render_orgchart as ro  # noqa: E402  (sibling module, same directory, on purpose — C1 extends it)

INTERNAL_FAILURE = 1
REFUSAL = 2
OK = 0

# Defensive redaction for any subprocess stderr this module ever forwards
# into a `findings` string that reaches stdout. "No secret in argv, logs, or
# any output" (C1 hard constraint) is unconditional -- it does not carve out
# an exception for "gh doesn't normally print tokens." These patterns cover
# GitHub PAT shapes (classic + fine-grained) and a generic bearer-token shape
# as a catch-all; matched text is replaced, never merely truncated, so a
# token split across the 300-char stderr truncation boundary cannot survive
# in a partial form either.
_SECRET_PATTERNS = [
    re.compile(r"gh[pousr]_[A-Za-z0-9]{20,}"),          # GitHub classic PAT prefixes
    re.compile(r"github_pat_[A-Za-z0-9_]{20,}"),         # GitHub fine-grained PAT
    re.compile(r"(?i)\bbearer\s+[A-Za-z0-9._-]{10,}"),   # generic bearer token
]


def _redact(text: str) -> str:
    for pattern in _SECRET_PATTERNS:
        text = pattern.sub("[REDACTED]", text)
    return text


class InternalFailure(Exception):
    """Raised for a defect in the resolver itself. Caught once, at main(),
    where stdout is guaranteed still empty because nothing writes to stdout
    before resolution completes."""


def fetch_comments_or_raise(repo: str, issue: int) -> tuple[list[dict], dict]:
    """Like render_orgchart.fetch_comments, but distinguishes a provider/auth
    failure (governed refusal, probe 45) from an internal defect (exit 1),
    and never calls sys.exit itself — that decision belongs to main().
    Returns (comments, findings) where findings is empty on clean fetch."""
    try:
        proc = subprocess.run(
            ["gh", "api", f"repos/{repo}/issues/{issue}/comments", "--paginate"],
            capture_output=True,
            text=True,
            timeout=60,
        )
    except FileNotFoundError as exc:
        raise ProviderFailure(f"gh binary not found: {exc}") from exc
    except subprocess.TimeoutExpired as exc:
        raise ProviderFailure(f"gh api timed out: {exc}") from exc

    if proc.returncode != 0:
        # Redact BEFORE truncating: a secret pattern that straddles the
        # 300-char cut point must not survive as a partial fragment.
        stderr = _redact((proc.stderr or "").strip())[:300]
        auth_markers = ("auth", "credential", "401", "403", "gh auth login", "not logged")
        if any(m in stderr.lower() for m in auth_markers):
            raise AuthFailure(f"gh api authentication failure: {stderr}")
        raise ProviderFailure(f"gh api failed (exit {proc.returncode}): {stderr}")

    raw = proc.stdout.strip()
    try:
        comments = json.loads(raw.replace("][", ",")) if raw else []
    except json.JSONDecodeError as exc:
        raise ProviderFailure(f"gh api returned unparseable JSON: {exc}") from exc
    return comments, {}


class ProviderFailure(Exception):
    """Governed refusal: the remote provider could not be reached or returned
    something the resolver cannot trust. Renders UNKNOWN, exit 2. Not an
    internal defect — the resolver code did exactly what it should."""


class AuthFailure(ProviderFailure):
    """Governed refusal, more specific: renders AUTH_REQUIRED, exit 2."""


def annotate_authorship(comments: list[dict]) -> dict[str, dict]:
    """Fold comments the same way render_orgchart does, then attach the
    GitHub comment author to every row that claim/release line came from.
    This is the author-vs-seat check R-OC2 found missing: render_orgchart's
    fold() only ever kept `last_event` (a timestamp); it never recorded WHO
    wrote the comment carrying the claim. We re-derive that here without
    duplicating fold()'s merge semantics — same rows, same precedence, one
    extra field.
    """
    rows: dict[str, dict] = {}
    for c in sorted(comments, key=lambda c: c.get("created_at", "")):
        body = c.get("body") or ""
        at = c.get("created_at", "")
        author = (c.get("user") or {}).get("login", "")
        for snap in ro.SNAPSHOT_RE.findall(body):
            try:
                data = json.loads(snap)
            except json.JSONDecodeError:
                continue
            rows = {
                r["handle"]: dict(r, last_event=at, observed_author=author)
                for r in data.get("rows", [])
            }
        for line in ro.CLAIM_RE.findall(body):
            kv = ro._kv(line)
            if "handle" not in kv:
                continue
            rows.setdefault(kv["handle"], {})
            rows[kv["handle"]].update(kv, last_event=at, observed_author=author)
        for line in ro.RELEASE_RE.findall(body):
            kv = ro._kv(line)
            h = kv.get("handle")
            if not h:
                continue
            if h in rows:
                rows[h].update(
                    status=kv.get("status", "ENDED"),
                    note=kv.get("note", ""),
                    last_event=at,
                    observed_author=author,
                )
            else:
                rows[h] = dict(kv, last_event=at, observed_author=author)
    for row in rows.values():
        subject = row.get("subject", "")
        author = row.get("observed_author", "")
        # login-vs-"login/id" subject grammar: compare the login prefix only.
        subject_login = subject.split("/", 1)[0] if subject else ""
        row["author_matches_subject"] = bool(author) and author == subject_login
        row["authority_class"] = "LEGACY_UNLEASED"
    return rows


def resolve_seat(rows: dict[str, dict], seat: str, project: str) -> dict:
    """Fail-closed membership resolution for one (seat, project) pair.
    Stage A probe 42: two ACTIVE claims on the same (seat, project) with
    DIFFERENT handles is AMBIGUOUS — never resolved by comparing timestamps."""
    matches = [
        dict(r, handle=h)
        for h, r in rows.items()
        if r.get("seat") == seat and r.get("project") == project and r.get("status") == "ACTIVE"
    ]
    if len(matches) == 0:
        return {"state": "VACANT", "occupants": [], "reason": "no ACTIVE claim for this seat/project"}
    if len(matches) == 1:
        return {"state": "OCCUPIED_LEGACY_UNLEASED", "occupants": matches, "reason": "one ACTIVE claim"}
    # len(matches) >= 2: two or more distinct handles both claim ACTIVE
    # occupancy of the same exclusive seat. Fail closed. Do NOT sort by
    # last_event and do NOT pick one — that is the exact freshness-tiebreak
    # probe 42 forbids.
    return {
        "state": "AMBIGUOUS",
        "occupants": matches,
        "reason": f"{len(matches)} distinct ACTIVE claims for the same exclusive seat",
    }


def build_result(
    seat: str,
    project: str,
    rows: dict[str, dict] | None,
    degraded: dict | None,
    cutoff: str,
) -> tuple[dict, int]:
    """Assemble the typed JSON result and its exit code. `degraded`, when
    present, carries {'kind': 'UNKNOWN'|'AUTH_REQUIRED', 'findings': [...]}."""
    if degraded is not None:
        result = {
            "schema_version": 1,
            "state": degraded["kind"],
            "seat": seat,
            "project": project,
            "occupants": [],
            "findings": degraded["findings"],
            "source": {
                "cutoff": cutoff,
                "authority_class": "LEGACY_UNLEASED",
            },
        }
        return result, REFUSAL

    assert rows is not None
    resolution = resolve_seat(rows, seat, project)
    result = {
        "schema_version": 1,
        "state": resolution["state"],
        "seat": seat,
        "project": project,
        "occupants": resolution["occupants"],
        "findings": [resolution["reason"]],
        "source": {
            "cutoff": cutoff,
            "authority_class": "LEGACY_UNLEASED",
        },
    }
    exit_code = REFUSAL if resolution["state"] == "AMBIGUOUS" else OK
    return result, exit_code


def _utc_now_iso() -> str:
    return datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")


def run_status(argv: list[str]) -> int:
    repo, issue = "rodriveracom/org-zeroemployeeorg", 182
    seat = project = None
    from_file: pathlib.Path | None = None
    as_json = True  # this resolver only ever emits JSON; there is no prose mode
    it = iter(argv)
    for flag in it:
        if flag == "--repo":
            repo = next(it)
        elif flag == "--issue":
            issue = int(next(it))
        elif flag == "--seat":
            seat = next(it)
        elif flag == "--project":
            project = next(it)
        elif flag == "--from-file":
            from_file = pathlib.Path(next(it))
        elif flag == "--json":
            as_json = True
        else:
            raise InternalFailure(f"unrecognized argument: {flag}")

    if not seat or not project:
        raise InternalFailure("--seat and --project are required")

    cutoff = _utc_now_iso()

    if from_file is not None:
        comments = json.loads(from_file.read_text(encoding="utf-8"))
        rows = annotate_authorship(comments)
        result, exit_code = build_result(seat, project, rows, None, cutoff)
    else:
        try:
            comments, _ = fetch_comments_or_raise(repo, issue)
        except AuthFailure as exc:
            result, exit_code = build_result(
                seat, project, None,
                {"kind": "AUTH_REQUIRED", "findings": [str(exc)]},
                cutoff,
            )
            print(json.dumps(result, indent=2, sort_keys=True))
            return exit_code
        except ProviderFailure as exc:
            result, exit_code = build_result(
                seat, project, None,
                {"kind": "UNKNOWN", "findings": [str(exc)]},
                cutoff,
            )
            print(json.dumps(result, indent=2, sort_keys=True))
            return exit_code
        rows = annotate_authorship(comments)
        result, exit_code = build_result(seat, project, rows, None, cutoff)

    del as_json  # reserved for a future non-JSON mode; none exists yet
    print(json.dumps(result, indent=2, sort_keys=True))
    return exit_code


def main(argv: list[str]) -> int:
    if not argv:
        print("resolve_membership: a subcommand is required (status)", file=sys.stderr)
        return INTERNAL_FAILURE
    if argv[0] in ("-h", "--help"):
        print(__doc__)
        return OK
    if argv[0] != "status":
        print(f"resolve_membership: unknown subcommand {argv[0]!r} — no grant/release/re-seat verb exists (Stage A probe 16)", file=sys.stderr)
        return INTERNAL_FAILURE
    return run_status(argv[1:])


if __name__ == "__main__":
    try:
        sys.exit(main(sys.argv[1:]))
    except InternalFailure as exc:
        # stdout MUST be empty here (SOW-01 done_when / C1). Nothing above
        # this except clause prints to stdout before a governed result is
        # fully assembled, so an InternalFailure raised anywhere upstream of
        # print() leaves stdout untouched by construction.
        print(f"resolve_membership: internal failure: {exc}", file=sys.stderr)
        sys.exit(INTERNAL_FAILURE)
    except Exception as exc:  # noqa: BLE001 — last-resort fail-closed catch
        print(f"resolve_membership: unexpected internal failure: {exc}", file=sys.stderr)
        sys.exit(INTERNAL_FAILURE)
