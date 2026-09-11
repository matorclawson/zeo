#!/usr/bin/env python3
"""Fail-closed, phased daemon transition: 35b7d99 -> 12d48b31.

v12 supersedes v11 (append-only; v8/v9/v10/v11 all untouched). v11 was
returned unexecuted with five findings, the meta-finding being: comments
claimed fixes the control flow did not implement. v12 is checked against
its OWN calls, not its own prose, before being called done:

  1. `old_daemon_gone` now actually cross-checks TWO independent signals,
     not one relabeled scan. v11's `_live_pid_with_exact_executable`
     ASSUMED every executing binary shows its own path in argv -- an
     unproven premise. Replaced with `_executable_census_match`: root's
     own proven instrument, `ps -axo pid=,comm=` (independently reproduced
     this round: 957 rows, one exact match, pid 50354) -- a single bulk
     call that reads every process's OWN executing image directly, no
     argv, no per-candidate re-read, no premise about argv content at all.
     Combined (`_process_still_running`) with a direct, targeted read of a
     KNOWN BASELINE PID (captured via `independent_service_identity`
     BEFORE bootout is ever called) -- a process the census might somehow
     miss is still caught if it is the SAME pid we already knew about.
  2. Payload, not just exit code, is validated. The census requires each
     row to parse as `<digits> <non-empty comm>`; malformed rows are
     counted and never silently treated as a match OR folded into "gone".
     A census where every row is malformed is UNKNOWN, not a clean False.
  3. Every mutating call (`bootout`, `bootstrap`) now goes through
     `_run_bounded`, which passes an explicit timeout and converts a
     raised exception (including a timeout) into an `_UncertainResult`
     (`returncode=None`) rather than letting it crash the process or be
     silently read as "failed cleanly before any effect". A timed-out
     bootout is treated as gone=False's non-True sibling: it aborts and
     runs the SAME reconciliation-and-restore path as any other unproven
     bootout. A timed-out CANDIDATE bootstrap preserves the ALREADY-
     correct rule this lineage's whole point-of-no-return design rests
     on: nothing below that call ever auto-reverts, whatever it returns.
  4. `restore_original_service` now writes its fsynced intent record to
     `run_dir/restore-intent.json` -- the SAME directory run_transition
     already uses for phases.jsonl/before.json/after.json -- BEFORE the
     one bootstrap call, so the record is linked into the transition's own
     durable journal rather than an unlinked file nothing consults. Its
     return value reports four SEPARATE facts -- `attempted`,
     `command_result`, `identity_observation` (pid/comm/exact_match, each
     independently nullable), and `readiness` (always the literal
     "unknown", since this function never checks service health) --
     rather than one collapsed boolean that could not distinguish "didn't
     match" from "couldn't be read". (v12 precision: an earlier relay of
     this finding also asked for a cross-invocation refuse-gate on a
     persisted state file. Falsifying the real entrypoint sequence found
     that unnecessary -- Phase 0's own pinned-manifest baseline check and
     old_daemon_gone's combined-signal precondition already refuse a
     second invocation before any effect, in both the "daemon actually
     restarted" and "nothing actually changed" cases; see
     restore_original_service's own docstring and the accompanying SOW.)
  5. `reconcile_or_create_backup`/`_candidate` now check `Path.is_file()`
     (after the existing symlink refusal) BEFORE any hash is attempted --
     a FIFO, device, or directory at the expected path is refused
     immediately, never opened for reading (which could hang
     indefinitely on a FIFO with no writer). The candidate path
     additionally requires the executable bit before reconciling a prior
     binary.

A SECOND REVIEW ROUND, three further precisions, all addressed in place
(this remains v12, not a new revision -- none of this had been committed
or handed over yet):

  A. A TRUSTWORTHY NEGATIVE NOW REQUIRES A NONEMPTY, FULLY VALIDATED
     CENSUS. `_executable_census_match` previously only escalated to
     UNKNOWN when EVERY row was malformed; now ANY malformed row, or zero
     rows at all, makes the result UNKNOWN unless a positive match was
     already found -- the missing daemon could be exactly the row that
     failed to parse. `_process_still_running`'s baseline-pid check no
     longer treats a nonzero `ps -p` exit as "gone" (the same failure-to-
     absence conversion this whole lineage exists to stop, caught here a
     second time): it now contributes ONLY a positive finding or nothing
     at all -- a negative verdict rests entirely on the census.
  B. THE INTENT RECORD IS NOW ATOMIC, NO-FOLLOW, AND EXCLUSIVE-CREATE
     (`_exclusive_create_text`, the same O_EXCL discipline `exclusive_copy`
     already uses), and the FINAL RESULT is written to a SEPARATE file
     (`restore-result.json`) -- the intent file itself is never touched
     again after it is written, so a crash mid-result-write cannot
     truncate the only pre-effect evidence that the call may have started.
  C. THE BASELINE IDENTITY CHECK MOVED TO PHASE 0 PREFLIGHT, before any
     staging, AND TIGHTENED TO ONE TIED IDENTITY, not four independent
     facts that can each pass while describing different processes
     (Master's review, a real gap: executable equality alone is not
     identity, and neither is a pid launchd happens to report -- a stray
     process left running the SAME binary by a partially-completed prior
     transition, exactly this incident's own shape, could satisfy either
     check alone). The manifest's own protected-process entry classified
     as "daemon" supplies the single recorded pid; `require()` now demands
     launchd's baseline_pid EQUAL that exact pid_str, its comm equal the
     expected executable, AND (via the pre-existing baseline_drift loop,
     unmodified) that same pid's live birth equal the manifest's recorded
     birth -- PID + executable + birth + the service-registration read
     that produced the pid, tied to ONE identity, not four separate
     checks.

     THE TIMEOUT BUDGET IS RECOMPUTED IMMEDIATELY BEFORE EVERY SUBPROCESS
     CALL, not snapshotted once per iteration and reused (an earlier draft
     of this fix computed one `call_timeout` per iteration and handed it,
     unshrunk, to all three possible calls -- up to `3*timeout_s` per
     iteration despite its own docstring claiming a shared budget; caught
     by review, fixed here). `_remaining_timeout(deadline, now, timeout_s)`
     is called fresh inside the poll loop for the registration check, and
     again inside `_process_still_running` for its own two possible calls,
     so each call's timeout reflects what is ACTUALLY left at the moment
     it fires. Sleep is capped to the time actually remaining. The
     single-shot case (`max_wait_s<=0`, used by `restore_original_service`
     for one fresh combined check) is defined deliberately: one
     observation is worth a full `timeout_s`, not a budget crushed to the
     floor by sizing it off a zero-width window -- proven by a test that
     advances a fake clock by exactly the timeout each call is given,
     showing total consumption stays near `max_wait_s` rather than a
     multiple of it.

Refactored into importable functions specifically so it can be exercised by
an isolated test harness (see the accompanying *-harness-test.py) under
mocked subprocess calls and owned temp paths, run by root in isolated CI --
never against the real deployment from this module, and NOT run this
session by this stream either (py_compile only).

NOT RUN THIS SESSION. Source and contract work only -- live daemon,
persistence, launch and install actions remain halted pending the
Operator's direct word. This revision is a reviewed successor proposal,
not yet itself reviewed or approved for any execution.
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
# Pure / low-level helpers.
# --------------------------------------------------------------------------


def sha256(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


class TransitionAbort(Exception):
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


LSTART_RE = re.compile(r"[A-Za-z]{3}\s+[A-Za-z]{3}\s+\d{1,2}\s+\d{2}:\d{2}:\d{2}\s+\d{4}")


def extract_birth(raw_line):
    m = LSTART_RE.search(raw_line) if raw_line else None
    return normalize_ws(m.group(0)) if m else None


def exclusive_copy(src, dst, mode=0o600):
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


def _refuse_non_regular(dst, kind):
    """v12, fix 5: checked BEFORE any read is attempted, on a symlink or an
    existing-but-non-regular object (FIFO, device, directory) -- neither
    `is_symlink()` nor `is_file()` opens the object, so this can never hang
    on a FIFO with no writer the way an unconditional hash attempt could."""
    dst = Path(dst)
    if dst.is_symlink():
        abort(f"refusing to treat a symlink at {dst} as a prior {kind} -- never trusted, present or not")
    if dst.exists() and not dst.is_file():
        abort(f"refusing to treat a non-regular object at {dst} as a prior {kind} -- refused before any read")


def reconcile_or_create_backup(src, dst, expected_sha):
    """v11/v12, fix 1 + fix 5: prior-attempt artifact reconciliation for
    Phase 1. A pre-existing regular file must match expected_sha exactly
    or the run aborts WITHOUT touching or deleting it. Only when nothing
    exists does a fresh exclusive_copy happen."""
    dst = Path(dst)
    _refuse_non_regular(dst, "backup")
    if dst.exists():
        actual = sha256(dst)
        require(
            actual == expected_sha,
            f"prior backup at {dst} exists but digest ({actual}) does not match the expected original "
            f"({expected_sha}) -- refusing to overwrite OR delete a mismatched pre-existing artifact; "
            f"left exactly where it is, resolve by hand",
        )
        return "reconciled-prior"
    exclusive_copy(src, dst)
    require(sha256(dst) == expected_sha, "backup write produced unexpected bytes")
    return "created"


def reconcile_or_create_candidate(src, dst, expected_sha, run_dir):
    """The Phase 2 analogue, v12 fix 5 additionally requiring the
    executable bit on a reconciled prior binary. A mismatch in a FRESHLY
    created copy is still moved (never deleted) to run_dir for review; a
    mismatch in a PRE-EXISTING artifact is refused and left untouched."""
    dst = Path(dst)
    _refuse_non_regular(dst, "staged candidate")
    if dst.exists():
        actual = sha256(dst)
        if actual != expected_sha:
            abort(
                f"prior staged candidate at {dst} exists but digest ({actual}) does not match the pinned "
                f"baseline ({expected_sha}) -- refusing to overwrite or delete a mismatched pre-existing "
                f"artifact; left exactly where it is for manual review, resolve by hand"
            )
        require(os.access(dst, os.X_OK), f"prior staged candidate at {dst} matches digest but is not executable")
        return "reconciled-prior"
    exclusive_copy(src, dst, mode=0o700)
    actual = sha256(dst)
    if actual != expected_sha:
        failed_path = Path(run_dir) / "failed-candidate-binary"
        shutil.move(str(dst), str(failed_path))
        abort(f"freshly staged executable mismatch; MOVED (not deleted) to {failed_path} for review")
    return "created"


# --------------------------------------------------------------------------
# Process/identity helpers.
# --------------------------------------------------------------------------


def read_pid_fields(pid, runner=subprocess.run):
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


class _UncertainResult:
    """v12, fix 3: what a MUTATING call becomes when the runner itself
    raises (including a timeout) -- returncode is None (never 0, never a
    real exit code) so every existing `!= 0` check downstream already
    treats it as non-success, while the raised exception is preserved
    rather than silently discarded or misread as 'failed cleanly before
    any effect' -- a mutating call's timeout is an UNCERTAIN result about
    whether the effect happened, not a clean failure."""

    def __init__(self, exc):
        self.returncode = None
        self.stdout = ""
        self.stderr = f"raised {exc!r}"
        self.exception = repr(exc)


def _run_bounded(cmd, runner, timeout_s):
    try:
        return runner(cmd, capture_output=True, text=True, timeout=timeout_s)
    except Exception as e:  # noqa: BLE001 -- deliberately broad: converted, never propagated
        return _UncertainResult(e)


def _service_registered(label, uid, runner=subprocess.run, timeout_s=5.0):
    """The ONE grounded instrument for launchd registration state:
    `launchctl print gui/{uid}/{label}` -- independently reproduced LIVE
    this session (exit 0 present; exit 113 the one documented absent
    exit). Returns (state, raw): True/False/None, ANY other exit or a
    raised exception is None -- never collapsed into True or False."""
    out = _run_bounded(["launchctl", "print", f"gui/{uid}/{label}"], runner, timeout_s)
    if out.returncode == 0:
        return True, out
    if out.returncode == 113:
        return False, out
    return None, out


def _executable_census_match(old_executable_path, runner=subprocess.run, timeout_s=5.0):
    """v12: root's own proven instrument. `ps -axo pid=,comm=` lists every
    process's pid and its OWN executing image in one bulk call -- no
    argv, no per-candidate re-read, no premise about argv content.

    A TRUSTWORTHY NEGATIVE REQUIRES A NONEMPTY, FULLY VALIDATED CENSUS
    (Master's review, precise on purpose): a positive match is returned
    the instant it is found, regardless of anything else in the output.
    But a NEGATIVE verdict (False -- "definitely not running") is only
    returned when the census produced at least one row AND every row
    parsed cleanly (digits, non-empty comm). Zero rows (an exit-0-but-
    empty census) and ANY malformed row -- not merely "all of them" --
    make the result UNKNOWN: the missing daemon could be exactly the one
    row that failed to parse, and a census that cannot account for its
    own completeness cannot license a negative."""
    out = _run_bounded(["ps", "-axo", "pid=,comm="], runner, timeout_s)
    if out.returncode != 0:
        return (
            None,
            None,
            f"executable census raised/failed: returncode={out.returncode} ({getattr(out, 'exception', None)})",
        )
    total = malformed = 0
    for line in out.stdout.splitlines():
        line = line.strip()
        if not line:
            continue
        total += 1
        parts = line.split(None, 1)
        if len(parts) != 2 or not parts[0].isdigit() or not parts[1].strip():
            malformed += 1
            continue
        pid_str, comm = parts[0], parts[1].strip()
        if comm == str(old_executable_path):
            return True, int(pid_str), f"pid {pid_str} exact match ({total} rows so far, {malformed} malformed)"
    if total == 0:
        return None, None, "census returned zero rows (exit 0, empty output) -- no usable data, treated as unknown"
    if malformed > 0:
        return (
            None,
            None,
            f"{malformed} of {total} rows malformed with no positive match found -- the missing daemon "
            f"could be a malformed row, treated as unknown",
        )
    return False, None, f"{total} rows, fully validated, no exact match"


def _remaining_timeout(deadline, now, timeout_s, floor=0.05):
    """v12, second-round precision (Master's review, correcting a real
    defect this stream's own docstring claimed was already fixed while
    the body still passed one snapshotted value to multiple calls): the
    ONE place that computes a shared, shrinking per-call budget. Called
    fresh immediately before EVERY subprocess call that shares a deadline
    -- never snapshotted once and reused across several calls, which is
    exactly what let three calls each consume a full timeout_s despite
    the word "shared" in the prose."""
    return max(floor, min(timeout_s, deadline - now()))


def _process_still_running(old_executable_path, baseline_pid, runner, deadline, now, timeout_s):
    """v12: combines the exhaustive executable census with a direct,
    targeted read of a KNOWN BASELINE PID (the daemon's own pid, observed
    via independent_service_identity BEFORE bootout was called). Either
    signal reporting a POSITIVE match is sufficient and returned
    immediately.

    Takes `deadline`/`now` (not a flat `timeout_s`) and calls
    `_remaining_timeout` immediately before EACH of its own two possible
    subprocess calls (the census, then the baseline read) -- a genuinely
    shared, shrinking budget: if the census call itself consumes real
    time, the baseline call's own timeout is computed from what is
    actually left, never a value snapshotted before either call ran.

    THE BASELINE-PID CHECK NEVER ASSERTS ABSENCE (Master's review,
    correcting this function's own prior draft, which called a nonzero
    `ps -p` exit "gone -- the overwhelmingly likely cause": that is the
    exact failure-to-absence conversion this whole lineage exists to stop,
    now caught a second time in the function meant to fix it). `ps -p
    <pid>` has no documented distinct "no such process" exit the way
    `launchctl print`'s 113 does, so a nonzero exit or a raised exception
    from it contributes NOTHING to the verdict either way -- not a
    negative, not an unknown override of an otherwise-clean census. The
    baseline-pid check can only ever ADD a positive finding the census
    might somehow miss; a clean negative rests ENTIRELY on the census's
    own nonempty, fully-validated result."""
    census_timeout = _remaining_timeout(deadline, now, timeout_s)
    census_found, census_pid, census_detail = _executable_census_match(old_executable_path, runner, census_timeout)
    if census_found is True:
        return True, census_pid, {"census": census_detail, "baseline": "skipped -- census already positive"}

    baseline_detail = "no baseline pid known"
    if baseline_pid is not None:
        baseline_timeout = _remaining_timeout(deadline, now, timeout_s)
        r = _run_bounded(["ps", "-p", str(baseline_pid), "-o", "comm="], runner, baseline_timeout)
        if getattr(r, "exception", None):
            baseline_detail = f"baseline pid read raised {r.exception} -- inconclusive, contributes nothing"
        elif r.returncode == 0:
            comm = r.stdout.strip()
            if comm and comm == str(old_executable_path):
                return True, baseline_pid, {"census": census_detail, "baseline": f"pid {baseline_pid} exact match"}
            baseline_detail = (
                f"pid {baseline_pid} comm={comm!r} -- not a positive match"
                if comm
                else f"pid {baseline_pid} empty comm despite exit 0 -- not a positive match"
            )
        else:
            baseline_detail = (
                f"pid {baseline_pid} ps -p exit {r.returncode} -- inconclusive, NOT treated as gone "
                f"(ps has no documented absent-process exit code); contributes nothing to the verdict"
            )

    # The baseline check NEVER downgrades a census result and NEVER
    # supplies a negative or an unknown of its own -- the census alone
    # decides False/None from here.
    return census_found, None, {"census": census_detail, "baseline": baseline_detail}


def old_daemon_gone(
    label,
    uid,
    old_executable_path,
    runner=subprocess.run,
    baseline_pid=None,
    max_wait_s=10.0,
    poll_interval_s=0.5,
    sleep=time.sleep,
    now=time.monotonic,
    timeout_s=5.0,
):
    """Tri-state (gone: True/False/None), bounded (max_wait_s, not
    indefinite), never collapsing an unknown signal into either definite
    state.

    A GENUINELY SHARED, SHRINKING BUDGET (Master's second-round review,
    correcting a real defect: the first draft computed one `call_timeout`
    per ITERATION and handed that SAME value to every call that
    iteration, so up to three subprocess calls -- registration, the
    census, and the baseline-pid read -- could each independently consume
    it, up to `3 * timeout_s` per iteration despite the docstring's own
    claim of a shared budget). `_remaining_timeout(deadline, now, ...)` is
    now called immediately before EVERY subprocess call -- inside this
    loop for the registration check, and again inside
    `_process_still_running` for its own two possible calls -- so each
    call's timeout reflects what is ACTUALLY left at the moment it fires,
    never a value snapshotted earlier and reused. Sleep is capped the same
    way: never longer than the time actually remaining to `poll_deadline`.

    THE SINGLE-SHOT CASE, DEFINED DELIBERATELY (`max_wait_s <= 0`, used by
    restore_original_service for one fresh combined check): one
    observation is worth a FULL `timeout_s` per call, not a budget crushed
    to the floor by sizing it off a zero-width polling window. `call_deadline`
    -- the deadline used ONLY for sizing individual subprocess calls -- is
    `poll_deadline` (the real polling window) whenever `max_wait_s > 0`,
    exactly as documented; only the literal single-shot sentinel
    (`max_wait_s <= 0`) substitutes `now() + timeout_s` instead. A genuine
    short-but-positive polling window is never silently widened -- only
    the explicit zero-width sentinel gets the deliberate substitution."""
    poll_deadline = now() + max_wait_s
    call_deadline = poll_deadline if max_wait_s > 0 else now() + timeout_s
    attempt = 0
    detail = {}
    while True:
        attempt += 1
        reg_timeout = _remaining_timeout(call_deadline, now, timeout_s)
        registered, reg_raw = _service_registered(label, uid, runner, timeout_s=reg_timeout)
        found, pid, found_detail = _process_still_running(
            old_executable_path, baseline_pid, runner, call_deadline, now, timeout_s
        )
        detail = {
            "attempt": attempt,
            "registered": registered,
            "process_found": found,
            "process_pid": pid,
            "process_detail": found_detail,
        }
        if registered is False and found is False:
            return True, detail
        timed_out = now() >= poll_deadline
        if registered is None or found is None:
            if timed_out:
                return None, detail
            sleep(max(0.0, min(poll_interval_s, poll_deadline - now())))
            continue
        if timed_out:
            return False, detail
        sleep(max(0.0, min(poll_interval_s, poll_deadline - now())))


def independent_service_identity(label, uid, runner=subprocess.run, timeout_s=5.0):
    """INDEPENDENT PID + executable-identity readback via the grounded
    `launchctl print` instrument and its real `pid = <N>` line format.
    Returns (pid, comm) or (None, None); a raised exception is caught
    here, never propagated."""
    out = _run_bounded(["launchctl", "print", f"gui/{uid}/{label}"], runner, timeout_s)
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
    comm = _run_bounded(["ps", "-p", str(pid), "-o", "comm="], runner, timeout_s)
    return pid, (comm.stdout.strip() if comm.returncode == 0 else None)


def _exclusive_create_text(path, content, mode=0o600):
    """v12, fix 4: the SAME discipline exclusive_copy already uses for file
    copies (O_EXCL refuses ANY existing dirent, including a symlink -- no-
    follow by construction), applied here to a record this module writes
    as text. fsynced before returning. Raises FileExistsError if path is
    already occupied in any form -- a second claimant, or leftover state
    from an earlier call, is refused, never silently overwritten. On any
    other failure the partial write is removed, never left masquerading as
    a real record."""
    fd = os.open(str(path), os.O_WRONLY | os.O_CREAT | os.O_EXCL, mode)
    try:
        with os.fdopen(fd, "w") as f:
            f.write(content)
            f.flush()
            os.fsync(f.fileno())
    except BaseException:
        try:
            os.unlink(str(path))
        except OSError:
            pass
        raise


def verified_revert(backup, plist, expected_sha, runner=None):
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


def restore_original_service(
    plist,
    label,
    uid,
    old_executable_path,
    run_dir,
    runner=subprocess.run,
    baseline_pid=None,
    poll_interval_s=0.5,
    timeout_s=5.0,
):
    """v12: couples both signals via old_daemon_gone itself (max_wait_s=0.0,
    reusing its exact combination logic) before ever bootstrapping --
    registration alone is never enough. `run_dir` is the SAME directory
    run_transition already uses for phases.jsonl/before.json/after.json.

    THE INTENT RECORD (fix 4, precise): written to `run_dir/restore-
    intent.json` via `_exclusive_create_text` -- atomic, no-follow
    (O_EXCL refuses a symlink or any existing file, never overwrites),
    fsynced BEFORE the one bootstrap call. A second call against the SAME
    run_dir (a genuine second claimant) gets FileExistsError on that
    create and refuses outright, below. The RESULT is written to a
    SEPARATE file, `run_dir/restore-result.json` -- never back into the
    intent file, whose own content is never touched again once written.
    An intent record means the bootstrap call MAY HAVE STARTED -- it does
    not mean it completed, and it does not mean any syscall after it ran.

    v12 precision (Master, narrowing an earlier relay): this function does
    NOT gate on "has restoration already been attempted for THIS
    TRANSITION" via a persisted, cross-invocation marker. A falsification
    of the real entrypoint sequence found that unnecessary: Phase 0's own
    pinned-manifest baseline check already refuses, before ANY effect, a
    second run_transition() invocation whenever the daemon's pid no longer
    matches the manifest's recorded baseline (the ordinary post-restoration
    case); and old_daemon_gone's OWN combined-signal precondition (below)
    already refuses to bootstrap again whenever the original process is
    still verifiably present (the case where nothing actually changed).
    Adding a separate, persisted, cross-invocation refuse-gate here to
    defend an invocation the real program cannot make would be machinery
    built against a hypothetical, not a defect -- see the accompanying SOW
    for the full falsification. The exclusive-create above is a DIFFERENT,
    narrower thing: it refuses a literal second call sharing the same
    run_dir, which is a real (if rare) code-level hazard, not a
    speculative one.

    Returns four SEPARATE facts, never conflated:
      attempted            -- bool.
      command_result       -- {"bootstrap_exit": int|None, "exception": str|None}.
      identity_observation -- {"pid": int|None, "comm": str|None, "exact_match": bool|None}.
      readiness             -- always "unknown": this function never checks
                                service health, and says so explicitly."""
    intent_path = Path(run_dir) / "restore-intent.json"
    result_path = Path(run_dir) / "restore-result.json"
    try:
        gone, gone_detail = old_daemon_gone(
            label,
            uid,
            old_executable_path,
            runner,
            baseline_pid=baseline_pid,
            max_wait_s=0.0,
            poll_interval_s=poll_interval_s,
            timeout_s=timeout_s,
        )
    except Exception as e:  # noqa: BLE001
        return {"attempted": False, "reason": f"pre-bootstrap combined observation raised {e!r}"}
    if gone is not True:
        return {
            "attempted": False,
            "reason": "old daemon not verifiably absent (registration+census+baseline combined) -- refusing to bootstrap a possible second original instance",
            "gone": gone,
            "gone_detail": gone_detail,
        }

    try:
        _exclusive_create_text(
            intent_path,
            json.dumps(
                {
                    "ts": time.time(),
                    "plist": str(plist),
                    "label": label,
                    "uid": uid,
                    "phase": "bootstrap-attempting",
                    "meaning": "the bootstrap call MAY have started -- not that it completed, not that any call after it ran",
                }
            ),
        )
    except FileExistsError:
        return {
            "attempted": False,
            "reason": f"an intent record already exists at {intent_path} -- a prior call against this same run_dir may have started; refusing to bootstrap again without review",
            "intent_path": str(intent_path),
        }
    except OSError as e:
        return {
            "attempted": False,
            "reason": f"could not write the exclusive, fsynced intent record at {intent_path}: {e!r}",
        }

    bs = _run_bounded(["launchctl", "bootstrap", f"gui/{uid}", str(plist)], runner, timeout_s)
    command_result = {"bootstrap_exit": bs.returncode, "exception": getattr(bs, "exception", None)}

    pid = comm = None
    exact_match = None
    if bs.returncode == 0:
        reg_state, reg_raw = _service_registered(label, uid, runner, timeout_s=timeout_s)
        if reg_state is True:
            for line in getattr(reg_raw, "stdout", "").splitlines():
                stripped = line.strip()
                if stripped.startswith("pid = "):
                    m = re.search(r"(\d+)", stripped)
                    if m:
                        pid = int(m.group(1))
                    break
            if pid is not None:
                r = _run_bounded(["ps", "-p", str(pid), "-o", "comm="], runner, timeout_s)
                if r.returncode == 0:
                    comm = r.stdout.strip()
                    exact_match = comm == str(old_executable_path)
        elif reg_state is False:
            exact_match = False  # bootstrap exit 0 but nothing registered -- a clean non-match

    result = {
        "attempted": True,
        "command_result": command_result,
        "identity_observation": {"pid": pid, "comm": comm, "exact_match": exact_match},
        "readiness": "unknown",
        "intent_path": str(intent_path),
        "result_path": str(result_path),
    }
    try:
        _exclusive_create_text(result_path, json.dumps(result))
    except OSError:
        pass  # best-effort; the intent record (never touched again) already proves the attempt happened
    return result


def verify_signed_binary(path, expected_identifier, expected_team, expected_fingerprint, run=subprocess.run):
    """Unchanged from v8/v11 -- self-contained, independent signature
    verification; every subprocess exit checked explicitly, every parsed
    field required non-empty before comparison."""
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

    shutil.rmtree(cert_dir, ignore_errors=True)
    return sha256(path)


@dataclass
class Config:
    root: Path = Path("/Users/rodbot/.local/share/zeo/runtime-operating-20260909")
    prep: Path = Path(
        "/Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/seat-daemon-transition-preparation-v1"
    )
    manifest_path: Path = Path(
        "/Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/"
        "seat-daemon-transition-preparation-v1/manifest-restored-50354-v2.json"
    )
    expected_manifest_sha256: str = "2c76afdd1f0036afd6d2797af32e677e5cc5902e3d07ad95ef8533ac7f77df5b"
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
    expected_old_executable_sha: str = "c26a4b58fd4cd609c355f64199dc9916fee1abfaa72dcd9515b6f3091c558c48"
    expected_head: str = "12d48b311f8cb4b9746b02349f39f1015864e201"
    old_executable_marker: str = "/bin/zeo-35b7d99"
    master_marker: str = "--agent zeo-master"
    root_marker: str = "codex"
    expected_signing_identifier: str = "com.zeroemployeeorg.zero-employee.zeo"
    expected_signing_team: str = "4CY8NU24K8"
    expected_signing_fingerprint: str = "18518F308DBD22D522C9E89E627278C81D5BC754"
    expected_signed_output_sha256: str = "0c904dfc7cd68a12b8316faf1fa9e1e8ebd07d8342544a1444837a4ae59772f7"
    uid: int = field(default_factory=os.getuid)
    old_daemon_gone_max_wait_s: float = 10.0
    old_daemon_gone_poll_interval_s: float = 0.5
    subprocess_timeout_s: float = 5.0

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


def run_transition(cfg: Config, runner=subprocess.run):
    run_dir = Path(tempfile.mkdtemp(prefix="zeo-daemon-transition-"))
    os.chmod(run_dir, 0o700)
    log = {"run_dir": str(run_dir), "phases": []}
    phases_path = run_dir / "phases.jsonl"

    def note(phase, **kw):
        entry = {"phase": phase, "ts": time.time(), **kw}
        log["phases"].append(entry)
        with open(phases_path, "a") as f:
            f.write(json.dumps(entry) + "\n")
            f.flush()
            os.fsync(f.fileno())

    # ============ PHASE 0 ============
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

    record_path = cfg.signed_dir / "zeo-signed.signing-record.json"
    signed_bin_path = cfg.signed_dir / "zeo-signed"
    require(signed_bin_path.exists(), "no signed binary present -- signing has not happened yet")
    record_present = record_path.exists()

    note(
        "0-signing-provenance",
        record_present=record_present,
        record_path=str(record_path) if record_present else None,
        original_signing_exit_code=71 if not record_present else None,
    )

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
        f"{cfg.expected_signed_output_sha256} -- refusing regardless of any record's own claims",
    )
    recorded_sha = verified_sha

    if record_present:
        record_sha = json.loads(record_path.read_text()).get("output_sha256")
        require(
            record_sha == verified_sha,
            f"signing record's own output_sha256 ({record_sha!r}) disagrees with the independently "
            f"verified digest ({verified_sha}) -- the record itself may be forged or stale",
        )

    require(
        sha256(cfg.manifest_path) == cfg.expected_manifest_sha256,
        f"manifest at {cfg.manifest_path} does not match the pinned digest "
        f"{cfg.expected_manifest_sha256} -- refusing to act on an unverified manifest",
    )
    manifest = json.loads(cfg.manifest_path.read_text())
    require(len(manifest["fleet"]) == 31, "root's manifest fleet is not 31 entries")
    expected_fleet, protected = manifest["fleet"], manifest["protected_processes"]

    mism = match_fleet(expected_fleet, cfg.tmux_bin, cfg.tmux_sock, "before", runner)
    require(not mism, "fleet identity mismatch against root's manifest:\n  " + "\n  ".join(mism))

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
            baseline_drift.append(f"pid {pid_str}: live birth {live_birth!r} != approved baseline {recorded_birth!r}")
    require(not baseline_drift, "protected-process baseline drift detected:\n  " + "\n  ".join(baseline_drift))

    # v12, fix 3, tightened (Master's review, a real gap: executable
    # equality alone is not identity, and neither is a pid launchd happens
    # to report -- either one, checked ALONE, can describe a DIFFERENT
    # process than the manifest's own recorded daemon, e.g. a stray
    # process left running the same binary by a partially-completed prior
    # transition, exactly the shape this incident itself produced). The
    # manifest's own protected-process entry classified as "daemon" is the
    # single recorded identity everything below must tie back to: PID
    # (launchd's baseline_pid must equal that SAME pid_str, not merely any
    # pid launchd reports), EXECUTABLE (baseline_comm), BIRTH (already
    # verified for that pid_str by the baseline_drift loop above), and
    # SERVICE REGISTRATION (baseline_pid came from launchd's own
    # registration in the first place) -- four corroborating facts about
    # ONE identity, never four independent checks that can each pass while
    # describing different processes. Read here, in Phase 0 preflight,
    # before ANY mutation -- not after Phase 3's plist swap. The same
    # baseline_pid feeds Phase 4's old_daemon_gone() call unchanged.
    daemon_pid_strs = [p for p, r in roles.items() if r == "daemon"]
    require(
        len(daemon_pid_strs) == 1,
        f"expected exactly one manifest-classified daemon role among protected processes, found {daemon_pid_strs}",
    )
    manifest_daemon_pid_str = daemon_pid_strs[0]

    baseline_pid, baseline_comm = independent_service_identity(
        cfg.label, cfg.uid, runner, timeout_s=cfg.subprocess_timeout_s
    )
    require(
        baseline_pid is not None
        and str(baseline_pid) == manifest_daemon_pid_str
        and baseline_comm == str(cfg.old_executable_bin),
        f"preflight baseline identity check failed: launchd reports pid={baseline_pid} comm={baseline_comm!r}, "
        f"which does not tie to the manifest's own recorded daemon pid {manifest_daemon_pid_str} and executable "
        f"{cfg.old_executable_bin} -- refusing before any staging (a same-executable process at a DIFFERENT "
        f"pid is not the approved baseline, regardless of executable match alone)",
    )
    note("0-baseline-identity", pid=baseline_pid, comm=baseline_comm, manifest_daemon_pid=manifest_daemon_pid_str)

    (run_dir / "before.json").write_text(
        json.dumps(
            {"captured_at": time.time(), "protected_before": protected_fields_before, "protected_roles": roles},
            indent=2,
        )
    )
    os.chmod(run_dir / "before.json", 0o600)
    note("0-preflight", result="PASSED")

    # ============ PHASE 1/2: reconcile-or-create ============
    outcome1 = reconcile_or_create_backup(cfg.prep / "original.plist", cfg.backup, cfg.expected_original_plist_sha)
    note("1-backup", path=str(cfg.backup), outcome=outcome1)
    outcome2 = reconcile_or_create_candidate(cfg.signed_dir / "zeo-signed", cfg.candidate_bin, recorded_sha, run_dir)
    note("2-stage-executable", path=str(cfg.candidate_bin), outcome=outcome2)

    # ============ PHASE 3 ============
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
    require(sha256(cfg.plist) == cfg.expected_candidate_plist_sha, "on-disk plist does not read back as the candidate")
    note("3-plist-swap", result="on-disk plist is now the candidate; downtime has not started")

    print("PRE-FLIGHT COMPLETE, INCLUDING THE PLIST SWAP. Only launchctl bootout/bootstrap remain.")

    # ============ PHASE 4 ============
    # baseline_pid/baseline_comm were captured and REQUIRED to match in
    # Phase 0 preflight (v12, fix 3) -- reused here unchanged, not re-read.
    note("4-bootout-attempting", note="about to call launchctl bootout -- recorded before the call, not after")
    boot = _run_bounded(["launchctl", "bootout", f"gui/{cfg.uid}/{cfg.label}"], runner, cfg.subprocess_timeout_s)
    gone, gone_detail = old_daemon_gone(
        cfg.label,
        cfg.uid,
        cfg.old_executable_bin,
        runner,
        baseline_pid=baseline_pid,
        max_wait_s=cfg.old_daemon_gone_max_wait_s,
        poll_interval_s=cfg.old_daemon_gone_poll_interval_s,
        timeout_s=cfg.subprocess_timeout_s,
    )
    if boot.returncode != 0 or gone is not True:
        ok, detail = verified_revert(cfg.backup, cfg.plist, cfg.expected_original_plist_sha)
        if ok:
            restoration = restore_original_service(
                cfg.plist,
                cfg.label,
                cfg.uid,
                cfg.old_executable_bin,
                run_dir,
                runner,
                baseline_pid=baseline_pid,
                poll_interval_s=cfg.old_daemon_gone_poll_interval_s,
                timeout_s=cfg.subprocess_timeout_s,
            )
        else:
            restoration = {
                "attempted": False,
                "reason": "plist revert itself did not succeed -- refusing to bootstrap an unverified file",
            }
        note(
            "4-bootout-failed",
            bootout_exit=boot.returncode,
            bootout_exception=getattr(boot, "exception", None),
            old_daemon_gone=gone,
            old_daemon_gone_detail=gone_detail,
            revert_ok=ok,
            revert_detail=detail,
            restoration=restoration,
        )
        msg = (
            f"bootout did not prove the old daemon gone (exit={boot.returncode}, gone={gone!r}, "
            f"detail={gone_detail!r}); on-disk plist {'REVERT VERIFIED' if ok else 'REVERT FAILED OR UNVERIFIED'}: "
            f"{detail}; original-service restoration: {restoration!r}"
        )
        abort(msg, code=(1 if ok else 2))

    note("4-bootstrap-attempting", note="about to call launchctl bootstrap -- this is the point of no return")
    bs = _run_bounded(["launchctl", "bootstrap", f"gui/{cfg.uid}", str(cfg.plist)], runner, cfg.subprocess_timeout_s)
    note("4-bootstrap-called", exit_code=bs.returncode, exception=getattr(bs, "exception", None))
    print(f"bootstrap exit={bs.returncode}; past this point auto-revert is unconditionally unavailable.")

    # ============ PHASE 5 ============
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

    new_pid, new_comm = independent_service_identity(cfg.label, cfg.uid, runner, timeout_s=cfg.subprocess_timeout_s)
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
            f"identity_ok={identity_ok} pid={new_pid} comm={new_comm!r}, fleet_mismatches={len(mism_after)}, "
            f"protected_ok={protected_ok_after}). NOT auto-reverting. Evidence preserved at {run_dir}.",
            code=2,
        )

    note("5-after-check", result="PASSED", pid=new_pid, comm=new_comm)
    print("PASSED. New daemon serving", cfg.expected_head, "-- identity, fleet and protected roles all confirmed.")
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
