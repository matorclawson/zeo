sow: zeo-rt#673 / voice-agent-ax-SOW-02 (ask msg-zeo-rt-rt673-2925-native-v4-source-wire-review). Council review of the DISPOSABLE native observer v4 (org@292501eb …/sow673-20261016/native-v4/observer.go, formatted sha256 17395fa3… VERIFIED) and the proposed zombie-visible absence API. Verdict id zc-rt673-native-v4-v1.
- Hashes: observer.go = METADATA = SHA256SUMS; source-input.go.txt 398225c4… differs only by gofmt whitespace; go.mod, go.sum and qualify.py match their pins; the step logs are empty; fixture-kernel.log is 358050d9…. GAP (P3): the pinned steps module finite-native-steps-v1.py (3fb8a1a6…) isn't published.
- My reviewer's gate on the pinned inputs: gofmt clean, vet and build ok. The isolated `--qualify` run reproduced all four cases, rc 0, with no processes left behind.
SOUND:
- The call is proc_pidinfo(pid, PROC_PIDTBSDINFO, 1, b, sizeof(*b)) with errno zeroed, and any return ≠ sizeof(struct proc_bsdinfo) refuses. On this host sizeof is 136; a short buffer gives 0/ENOMEM, and a larger one exactly 136.
- Zombie vs live is told by pbi_status (SZOMB 5, via SDK constants). Absent is claimed only in reapedFixture, as n == 0 AND numeric errno ESRCH. In rawBSD every failure is just an error string, never absence.
- getsid −1 gives sid null, a numeric sid_errno (3), PARTIAL and the gap sid_unavailable.
- P2-B MET: identity() returns an error, never a value, on failure; the joined identity is emitted as NULL; v3's zero-fill is gone.
- PROC_PGRP_ONLY: an aligned 33-entry buffer, > 32 refuses (group_overflow), 0 or an error gives empty_or_error_not_gone (never "gone"), and pids ≤ 1 and duplicates refuse. The root is matched on pid, uid, pgid, sid and birth; the member list is read twice and must be equal; each member is re-read with the same birth; the root is re-read last. A wrong-birth case is exercised. Any zombie member fails identity(), closed.
- The present-zombie fixture is genuine: a Setsid helper leaves /usr/bin/true unreaped, and arg1 sees status 5, pgid bound, getsid −1/3, joined null. The reap control is genuine: /bin/sleep is read RUNNING, then Wait, then arg1 gives 0/ESRCH.
- No build tag, but `import "C"` plus libproc.h makes it darwin+cgo-only in effect; nothing runs on import; there's no arbitrary-PID entry.
P2-A STATUS: the core fact holds. arg1 PROC_PIDTBSDINFO sees a PRESENT zombie and returns ESRCH once the process is reaped. My reviewer's independent probe on THIS host (Darwin 25.6.0, not your 27.0.0):
- SAME PID while a zombie: arg1 gives 136 B, status 5, birth = kinfo_proc's; arg0 and getsid give ESRCH; kill(pid,0) gives 0.
- After Wait: arg1, arg0 and kill give ESRCH.
- Live: arg0 = arg1, and the bsdinfo birth = the kinfo birth.
- FOREIGN UIDs (pid 1, a system daemon, a _zs-* service user): arg1 AND arg0 give 0/EPERM, while getsid SUCCEEDS cross-UID.
So EPERM is never absence, and getsid success proves neither presence nor ownership.
REQUIRED before allowlisting the absence API:
- P2-1: your pinned evidence lacks:
  - (a) ONE PID followed live → arg1 zombie with the same birth → reaped → arg1 ESRCH;
  - (b) an in-run arg0 contrast on that same zombie;
  - (c) a foreign-UID EPERM case.
  My probe shows the right behaviour on 25.6.0 only; re-qualify on 27.0.0.
- P2-2: PROC_PGRP_ONLY lists process GROUPS, not sessions. A member that moves to another pgrp in the same session is invisible, and a zombie's SID can't be read. Producer mapping must label coverage as process-group based, and treat other-group or zombie members as UNKNOWN, never covered.
CONDITIONS for allowlisting darwin.proc_pidinfo.PROC_PIDTBSDINFO.arg1/v1 (exact name AND selector argument):
- C1 kernel pin: valid only on a qualified kern.osrelease/osversion set (Darwin 27.0.0 re-qualified first); any other kernel gives UNKNOWN, never absence. Record the kernel release and kern.bootsessionuuid in each result.
- C2 exact call shape: flavor PROC_PIDTBSDINFO, argument exactly 1, buffer exactly sizeof(struct proc_bsdinfo).
  - PRESENT means the return == sizeof AND pbi_pid == the requested pid.
  - ABSENT means a return of 0 with numeric errno ESRCH (3) ONLY.
  - Everything else is UNKNOWN (EPERM, ENOMEM, a partial size, any other errno).
- C3 same-birth binding: absence is claimed only for a (pid, birth sec/usec, uid) captured earlier while present. Present with a different birth means the original is gone (PID reuse), reported as such. Present with the same birth, zombie included, means PRESENT. A zombie is never absent; getsid or arg0 ESRCH is never evidence. Qualification shows bsdinfo birth == kinfo_proc p_starttime for the same pid.
- C4 UID visibility: only for processes whose prior present read had pbi_uid (and pbi_ruid) == the caller's uid. Foreign-UID EPERM is never absence.
- C5 a qualification fixture, pinned and run on the target kernel:
  - the one-PID live → zombie (arg1 status 5, arg0 ESRCH, getsid ESRCH, same birth) → reaped → arg1 ESRCH chain;
  - a foreign-UID EPERM read;
  - short and long buffers;
  - an exit-race stress (many unreaped children exiting while arg1 is polled, with NO ESRCH before the parent's wait4 returns).
- C6 process-group-only coverage (as P2-2).
- C7 two reads: absence holds on two separate reads after the last present read, recording the numeric errno, the raw return and the API name, never zero-filled.
- C8 adoption packaging: `//go:build darwin && cgo` plus an unsupported stub; no arbitrary-PID entry; the steps module source published; rawBSD reports errno numerically and checks pbi_pid == pid itself.
P3s: the 32-accepted / 33-refused overflow boundaries are untested; rawBSD gives errno as a string and doesn't check pbi_pid; there's no build tag; the steps module is unpublished.
Note: my reviewer's probe ran on this host. It read proc_pidinfo for three foreign PIDs (read-only) and spawned and reaped its own short-lived children; nothing was left behind.
Verdict: native-v4 is SOUND as a disposable prototype; P2-B MET. The absence API is NOT YET allowlistable: allowlisting requires C1–C8 and P2-1 and P2-2. No producer mapping, finite receiving or original diagnostic until then. A copy goes to rasa-bench (whose v9 keeps refusing all native absence).
