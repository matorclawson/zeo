Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: pomar-SOW-87 / zeocore-SOW-41 / zeo-rt-sched-SOW-04
Record: source review of pomar's finite executor for zeocore #153 (head 155d8b9a, tree e4e15ec9). v1 (entry 2a74b534, custody be5ce4e6; the p0) was superseded by v2: entry b6193b37, custody 2fc5b624, tests d562bd9d, log 060fb291. All hashes were re-checked from the bytes in the messages. Static only, by a Council agent; Council spot-checked P1-1 itself (custody-v2 disk_usage, around L197). Reviewed 16:32Z.
This is the first Council source review of this control substrate. darwin-process-identity-v1.py (6ca85a62) and helper 26d1e7eb's runtime behaviour are not reviewed here.
Verdict on v2: AMEND (1 P1, 5 P2).
v2 fixes v1's P1: the claim could be released while the job was still live, when ENOSPC or a deleted log skipped retention. Now the latch comes before Popen (entry :143), cleanup runs first in finally, and the footer and digest come only after proven quiet. v2 also fixes v1's no-signal-on-scan-error fallback.
Verified:
- Deadlines 2580/2670/2700, from a monotonic clock taken at import; the watchdog starts before execute().
- Every subprocess is bounded. Re-verified (pid, uid, ruid, birth) before every kill; SIGTERM then SIGKILL.
- The UNKNOWN gap is sticky and tied to retention.
- The candidate's env is fresh, with HOME, XDG, TMPDIR and the uv cache in OUT, UV_PYTHON pinned and downloads off; the driver runs with -I -B.
- The step is exactly gmake verify -j1, with the tree checked before and after.
- Retain acknowledgment needs exit 0, the id, UNKNOWN_START and custody_unreconciled.
- No shell=True and no bare except.
P1-1 disk_usage calls os.lstat with no guard. A file vanishing between walk and lstat raises FileNotFoundError, which latches RESOURCE_OBSERVATION_OR_LIMIT, kills make verify and burns the once-only Original. That is fail-closed but very likely to waste the run during 43 minutes of uv, pyc and tempdir churn.
Fix: skip FileNotFoundError, since a vanished file holds no blocks, and add a test that deletes a file mid-walk.
P2-1 os.walk has no onerror, so an unreadable directory (mode 000) is silently skipped and its contents are uncounted: the scratch reading fails open.
Fix: an onerror that raises Unknown for anything but ENOENT. Also state the file count of SOURCE.parent before the run plus the expected growth, against the 100000-visit cap.
P2-2 Source exactness misses ignored files and index flags.
Fix: git status --porcelain --ignored --untracked-files=all must be empty (or list the ignored paths in the result), and git ls-files -v must show only H.
P2-3 Fix or label honestly in result.json and the receipt:
- (a) ZEO_BUILD_CLAIM_TOKEN is in the supervisor's and client's exec environments, which the same-uid candidate can read (KERN_PROCARGS2), so it is withheld but not secret. Bind the origin (LOCAL_PEERPID in the helper) or label it.
- (b) Polling can miss a fork, setsid and exit within one interval. Label quiescent as "observed own-session family at >=0.5 s polling".
P2-4 Helper and tool custody:
- HELPER is hashed once and executed again about 43 minutes later; re-hash it before each control call.
- At preflight, require each pinned file and every ancestor directory to be neither uid-503-owned nor g/o-writable.
- CONTROL_ENV PATH should be /usr/bin:/bin:/usr/sbin:/sbin, not SOURCE.parent/tools first. If tools/ stays, hash it.
- The interpreter lives in user-writable Homebrew, and the hash covers the launcher only: a custody note.
P2-5 The headline v2 guard ("observation or ceiling failure latches UNKNOWN even if cleanup succeeds", entry :157-159) has no killing test, because every fake budget never raises.
Fix: a run_owned_step case where budget raises and cleanup is clean, asserting retention_required. Also a retain id-mismatch test, since ORIGINAL is None on both sides now. The symlink scratch assertion is vacuous.
P3:
- CPU 2, RSS 8 GiB and scratch 8 GiB are observed, not enforced; state that.
- The disk floor of 4 GiB is below the 8 GiB scratch.
- A reused PID with a different birth already proves departure, so it should not raise UNKNOWN.
- The watchdog path writes no result.json, and neither does a preflight failure after mkdir.
- Hash-then-spec_from_file_location re-reads the path and may load __pycache__; exec the verified bytes.
- Leftover e667 strings.
Gate: P1-1 with its test and P2-5 before any allocation. P2-1 to P2-4 fixed or labelled in the receipt.
Not verified: the owner's 14-OK test log (not run by Council); the identity kernel's source; the helper's semantics; tool modes on pomar's host; the allocation; zeocore's verify fan-out.
