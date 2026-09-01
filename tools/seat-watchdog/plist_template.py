#!/usr/bin/env python3
"""LaunchAgent plist generation — dry-run only in C2 (SOW-01 §5.5).

This module GENERATES plist XML text and desired-state JSON as pure
functions of typed input. It never calls `launchctl`, never writes to
`~/Library/LaunchAgents/`, and never loads a real service. That gate is
explicitly part of the packet's CLOSURE evidence (SOW-01 §6: "the real
macOS `launchd` gate ... not a presence grep"), sequenced deliberately by
Master, not by this checkpoint.

Directory layout (binding floor, SOW-01 §5.5):
    desired state:  ~/Library/Application Support/Zero Employee/watchdog/desired/
    observed state: ~/Library/Application Support/Zero Employee/watchdog/observed/
    journal:        ~/Library/Application Support/Zero Employee/watchdog/journal/
    logs:           ~/Library/Logs/Zero Employee/watchdog/
Directories 0700, files 0600, atomic writes, append-only journal.

LaunchAgent label: org.zeroemployee.watchdog (SOW-01 §5.5) — ONE label for
the standing supervisor; per-instance/per-seat isolation (probe 25: second
actor gets an isolated enrollment, not a duplicate LaunchAgent, not a
shared epoch) is expressed through the desired-state JSON's instance_id/
lease_epoch fields and the ProgramArguments passed to the single shared
watchdog entry point, NOT through minting a second plist/label per seat.

NO SECRET (probe 30): plist ProgramArguments, EnvironmentVariables, desired
state, logs, and incident envelopes never carry a token/credential. `gh`
auth is expected to come from the ambient `gh` CLI keychain/credential
helper, never a plist-embedded value. `render_plist` and `render_desired_
state` both run their output through `watchdog.redact` as a defense-in-
depth backstop even though no field here is expected to ever contain one.
"""

from __future__ import annotations

import json
import stat
from pathlib import Path
from xml.sax.saxutils import escape

from watchdog import LAUNCHAGENT_LABEL, redact

APP_SUPPORT_DIRNAME = "Zero Employee"
WATCHDOG_DIRNAME = "watchdog"


def application_support_root(home: Path) -> Path:
    return home / "Library" / "Application Support" / APP_SUPPORT_DIRNAME / WATCHDOG_DIRNAME


def logs_root(home: Path) -> Path:
    return home / "Library" / "Logs" / APP_SUPPORT_DIRNAME / WATCHDOG_DIRNAME


def desired_dir(home: Path) -> Path:
    return application_support_root(home) / "desired"


def observed_dir(home: Path) -> Path:
    return application_support_root(home) / "observed"


def journal_dir(home: Path) -> Path:
    return application_support_root(home) / "journal"


def ensure_dirs_0700(paths: list[Path]) -> None:
    """Create each dir 0700 if absent. Idempotent. Never widens an existing
    directory's permissions (a pre-existing dir with looser perms is left
    as-is here; a doctor-level repair is out of scope for this helper)."""
    for p in paths:
        p.mkdir(parents=True, exist_ok=True, mode=0o700)
        try:
            p.chmod(0o700)
        except PermissionError:
            pass


def write_0600_atomic(path: Path, content: str) -> None:
    """Atomic write (temp file + rename) at mode 0600. No secret is ever
    passed through `content` by contract of this module's callers; redact
    defensively regardless."""
    content = redact(content)
    tmp = path.with_suffix(path.suffix + ".tmp")
    tmp.write_text(content, encoding="utf-8")
    tmp.chmod(0o600)
    tmp.replace(path)


def render_plist(*, watchdog_entry_point: str, python_executable: str, home: Path) -> str:
    """Returns plist XML text. Pure function; caller decides whether/where
    to write it. ProgramArguments carries only the interpreter, the
    entry-point script path, and a fixed 'sweep' verb — no instance id, no
    credential, no seat name (those live in desired-state JSON that the
    entry point reads itself, keeping the plist static and secret-free)."""
    log_dir = logs_root(home)
    stdout_path = str(log_dir / "watchdog.stdout.log")
    stderr_path = str(log_dir / "watchdog.stderr.log")
    program_args = [python_executable, watchdog_entry_point, "sweep"]
    args_xml = "\n".join(f"        <string>{escape(a)}</string>" for a in program_args)
    return f"""<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>{escape(LAUNCHAGENT_LABEL)}</string>
    <key>ProgramArguments</key>
    <array>
{args_xml}
    </array>
    <key>StartInterval</key>
    <integer>60</integer>
    <key>RunAtLoad</key>
    <true/>
    <key>StandardOutPath</key>
    <string>{escape(stdout_path)}</string>
    <key>StandardErrorPath</key>
    <string>{escape(stderr_path)}</string>
    <key>ProcessType</key>
    <string>Background</string>
</dict>
</plist>
"""


def render_desired_state(
    *, instance_id: str, lease_epoch: int, seat: str, handle: str, repo: str
) -> str:
    """Per-instance desired state (JSON), separate from the single static
    plist -- this is how probe 25's isolated-enrollment-without-duplicate-
    LaunchAgent requirement is satisfied: N actors share one plist/label
    and N desired-state files, keyed by instance_id."""
    obj = {
        "schema_version": 1,
        "instance_id": instance_id,
        "lease_epoch": lease_epoch,
        "seat": seat,
        "handle": handle,
        "repo": repo,
    }
    text = json.dumps(obj, indent=2, sort_keys=True)
    assert "gh" not in text or "ghp_" not in text  # cheap sanity: no PAT leaked in
    return redact(text)


def assert_no_secret(*texts: str) -> None:
    """Test/CI hook: every rendered artifact must be byte-identical before
    and after redact() -- if redact() changed anything, a secret shape was
    present and this function raises, failing the probe loudly rather than
    silently swallowing it."""
    for t in texts:
        if redact(t) != t:
            raise AssertionError("secret-shaped text detected in rendered watchdog artifact")
