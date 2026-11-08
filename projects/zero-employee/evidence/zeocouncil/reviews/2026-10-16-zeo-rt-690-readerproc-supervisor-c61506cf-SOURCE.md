sow: zeo-rt#690 (ask msg-zeo-rt-rt690-c615-supervisor-source-review). Council SOURCE review of org@c61506cfef8dd1f857138a7bb547e44b6cb8413a:…/sow690-20261016/proposed/readerproc/supervisor.go (17b41b20, 427 lines), with the nativewire dependency byte-identical to the reviewed 689 files (frame be6208ad, read 07a2234a, tests). Against the finite-reader design v3 (zc-rt685-reader-v3-572b-v1). Build only; no native run. Verdict id zc-rt690-readerproc-c615-v1.
- COMPILE (Council): darwin gofmt clean, vet and build ok; darwin CGO=0 and darwin/amd64 vet and build ok; linux excluded (//go:build darwin, intentional; ./... stays green). NO TESTS in readerproc ([no test files]). Runtime's group 55416 ran only build and vet (rc 0; the pins match).
CONFORMANT TO v3 (by reading):
- PIPES AND THE EOF TRAP: three os.Pipe pairs; stdin, stdout and stderr are *os.File (stderr is a private O_EXCL 0600 file in an owner-only dir); fd 3 bootstrap via ExtraFiles (:244-281). So no os/exec copy goroutines, and Wait doesn't depend on stream close. The child ends are closed right after Start (:289-291), with all ends closed on a Start failure. No io.Copy or ReadAll on any pipe (the only io.Copy hashes a regular file, capped at 64 MiB + 1). Framing via nativewire ReadFrame/WriteFrame (the 8192 cap; exact tags; Ack, Response and the nested types fully tagged).
- DEADLINES: min(ctx deadline, a fixed 1 s startup / 250 ms per request), computed first. Read and write deadlines are set on the parent ends before use, and a SetDeadline failure (a non-pollable pipe) refuses Start (:264-272, :346-351).
- ONE WAIT OWNER (:293). stopLocked closes the pipes, kills ONLY cmd.Process, then selects the Wait result against a 1 s timer, retaining on timeout (:379-415); never an EOF wait or a group signal.
- PRODUCED IMAGE (P2-2): VerifyArtifact (:147-186) checks an absolute canonical path (EvalSymlinks equal), Lstat regular, no group or world write, owner-exec, caller-owned, nlink 1; opens O_NOFOLLOW|O_NONBLOCK|O_CLOEXEC with SameFile; a bounded exact-size and sha hash; a re-Lstat SameFile. It runs before exec (validate), after the ACK (:310) and after the run (:406; drift → retention). Council's PROBE: a good pin passes; a wrong hash, wrong size, symlink path, hardlink (nlink 2), group-writable, non-executable and non-hex pin are all REFUSED.
- ACK (:307): schema and nonce; parent, fixture, kernel and image = the bootstrap; the worker passes processValid (uid == ruid == caller; valid birth); worker PID = the exact Cmd PID, with the supervisor as parent; the clock is bracketed start ≤ ack ≤ end (the same timebase); each read is bracketed too (:365).
- FAULTS RETAIN: any protocol, clock, sequence or nonce failure, or an UNKNOWN decision → failed, stop, retain (:334-371, :384). Decisions are qualification-only; transport failure → UNKNOWN.
- THE LAUNCH PORT IS IMMUTABLE (:86-91, :194-197): a value Launch{PID, ParentPID, UID} from LaunchIdentity() must equal the bootstrap fixture; the birth comes from the separately qualified owner witness; no Cmd, Wait or signal capability.
- No panic paths (command.Process only after a successful Start; nil Clock and Fixture refused; Read after close returns the cached cleanup).
P2 (BEFORE target faults or native integration): NO readerproc TESTS, so none of the P2-1/P2-2 guards is yet proven by mutation. Add pure and darwin-local tests (on Runtime's venue, with a fake worker exec'd from the test binary as a helper) covering:
- VerifyArtifact refusals;
- validate mismatches (parent, fixture, launch);
- EVERY ACK field mismatch plus a stale or reordered seq;
- a non-pollable pipe refusal;
- a blocked or never-replying worker (bounded UNKNOWN plus retention);
- a Wait that never returns;
- post-run image drift;
- concurrent Read poisoning.
Then mutate each guard and classify strictly.
P3s:
- darwin has no pidfd: Process.Kill racing the Wait goroutine has a theoretical window (after wait4 reaps, before Go marks the process done) in which the PID could be reused. In stopLocked, receive from r.wait non-blockingly before Kill, or disclose it;
- hash-to-exec TOCTOU (exec by path after an fd hash; the post-ACK and post-run re-hashes narrow it); acceptable under the disclosed shared-UID-504 limit;
- ack.Image and ack.Worker.Birth are compared to an echo or range-checked only; the worker's proc_pidpath and self-hash are worker-side obligations, to be verified when the worker source is reviewed;
- cmd.Start itself sits outside the deadline (the check is just before it).
Verdict: SOURCE SOUND and CONFORMANT to design v3, WITH CHANGES. The P2 test suite plus strict mutation is required before target faults or native integration. No execution or adoption approved.
