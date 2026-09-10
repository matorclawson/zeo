---
sow: runtime-principal-definition
n: 31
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
supersedes: runtime-principal-definition-SOW-30-v2-specs-verified-fail-closed-install-rewritten.md
requested_by: "Master zeoruntime-master-g5, reading the artifact line by line, not the report: defect 4 was NOT fixed in SOW-30's script -- the after-check passed the SAME unfiltered protected dict (still containing the daemon pid) to check_protected in both the before and after calls, so the after-check required the deliberately-replaced daemon pid to still be alive and would abort every single run, in the worst branch (past bootstrap-success, no-auto-revert). Comment claimed the fix; code did not implement it -- the sixth such instance this session. Fix required by ROLE, not by excluding a pid number, so a future manifest entry is scoped correctly regardless of which pid it holds. Also: cite or re-derive the provenance of EXPECTED_OLD_EXECUTABLE_SHA, which Master could not independently source. Re-file the exact artifact; Master will read it again, not the report."
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 17e8e9b41f680bab035924633dc2bc086170b385
last_head_work_repo: 12d48b311f8cb4b9746b02349f39f1015864e201
issue_first: true
ledger:
  - claim: defect-4-actually-fixed-role-scoped-not-pid-excluded
    state: FINDING
    commit: none
    check: "Confirmed the bug by direct inspection: SOW-30's protected_ok_after = check_protected(protected, ...) passed the SAME unfiltered dict used for the before-check, so the after-check required pid 89190 (the deliberately-replaced daemon) to still be alive -- it never would be, so the script would abort every run in the no-auto-revert branch. Fixed in this revision: role is classified per-pid from a FRESH LIVE ps read of that pid's own command line (read_pid_fields + classify), captured once in phase 0 into a roles dict; phase 5's after_scope = [p for p in protected if roles[p] != 'daemon'] derives the scope BY ROLE, excluding the daemon by construction, never by excluding a hardcoded pid. Static-traced this round: given roles {89190:daemon, 24803:root, 93826:master}, after_scope evaluates to exactly [24803, 93826]."
    gate: "n/a -- specification and static trace only, nothing executed"
  - claim: second-bug-self-caught-before-filing-classification-source-corrected
    state: FINDING
    commit: none
    check: "Before filing, traced the first fix attempt (classify-from-root's-static-manifest-string) against the actual manifest content: python3 read of protected_processes this round confirms the 93826 entry is recorded as the bare string '...bin/claude' with NO --agent flag text at all -- '--agent zeo-master' in that string is False, confirmed directly. A role classifier trusting that static string would have classified Master's own pid as unknown and aborted phase 0 on every run, a second, self-inflicted false-abort bug in the same fix. Corrected before this SOW was filed: classification now reads each protected pid's LIVE command line fresh via ps -p <pid> -o command=, never the static manifest text -- the manifest supplies only which pids to protect, not their role or liveness."
    gate: "n/a -- self-review, corrected before filing"
  - claim: old-executable-digest-provenance-re-derived-fresh-this-round
    state: FINDING
    commit: none
    check: "shasum -a 256 /Users/rodbot/.local/share/zeo/runtime-operating-20260909/bin/zeo-35b7d99 run fresh this round at 2026-09-10T16:28:52Z -> c26a4b58fd4cd609c355f64199dc9916fee1abfaa72dcd9515b6f3091c558c48, exact match to the value the script pins. Not carried over from an earlier read this session; re-derived and timestamped, with the provenance recorded in the script's own comment beside the constant."
    gate: "n/a -- digest re-derivation"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-principal-definition SOW-31 — defect 4 actually fixed by role, a second self-inflicted bug caught before filing, digest provenance re-derived (supersedes SOW-30)

Master read the artifact, not the report, and found the fix was a comment
without code behind it. Confirmed by direct inspection before writing anything
new: `check_protected(protected, "after")` in SOW-30's script received the
same unfiltered dict as the before-check, so it required PID `89190` — the
daemon this whole transition exists to replace — to still be alive after
being deliberately booted out. It never would be. The script would abort
every single run, in the branch where recovery is hardest (past
bootstrap-success, no-auto-revert).

## 1. The actual fix — role-derived scope, not pid exclusion

Classification now runs against a **fresh live `ps -p <pid> -o command=`
read** of each protected pid, captured once in Phase 0 into a `roles` dict
(`"daemon"` / `"root"` / `"master"` / `"unknown"`, fail-closed on unknown).
Phase 5's after-scope is then:

```
after_scope = [p for p in protected if roles[p] != "daemon"]
```
(illustrative excerpt only -- the ONE complete, canonical artifact is the single ```python fenced block in s4 below)

— derived **by role**, excluding the daemon by construction. A future
manifest entry is scoped correctly no matter what pid it happens to hold.
Statically traced this round: given `{89190: daemon, 24803: root, 93826:
master}`, `after_scope` evaluates to exactly `[24803, 93826]`.

## 2. A second bug, self-caught before filing

The first attempt at this fix classified each pid's role from **root's own
static `manifest.json` string** rather than a live read. Before filing,
traced that against the actual data:

```
'93826' -> '93826 93825 93826 Wed Sep  9 21:30:59 2026     .../bin/claude'
contains --agent zeo-master: False
```

Root's manifest records Master's own entry with **no `--agent` flag text at
all** — a classifier trusting that string would have marked `93826` as
`unknown` and aborted Phase 0 on every run, a second, self-inflicted false
abort in the very fix meant to correct the first one. Corrected before this
SOW was ever filed: role, liveness, and birth are now all read **fresh from
the live process**, never from the manifest's string — the manifest supplies
only *which* pids to protect.

## 3. `EXPECTED_OLD_EXECUTABLE_SHA` provenance

Re-derived fresh this round, not carried over from memory:

```
shasum -a 256 /Users/rodbot/.local/share/zeo/runtime-operating-20260909/bin/zeo-35b7d99
  -> c26a4b58fd4cd609c355f64199dc9916fee1abfaa72dcd9515b6f3091c558c48   (2026-09-10T16:28:52Z)
```

Exact match to the value the script pins. The provenance is recorded in the
script's own comment beside the constant, not left to be taken on faith.

## 4. The exact artifact

Not run. `python3 -m py_compile` syntax-verified this round only, both from
the source file and — after embedding — from the filed copy itself, byte-
identical.

```python
#!/usr/bin/env python3
"""Fail-closed, phased daemon transition: 35b7d99 -> 12d48b31.
Every check aborts on failure -- no continuation past a failed step. ALL
verification, including fleet/process/pane identity matched against root's
own manifest, completes before any downtime. Evidence of a failed step is
preserved (renamed aside), never deleted. Not run this session -- prepared
for review only.
"""
import hashlib, json, os, shutil, subprocess, sys, tempfile, time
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
# census records (defect 6, non-predictable below), a singleton recovery artifact
# is exactly the case where a fixed, human-findable path is correct, and it is
# already refuse-if-exists protected below.
BACKUP = Path(str(PLIST) + ".pre-12d48b31-backup")
CANDIDATE_BIN = ROOT / "bin" / "zeo-12d48b31"
LABEL = "org.zeroemployee.zeo.operating"
UID = os.getuid()

EXPECTED_ORIGINAL_PLIST_SHA = "8c40ba85ad025caad04ff821a8f9ac76acfc659bd9e4ec4e95f0f226f42016d5"
EXPECTED_CANDIDATE_PLIST_SHA = "ab79e9b416fc035477ffbaea177c2195c29479b47a0e2e96ca32a35e185f58b9"
# Provenance, per instruction to cite or re-derive: this stream independently
# ran `shasum -a 256` against the live bin/zeo-35b7d99 at 2026-09-10T16:28:52Z,
# this round -- not carried over from an earlier read this session. Output:
# c26a4b58fd4cd609c355f64199dc9916fee1abfaa72dcd9515b6f3091c558c48. Re-derived,
# not merely cited.
EXPECTED_OLD_EXECUTABLE_SHA = "c26a4b58fd4cd609c355f64199dc9916fee1abfaa72dcd9515b6f3091c558c48"
EXPECTED_HEAD = "12d48b311f8cb4b9746b02349f39f1015864e201"

# Role markers checked against a FRESH LIVE `ps -o command=` read, never
# against root's static manifest string -- that string is abbreviated for at
# least one real entry (93826 is recorded there as bare ".../bin/claude", no
# --agent flag, confirmed by direct inspection) and cannot be trusted to
# carry the full argv this classification needs.
DAEMON_ARGV_MARKER = "/bin/zeo-35b7d99"
MASTER_ARGV_MARKER = "--agent zeo-master"
ROOT_ARGV_MARKER = "codex"

# Defect 6 fix: non-predictable, non-shared run directory for every before/after
# record -- mktemp's random suffix, private (0700), never a fixed shared name.
run_dir = Path(tempfile.mkdtemp(prefix="zeo-daemon-transition-"))
os.chmod(run_dir, 0o700)
print("run_dir:", run_dir)

def tmux_panes():
    """pane_id -> pane_pid, read-only, via the org's own pinned tmux binary and
    socket -- never a default/system tmux."""
    out = subprocess.run([str(TMUX_BIN), "-S", str(TMUX_SOCK), "list-panes", "-a",
                           "-F", "#{pane_id} #{pane_pid}"], capture_output=True, text=True)
    require(out.returncode == 0, "tmux list-panes failed -- cannot verify pane identity")
    panes = {}
    for line in out.stdout.splitlines():
        pid_field, pane_pid = line.split()
        panes[pid_field] = int(pane_pid)
    return panes

def snapshot_fleet():
    """Live PID/birth for the master/sparring fleet, read fresh via ps."""
    out = subprocess.run(["ps", "-eo", "pid,ppid,pgid,lstart,command"], capture_output=True, text=True, check=True).stdout
    live = {}
    for line in out.splitlines():
        if "--agent zeo-master" in line or "--agent zeo-sparring" in line:
            pid = int(line.split(None, 1)[0])
            live[pid] = line.strip()
    return live

def load_expected_fleet():
    manifest = json.loads((PREP / "manifest.json").read_text())
    require(len(manifest["fleet"]) == 31, "root's manifest fleet is not 31 entries")
    return manifest["fleet"], manifest["protected_processes"]

def match_fleet(expected_fleet, live, panes, when):
    """Defect 3 fix: match pid+birth+pane_id against root's manifest identities,
    never a bare count."""
    mismatches = []
    for entry in expected_fleet:
        pid = entry["pid"]
        if pid not in live:
            mismatches.append(f"[{when}] pid {pid} ({entry['seat_role']} {entry['tmux_session']}) not running")
            continue
        if entry["birth"] not in live[pid]:
            mismatches.append(f"[{when}] pid {pid} birth drifted from manifest -- likely restarted")
        live_pane_pid = panes.get(entry["pane_id"])
        if live_pane_pid != pid:
            mismatches.append(f"[{when}] pane {entry['pane_id']} now maps to pid {live_pane_pid}, manifest says {pid}")
    return mismatches

def read_pid_fields(pid):
    """Two unambiguous, single-field reads (each with ps's own '=' header
    suppression) -- no positional splitting of a combined multi-field line,
    so a full command containing arbitrary text can never misalign a parse."""
    def field(spec):
        p = subprocess.run(["ps", "-p", str(pid), "-o", spec], capture_output=True, text=True)
        out = p.stdout.strip()
        return out if p.returncode == 0 and out else None
    birth = field("lstart=")
    command = field("command=")
    if birth is None or command is None:
        return None
    return {"birth": birth, "command": command}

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

# ================= PHASE 0: verify everything, before ANY downtime =================
require(PLIST.exists(), "no live plist installed")
current_plist_sha = sha256(PLIST)
# Defect 2 fix: compare the CURRENTLY INSTALLED plist to the expected original
# digest before ever touching it -- if it drifted since baseline capture, abort
# rather than trust a stale local backup file blindly.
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
live_before = snapshot_fleet()
panes_before = tmux_panes()
mism = match_fleet(expected_fleet, live_before, panes_before, "before")
require(not mism, "fleet identity mismatch against root's manifest (pid+birth+pane, not counts):\n  " + "\n  ".join(mism))

# Defect 4 fix: role is classified from a FRESH LIVE read of each protected
# pid's own command line -- never from root's static manifest string (which is
# abbreviated for at least the master entry, confirmed above) and never by
# excluding a hardcoded pid number. Manifest's protected_processes supplies
# only WHICH pids to protect; liveness, birth, and role are all read fresh.
protected_fields_before = {pid_str: read_pid_fields(int(pid_str)) for pid_str in protected}
roles = {pid_str: classify(f) for pid_str, f in protected_fields_before.items()}
unknown = [p for p, r in roles.items() if r == "unknown"]
require(not unknown, f"protected process not running or role unrecognized, refusing to guess: {unknown}")

before_path = run_dir / "before.json"
before_path.write_text(json.dumps({"captured_at": time.time(), "fleet": live_before,
                                    "panes": panes_before,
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
except Exception as e:
    abort(f"staging candidate executable failed: {e} -- nothing else touched yet")
if sha256(CANDIDATE_BIN) != recorded_sha:
    # Defect 5 fix: preserved, never deleted.
    failed_path = run_dir / "failed-candidate-binary"
    shutil.move(str(CANDIDATE_BIN), str(failed_path))
    abort(f"staged executable mismatch; MOVED (not deleted) to {failed_path} for review")

# ================= PHASE 3: stage the candidate plist content, verify, install nothing yet =================
staged_plist = run_dir / "candidate.plist"
shutil.copyfile(PREP / "candidate.plist", staged_plist)
require(sha256(staged_plist) == EXPECTED_CANDIDATE_PLIST_SHA, "freshly staged candidate plist mismatch")
# Defect 1 fix: everything above this line -- both digests, both executables,
# fleet+pane+protected identity -- completes before any downtime whatsoever.

print("PRE-FLIGHT COMPLETE. Downtime begins next. Not executed this session.")

# ================= PHASE 4: downtime =================
boot = subprocess.run(["launchctl", "bootout", f"gui/{UID}/{LABEL}"])
if boot.returncode != 0:
    abort("bootout failed -- original plist and daemon untouched, nothing to revert")

try:
    shutil.copyfile(staged_plist, str(PLIST) + ".new")
    require(sha256(str(PLIST) + ".new") == EXPECTED_CANDIDATE_PLIST_SHA, "final staged-plist copy mismatch")
    os.replace(str(PLIST) + ".new", PLIST)  # atomic rename, same filesystem
except Exception as e:
    # Safe to auto-revert: no candidate process has ever been bootstrapped yet.
    shutil.copyfile(BACKUP, PLIST)
    bs = subprocess.run(["launchctl", "bootstrap", f"gui/{UID}", str(PLIST)])
    abort(f"plist install failed ({e}); auto-reverted to original, revert-bootstrap exit={bs.returncode}")

bs = subprocess.run(["launchctl", "bootstrap", f"gui/{UID}", str(PLIST)])
if bs.returncode != 0:
    # Safe to auto-revert: launchd never started the candidate -- it never ran,
    # so no journal mutation is possible.
    shutil.copyfile(BACKUP, PLIST)
    bs2 = subprocess.run(["launchctl", "bootstrap", f"gui/{UID}", str(PLIST)])
    if bs2.returncode != 0:
        abort("MANUAL REVIEW REQUIRED: candidate bootstrap failed AND revert bootstrap also failed", code=2)
    abort("candidate bootstrap failed; safely auto-reverted (candidate never ran, no journal mutation possible)")

print("Candidate daemon bootstrapped. Past this point an auto-revert is NOT assumed safe -- see phase 5.")

# ================= PHASE 5: after-check -- the NEW daemon's identity, never the old PID's survival =================
after_readback = run_dir / "after-readback.json"
rb = subprocess.run(["python3", str(READBACK), "--runtime-root", str(ROOT),
                      "--expected-head", EXPECTED_HEAD, "--output", str(after_readback)])

# Defect 4 fix (the bug Master found): the after-scope is DERIVED BY ROLE from
# `roles` captured in phase 0 -- "daemon" is excluded BY CONSTRUCTION, never by
# excluding a pid number, so a future manifest entry is scoped correctly no
# matter what pid it happens to hold next time.
after_scope = [p for p in protected if roles[p] != "daemon"]
require(after_scope, "after-scope is empty -- refusing to pass a vacuous check")

protected_fields_after = {p: read_pid_fields(int(p)) for p in after_scope}
protected_ok_after = all(
    protected_fields_after[p] is not None
    and protected_fields_after[p]["birth"] == protected_fields_before[p]["birth"]
    for p in after_scope
)

live_after = snapshot_fleet()
panes_after = tmux_panes()
mism_after = match_fleet(expected_fleet, live_after, panes_after, "after")

after_path = run_dir / "after.json"
after_path.write_text(json.dumps({"readback_passed": rb.returncode == 0,
                                   "fleet_mismatches": mism_after,
                                   "protected_ok": protected_ok_after,
                                   "protected_after_scope_roles": {p: roles[p] for p in after_scope},
                                   "protected_after": protected_fields_after}, indent=2))
os.chmod(after_path, 0o600)

if rb.returncode != 0 or mism_after or not protected_ok_after:
    # Defect 7 fix: the candidate HAS ALREADY STARTED at this point (phase 4
    # succeeded). An automatic revert here is NOT proven safe -- the candidate
    # may have already written journal/lifecycle state that 35b7d99's read
    # compatibility with was never established. NAMED BLIND SPOT, not silently
    # papered over: no auto-revert past bootstrap-success. A human decides,
    # with every artifact preserved at run_dir.
    abort(f"POST-CHECK FAILED (readback_exit={rb.returncode}, fleet_mismatches={len(mism_after)}, "
          f"protected_ok={protected_ok_after}). NOT auto-reverting -- see the fixed comment above. "
          f"Evidence preserved at {run_dir}. Manual, reviewed rollback decision required.", code=2)

print("PASSED. New daemon serving", EXPECTED_HEAD, "-- fleet, panes and protected (root+master) identities unchanged.")
print("Evidence at", run_dir)
```

## What stays right from SOW-30 (unchanged, not re-argued)

Phase 0's currently-installed-plist drift check; `match_fleet`'s pid+birth+
pane_id matching against root's manifest via live `ps -eo` (not `pgrep`);
all verification preceding the single downtime with a printed boundary;
refuse-if-exists on backup and candidate binary; a digest mismatch
`shutil.move`d aside, never deleted; `mkdtemp` + `0700` for every before/after
record with the backup's fixed path named and reasoned in-script; Defect 7's
auto-revert scoped to only the two failure modes where the candidate
provably never ran, with the journal-mutation blind spot named explicitly
past bootstrap-success; `os.replace` for the atomic install.

## Holds, unchanged

Nothing executed. Codesign and Sparring-classifier denials HELD, no reroute.
No permission-mode setting anywhere. 31 consoles + `93826` + `24803` +
`dryrun-principal` untouched. No authority to standby Principal. Signing/
launch decision remains neither this stream's nor Master's.

## Location and commit record

Bug fix, self-caught second bug fix, and digest re-derivation only — nothing
executed, nothing mutated. Local commit, nothing pushed, per RULING-437.
