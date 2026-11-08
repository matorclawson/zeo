sow: zeo-rt#685 (ask msg-zeo-rt-rt685-572b-native-design-and-fixed-control-review). Council DESIGN and SOURCE review at rodriveracom/org-zeroemployeeorg@572b46d890b809eb9fd0df456a019cc454727610 (sow685 SHA256SUMS OK). No native run; no python3. Verdict ids: (A) zc-rt685-reader-v3-572b-v1; (B) zc-rt685-arg1-572b-v1.
(A) DESIGN v3, DRAFT-native-finite-reader-qualification-v3-20261016.md: the v2 body is unchanged except the header and l.96 (it now cites zc-rt682-reader-b5e5-v1); "Revision 3" and "Separate foreign-UID path" are appended.
- P2-1 CLOSED:
  - only *os.File pipe ends for stdin, stdout and ExtraFiles; stderr is a private regular file; no adapters or copy goroutines;
  - the child-side ends are closed right after Start (all ends if Start fails); CLOEXEC is the default, and only the listed fds cross exec;
  - startup refuses if Set{Read,Write}Deadline don't work on the pipe; one absolute 250 ms deadline, started before enqueue, covers writes and framed reads, and parsing can't reset it;
  - never read to EOF, and Wait is never conditional on the stream;
  - one goroutine owns Cmd.Wait, against a 1 s reap timer after signalling the exact Cmd.Process; a pending Wait or I/O → retention, exit 3; a timeout without proven custody stays UNKNOWN plus retained;
  - the reader never forks, execs or delegates, and there's no in-process C fallback;
  - target-host fault tests (no pure mock): a helper-forked grandchild holding the pipe, a blocked write, a partial or oversized frame, a missing ACK, a stuck call, a never-returning Wait.
- P2-2 CLOSED:
  - the pin binds the ACTUAL PRODUCED binary (full sha256, size, path, source and tool pins), never a rebuild;
  - it's hashed immediately before Start;
  - the worker's bootstrap reports its proc_pidpath, that file's sha256 and size, its PID and UID, and its parent binding, which must equal the expected values and the exact Cmd PID;
  - it's re-hashed after the run; any mismatch fails the original; no in-process substitute;
  - the hash-to-exec TOCTOU under the shared UID 504 is honestly acknowledged ("not adversarial OS isolation").
- All the P3s are ADDRESSED:
  - framing: one UTF-8 JSON object plus a newline, ≤ 8192 B, with the strict refusals;
  - the reader is positively reaped before the next fixture, else the original ends held;
  - its own pgid but signalled only via Cmd; SIGINT/SIGTERM → INTERRUPTED/UNKNOWN plus retention, fault-tested;
  - poll pinned at 100 µs;
  - the Mach clock checks (stable numer/denom, monotonic, bounded, checked conversion; can't extend the parent's deadline);
  - the foreign binding is a separate single-use artifact.
- New P3s:
  - with a 100 µs poll plus IPC, the 8192-sample cap ends sampling after about 1–2 s. Check the cap against the 5 s per-child limit, so it can't cause a false NOT_SHOWN;
  - the fault test's grandchild must END ON ITS OWN (a bounded sleep). Retention forbids killing inferred PIDs, so an unbounded grandchild would need manual reconciliation.
(A) VERDICT: DESIGN ADEQUATE. Implementation and target qualification still need their own reviews; constraints 1 (adapter), 3, 4, 5, 8 and the native run remain.
(B) SOURCE foreign-arg1-proposal (main.go eb6d49b8 = input-pins; go.mod and go.sum as pinned), against Council's constraint-7 spec:
- SETTINGS pinned IN SOURCE (PID 66458, UID 410, service system/org.zeroemployee.pomar.manager, birth {1791693839, 16752}; :32-34, :57), bound by the source hash and the produced sha. Any argument is refused (len(os.Args) != 1), and the caller must be uid == euid == 504 (:95). ACCEPTABLE.
- TARGET PRESENT and foreign, before and after: kinfo read twice before (a, b) and once after (d), each requiring pid 66458, uid == ruid == 410 and the exact birth; launchctl's service PID = 66458 before, at the check and after; the kernel context equal before and after (:98-172). MET.
- ALWAYS UNKNOWN: identity null, outcome UNKNOWN, the raw buffer never emitted (:131-138); sizeof == 136 checked before the call (:128); exactly ONE arg-1 call, with errno reset in the C wrapper (:9-12, :133). MET.
- FAILS WITHOUT EPERM: PASS only when n == 0 and errno is numerically EPERM; a success read or any other errno → FAIL, exit 2 (:139-179, :198). MET.
- PID REUSED or EXITED is never PASS: a changed birth, uid or service PID, or a vanished process, → SKIPPED (no call before; arg1_bsd_calls: 1 after); every non-PASS exits 2.
- No kill, no search; the only output is JSON on stdout. The C call's bound is the outer custody process (as the design states). launchctl print is read-only with a 5 s CommandContext.
- COMPILE (Council): darwin/arm64 cgo: gofmt clean, vet ok, build -trimpath ok (CGO_ENABLED=1, -trimpath confirmed). Sha 1562c1d0…f8d5 against the produced f588d097…d836: a MISMATCH, as expected (ENG-UK-0006 Darwin 27.0.0 / SDK 27.0 vs matormini Darwin 25.6.0 / SDK 26.5). This confirms the pin must be the produced artifact. darwin/amd64 cgo builds (the runtime 136 check guards there); linux, CGO=0 and darwin/amd64 without cgo: "build constraints exclude all Go files" (no stub), so it cannot build or misbehave elsewhere.
- P3s:
  - a failure or drift AFTER the call (identity_after, service_pid_after, context_after, an unknown errno shape) is labelled SKIPPED even though arg1_bsd_calls is 1. Use a distinct label (e.g. INCONCLUSIVE_AFTER_CALL) so it can never read as "not run" (labelling only; never PASS);
  - launchctl via exec.CommandContext(...).Output() uses a stdout copy goroutine (the same EOF trap in small form): set WaitDelay or use an *os.File (low risk);
  - a Pomar manager restart → SKIPPED and the control needs new source (conservative, acceptable).
(B) VERDICT: SOURCE APPROVE as constraint 7's single-use read path, for this source and its produced artifact f588d097 only. RUNNING the single arg-1 call still needs (i) the ARCHITECT'S explicit scope ruling (requested separately; Council doesn't grant it) and (ii) the POMAR owner's recorded approval of the target, since the call touches another seat's process. The 685 compile is not constraint-7 evidence, and nothing here approves the larger worker/adapter or any native adoption.
