#!/usr/bin/env python3
"""Inbox-scan step — 30-second schedule, separate from the 60-second sweep
(SOW-01 §5.5). Produces opaque mailbox references and counts for the
sweep's probe prompt (never raw body text — probes 8/34), and reports
provider/auth health without ever advancing a cursor on failure (probe 29).

SCOPE: this module's job ends at "did the scan succeed, and if so, what
opaque references/counts came back." It does not decide anything about
seat state — that stays in watchdog.py's pure sweep logic. It also never
lets untrusted issue-comment text reach anything beyond an opaque
reference: `to_opaque_refs` strips everything except numeric comment ids,
by design, so a malicious comment body (probe 34: "malicious issue text
naming a seat surfaces only as an opaque reference") has no path into a
wake prompt, a schedule field, an authority field, or a receipt field --
only into `mailbox_refs`, which downstream code (`watchdog.StatusProbe.
to_prompt_fields`) only ever exposes as an id/count.
"""

from __future__ import annotations

import dataclasses
import json
import subprocess
from typing import Optional

from watchdog import redact


class InboxProviderFailure(Exception):
    """Non-auth provider failure: network, timeout, malformed response."""


class InboxAuthRequired(InboxProviderFailure):
    """Credential unavailable -- probe 29's specific case."""


@dataclasses.dataclass(frozen=True)
class InboxScanResult:
    ok: bool
    health: str                      # OK | AUTH_REQUIRED | UNKNOWN
    opaque_refs: tuple[str, ...]
    unread_count: int
    findings: tuple[str, ...] = ()
    scanned_at: Optional[str] = None  # None when scan did NOT succeed


def to_opaque_refs(comments: list[dict]) -> tuple[str, ...]:
    """Strip everything except a stable opaque id per comment. No body
    text, no author-supplied free text, ever passes through this
    function -- this is the probe 8/34 firewall, enforced structurally
    (there is no code path here that reads `comment['body']` at all)."""
    refs = []
    for c in comments:
        cid = c.get("id")
        if cid is not None:
            refs.append(f"ref-{cid}")
    return tuple(refs)


def run_gh_fetch(repo: str, issue: int, *, timeout: int = 30) -> list[dict]:
    """Real network path -- not exercised by C2's dry-run tests, which
    inject comments directly via `scan_from_comments`. Kept here so a
    later checkpoint can wire the live 30-second schedule without
    re-deriving the auth/provider-failure classification."""
    try:
        proc = subprocess.run(
            ["gh", "api", f"repos/{repo}/issues/{issue}/comments", "--paginate"],
            capture_output=True, text=True, timeout=timeout,
        )
    except FileNotFoundError as exc:
        raise InboxProviderFailure(f"gh binary not found: {exc}") from exc
    except subprocess.TimeoutExpired as exc:
        raise InboxProviderFailure(f"gh api timed out: {exc}") from exc

    if proc.returncode != 0:
        stderr = redact((proc.stderr or "").strip())[:300]
        auth_markers = ("auth", "credential", "401", "403", "gh auth login", "not logged")
        if any(m in stderr.lower() for m in auth_markers):
            raise InboxAuthRequired(f"gh api authentication failure: {stderr}")
        raise InboxProviderFailure(f"gh api failed (exit {proc.returncode}): {stderr}")

    raw = proc.stdout.strip()
    try:
        return json.loads(raw.replace("][", ",")) if raw else []
    except json.JSONDecodeError as exc:
        raise InboxProviderFailure(f"gh api returned unparseable JSON: {exc}") from exc


def scan_from_comments(comments: list[dict], *, now_iso: str) -> InboxScanResult:
    """The success path: a full scan completed, so last_inbox_read_at MAY
    advance (the caller, not this function, owns the cursor write --
    keeping this pure)."""
    refs = to_opaque_refs(comments)
    return InboxScanResult(
        ok=True, health="OK", opaque_refs=refs, unread_count=len(refs),
        findings=(), scanned_at=now_iso,
    )


def scan_with_failure(exc: InboxProviderFailure) -> InboxScanResult:
    """probe 29: credential unavailable -> health AUTH_REQUIRED, no cursor
    advance (scanned_at stays None so the caller cannot mistake this for a
    successful scan), no retry storm (retry policy lives in the caller's
    scheduler, this just classifies), no false healthy receipt."""
    health = "AUTH_REQUIRED" if isinstance(exc, InboxAuthRequired) else "UNKNOWN"
    return InboxScanResult(
        ok=False, health=health, opaque_refs=(), unread_count=0,
        findings=(redact(str(exc)),), scanned_at=None,
    )
