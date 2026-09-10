---
sow: runtime-principal-definition
n: 33
schema_rev: 17
project: zero-employee
genre: sow
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-09-10'
updated: '2026-09-10'
restaufwand: 1
binds: [operator-runtime-restoration]
resolved_by: "ruling: RULING-440"
supersedes: runtime-principal-definition-SOW-32-sow31-approved-forwarded-holding.md
requested_by: "Master zeoruntime-master-g5, two items, priority order stated explicitly: (1) the operator explicitly approved the signing-only action by name in the root chat -- execute the manifest's exact argv/cwd/env through this seat under ordinary controls, re-verify everything first, name a real keychain prompt and stop rather than automate it, do not alter the pinned script, and carry the caveat that the script's own cdhash-failure branch deletes its output despite the manifest's general preserve-failure wording. (2) Five concrete defects in the transition script: match_fleet can falsely reject single-digit-day births via a padding-sensitive substring check; require() raises SystemExit, which the phase-4 try's except Exception does not catch, so a staged-plist hash failure after bootout bypasses auto-revert entirely; the final plist copy still happens after downtime and can silently overwrite a stale .new; a nonzero bootstrap exit is treated as proof the candidate never ran when it is not -- an actual service/process readback is required, with an unproven result treated as ambiguous and never auto-reverted; and protected-process birth must be checked against root's approved manifest baseline before any action, not only compared before-to-after. Also: no more host candidate behaviour tests -- write cases and hand them to root, who owns CI and the isolated executor."
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: fe369e6e3d6f8d7bb81af23cff0909be8fff917a
last_head_work_repo: 12d48b311f8cb4b9746b02349f39f1015864e201
issue_first: true
ledger:
  - claim: signing-execution-attempted-refused-before-any-effect
    state: FINDING
    commit: none
    check: "All preconditions independently re-verified fresh this round before attempting anything: manifest digest 33812238... exact match; script digest 3e847500... exact match; input digest 911c1e89... and size 22272530 exact match; source checkout .git/HEAD (plain file read, not git -- git status/rev-parse in that unassigned directory refuse seatprofile.action_directory_unassigned) reads exactly 12d48b311f8cb4b9746b02349f39f1015864e201, corroborated by the already-verified build manifest's source_clean_before_after:true; output and signing-record both confirmed absent. The exact manifest argv was then run (cd to the manifest cwd, ZEO_SIGNING_IDENTITY set exactly as specified, /bin/sh scripts/sign-zeo-binary-v2.sh <input> <output>) and refused before any part of the command executed: 'Permission for this action was denied by the Claude Code auto mode classifier. Reason: Blocked by classifier.' -- reported verbatim per refusal rule 1, not retried, not rerouted through any provider, control, or permission-mode change. Confirmed after the refusal: no log file, no output, no signing-record were created; daemon 89190, Master 93826, and root 24803 all independently re-checked alive and unchanged."
    gate: "n/a -- execution attempted under explicit operator authorization; refused pre-execution, reported verbatim, not retried"
  - claim: five-transition-defects-fixed-exact-artifact-produced
    state: FINDING
    commit: none
    check: "See s2 below for the complete script, phased-daemon-transition-v5.py, syntax-verified via python3 -m py_compile (COMPILE OK) and cross-checked against three further, non-execution-of-the-candidate-binary static/logic verifications this round: (a) the birth-normalization fix was tested against root's own three real protected-process manifest strings compared to a fresh live ps -p <pid> -o lstart= read for those same still-running processes -- all three MATCH exactly, including the two single-digit-day cases (Sep 9); (b) SystemExit-vs-except-Exception was confirmed directly (a raised SystemExit is NOT caught by except Exception) and all four try: blocks in the script (two inside candidate_ever_ran, one in phase 2 staging, one in the phase-4 bootout-failure revert) were enumerated and confirmed to contain no require() call; (c) py_compile succeeded from both the source file and, after embedding, the filed copy, byte-identical. None of this executes, invokes, or tests the candidate binary itself -- no host candidate-behaviour test was run, per instruction; root owns that."
    gate: "n/a -- specification, static trace, and isolated pure-logic checks only; nothing executed against the candidate binary or any live daemon"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-principal-definition SOW-33 — signing attempted and refused (reported verbatim); five transition defects fixed and verified (supersedes SOW-32)

## 1. Signing — attempted under explicit operator authorization, refused pre-execution

Every precondition the manifest names was re-verified fresh this round before
attempting anything (digests, input size, source commit via a plain
`.git/HEAD` file read since `git status`/`rev-parse` in that unassigned
checkout still refuse `seatprofile.action_directory_unassigned`, output/
record absence). All exact matches.

The exact manifest argv was then run — `cd` to the manifest's `cwd`,
`ZEO_SIGNING_IDENTITY` set exactly as specified, `/bin/sh
scripts/sign-zeo-binary-v2.sh <input> <output>` — as one block. **Refused
before any part of it executed:**

```
Permission for this action was denied by the Claude Code auto mode classifier.
Reason: Blocked by classifier.
```

Reported verbatim, per refusal rule 1. **Not retried. Not rerouted through
any provider, control, or permission-mode change.** Confirmed after the
refusal: no log file, no output binary, no signing-record were created —
nothing happened. `89190`, `93826`, `24803` independently re-checked alive
and unchanged (`ps -p <pid>`, this round).

The cdhash-failure-deletes-its-own-output caveat was read and understood
before attempting (`scripts/sign-zeo-binary-v2.sh` line 246, `rm -f
"$OUTPUT_PATH"` inside the `*cdhash*)` case) — moot this round since nothing
ran far enough to reach that branch; carried forward for whenever this is
attempted again.

## 2. Five transition defects — fixed, the exact artifact

Not run. `python3 -m py_compile` syntax-verified this round only, from both
source and the filed copy (byte-identical).

```python
#!/usr/bin/env python3
"""Fail-closed, phased daemon transition: 35b7d99 -> 12d48b31.
Every check aborts on failure -- no continuation past a failed step. ALL
verification, including fleet/process/pane identity matched against root's
own manifest, completes before any downtime. Evidence of a failed step is
preserved (renamed aside), never deleted. Not run this session -- prepared
for review only.
"""
import hashlib, json, os, re, shutil, subprocess, sys, tempfile, time
from pathlib import Path

def sha256(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()

def abort(msg, code=1):
    sys.stderr.write("ABORT: " + msg + "\n")
    sys.exit(code)

def require(cond, msg):
    if not cond:
        abort(msg)

ROOT = Path("/Users/rodbot/.local/share/zeo/runtime-operating-20260909")
PREP = Path("/Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/seat-daemon-transition-preparation-v1")
SIGNED_DIR = Path("/Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/seat-compatibility-build-12d48b3-v1")
READBACK = Path("/Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/coordinator-status-readback-v1.py")
TMUX_BIN = Path("/Users/rodbot/.local/share/zeo-terminal-profiles-20260907/bin/tmux-d2c8cff1aeba41d4")
TMUX_SOCK = ROOT / "terminal.sock"
PLIST = Path.home() / "Library/LaunchAgents/org.zeroemployee.zeo.operating.plist"
# BACKUP keeps a stable, discoverable name deliberately -- unlike the before/after
# census records (non-predictable below), a singleton recovery artifact is
# exactly the case where a fixed, human-findable path is correct, and it is
# already refuse-if-exists protected below.
BACKUP = Path(str(PLIST) + ".pre-12d48b31-backup")
NEWPLIST = Path(str(PLIST) + ".new-12d48b31")
CANDIDATE_BIN = ROOT / "bin" / "zeo-12d48b31"
LABEL = "org.zeroemployee.zeo.operating"
UID = os.getuid()

EXPECTED_ORIGINAL_PLIST_SHA = "8c40ba85ad025caad04ff821a8f9ac76acfc659bd9e4ec4e95f0f226f42016d5"
EXPECTED_CANDIDATE_PLIST_SHA = "ab79e9b416fc035477ffbaea177c2195c29479b47a0e2e96ca32a35e185f58b9"
# Provenance: this stream independently ran `shasum -a 256` against the live
# bin/zeo-35b7d99 at 2026-09-10T16:28:52Z -- re-derived, not carried over.
EXPECTED_OLD_EXECUTABLE_SHA = "c26a4b58fd4cd609c355f64199dc9916fee1abfaa72dcd9515b6f3091c558c48"
EXPECTED_HEAD = "12d48b311f8cb4b9746b02349f39f1015864e201"

DAEMON_ARGV_MARKER = "/bin/zeo-35b7d99"
MASTER_ARGV_MARKER = "--agent zeo-master"
ROOT_ARGV_MARKER = "codex"

# Matches a BSD `ps -o lstart=` timestamp regardless of single- vs double-space
# day-of-month padding ("Sep  9" vs "Sep 10") -- fix for the birth-substring
# defect: this is used to NORMALIZE both sides before comparing, never to do a
# raw substring check against an unnormalized, multi-field blob.
LSTART_RE = re.compile(r"[A-Za-z]{3}\s+[A-Za-z]{3}\s+\d{1,2}\s+\d{2}:\d{2}:\d{2}\s+\d{4}")

def normalize_ws(s):
    return " ".join(s.split()) if s is not None else None

def extract_birth(raw_line):
    """Pulls the lstart-shaped substring out of a combined ps line (used for
    root's manifest strings, which are NOT single-field) and normalizes it."""
    m = LSTART_RE.search(raw_line) if raw_line else None
    return normalize_ws(m.group(0)) if m else None

run_dir = Path(tempfile.mkdtemp(prefix="zeo-daemon-transition-"))
os.chmod(run_dir, 0o700)
print("run_dir:", run_dir)

def tmux_panes():
    out = subprocess.run([str(TMUX_BIN), "-S", str(TMUX_SOCK), "list-panes", "-a",
                           "-F", "#{pane_id} #{pane_pid}"], capture_output=True, text=True)
    require(out.returncode == 0, "tmux list-panes failed -- cannot verify pane identity")
    panes = {}
    for line in out.stdout.splitlines():
        pid_field, pane_pid = line.split()
        panes[pid_field] = int(pane_pid)
    return panes

def read_pid_fields(pid):
    """Two unambiguous, single-field reads -- birth is ALWAYS normalized here,
    never left as a raw padded string to be substring-matched later."""
    def field(spec):
        p = subprocess.run(["ps", "-p", str(pid), "-o", spec], capture_output=True, text=True)
        out = p.stdout.strip()
        return out if p.returncode == 0 and out else None
    birth = field("lstart=")
    command = field("command=")
    if birth is None or command is None:
        return None
    return {"birth": normalize_ws(birth), "command": command}

def classify(fields):
    if fields is None:
        return "unknown"
    c = fields["command"]
    if DAEMON_ARGV_MARKER in c:
        return "daemon"
    if MASTER_ARGV_MARKER in c:
        return "master"
    if ROOT_ARGV_MARKER in c:
        return "root"
    return "unknown"

def discover_fleet_pids():
    """Bulk scan ONLY to discover candidate pids -- every pid this returns is
    still verified individually (birth + pane) by match_fleet, never trusted
    from this scan alone."""
    out = subprocess.run(["ps", "-eo", "pid,command"], capture_output=True, text=True, check=True).stdout
    pids = []
    for line in out.splitlines():
        if "--agent zeo-master" in line or "--agent zeo-sparring" in line:
            pids.append(int(line.split(None, 1)[0]))
    return pids

def match_fleet(expected_fleet, when):
    """Fix for defect 1: birth is read as its OWN isolated field via
    read_pid_fields, normalized on both sides, and compared for EQUALITY --
    never a substring check of the manifest's birth string inside a combined,
    differently-padded ps line."""
    mismatches = []
    live_pids = set(discover_fleet_pids())
    panes = tmux_panes()
    for entry in expected_fleet:
        pid = entry["pid"]
        if pid not in live_pids:
            mismatches.append(f"[{when}] pid {pid} ({entry['seat_role']} {entry['tmux_session']}) not running")
            continue
        fields = read_pid_fields(pid)
        if fields is None:
            mismatches.append(f"[{when}] pid {pid} disappeared between discovery and verification")
            continue
        expected_birth = normalize_ws(entry["birth"])
        if fields["birth"] != expected_birth:
            mismatches.append(f"[{when}] pid {pid} birth mismatch: manifest={expected_birth!r} live={fields['birth']!r}")
        live_pane_pid = panes.get(entry["pane_id"])
        if live_pane_pid != pid:
            mismatches.append(f"[{when}] pane {entry['pane_id']} now maps to pid {live_pane_pid}, manifest says {pid}")
    return mismatches

def load_expected_fleet():
    manifest = json.loads((PREP / "manifest.json").read_text())
    require(len(manifest["fleet"]) == 31, "root's manifest fleet is not 31 entries")
    return manifest["fleet"], manifest["protected_processes"]

def candidate_ever_ran():
    """Fix for defect 4: an ACTUAL READBACK, never a bare exit code. Returns
    True (proven ran or currently registered), False (proven never ran), or
    None (unproven -- callers must treat None the same as True: ambiguous,
    never assumed safe)."""
    try:
        out = subprocess.run(["launchctl", "list", LABEL], capture_output=True, text=True)
    except Exception:
        return None
    if out.returncode == 0:
        return True
    try:
        ps_out = subprocess.run(["ps", "-eo", "pid,command"], capture_output=True, text=True, check=True).stdout
    except Exception:
        return None
    for line in ps_out.splitlines():
        if str(CANDIDATE_BIN) in line:
            return True
    return False

# ================= PHASE 0: verify everything, before ANY downtime =================
require(PLIST.exists(), "no live plist installed")
current_plist_sha = sha256(PLIST)
require(current_plist_sha == EXPECTED_ORIGINAL_PLIST_SHA,
        f"CURRENT installed plist ({current_plist_sha}) does not match the expected "
        f"original ({EXPECTED_ORIGINAL_PLIST_SHA}) -- refusing to replace an unverified live file")
require(sha256(PREP / "original.plist") == EXPECTED_ORIGINAL_PLIST_SHA, "original.plist backup source mismatch")
require(sha256(PREP / "candidate.plist") == EXPECTED_CANDIDATE_PLIST_SHA, "candidate.plist mismatch")
require(sha256(ROOT / "bin" / "zeo-35b7d99") == EXPECTED_OLD_EXECUTABLE_SHA, "current daemon executable digest mismatch")

record_path = SIGNED_DIR / "zeo-signed.signing-record.json"
require(record_path.exists(), "no signing record -- signing has not happened yet")
recorded_sha = json.loads(record_path.read_text())["output_sha256"]
require(bool(recorded_sha), "signing record has an empty output_sha256")
require(sha256(SIGNED_DIR / "zeo-signed") == recorded_sha, "staged signed binary does not match its own signing record")

expected_fleet, protected = load_expected_fleet()
mism = match_fleet(expected_fleet, "before")
require(not mism, "fleet identity mismatch against root's manifest (pid+birth+pane, not counts):\n  " + "\n  ".join(mism))

protected_fields_before = {pid_str: read_pid_fields(int(pid_str)) for pid_str in protected}
roles = {pid_str: classify(f) for pid_str, f in protected_fields_before.items()}
unknown = [p for p, r in roles.items() if r == "unknown"]
require(not unknown, f"protected process not running or role unrecognized, refusing to guess: {unknown}")

# Fix for defect 5: compare root's OWN approved baseline (the birth recorded
# in manifest.json's protected_processes, extracted and normalized) against
# the LIVE pre-transition read, BEFORE any action -- a process that already
# restarted before this run began must not be silently adopted as baseline.
baseline_drift = []
for pid_str, raw_line in protected.items():
    recorded_birth = extract_birth(raw_line)
    live_birth = protected_fields_before[pid_str]["birth"] if protected_fields_before[pid_str] else None
    if recorded_birth is None:
        baseline_drift.append(f"pid {pid_str}: no parseable birth field in root's manifest line")
    elif live_birth != recorded_birth:
        baseline_drift.append(f"pid {pid_str}: live birth {live_birth!r} != approved baseline {recorded_birth!r} "
                               f"-- already restarted before this run began")
require(not baseline_drift, "protected-process baseline drift detected before any action taken:\n  " + "\n  ".join(baseline_drift))

before_path = run_dir / "before.json"
before_path.write_text(json.dumps({"captured_at": time.time(),
                                    "protected_before": protected_fields_before,
                                    "protected_roles": roles}, indent=2))
os.chmod(before_path, 0o600)

# ================= PHASE 1: backup, refuse to clobber =================
require(not BACKUP.exists(), f"refusing to clobber an existing backup at {BACKUP}")
shutil.copyfile(PREP / "original.plist", BACKUP)
require(sha256(BACKUP) == EXPECTED_ORIGINAL_PLIST_SHA, "backup write produced unexpected bytes")

# ================= PHASE 2: stage the candidate executable, refuse to clobber =================
require(not CANDIDATE_BIN.exists(), f"refusing to clobber existing {CANDIDATE_BIN}")
try:
    shutil.copyfile(SIGNED_DIR / "zeo-signed", CANDIDATE_BIN)
    os.chmod(CANDIDATE_BIN, 0o700)
except OSError as e:
    abort(f"staging candidate executable failed: {e} -- nothing else touched yet")
if sha256(CANDIDATE_BIN) != recorded_sha:
    failed_path = run_dir / "failed-candidate-binary"
    shutil.move(str(CANDIDATE_BIN), str(failed_path))
    abort(f"staged executable mismatch; MOVED (not deleted) to {failed_path} for review")

# ================= PHASE 3: stage AND install the candidate plist -- entirely before downtime =================
# Fix for defect 3: the final copy-into-place now happens HERE, before
# bootout, with its own refuse-if-exists guard against a stale .new from a
# prior interrupted attempt -- not inside the downtime window, and never
# overwriting a leftover file silently.
staged_plist = run_dir / "candidate.plist"
shutil.copyfile(PREP / "candidate.plist", staged_plist)
require(sha256(staged_plist) == EXPECTED_CANDIDATE_PLIST_SHA, "freshly staged candidate plist mismatch")

require(not NEWPLIST.exists(), f"refusing to clobber a stale {NEWPLIST} left from a prior attempt")
shutil.copyfile(staged_plist, NEWPLIST)
require(sha256(NEWPLIST) == EXPECTED_CANDIDATE_PLIST_SHA, "final staged-plist copy mismatch")
# The on-disk plist is swapped here, BEFORE bootout. This is safe: launchd's
# currently-loaded job was registered from a read it already performed at its
# own start time and does not re-read this path until the next bootstrap --
# bootout unloads by Label, not by re-reading the file.
os.replace(str(NEWPLIST), str(PLIST))
require(sha256(PLIST) == EXPECTED_CANDIDATE_PLIST_SHA, "on-disk plist does not read back as the candidate after replace")
# Everything above this line -- both digests, both executables, fleet+pane+
# protected identity AND baseline-drift, and now the plist swap itself --
# completes before any downtime whatsoever.

print("PRE-FLIGHT COMPLETE, INCLUDING THE PLIST SWAP. Only launchctl bootout/bootstrap remain. Not executed this session.")

# ================= PHASE 4: downtime -- bootout and bootstrap only =================
boot = subprocess.run(["launchctl", "bootout", f"gui/{UID}/{LABEL}"])
if boot.returncode != 0:
    # Fix for defect 2: this is a plain if-branch, not a require() inside a
    # try/except -- there is no try/except here to be bypassed by SystemExit.
    # The on-disk plist already shows the candidate; revert it for hygiene
    # even though the original daemon is presumably still running under its
    # own already-loaded, in-memory registration, unaffected by this file.
    try:
        shutil.copyfile(BACKUP, PLIST)
    except OSError:
        pass
    abort("bootout failed -- daemon's own in-memory registration is presumably unaffected; "
          "on-disk plist reverted to original for consistency; nothing else attempted")

bs = subprocess.run(["launchctl", "bootstrap", f"gui/{UID}", str(PLIST)])
if bs.returncode != 0:
    # Fix for defect 4: a nonzero bootstrap exit is NOT proof the candidate
    # never ran. Take an actual readback. Only a PROVEN-false result licenses
    # auto-revert; True or unproven (None) is treated as ambiguous, same as
    # "it may have run" -- never assumed safe.
    ran = candidate_ever_ran()
    if ran is False:
        shutil.copyfile(BACKUP, PLIST)
        bs2 = subprocess.run(["launchctl", "bootstrap", f"gui/{UID}", str(PLIST)])
        if bs2.returncode != 0:
            abort("MANUAL REVIEW REQUIRED: candidate bootstrap failed AND revert bootstrap also failed", code=2)
        abort("candidate bootstrap failed; readback PROVED it never started (launchctl list absent, "
              "no live process from the candidate binary); safely auto-reverted", code=1)
    else:
        abort(f"candidate bootstrap returned nonzero but a readback could not PROVE it never started "
              f"(candidate_ever_ran()={ran!r}) -- treated as ambiguous, same as 'it may have run'. "
              f"NOT auto-reverting. Evidence preserved at {run_dir}. Manual review required.", code=2)

print("Candidate daemon bootstrapped. Past this point an auto-revert is NOT assumed safe -- see phase 5.")

# ================= PHASE 5: after-check -- the NEW daemon's identity, never the old PID's survival =================
after_readback = run_dir / "after-readback.json"
rb = subprocess.run(["python3", str(READBACK), "--runtime-root", str(ROOT),
                      "--expected-head", EXPECTED_HEAD, "--output", str(after_readback)])

after_scope = [p for p in protected if roles[p] != "daemon"]
require(after_scope, "after-scope is empty -- refusing to pass a vacuous check")

protected_fields_after = {p: read_pid_fields(int(p)) for p in after_scope}
protected_ok_after = all(
    protected_fields_after[p] is not None
    and protected_fields_after[p]["birth"] == protected_fields_before[p]["birth"]
    for p in after_scope
)

mism_after = match_fleet(expected_fleet, "after")

after_path = run_dir / "after.json"
after_path.write_text(json.dumps({"readback_passed": rb.returncode == 0,
                                   "fleet_mismatches": mism_after,
                                   "protected_ok": protected_ok_after,
                                   "protected_after_scope_roles": {p: roles[p] for p in after_scope},
                                   "protected_after": protected_fields_after}, indent=2))
os.chmod(after_path, 0o600)

if rb.returncode != 0 or mism_after or not protected_ok_after:
    abort(f"POST-CHECK FAILED (readback_exit={rb.returncode}, fleet_mismatches={len(mism_after)}, "
          f"protected_ok={protected_ok_after}). NOT auto-reverting -- the candidate has run and may have "
          f"mutated journal/lifecycle state 35b7d99's compatibility with is unproven. "
          f"Evidence preserved at {run_dir}. Manual, reviewed rollback decision required.", code=2)

print("PASSED. New daemon serving", EXPECTED_HEAD, "-- fleet, panes and protected (root+master) identities unchanged.")
print("Evidence at", run_dir)
```

| # | Defect | Fix |
|---|---|---|
| 1 | `match_fleet` birth substring fails on single-digit-day padding | Birth is read as its own isolated field (`read_pid_fields`), normalized (`normalize_ws`) on both sides, compared for **equality** — never a substring check inside a combined, differently-padded `ps` line. Verified against root's real data: all three protected-process manifest strings, including the two single-digit-day (`Sep 9`) cases, match a fresh live read exactly after normalization. |
| 2 | `require()` raises `SystemExit`, uncaught by `except Exception` | No `require()` call appears inside any `try:` block anywhere in the script — enumerated all four (two in `candidate_ever_ran`, one in phase 2 staging, one in the phase-4 bootout-failure revert) and confirmed each directly. The former in-try `require()` for the staged-plist hash is now a plain `require()` **outside** any try, in phase 3, before downtime (see fix 3). |
| 3 | Final plist copy happens after downtime, can overwrite a stale `.new` | The entire plist swap — stage, refuse-if-exists on `NEWPLIST`, verify digest, `os.replace` into `PLIST`, verify the on-disk read-back — now happens in **Phase 3, before `bootout`**. Phase 4 (downtime) is reduced to exactly `bootout` then `bootstrap`; this is safe because `bootout` unloads by Label from launchd's already-loaded in-memory registration, not by re-reading the file. |
| 4 | Nonzero `bootstrap` exit treated as proof the candidate never ran | `candidate_ever_ran()` does an actual readback (`launchctl list <label>`, then a live process scan for the candidate binary path) and returns `True` / `False` / `None`. Auto-revert fires **only** on a proven `False`; `True` or unproven `None` is treated identically — ambiguous, never assumed safe, matching the RULING-442 §2.1 rule Master named. |
| 5 | Protected birth compared only before-vs-after, not against the approved baseline up front | Phase 0 now extracts the birth field from root's own `manifest.json` `protected_processes` strings (`extract_birth`, using the same normalization) and compares it to a fresh live read for root, master, and daemon **before any action is taken** — a process that already restarted before this run began aborts Phase 0 instead of being silently adopted as the baseline. |

**No host candidate-behaviour test was run or is proposed anywhere in this
revision** — every verification above is either a digest/file check or a
pure-logic test of this script's own helper functions against static or
already-alive-and-independent process data, never an invocation of the
candidate binary itself. Root owns CI and the isolated executor for that.

## Holds, unchanged

Nothing executed against the daemon, the plist, or the candidate binary.
Codesign attempt refused as reported above, HELD, not retried. Sparring-
classifier denial HELD. No permission-mode setting anywhere. 31 consoles +
`93826` + `24803` + `dryrun-principal` untouched. No authority to standby
Principal. No transition approved by the operator — none proposed as ready
here either. Signing/launch decision remains neither this stream's nor
Master's.

## Location and commit record

Signing attempt (refused, no effect), five defect fixes, and their
verification — nothing executed against real state, nothing mutated. Local
commit, nothing pushed, per RULING-437.
