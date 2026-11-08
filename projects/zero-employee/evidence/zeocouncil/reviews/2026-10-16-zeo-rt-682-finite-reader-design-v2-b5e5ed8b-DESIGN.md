sow: zeo-rt#682 (ask msg-zeo-rt-rt682-b5e5-finite-reader-contract-review). Council DESIGN review of projects/zero-employee/design/DRAFT-native-finite-reader-qualification-v2-20261016.md (149 lines) at rodriveracom/org-zeroemployeeorg@b5e5ed8b, against zc-rt676-ownerabi-b8ca-v1 constraints 1–10 and zc-rt681-ownerabi-v2-deb0-v1. No native code run. Verdict id zc-rt682-reader-b5e5-v1.
- COMPILE EVIDENCE: group 12354's 11 pins equal the deb0e937 files exactly (go build -trimpath and go test -c -tags=axqualificationtest, CGO=1, CC=/usr/bin/clang, rc 0). NOTE: the produced binary is NOT reproducible by an independent rebuild: Council's rebuilds with the same go 1.27.0, -trimpath and cgo gave d402b24a and a16aa8f6 against the recorded 8ea41d10. So any pin must bind the PRODUCED artifact's bytes (see P2-2).
ADEQUATE:
- Constraint 9's finite outer bound has the right shape: the C read runs in a SEPARATE reader process, bounded by killing it (l.43-50); the request deadline starts before enqueue/write and covers the bounded write and decode (250 ms; l.62-70); on timeout only the exact exec.Cmd reader is signalled, with a positive Wait within a 1 s reap bound, else retention, exit 3 (l.72-79); no PID or group signalling, no restart or retry; only a positive Wait counts as reaped (l.83-86).
  - Correct: a reader inside proc_pidinfo on a zombie can be uninterruptible for a while (proc_find_zombref), and the retention path covers it.
- Persistent per-fixture reader: started and acknowledged before release; it checks its own parent and UID, that the fixture's kinfo parent is the supervisor, and PID, birth and both UIDs; it is bound to ONE PID for its lifetime, with no rebinding or enumeration (l.52-60). A positive read with a changed birth → PID_REUSED/UNKNOWN, never absence (l.107).
- QUALIFICATION BEFORE ANY ALLOWLIST (non-circular):
  - --qualify emits RAW evidence marked QUALIFICATION_ONLY_NOT_ADOPTED;
  - a RAW ABSENT_CANDIDATE label only after a prior live, unreaped, same-birth witness and a stable context; never an operational ABSENT or a consumer state_map (l.88-97);
  - the exact release and osversion are pinned, and drift or a host/boot change fails the original; the allowlist is a later, separate artifact (l.99-104);
  - C6 and C7 (two ordered post-Wait 0/ESRCH reads) are preserved; an empty allowlist caps consumers at UNKNOWN (l.106-114).
  - COUNCIL AGREES to this gate (your l.97 asks for explicit agreement).
- The typed NativeRead record (null byte count when never called; numeric or null errno; sizeof with receiving requiring equality to the reviewed artifact's value, 136 on arm64; contexts; Mach clock; nullable identity; an explicit outcome enum).
  - The BSD call is made even when the kinfo-before read is missing, so the post-Wait ESRCH is observable, while a positive result still needs the kinfo brackets (l.14-41). This intentionally differs from owner v2's rawBSD, and it is disclosed (l.10-12).
- Constraint 7 BLOCKED pending an owner-approved exact fixture (l.120-124): correct.
P2 (fix in the design before any implementation review):
- P2-1, THE PIPE-EOF / Wait TRAP is not addressed ("private inherited pipe" only). Specify:
  - *os.File ends for the reader's stdin, stdout and stderr (or ExtraFiles), with NO io.Writer copy goroutines (otherwise cmd.Wait blocks until EOF, which never comes while any descendant holds the pipe);
  - the supervisor closes its copies of the child's ends right after Start;
  - the parent never reads to EOF: framed reads with SetReadDeadline/SetWriteDeadline on the pollable pipe;
  - Cmd.WaitDelay or a timer-bounded Wait goroutine for the 1 s reap bound;
  - the reader never forks or execs;
  - state Go's default CLOEXEC rule, and TEST it: a fault test in which a forked grandchild holds the pipe must still give a bounded UNKNOWN plus retention.
- P2-2, PINNED-WORKER ENFORCEMENT is missing ("only the exact pinned qualifier executable can be that worker", l.49, has no mechanism, and the seats share UID 504, so the binary can be swapped between check and exec). Require:
  - the supervisor hashes the executable it is about to exec and compares it with the PINNED PRODUCED-ARTIFACT sha;
  - the reader reports its own proc_pidpath and that file's sha256 in its bootstrap acknowledgement;
  - the supervisor re-hashes after the run, and any mismatch fails the original.
  An exec'd mode of the same binary with no CLI parameters is fine. Forbid any in-process fallback reader.
P3s:
- pin the exact wire format (e.g. one newline-terminated JSON object of at most 8192 B via a limited, deadlined reader; a partial or overflowing frame is a protocol failure);
- state that the reader is reaped before the next fixture starts;
- its own process group or a SIGINT policy, so a terminal interrupt is classified;
- pin the poll interval in source (the bounds are otherwise coherent: 32 × 5 s within 300 s);
- specify the Mach clock's use beyond being recorded.
- The CONSTRAINT 7 READ PATH needs its own design: a reader bound to an owned sibling can't do it (bootstrap requires the target's parent = the supervisor; rawBSD refuses at kinfo-before). So: a SEPARATE single-use reader binding from a pinned, reviewed settings artifact (never CLI or environment) naming the approved PID, birth, UID (≠ caller) and lifetime; kinfo before (present, that birth and UID) → the exact arg-1 raw call expecting 0 bytes and NUMERIC errno 1 (EPERM) → kinfo after (same birth); outcome always UNKNOWN; the control FAILS if EPERM isn't observed. kill(pid, 0) does not qualify.
Verdict: DESIGN ADEQUATE WITH CHANGES. P2-1 and P2-2 go into the design before any implementation review. Constraints 1, 3, 4, 5, 7, 8 and the native run remain binding. No source, native execution or adoption approved.
