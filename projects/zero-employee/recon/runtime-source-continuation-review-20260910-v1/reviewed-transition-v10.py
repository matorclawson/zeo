#!/usr/bin/env python3
"""Fail-closed, phased daemon transition: 35b7d99 -> 12d48b31.

v10 supersedes v8 (append-only; v8's own bytes are untouched -- v9 was
authored-and-abandoned earlier for a narrower env-only fix and is likewise
untouched, not built on here). v8 was EXECUTED once, for real, and its
abort path directly caused an incident: it read the original daemon as
"not gone" after a bootout that had, in fact, succeeded, then reverted only
the on-disk plist FILE and stopped -- leaving the ORIGINAL daemon down with
a correct-looking file on disk. Root's independent root-cause finding,
grounded and reproduced live by this stream before being trusted: the
"not gone" read came from `old_daemon_gone` matching the marker path
`/bin/zeo-35b7d99` as a SUBSTRING against every live process's FULL command
line. The host's own tmux console server permanently carries that path as
one of ITS OWN ARGUMENTS (it launches the daemon binary in "terminal child"
mode as a console, not as the daemon) -- so the substring scan reads the
console server as "the old daemon, still running" forever, independent of
whether the daemon itself has exited. `independent_service_identity`
already used exact-comm equality (v8's own fix 5); `old_daemon_gone` never
did. One error, one costume it hadn't yet been fitted for.

v10 fixes six things, all source-only -- this revision has not been run
against anything real:

  1. ACTUAL PROCESS IDENTITY. `old_daemon_gone` no longer trusts a
     substring match against a full command line as its verdict. A bulk
     `ps -eo pid,command` scan is used ONLY as a cheap pre-filter to narrow
     candidate pids (a process whose argv never mentions the path at all
     cannot be it, and skipping that pre-filter would mean re-reading
     every pid on the host individually for no benefit) -- the verdict
     itself always comes from an independent `ps -p <candidate> -o comm=`
     read on each candidate, compared for EXACT string equality against
     the daemon's own absolute executable path. A process whose own
     executing image is not that path can never fail this check merely
     because its arguments mention it.

  2. BOUNDED SHUTDOWN OBSERVATIONS. A bootout-initiated exit is
     asynchronous; a single instant readback right after the call can
     race a daemon that is in the middle of actually terminating. v10
     polls both signals (launchd registration, live process identity) for
     up to `max_wait_s` (default 10s, `poll_interval_s` default 0.5s) --
     bounded, never indefinite, and every poll re-derives both signals
     fresh rather than caching a first bad read.

  3. CORRECT PRE-BOOTSTRAP RECOVERY. v8's abort branch reverted the plist
     FILE and stopped -- restoring bytes on disk is not restoring the
     RUNNING SERVICE if bootout already succeeded in deregistering it,
     which is exactly what happened (bootout_exit was 0; only the "is it
     gone" read was wrong). v10 adds `restore_original_service`, called
     from the same abort branch immediately after a verified file revert:
     gated behind the identical known-absent-only discipline as the
     precondition check (never bootstraps on a present or UNKNOWN reading,
     only on the documented absent one), it attempts exactly one bootstrap
     of the now-reverted original plist and independently verifies the
     resulting PID's executable by exact match. It never raises -- the
     transition has already been aborted by the time it runs; this is
     best-effort restoration of the ORIGINAL service, reported honestly,
     not a second transition attempt of any kind.

  4. A CONSOLIDATED, GROUNDED INSTRUMENT. `old_daemon_gone` and
     `independent_service_identity` both now read service registration via
     `launchctl print gui/{uid}/{label}` -- the exact command this stream
     independently, live, reproduced this session: exit 0 = present, exit
     113 = the one documented "no such service" exit, ANY OTHER EXIT IS
     UNKNOWN AND NEVER COLLAPSED INTO EITHER. `independent_service_identity`
     previously used a second, separately-trusted `launchctl list` +
     `"PID" = N;` parse that this incident never independently re-verified;
     v10 retires it in favor of the one instrument this session actually
     grounded, including the real `pid = <N>` line format, confirmed
     against a live, already-running job before being relied on.

  5. A NEW MANIFEST NAMING THE LIVE PID. The restored daemon runs as pid
     50354 (parent 1), not the transition's own original 89190 -- a
     transition run against the old manifest would fail Phase 0's baseline
     check on first contact with reality, not because anything is wrong,
     but because the manifest itself is stale. `Config.manifest_path` now
     points at `manifest-restored-50354-v1.json` (a NEW, append-only file;
     the original `manifest.json` is untouched), and its own digest is
     pinned and verified BEFORE it is read -- the same "verify the evidence
     before acting on its conclusion" discipline this stream already
     applied to the phase journal during recovery, now applied to the
     manifest too, which v8 never digest-checked at all.

  6. PRESERVED EVIDENCE. v8, v9, and the original manifest.json are
     untouched. This file is new; nothing overwritten.

Refactored into importable functions specifically so it can be exercised by
an isolated test harness (see the accompanying *-harness-test.py) under
mocked subprocess calls and owned temp paths, run by root in isolated CI --
never against the real deployment from this module, and NOT run this
session by this stream either (py_compile only).

NOT RUN THIS SESSION. Source and contract work only -- live daemon,
persistence, launch and install actions remain halted pending the
Operator's direct word (Master, this round).
"""

import hashlib
import json
import os
import re
import shutil
import subprocess
import sys
import tempfile
import time
from dataclasses import dataclass, field
from pathlib import Path

# --------------------------------------------------------------------------
# Pure / low-level helpers -- each independently unit-testable.
# --------------------------------------------------------------------------


def sha256(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


class TransitionAbort(Exception):
    """Raised by require()/abort() instead of calling sys.exit directly, so
    a caller (main(), or a test harness) always sees a real, catchable
    exception -- this is itself part of the fix for the earlier
    require()-inside-try defect: nothing in this module can silently bypass
    a handler the way SystemExit could."""

    def __init__(self, msg, code=1):
        super().__init__(msg)
        self.code = code


def abort(msg, code=1):
    raise TransitionAbort(msg, code=code)


def require(cond, msg):
    if not cond:
        abort(msg)


def normalize_ws(s):
    return " ".join(s.split()) if s is not None else None


# Matches a BSD `ps -o lstart=` timestamp regardless of single- vs
# double-space day-of-month padding ("Sep  9" vs "Sep 10"). Used to
# normalize BOTH sides before comparing -- never a raw substring check
# against an unnormalized, multi-field blob.
LSTART_RE = re.compile(r"[A-Za-z]{3}\s+[A-Za-z]{3}\s+\d{1,2}\s+\d{2}:\d{2}:\d{2}\s+\d{4}")


def extract_birth(raw_line):
    """Pulls the lstart-shaped substring out of a combined ps-style line
    (used for root's manifest strings, which are not single-field) and
    normalizes it."""
    m = LSTART_RE.search(raw_line) if raw_line else None
    return normalize_ws(m.group(0)) if m else None


def exclusive_copy(src, dst, mode=0o600):
    """Atomic, race-free, symlink-proof create-and-write: O_EXCL fails on
    ANY existing directory entry at dst, including a broken symlink -- fixes
    the previous exists()-then-copy pattern, which had a TOCTOU race and let
    a dangling symlink slip past a plain .exists() check. Raises
    FileExistsError if dst is already occupied in any form."""
    data = Path(src).read_bytes()
    fd = os.open(str(dst), os.O_WRONLY | os.O_CREAT | os.O_EXCL, mode)
    try:
        with os.fdopen(fd, "wb") as f:
            f.write(data)
    except BaseException:
        try:
            os.unlink(str(dst))
        except OSError:
            pass
        raise


# --------------------------------------------------------------------------
# Process/identity helpers -- take a `runner` (defaults to subprocess.run)
# so a test harness can inject a fake.
# --------------------------------------------------------------------------


def read_pid_fields(pid, runner=subprocess.run):
    """Two unambiguous, single-field reads. Birth is ALWAYS normalized here,
    never left as a raw, differently-padded string for later substring
    matching."""

    def field(spec):
        p = runner(["ps", "-p", str(pid), "-o", spec], capture_output=True, text=True)
        out = p.stdout.strip()
        return out if p.returncode == 0 and out else None

    birth = field("lstart=")
    command = field("command=")
    if birth is None or command is None:
        return None
    return {"birth": normalize_ws(birth), "command": command}


def classify(fields, daemon_marker, master_marker, root_marker):
    if fields is None:
        return "unknown"
    c = fields["command"]
    if daemon_marker in c:
        return "daemon"
    if master_marker in c:
        return "master"
    if root_marker in c:
        return "root"
    return "unknown"


def discover_fleet_pids(runner=subprocess.run):
    """Bulk scan ONLY to discover candidate pids -- every pid this returns
    is still verified individually (birth + pane) by match_fleet, never
    trusted from this scan alone."""
    out = runner(["ps", "-eo", "pid,command"], capture_output=True, text=True, check=True).stdout
    pids = []
    for line in out.splitlines():
        if "--agent zeo-master" in line or "--agent zeo-sparring" in line:
            pids.append(int(line.split(None, 1)[0]))
    return pids


def tmux_panes(tmux_bin, tmux_sock, runner=subprocess.run):
    out = runner(
        [str(tmux_bin), "-S", str(tmux_sock), "list-panes", "-a", "-F", "#{pane_id} #{pane_pid}"],
        capture_output=True,
        text=True,
    )
    require(out.returncode == 0, "tmux list-panes failed -- cannot verify pane identity")
    panes = {}
    for line in out.stdout.splitlines():
        pid_field, pane_pid = line.split()
        panes[pid_field] = int(pane_pid)
    return panes


def match_fleet(expected_fleet, tmux_bin, tmux_sock, when, runner=subprocess.run):
    """Birth is read as its OWN isolated field via read_pid_fields,
    normalized on both sides, and compared for EQUALITY -- never a
    substring check of the manifest's birth string inside a combined,
    differently-padded ps line."""
    mismatches = []
    live_pids = set(discover_fleet_pids(runner))
    panes = tmux_panes(tmux_bin, tmux_sock, runner)
    for entry in expected_fleet:
        pid = entry["pid"]
        if pid not in live_pids:
            mismatches.append(f"[{when}] pid {pid} ({entry['seat_role']} {entry['tmux_session']}) not running")
            continue
        fields = read_pid_fields(pid, runner)
        if fields is None:
            mismatches.append(f"[{when}] pid {pid} disappeared between discovery and verification")
            continue
        expected_birth = normalize_ws(entry["birth"])
        if fields["birth"] != expected_birth:
            mismatches.append(
                f"[{when}] pid {pid} birth mismatch: manifest={expected_birth!r} live={fields['birth']!r}"
            )
        live_pane_pid = panes.get(entry["pane_id"])
        if live_pane_pid != pid:
            mismatches.append(f"[{when}] pane {entry['pane_id']} now maps to pid {live_pane_pid}, manifest says {pid}")
    return mismatches


def _service_registered(label, uid, runner=subprocess.run):
    """v10: the ONE grounded instrument for launchd registration state,
    reused by both old_daemon_gone and independent_service_identity.
    `launchctl print gui/{uid}/{label}` -- this exact command, this exact
    exit-code contract, was independently reproduced LIVE by this stream
    this session (exit 0 against a real running job; exit 113 against a
    guaranteed-nonexistent label) before being trusted here.

    Returns (state, raw) where state is True (registered, exit 0), False
    (the one documented absent exit, 113), or None -- ANY OTHER EXIT,
    including what a wrong tool path would produce (127), is UNKNOWN and
    is never collapsed into True or False by this function; the caller
    decides what an unknown reading means for its own situation."""
    out = runner(["launchctl", "print", f"gui/{uid}/{label}"], capture_output=True, text=True)
    if out.returncode == 0:
        return True, out
    if out.returncode == 113:
        return False, out
    return None, out


def _live_pid_with_exact_executable(old_executable_path, runner=subprocess.run):
    """v10: THE fix for the false-positive that caused the incident. A bulk
    `ps -eo pid,command` scan is used ONLY to cheaply narrow candidate pids
    (a process whose full command line never mentions the path at all
    cannot be a match) -- that scan's result is NEVER itself the verdict.
    For every candidate, an INDEPENDENT `ps -p <pid> -o comm=` read is
    taken and compared for EXACT STRING EQUALITY against the daemon's own
    absolute executable path. The host's own tmux console server is the
    concrete case this exists for: its argv permanently contains the
    daemon's path as one of ITS OWN ARGUMENTS (it launches the daemon
    binary in "terminal child" mode), but its own comm= is its OWN
    executable (a tmux binary), never the daemon's -- so it can never
    satisfy this check, regardless of how many times its command line
    mentions the daemon.

    Returns (found, pid, detail):
      found=True   -- at least one live process's own exact executable is
                       old_executable_path; pid names one such process.
      found=False  -- the bulk scan itself succeeded, and no candidate's
                       (there may have been zero, or the process for each
                       candidate had already exited by the second read)
                       own comm= matched exactly.
      found=None   -- the bulk scan ITSELF could not be trusted (nonzero
                       exit) -- unknown, never collapsed into False."""
    bulk = runner(["ps", "-eo", "pid,command"], capture_output=True, text=True)
    if bulk.returncode != 0:
        return None, None, f"bulk ps scan failed, exit {bulk.returncode}"
    candidates = []
    for line in bulk.stdout.splitlines():
        parts = line.split(None, 1)
        if len(parts) != 2:
            continue
        pid_str, rest = parts
        if str(old_executable_path) in rest:
            candidates.append(pid_str)
    for pid_str in candidates:
        comm = runner(["ps", "-p", pid_str, "-o", "comm="], capture_output=True, text=True)
        if comm.returncode != 0:
            continue  # this one candidate is unreadable (likely already exited); not itself a verdict, keep checking
        if comm.stdout.strip() == str(old_executable_path):
            return True, int(pid_str), f"pid {pid_str} exact comm match"
    return False, None, f"{len(candidates)} candidate pid(s) by argv mention, none with exact comm match"


def old_daemon_gone(
    label,
    uid,
    old_executable_path,
    runner=subprocess.run,
    max_wait_s=10.0,
    poll_interval_s=0.5,
    sleep=time.sleep,
    now=time.monotonic,
):
    """v10: replaces v8's single-instant, substring-based check. Returns
    (gone, detail) where gone is a TRI-STATE, never collapsed:
      True  -- verifiably absent: registration reads the documented 113
               AND no live process's own executable exactly matches.
      False -- verifiably still present: registration reads present (0),
               or a live process's own executable exactly matches -- and
               the bounded observation window (max_wait_s) elapsed without
               that changing.
      None  -- UNKNOWN: at least one of the two signals could not be read
               (an unexpected launchctl exit, or the bulk ps scan itself
               failing) for the entire bounded window -- never guessed
               into True or False.
    Bounded, not indefinite: polls both signals fresh every
    poll_interval_s, up to max_wait_s total, to tolerate a bootout-
    initiated exit that has not yet completed at the first instant --
    while still refusing to wait forever."""
    deadline = now() + max_wait_s
    attempt = 0
    detail = {}
    while True:
        attempt += 1
        registered, reg_raw = _service_registered(label, uid, runner)
        found, pid, found_detail = _live_pid_with_exact_executable(old_executable_path, runner)
        detail = {
            "attempt": attempt,
            "registered": registered,
            "process_found": found,
            "process_pid": pid,
            "process_detail": found_detail,
        }
        if registered is False and found is False:
            return True, detail
        timed_out = now() >= deadline
        if registered is None or found is None:
            if timed_out:
                return None, detail
            sleep(poll_interval_s)
            continue
        # both signals are definite, and at least one says "still present"
        if timed_out:
            return False, detail
        sleep(poll_interval_s)


def independent_service_identity(label, uid, runner=subprocess.run):
    """Fix 5 (v8), consolidated onto the grounded instrument (v10): an
    INDEPENDENT PID + executable-identity readback, separate from (and not
    derived from) the status RPC's self-reported SHA. A status response
    says what the service CLAIMS; this establishes which OS process, and
    which exec'd binary, is actually behind it. Uses `launchctl print
    gui/{uid}/{label}` (the same grounded instrument as
    _service_registered) and its real `pid = <N>` line format -- confirmed
    against a live, already-running job this session before being relied
    on -- rather than v8's separate, never-independently-re-verified
    `launchctl list` + `"PID" = N;` parse. Returns (pid, comm) or
    (None, None) if it cannot be determined."""
    out = runner(["launchctl", "print", f"gui/{uid}/{label}"], capture_output=True, text=True)
    if out.returncode != 0:
        return None, None
    pid = None
    for line in out.stdout.splitlines():
        stripped = line.strip()
        if stripped.startswith("pid = "):
            m = re.search(r"(\d+)", stripped)
            if m:
                pid = int(m.group(1))
                break
    if pid is None:
        return None, None
    comm = runner(["ps", "-p", str(pid), "-o", "comm="], capture_output=True, text=True)
    return pid, (comm.stdout.strip() if comm.returncode == 0 else None)


def verified_revert(backup, plist, expected_sha, runner=None):
    """Fix 2: never CLAIM a revert without checking actual state evidence.
    Returns (ok: bool, detail: str) -- the caller reports exactly this,
    never an assumed outcome."""
    try:
        shutil.copyfile(str(backup), str(plist))
    except OSError as e:
        return False, f"copy raised {e!r}"
    if not Path(plist).exists():
        return False, "plist does not exist after copy attempt"
    actual = sha256(plist)
    if actual != expected_sha:
        return False, f"post-copy digest {actual} != expected {expected_sha}"
    return True, f"verified: on-disk digest matches expected original {expected_sha}"


def restore_original_service(plist, label, uid, old_executable_path, runner=subprocess.run):
    """v10, the fix for requirement 3: CORRECT PRE-BOOTSTRAP RECOVERY.
    Reverting the plist FILE alone does not restore the SERVICE if bootout
    already succeeded in deregistering it -- exactly the gap this incident
    exposed. v8's abort branch called verified_revert and stopped; the
    file came back correct, but nothing was running, and no code path
    existed to fix that. This function is called from that same abort
    branch, immediately after a verified file-level revert, and attempts
    to bring the ORIGINAL service back.

    Gated behind the IDENTICAL known-absent-only discipline as the
    precondition check elsewhere in this lineage (v2's own restoration
    script): it refuses to bootstrap unless the service currently reads as
    the documented absent state (never on a present or an UNKNOWN
    reading), and its own post-check requires the restored PID's
    executable to EXACTLY match old_executable_path, never a substring.

    NEVER RAISES. The caller has already decided to abort the transition
    by the time this runs; this is best-effort restoration of the
    ORIGINAL service, reported honestly in full, not a second transition
    attempt and not a licence to retry anything."""
    registered, reg_raw = _service_registered(label, uid, runner)
    if registered is True:
        return {"attempted": False, "reason": "service already registered -- no restoration action needed"}
    if registered is None:
        return {"attempted": False, "reason": "service registration state UNKNOWN -- refusing to bootstrap blind"}
    bs = runner(["launchctl", "bootstrap", f"gui/{uid}", str(plist)])
    if bs.returncode != 0:
        return {"attempted": True, "bootstrap_exit": bs.returncode, "restored": False, "reason": "bootstrap itself failed"}
    pid, comm = independent_service_identity(label, uid, runner)
    restored = pid is not None and comm == str(old_executable_path)
    return {"attempted": True, "bootstrap_exit": bs.returncode, "restored": restored, "pid": pid, "comm": comm}


def verify_signed_binary(path, expected_identifier, expected_team, expected_fingerprint, run=subprocess.run):
    """Self-contained, independent signature verification -- never trusts a
    prior record (a signing-record.json, or any other party's claim), and
    NEVER reads a failed or empty command as a pass. v8 fix: every
    subprocess call's exit code is checked explicitly before its output is
    examined at all, and every parsed field is required to be non-empty
    before comparison -- v7 let three checks silently pass on a failed or
    empty command (a nonzero openssl/-dvvv/DR-extraction exit, or empty DR
    stdout, was never distinguished from "the thing being checked for is
    genuinely absent"). Absence of evidence is not evidence of absence:
    a command that failed to run produced no verdict, not a clean one.
    Uses the EQUALS form for --extract-certificates (the same fix v4 makes
    to the signing script itself). Returns the verified binary's own
    sha256 on success; raises TransitionAbort on any check failure. On
    failure, the certificate extraction directory AND every command's own
    stdout/stderr are preserved for diagnosis, never silently discarded."""
    verify = run(
        ["/usr/bin/codesign", "--verify", "--strict", "--verbose=2", str(path)], capture_output=True, text=True
    )
    if verify.returncode != 0:
        abort(
            f"independent verify_signed_binary: codesign --verify --strict failed "
            f"(exit {verify.returncode}): stdout={verify.stdout!r} stderr={verify.stderr!r}"
        )

    cert_dir = Path(tempfile.mkdtemp(prefix="zeo-signature-verify-"))
    extract = run(
        ["/usr/bin/codesign", "-d", f"--extract-certificates={cert_dir}/cert", str(path)],
        capture_output=True,
        text=True,
    )
    leaf = cert_dir / "cert0"
    if extract.returncode != 0 or not leaf.exists():
        abort(
            f"independent verify_signed_binary: certificate extraction failed "
            f"(exit {extract.returncode}, leaf present={leaf.exists()}), directory preserved at "
            f"{cert_dir}: stdout={extract.stdout!r} stderr={extract.stderr!r}"
        )

    fp = run(
        ["/usr/bin/openssl", "x509", "-inform", "DER", "-in", str(leaf), "-noout", "-fingerprint", "-sha1"],
        capture_output=True,
        text=True,
    )
    if fp.returncode != 0:
        abort(
            f"independent verify_signed_binary: openssl fingerprint extraction failed "
            f"(exit {fp.returncode}), directory preserved at {cert_dir}: stdout={fp.stdout!r} stderr={fp.stderr!r}"
        )
    if "=" not in fp.stdout:
        abort(
            f"independent verify_signed_binary: openssl fingerprint output had no '=' to parse, "
            f"directory preserved at {cert_dir}: raw stdout={fp.stdout!r}"
        )
    actual_fingerprint = fp.stdout.split("=", 1)[-1].strip().replace(":", "")
    if not actual_fingerprint:
        abort(
            f"independent verify_signed_binary: parsed fingerprint was empty despite exit 0, "
            f"directory preserved at {cert_dir}: raw stdout={fp.stdout!r}"
        )
    if actual_fingerprint != expected_fingerprint:
        abort(
            f"independent verify_signed_binary: certificate fingerprint mismatch, "
            f"directory preserved at {cert_dir}: expected {expected_fingerprint}, got {actual_fingerprint}"
        )

    dvvv = run(["/usr/bin/codesign", "-dvvv", str(path)], capture_output=True, text=True)
    if dvvv.returncode != 0:
        abort(
            f"independent verify_signed_binary: codesign -dvvv failed (exit {dvvv.returncode}), "
            f"directory preserved at {cert_dir}: stdout={dvvv.stdout!r} stderr={dvvv.stderr!r}"
        )
    fields = {}
    for line in dvvv.stderr.splitlines():
        if "=" in line:
            k, _, v = line.partition("=")
            fields[k] = v
    actual_team = fields.get("TeamIdentifier")
    if not actual_team:
        abort(
            f"independent verify_signed_binary: TeamIdentifier field not present in -dvvv output "
            f"despite exit 0, directory preserved at {cert_dir}: stderr={dvvv.stderr!r}"
        )
    if actual_team != expected_team:
        abort(
            f"independent verify_signed_binary: TeamIdentifier mismatch, directory preserved at "
            f"{cert_dir}: expected {expected_team}, got {actual_team!r}"
        )
    actual_identifier = fields.get("Identifier")
    if not actual_identifier:
        abort(
            f"independent verify_signed_binary: Identifier field not present in -dvvv output "
            f"despite exit 0, directory preserved at {cert_dir}: stderr={dvvv.stderr!r}"
        )
    if actual_identifier != expected_identifier:
        abort(
            f"independent verify_signed_binary: Identifier mismatch, directory preserved at "
            f"{cert_dir}: expected {expected_identifier}, got {actual_identifier!r}"
        )

    dr = run(["/usr/bin/codesign", "-d", "-r", "-", str(path)], capture_output=True, text=True)
    if dr.returncode != 0:
        abort(
            f"independent verify_signed_binary: Designated Requirement extraction failed "
            f"(exit {dr.returncode}) -- a FAILED command is never treated as 'no cdhash found', "
            f"directory preserved at {cert_dir}: stdout={dr.stdout!r} stderr={dr.stderr!r}"
        )
    if not dr.stdout.strip():
        abort(
            f"independent verify_signed_binary: Designated Requirement extraction produced empty "
            f"output despite exit 0 -- refusing to treat emptiness as a pass, directory preserved "
            f"at {cert_dir}"
        )
    if "cdhash" in dr.stdout:
        abort(
            f"independent verify_signed_binary: Designated Requirement still contains cdhash -- not "
            f"identity-anchored, directory preserved at {cert_dir}: {dr.stdout!r}"
        )

    shutil.rmtree(cert_dir, ignore_errors=True)  # only reached once every check above has genuinely passed
    return sha256(path)


# --------------------------------------------------------------------------
# Configuration -- overridable in tests; defaults are the real deployment
# paths/digests for reference only. main() uses Config() unmodified.
# --------------------------------------------------------------------------


@dataclass
class Config:
    root: Path = Path("/Users/rodbot/.local/share/zeo/runtime-operating-20260909")
    prep: Path = Path(
        "/Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/seat-daemon-transition-preparation-v1"
    )
    # v10: a NEW, append-only manifest naming the RESTORED daemon's live
    # pid (50354, parent 1) instead of the pre-incident 89190, which the
    # accepted restoration made permanently stale. The original
    # manifest.json in the same directory is untouched -- see SOW-52/53/54
    # for the restoration this manifest is generated from.
    manifest_path: Path = Path(
        "/Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/"
        "seat-daemon-transition-preparation-v1/manifest-restored-50354-v1.json"
    )
    # v10: the manifest itself is now digest-pinned and verified before
    # use -- v8 never checked this at all. Independently derived this
    # round via `shasum -a 256` against the freshly-generated file.
    expected_manifest_sha256: str = "8e3c8f91355a80dd70eeea3c6d81115300d9845a2eae9ed4ba88d8e38f947eb7"
    signed_dir: Path = Path(
        "/Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/seat-compatibility-build-12d48b3-v1"
    )
    readback_script: Path = Path(
        "/Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/coordinator-status-readback-v1.py"
    )
    tmux_bin: Path = Path("/Users/rodbot/.local/share/zeo-terminal-profiles-20260907/bin/tmux-d2c8cff1aeba41d4")
    plist: Path = Path.home() / "Library/LaunchAgents/org.zeroemployee.zeo.operating.plist"
    label: str = "org.zeroemployee.zeo.operating"
    candidate_bin_name: str = "zeo-12d48b31"
    old_executable_name: str = "zeo-35b7d99"
    expected_original_plist_sha: str = "8c40ba85ad025caad04ff821a8f9ac76acfc659bd9e4ec4e95f0f226f42016d5"
    expected_candidate_plist_sha: str = "ab79e9b416fc035477ffbaea177c2195c29479b47a0e2e96ca32a35e185f58b9"
    # Provenance: independently re-derived via `shasum -a 256` against the
    # live bin/zeo-35b7d99 at 2026-09-10T16:28:52Z -- not carried from memory.
    # Unchanged by the restoration: same physical binary file, regardless
    # of which pid is currently running it.
    expected_old_executable_sha: str = "c26a4b58fd4cd609c355f64199dc9916fee1abfaa72dcd9515b6f3091c558c48"
    expected_head: str = "12d48b311f8cb4b9746b02349f39f1015864e201"
    old_executable_marker: str = "/bin/zeo-35b7d99"
    master_marker: str = "--agent zeo-master"
    root_marker: str = "codex"
    # Independently re-verified this round against the live, already-signed
    # artifact (codesign --verify --strict exit 0, DR without cdhash, exact
    # fingerprint match) -- see verify_signed_binary(), used as a fallback
    # when no signing-record.json exists.
    expected_signing_identifier: str = "com.zeroemployeeorg.zero-employee.zeo"
    expected_signing_team: str = "4CY8NU24K8"
    expected_signing_fingerprint: str = "18518F308DBD22D522C9E89E627278C81D5BC754"
    # The explicit, separately-verified baseline for the one artifact that
    # exists -- independently confirmed by this stream against the live
    # file (shasum -a 256) and by root's own separate verification, both
    # this round. Consumed and re-proven, never merely asserted.
    expected_signed_output_sha256: str = "0c904dfc7cd68a12b8316faf1fa9e1e8ebd07d8342544a1444837a4ae59772f7"
    uid: int = field(default_factory=os.getuid)
    # v10: bounded shutdown-observation window for old_daemon_gone.
    old_daemon_gone_max_wait_s: float = 10.0
    old_daemon_gone_poll_interval_s: float = 0.5

    @property
    def tmux_sock(self):
        return self.root / "terminal.sock"

    @property
    def backup(self):
        return Path(str(self.plist) + ".pre-12d48b31-backup")

    @property
    def candidate_bin(self):
        return self.root / "bin" / self.candidate_bin_name

    @property
    def old_executable_bin(self):
        return self.root / "bin" / self.old_executable_name


# --------------------------------------------------------------------------
# The phased transition itself. `runner` and filesystem roots are injected
# so a harness can drive this end-to-end against fakes.
# --------------------------------------------------------------------------


def run_transition(cfg: Config, runner=subprocess.run):
    run_dir = Path(tempfile.mkdtemp(prefix="zeo-daemon-transition-"))
    os.chmod(run_dir, 0o700)
    log = {"run_dir": str(run_dir), "phases": []}
    phases_path = run_dir / "phases.jsonl"

    def note(phase, **kw):
        """RULING-440 Amendment 2: persist the intent before the effect.
        Every call appends and fsyncs to disk immediately -- this is not a
        buffer flushed at the end. If this process dies mid-transition, the
        durable log on disk is the only thing that can show which side of
        the bootstrap boundary was reached; an in-memory list that only
        prints on success cannot answer that question at all."""
        entry = {"phase": phase, "ts": time.time(), **kw}
        log["phases"].append(entry)
        with open(phases_path, "a") as f:
            f.write(json.dumps(entry) + "\n")
            f.flush()
            os.fsync(f.fileno())

    # ============ PHASE 0: verify everything, before ANY downtime ============
    require(cfg.plist.exists(), "no live plist installed")
    current_plist_sha = sha256(cfg.plist)
    require(
        current_plist_sha == cfg.expected_original_plist_sha,
        f"CURRENT installed plist ({current_plist_sha}) does not match the expected "
        f"original ({cfg.expected_original_plist_sha}) -- refusing to replace an unverified live file",
    )
    require(
        sha256(cfg.prep / "original.plist") == cfg.expected_original_plist_sha, "original.plist backup source mismatch"
    )
    require(sha256(cfg.prep / "candidate.plist") == cfg.expected_candidate_plist_sha, "candidate.plist mismatch")
    require(
        sha256(cfg.root / "bin" / cfg.old_executable_name) == cfg.expected_old_executable_sha,
        "current daemon executable digest mismatch",
    )

    # The signing script's own record is the preferred, fastest path when
    # present. Its absence is a KNOWN, DOCUMENTED fact -- recorded durably
    # below, never silently routed around, manufactured, or reduced to a
    # bare file-presence check.
    # v8 fix: a script-authored record's mere PRESENCE (even one that is
    # internally self-consistent) is NEVER a substitute for independently
    # validating the actual authorized artifact -- v7's record-present
    # branch skipped every pinned digest and certificate check entirely,
    # which inverts the whole point: a forged or stale-but-self-consistent
    # record is exactly the case the pinned digests exist to catch. The
    # independent, pinned verification below now ALWAYS runs, unconditionally.
    record_path = cfg.signed_dir / "zeo-signed.signing-record.json"
    signed_bin_path = cfg.signed_dir / "zeo-signed"
    require(signed_bin_path.exists(), "no signed binary present -- signing has not happened yet")
    record_present = record_path.exists()

    # Both facts preserved explicitly, as data, not narrative, regardless
    # of which path is taken:
    note(
        "0-signing-provenance",
        record_present=record_present,
        record_path=str(record_path) if record_present else None,
        original_signing_exit_code=71 if not record_present else None,
        original_record_absence_cause=(
            None
            if record_present
            else (
                "sign-zeo-binary-v2.sh's certificate-extraction call used the separate-argument form, "
                "which codesign parses as its own target path -- a documented argument bug, fixed in "
                "sign-zeo-binary-v4.sh, not re-run here. codesign --verify --strict and -dvvv both "
                "passed against this exact artifact at the time of the original attempt."
            )
        ),
    )

    # Mandatory, unconditional: consume the independently-proven baseline
    # as EXPLICIT, PINNED constants and re-prove all four ourselves, before
    # any downtime -- never trust "a record exists and agrees with itself",
    # never trust "some binary that happens to verify against our
    # identity", only THIS exact, pre-known digest, proven fresh every time.
    verified_sha = verify_signed_binary(
        signed_bin_path,
        cfg.expected_signing_identifier,
        cfg.expected_signing_team,
        cfg.expected_signing_fingerprint,
        runner,
    )
    require(
        verified_sha == cfg.expected_signed_output_sha256,
        f"independently verified digest {verified_sha} does not match the explicit pinned baseline "
        f"{cfg.expected_signed_output_sha256} -- refusing regardless of any record's own claims; a "
        f"validly-signed file is not necessarily THIS file",
    )
    recorded_sha = verified_sha

    # A present record is cross-checked AGAINST the independent result as a
    # bonus confirmation -- its agreement is never the basis for the check
    # above, and disagreement is itself an abort-worthy finding (a forged
    # or stale record), not a tie-breaker.
    if record_present:
        record_sha = json.loads(record_path.read_text()).get("output_sha256")
        require(
            record_sha == verified_sha,
            f"signing record's own output_sha256 ({record_sha!r}) disagrees with the independently "
            f"verified digest ({verified_sha}) -- the record itself may be forged or stale",
        )

    # v10: the manifest is now digest-pinned and verified BEFORE it is
    # read -- v8 loaded it unverified. This is the exact "verify the
    # evidence before acting on its conclusion" discipline already applied
    # to the phase journal during this incident's recovery, extended here.
    require(
        sha256(cfg.manifest_path) == cfg.expected_manifest_sha256,
        f"manifest at {cfg.manifest_path} does not match the pinned digest "
        f"{cfg.expected_manifest_sha256} -- refusing to act on an unverified manifest",
    )
    manifest = json.loads(cfg.manifest_path.read_text())
    require(len(manifest["fleet"]) == 31, "root's manifest fleet is not 31 entries")
    expected_fleet, protected = manifest["fleet"], manifest["protected_processes"]

    mism = match_fleet(expected_fleet, cfg.tmux_bin, cfg.tmux_sock, "before", runner)
    require(
        not mism,
        "fleet identity mismatch against root's manifest (pid+birth+pane, not counts):\n  " + "\n  ".join(mism),
    )

    protected_fields_before = {pid_str: read_pid_fields(int(pid_str), runner) for pid_str in protected}
    roles = {
        pid_str: classify(f, cfg.old_executable_marker, cfg.master_marker, cfg.root_marker)
        for pid_str, f in protected_fields_before.items()
    }
    unknown = [p for p, r in roles.items() if r == "unknown"]
    require(not unknown, f"protected process not running or role unrecognized, refusing to guess: {unknown}")

    baseline_drift = []
    for pid_str, raw_line in protected.items():
        recorded_birth = extract_birth(raw_line)
        live_birth = protected_fields_before[pid_str]["birth"] if protected_fields_before[pid_str] else None
        if recorded_birth is None:
            baseline_drift.append(f"pid {pid_str}: no parseable birth field in root's manifest line")
        elif live_birth != recorded_birth:
            baseline_drift.append(
                f"pid {pid_str}: live birth {live_birth!r} != approved baseline {recorded_birth!r} "
                f"-- already restarted before this run began"
            )
    require(
        not baseline_drift,
        "protected-process baseline drift detected before any action taken:\n  " + "\n  ".join(baseline_drift),
    )

    (run_dir / "before.json").write_text(
        json.dumps(
            {"captured_at": time.time(), "protected_before": protected_fields_before, "protected_roles": roles},
            indent=2,
        )
    )
    os.chmod(run_dir / "before.json", 0o600)
    note("0-preflight", result="PASSED")

    # ============ PHASE 1: backup, exclusive create (fix 3) ============
    try:
        exclusive_copy(cfg.prep / "original.plist", cfg.backup)
    except FileExistsError:
        abort(f"refusing to clobber an existing backup at {cfg.backup}")
    require(sha256(cfg.backup) == cfg.expected_original_plist_sha, "backup write produced unexpected bytes")
    note("1-backup", path=str(cfg.backup))

    # ============ PHASE 2: stage the candidate executable, exclusive create ============
    try:
        exclusive_copy(cfg.signed_dir / "zeo-signed", cfg.candidate_bin, mode=0o700)
    except FileExistsError:
        abort(f"refusing to clobber existing {cfg.candidate_bin}")
    if sha256(cfg.candidate_bin) != recorded_sha:
        failed_path = run_dir / "failed-candidate-binary"
        shutil.move(str(cfg.candidate_bin), str(failed_path))
        abort(f"staged executable mismatch; MOVED (not deleted) to {failed_path} for review")
    note("2-stage-executable", path=str(cfg.candidate_bin))

    # ============ PHASE 3: stage AND install the candidate plist -- before downtime ============
    staged_plist = run_dir / "candidate.plist"
    shutil.copyfile(cfg.prep / "candidate.plist", staged_plist)
    require(sha256(staged_plist) == cfg.expected_candidate_plist_sha, "freshly staged candidate plist mismatch")

    newplist = Path(str(cfg.plist) + ".new-12d48b31")
    try:
        exclusive_copy(staged_plist, newplist)
    except FileExistsError:
        abort(f"refusing to clobber a stale {newplist} left from a prior attempt")
    require(sha256(newplist) == cfg.expected_candidate_plist_sha, "final staged-plist copy mismatch")
    os.replace(str(newplist), str(cfg.plist))
    require(
        sha256(cfg.plist) == cfg.expected_candidate_plist_sha,
        "on-disk plist does not read back as the candidate after replace",
    )
    note("3-plist-swap", result="on-disk plist is now the candidate; downtime has not started")

    print("PRE-FLIGHT COMPLETE, INCLUDING THE PLIST SWAP. Only launchctl bootout/bootstrap remain.")

    # ============ PHASE 4: downtime -- bootout, PROVE the old daemon is gone, bootstrap ============
    note("4-bootout-attempting", note="about to call launchctl bootout -- recorded before the call, not after")
    boot = runner(["launchctl", "bootout", f"gui/{cfg.uid}/{cfg.label}"])
    # v10: ACTUAL PROCESS IDENTITY, bounded shutdown observation -- see
    # old_daemon_gone's own docstring. gone is tri-state (True/False/None);
    # only a definite True lets the transition proceed.
    gone, gone_detail = old_daemon_gone(
        cfg.label,
        cfg.uid,
        cfg.old_executable_bin,
        runner,
        max_wait_s=cfg.old_daemon_gone_max_wait_s,
        poll_interval_s=cfg.old_daemon_gone_poll_interval_s,
    )
    if boot.returncode != 0 or gone is not True:
        # Fix 2 (v8): never CLAIM a revert without verifying it.
        ok, detail = verified_revert(cfg.backup, cfg.plist, cfg.expected_original_plist_sha)
        # v10, requirement 3: CORRECT PRE-BOOTSTRAP RECOVERY -- a file
        # revert alone does not restore the SERVICE if bootout already
        # succeeded in deregistering it. Only attempted once the file
        # revert is itself verified; never raises past this point.
        if ok:
            restoration = restore_original_service(cfg.plist, cfg.label, cfg.uid, cfg.old_executable_bin, runner)
        else:
            restoration = {
                "attempted": False,
                "reason": "plist revert itself did not succeed -- refusing to bootstrap an unverified file",
            }
        note(
            "4-bootout-failed",
            bootout_exit=boot.returncode,
            old_daemon_gone=gone,
            old_daemon_gone_detail=gone_detail,
            revert_ok=ok,
            revert_detail=detail,
            restoration=restoration,
        )
        msg = (
            f"bootout did not prove the old daemon gone (exit={boot.returncode}, gone={gone!r}, "
            f"detail={gone_detail!r}); on-disk plist "
            f"{'REVERT VERIFIED' if ok else 'REVERT FAILED OR UNVERIFIED'}: {detail}; "
            f"original-service restoration: {restoration!r}"
        )
        if ok:
            abort(msg, code=1)
        else:
            abort(msg + " -- MANUAL REVIEW REQUIRED, on-disk state is not confirmed either original or candidate", code=2)

    # Fix 3 (v8): this record is written and fsynced to disk BEFORE the call
    # below, not after -- it is the durable evidence that the point-of-no-
    # return call was actually reached, which nothing printed-only-on-
    # success can provide if this process dies during or immediately after
    # the call itself.
    note("4-bootstrap-attempting", note="about to call launchctl bootstrap -- this is the point of no return")
    bs = runner(["launchctl", "bootstrap", f"gui/{cfg.uid}", str(cfg.plist)])
    # Fix 1, the deep one: a present-tense readback (is anything running/
    # registered right now) can NEVER prove the past-tense question ("did
    # the candidate ever run") -- a process that started, wrote journal
    # state, and exited before any readback would look identical to one
    # that never started at all. Therefore the boundary is the CALL to
    # bootstrap itself, not its exit code -- there may be no exit code at
    # all if the process dies mid-call, and nothing below this line ever
    # attempts a revert regardless of what bootstrap returns, or whether it
    # returns anything. Current absence is ambiguity, not proof -- it is
    # fed into phase 5's classification exactly like every other post-check
    # signal, never used here to license a rollback.
    note(
        "4-bootstrap-called",
        exit_code=bs.returncode,
        note="from here forward no auto-revert is attempted regardless of outcome -- see phase 5",
    )
    print(f"bootstrap exit={bs.returncode}; past this point auto-revert is unconditionally unavailable.")

    # ============ PHASE 5: after-check -- independent identity, never a bare status SHA ============
    after_readback = run_dir / "after-readback.json"
    rb = runner(
        [
            "python3",
            str(cfg.readback_script),
            "--runtime-root",
            str(cfg.root),
            "--expected-head",
            cfg.expected_head,
            "--output",
            str(after_readback),
        ]
    )

    # Fix 5 (v8), consolidated (v10): independent PID + executable-identity
    # readback, not just the status RPC's self-reported SHA -- a claim from
    # the service is not the same as an external observation of which
    # process and binary serve it.
    new_pid, new_comm = independent_service_identity(cfg.label, cfg.uid, runner)
    # Fix 2 (v8): EXACT path equality, never a substring -- independent_
    # service_identity exists specifically so this check does not depend on
    # the status RPC's self-report, and a substring match would accept any
    # executable whose path merely CONTAINS the candidate's path (e.g. a
    # sibling binary, or a decoy).
    identity_ok = new_pid is not None and new_comm is not None and new_comm == str(cfg.candidate_bin)

    after_scope = [p for p in protected if roles[p] != "daemon"]
    require(after_scope, "after-scope is empty -- refusing to pass a vacuous check")
    protected_fields_after = {p: read_pid_fields(int(p), runner) for p in after_scope}
    protected_ok_after = all(
        protected_fields_after[p] is not None
        and protected_fields_after[p]["birth"] == protected_fields_before[p]["birth"]
        for p in after_scope
    )

    mism_after = match_fleet(expected_fleet, cfg.tmux_bin, cfg.tmux_sock, "after", runner)

    (run_dir / "after.json").write_text(
        json.dumps(
            {
                "readback_passed": rb.returncode == 0,
                "bootstrap_exit": bs.returncode,
                "independent_identity": {"pid": new_pid, "comm": new_comm, "ok": identity_ok},
                "fleet_mismatches": mism_after,
                "protected_ok": protected_ok_after,
                "protected_after_scope_roles": {p: roles[p] for p in after_scope},
                "protected_after": protected_fields_after,
            },
            indent=2,
        )
    )
    os.chmod(run_dir / "after.json", 0o600)

    failed = bs.returncode != 0 or rb.returncode != 0 or not identity_ok or mism_after or not protected_ok_after
    if failed:
        abort(
            f"POST-CHECK FAILED (bootstrap_exit={bs.returncode}, readback_exit={rb.returncode}, "
            f"identity_ok={identity_ok} pid={new_pid} comm={new_comm!r}, "
            f"fleet_mismatches={len(mism_after)}, protected_ok={protected_ok_after}). "
            f"NOT auto-reverting -- the candidate may have run regardless of how this looks now "
            f"(fix 1: current absence is not proof of past absence), and any revert past this "
            f"point risks reading journal/lifecycle state 35b7d99 was never proven to tolerate. "
            f"Evidence preserved at {run_dir}. Manual, reviewed rollback decision required.",
            code=2,
        )

    note("5-after-check", result="PASSED", pid=new_pid, comm=new_comm)
    print(
        "PASSED. New daemon serving",
        cfg.expected_head,
        "-- independent PID/executable identity, fleet, panes and protected (root+master) identities all confirmed.",
    )
    print("Evidence at", run_dir)
    return log


def main():
    cfg = Config()
    try:
        run_transition(cfg)
    except TransitionAbort as e:
        sys.stderr.write("ABORT: " + str(e) + "\n")
        sys.exit(e.code)


if __name__ == "__main__":
    main()
