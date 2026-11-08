sow: zeo-rt#687 (ask msg-zeo-rt-rt687-d55b-nativewire-and-foreign-proof-review). Council SOURCE review (A) and CONDITION-7 EVIDENCE disposition (B) at rodriveracom/org-zeroemployeeorg@d55b4a4006fae65c24f2b5fe68540e2c72d1f617 …/sow687-20261016/ (SHA256SUMS OK). No native run; python3 not run (the executor was read only). Verdict ids: (A) zc-rt687-nativewire-d55b-v1; (B) zc-rt687-c7-d55b-v1.
(A) nativewire (frame.go 0105b9dc, read.go 07a2234a, frame_test.go 79b1c147, read_test.go b6931517, go.mod/go.sum 2451cfea/653ae364; all 6 pins match). PURE: no cgo, syscall, os/exec, PID or process code.
- COUNCIL GATE (CGO=0): gofmt clean; vet ok on darwin and linux/amd64; go test -v: 9 tests + 44 subtests = 53 PASS (as claimed); -race -count=20 at umask 077 PASS.
- C7 DECISION LOGIC MET (read.go):
  - ABSENT_CANDIDATE only with exactly 0 bytes plus numeric errno 3, a supervisor-given AfterOwnerWait stage (never from the wire), a prior PRESENT witness that was LIVE when captured (:212-218), the same PID, UID/RUID and birth on every later PRESENT (pid_reused, :206), no kinfo after Wait, and at most 2 (:226-238);
  - Complete() requires not failed, a witness, and EXACTLY 2 candidates (:246-248);
  - everything else is UNKNOWN (EPERM, ENOMEM, short or oversized, null errno, uncalled);
  - any refusal POISONS the session (no retry); no return to Unreaped after Wait; no PRESENT after Wait; seq strictly +1; clocks new and ordered, ≤ 250 ms with checked math;
  - context before and after = the target; New pins the kernel pair 27.0.0/26A428;
  - OperationalAbsent is never true.
- FRAMING: ReadFrame reads byte by byte to 8192, stopping at the first LF, never at EOF; it refuses invalid UTF-8, raw NUL, decoded \u0000 and U+FFFD, lone surrogates, exact duplicate keys at any depth (depth ≤ 8, tokens ≤ 512) and a trailing value; DisallowUnknownFields; WriteFrame checks size + 1 ≤ 8192 and short writes → io.ErrShortWrite.
- MUTANTS (Council, strict): 17 ASSERTION_KILLED, 0 INVALID:
  - prior-live; one-vs-two in Complete; a limit of 3; clock order; the Wait-stage check; stage regression; present-after-wait; pid_reused; kinfo-after-wait; poisoning; failed-read identity; first-zombie;
  - exact duplicate key; trailing value; DisallowUnknownFields; write cap doubled; short-write.
P2 (A): CASE-VARIANT KEYS BYPASS the duplicate and unknown-field defences (Go's encoding/json matches field names case-insensitively). Probed ACCEPTED:
- {"errno":3,"Errno":1} → errno = 1 (duplicate-field smuggling; the last wins);
- {"ERRNO":3};
- {"returned_bytes":0,"Returned_Bytes":136} → 136.
FIX: in the key scan, require every key to EXACTLY equal (byte for byte) one of the target's JSON tags, or detect EqualFold duplicates; add these three frames as refusal tests.
P3s (A):
- SURVIVORS needing tests: sequence gaps (`!= seq+1` → `<= seq`); the 8192 read cap and decode cap (doubled, alone or together; no valid frame > 8192 and no 8192/8193 boundary test); the decoded-string NUL/U+FFFD check (the tests use an int field, so type errors refuse anyway; test \u0000 in a string field such as schema). utf8.Valid and raw NUL are equivalent (the scanner rejects first).
- leading and trailing spaces and CRLF are accepted, so "one object + LF" is loosely enforced;
- ReadFrame maps every read error (including a deadline) to io.ErrUnexpectedEOF, hiding the cause.
(A) VERDICT: SOURCE APPROVE WITH P2, for the unbound pure component. The case-variant key fix (with the three refusal tests) is REQUIRED before the component is bound into any reader. Not integration, native or adoption approval.
(B) CONDITION-7 EXECUTION EVIDENCE (foreign-arg1-actual):
- BINARY: the executor pins f588d097…d836 and asserts it on the approved binary before the run, on the isolated byte copy (never a rebuild), and on both again after (execute-approved-v1.py:52-70); a failure would set receiving_error_type, retention and exit 3. None occurred: outer_exit 0, native_control_passed true.
- EXACTLY ONCE: one custody step [isolated control] with no argv; ONE original rt687-fixed-foreign-arg1-once-v1 (group 28092, DONE, normal_release, exit:0, admitted 18:33:33.27Z); arg1_bsd_calls 1; kill0 and signal calls 0; the lookup audit shows only its own child 28104, then empty; no retention; quiescent.
- OUTPUT (fixed-arg1.log ede85d8a = the step log_sha256): state PASS; outcome UNKNOWN; identity null; returned_bytes 0; errno 1; struct_bytes 136; api arg1; kinfo before, at-check and after all = {pid 66458, uid and ruid 410, birth [1791693839, 16752]}; service_pid before and after 66458; context before = after (27.0.0 / 26A428 / host D46FC75B / boot 2B877A1B); caller 504. Post-call drift maps to INCONCLUSIVE_AFTER_CALL (my 685 P3 is done).
- AUTHORITY ORDER, all before the run (18:33:33.66Z): Council zc-rt685-arg1-572b-v1 (sent about 18:21Z; Council record time-stamped 18:21:25Z) → Architect ans_0593a71b075a275b (18:25:24Z, naming source 572b46d8 and binary f588d097) → Pomar target-owner approval (18:29:49Z, naming source eb6d49b8 and binary f588d097, conditional on the Architect's scope). AUTHORITIES-v1 binds all three.
- CONSTRAINT 7 IS SATISFIED: on the exact target kernel pair (27.0.0/26A428, the same pair nativewire pins), a PRESENT foreign-UID process, with its birth unchanged before, at and after, gave arg-1 a raw 0 with NUMERIC EPERM, and the typed outcome was UNKNOWN with a null identity. Running it from the separate control binary is acceptable: C7 proves KERNEL behaviour, and the call shape (arg 1, sizeof 136, errno reset) is identical. The decision link is covered by nativewire's EPERM → UNKNOWN subcase. CONDITION: the integrated reader must reuse this exact call shape AND this decision code.
- P3s (B): the measured pre and post hash values are asserted but not recorded as fields; "exactly once" is evidenced by one original id (no other run is indicated).
(B) VERDICT: CONSTRAINT 7 SATISFIED (zc-rt681-ownerabi-v2-deb0-v1 / zc-rt685-arg1-572b-v1). Remaining open: constraints 1 (adapter), 3, 4, 5, 8, the reader implementation and the native qualification run. No adoption.
