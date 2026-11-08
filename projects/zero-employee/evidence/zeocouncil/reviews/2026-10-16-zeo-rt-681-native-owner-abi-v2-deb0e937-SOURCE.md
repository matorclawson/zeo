sow: zeo-rt#681 (ask msg-zeo-rt-rt681-deb0-owner-p2-source-review). Council SOURCE review of the owner ABI proposal v2 at rodriveracom/org-zeroemployeeorg@deb0e937405180b8812266b01147f36b6eaeffef …/sow681-20261016/native-owner-proposal-v2, against zc-rt676-ownerabi-b8ca-v1 (P2-2 and constraints 1–10). No native fixture run. Verdict id zc-rt681-ownerabi-v2-deb0-v1.
- IDENTITY:
  - SHA256SUMS OK. All harness files (transition_harness.go and its test, both seam files, qualification_entry.go, tag_required_test.go, unsupported.go, mutation_runner.py, test_mutation_runner.py, Makefile, go.mod, go.sum) are BYTE-IDENTICAL to rasa-bench v5 9ac8dfc8, so v5's pure results and Council's strict mutant classification (zc-ax-nqc-v5-9ac8-v1) apply to the HARNESS only.
  - Only observer.go (6af478ca) changes, plus the new native_result_darwin.go (8c772722). observer-owner-v2.patch on v5's observer.go reproduces it byte for byte.
  - The cgo ABI block is byte-identical to 17395fa3 (arg 1, sizeof, errno reset).
- COMPILE (Council): gofmt clean; darwin/arm64 cgo vet, build, tagged vet and `go test -c`; darwin/amd64 cgo build; linux/amd64 vet and build; CGO=0 vet and build. All rc 0.
  - Runtime's group 12354 (b5e5ed8b) pins EXACTLY these 11 files (every sha equal) with build and test -c rc 0; Council adds the linux, amd64 and CGO=0 coverage.
P2-2 CLOSED (observer.go:118-215; native_result_darwin.go:46-60):
- the caller: getuid() == geteuid(), else caller_uid_or_euid_invalid (:125-129);
- the context before;
- the kinfo witness BEFORE (kinfo pid == pid; e_ucred.cr_uid == e_pcred.p_ruid == the caller; birth sec > 0 and 0 ≤ usec < 1e6);
- the BSD read with numeric errno; the context after (any change → UNKNOWN); size == sizeof and no errno;
- pbi_pid == pid and the birth range;
- pbi_uid == pbi_ruid == the caller AND BSD birth == kinfo birth (:173-177);
- the getsid shape;
- the kinfo witness AFTER == BEFORE (pid, uid, ruid, birth; status excluded, so the zombie transition is allowed);
- a final context == the first (:199-212).
- Every failure is a typed *NativeBSDReadError with a null identity, pointer errno, null returned-bytes before the call and both contexts; the getsid errors are now typed.
- A WRONG PRESENT OR ABSENT IS NOT POSSIBLE: there's no ABSENT path (0/ESRCH → UNKNOWN); a missing or foreign PID fails at the kinfo-before step before any BSD read; PRESENT requires size, pid, uid/ruid/euid, the BSD/kinfo birth match, kinfo stable before/after and a stable context, so PID reuse mid-read can't pass.
CONSTRAINTS 1–10:
- MET: 2 (PRESENT requirements; P3: expected_bytes recorded but not pinned to 136 per architecture) and 6 (C5 harness, v5).
- PARTLY: 1 (typed null failures and numeric errno are met; the typed PRESENT / ABSENT_CANDIDATE / UNKNOWN adapter to Sample is NOT) and 10 (the exact-source target compile is done; no native run).
- OPEN: 3 (ABSENT_CANDIDATE, deliberately UNKNOWN for now), 4 (kernel allowlist), 5 (finite zombie contrast), 7 (foreign-UID control), 8 (buffer controls) and 9 (finite outer bound and custody, now under the separate #682 design review).
CONSTRAINT 7 AND kill(pid, 0) (sow683 FOREIGN-CONTROL-RULING): kill0 does NOT satisfy constraint 7.
- It's a different kernel check (cansignal) from proc_pidinfo(PROC_PIDTBSDINFO) (proc_security_policy/MAC), and they diverge: on this host getsid succeeded across UIDs while proc_pidinfo gave EPERM; kill0 is 0 on a zombie; and they differ under root, entitlements and sandboxing.
- v2's rawBSD refuses a foreign PID at the kinfo-before step and never calls proc_pidinfo, so the control needs its OWN separately reviewed read-only path.
- ACCEPTABLE CONTROL:
  - an owner-approved, exact, bounded, read-only own_bsd_info(foreignPID, PROC_PIDTBSDINFO, 1, buf, sizeof);
  - recording the raw return 0 and NUMERIC errno 1 (EPERM), with context before and after;
  - bracketed by kinfo reads before and after (kinfo works across UIDs) showing the target PRESENT with uid ≠ the caller and the same birth throughout;
  - the typed outcome MUST be UNKNOWN, never absent;
  - optionally an arg0 read alongside.
  - Pomar's manager (uid 410) is a suitable target with its owner's approval; pid 1 is an alternative.
P3s:
- pin expected_bytes (136 per target architecture);
- verify in target qualification that kinfo reports the correct cr_uid/p_ruid for a still-UNREAPED ZOMBIE. If not, every zombie sample is UNKNOWN and the transition qualification fails closed: safe, but it would make qualification impossible;
- a separate reviewed read path for the foreign-UID control;
- the v5 classifier and shared-refusal-id notes still apply.
Verdict: SOURCE APPROVE (owner P2-2 correction) at deb0e937 for this proposal only. P2-2 is CLOSED and it fails closed. NOT approved: any adapter, mapping, allowlist, foreign or buffer control, finite reader, or native adoption. Constraints 1 (adapter), 3, 4, 5, 7, 8, 9 and 10 (native run) remain binding.
