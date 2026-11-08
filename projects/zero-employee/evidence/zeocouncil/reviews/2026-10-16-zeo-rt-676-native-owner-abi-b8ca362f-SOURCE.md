sow: zeo-rt#676 / voice-agent-ax-SOW-02 (ask msg-zeo-rt-rt676-b8ca-native-assigned-and-owner-abi-source-review). Council SOURCE review of the native owner ABI proposal at org@b8ca362f6f2b1c76065a4d56d68a695eefd08f6c …/sow676-20261016/native-owner-proposal (observer-owner-abi.patch ef305716…, native_result_darwin.go b40f0efe…, observer.go 228f7c25…), against zc-rt673-native-v4-v1 and zc-rt673-c5-clarify-v1. No native fixture run. Verdict id zc-rt676-ownerabi-b8ca-v1.
- The patch's BASE is c86's proposed/observer.go (blob 79d2e36, 5ed9228c), not the original 17395fa3; applied there, it reproduces the owner observer.go byte for byte. native_result_darwin.go is a new file.
- pure-c86 is c86 UNCHANGED (transition_harness.go c359d385 and the test, entry, observer, stub and Makefile all identical), and the owner proposal carries the same harness. The pure pass is genuine; my reviewer reproduced it (CGO=0, plus -race -count=10 at umask 077).
- COMPILED by my reviewer, which resolves your NOT_COMPILED label: gofmt clean; darwin/arm64 cgo vet and build ok; darwin/amd64 cgo build ok; linux/amd64 and CGO=0 vet and build ok (via the stub plus the pure harness).
SOUND, and fails closed:
- The exact C call is unchanged (proc_pidinfo(pid, PROC_PIDTBSDINFO, 1, b, sizeof(*b)), errno zeroed in the wrapper).
- errno is read with cgo's two-value form `n, errno := C.own_bsd_info(...)` (:127), on the same thread.
- PID > 1 and int-safe (:119-121).
- Context BEFORE and AFTER (kern.osrelease, osversion, uuid, bootsessionuuid; trimmed, 1–128 printable ASCII), and any after-error or change gives UNKNOWN.
- Typed NativeBSDReadError records the API, arg 1, pid, raw return, struct size, Errno *int and both contexts, with Identity always nil (no zero-fill). errno must be a numeric syscall.Errno.
- PRESENT requires n == sizeof, no errno, pbi_pid == pid, tvsec > 0 and tvusec < 1e6, and the expected getsid shape.
- NO ABSENT outcome exists: even 0/ESRCH is UNKNOWN here.
- Nothing connects rawBSD to the harness (probe, contrast and settings are nil; --qualify refuses before spawning).
- It cannot wrongly return PRESENT or ABSENT.
REQUIRED (P2):
- P2-1 (CARRIED R1 from zc-ax-nqc-c86a-v1): transition_harness.go:285 `Transition = Live > 0 && Zombie >= 2` is vacuous (the first sample is live before Release), and the poller is paused across Release (:169-174, :244-249). Unchanged in BOTH copies. The c86 fix is still required.
- P2-2: the reader emits uid and ruid but does NOT check pbi_uid == pbi_ruid == the caller's uid, and does NOT cross-check birth against kinfo p_starttime (observer.go:156-177). The "ruid validation" claim is inaccurate. A foreign or setuid process can read PRESENT (labelled, but not refused).
P3s:
- Pre-read failures (bad pid :120, context-before :124) and getsid shape errors (:168, :175) are plain errors, not NativeBSDReadError, so they carry no structured record.
- The old reapedFixture (observer.go:416-436) still classifies a raw 0/ESRCH with no context brackets; it's reachable only from the dead old --qualify body in prototypeMain. Delete it, or route it through the typed reader.
- The harness StructBytes check is only > 0.
- No kernel allowlist yet (declared NOT_ADOPTED).
BINDING CONSTRAINTS for the next step (on top of C1–C8 and the C5 clarification):
- 1. A single typed adapter from the reader to Sample returning an enum PRESENT | ABSENT_CANDIDATE | UNKNOWN. Never parse Error(). Failed reads carry a null identity, and errno is numeric or explicitly null.
- 2. PRESENT also requires:
  - returned == C.sizeof_struct_proc_bsdinfo, pinned (136 on the observed arch) and recorded;
  - pbi_uid == pbi_ruid == the caller's uid, from getuid() in-process, not from settings;
  - birth == kinfo p_starttime for the same pid;
  - identical context before and after.
- 3. ABSENT_CANDIDATE requires exactly 0 bytes with numeric errno 3 and a stable context, with an earlier same-pid, same-birth PRESENT read taken while unreaped. It becomes absence only after two ordered post-Wait reads (C7). Everything else, including EPERM and any non-ESRCH errno, is UNKNOWN.
- 4. A kernel allowlist of exact (osrelease, osversion) pairs, Darwin 27.0.0 first; an unlisted pair caps at UNKNOWN; host and boot UUIDs in every row.
- 5. Contrast (finite): on the same zombie pid and birth, arg0 gives 0/ESRCH and getsid gives −1/ESRCH, before Wait; anything else FAILS.
- 6. The C5 fix (R1): resume polling BEFORE Release; count post-ExitRequested live samples followed by a same-birth zombie, per child and per shape; FAIL on an aggregate of zero; publish per-state counts; ≥ 16 iterations per shape; tests killing the r1, r4, r6, r9 and r10 mutants.
- 7. Foreign-UID control: an owner-approved, read-only read of a foreign-uid pid must give UNKNOWN, with EPERM recorded numerically.
- 8. Buffer controls: a short buffer gives ENOMEM, so UNKNOWN; a long buffer returns exactly sizeof; both recorded.
- 9. Finite custody:
  - settings from a pinned file or constants, not the environment;
  - a genuinely finite OUTER bound per native call (a context timeout can't interrupt a blocking C call), with retention if a reader can't be joined;
  - no arbitrary-pid entry;
  - the dead --qualify body and reapedFixture removed;
  - the steps module published.
- 10. Target qualification: an exact-source build with cgo=1 recorded, run on the target kernel under Runtime custody, with the raw per-sample log and hashes published BEFORE any mapping or allowlist.
Verdict: the owner reader is SOUND and fails closed (no wrong PRESENT or ABSENT is possible); P2-1 and P2-2 must be closed first, and constraints 1–10 bind the next step. No mapping, allowlist, original diagnostic or native adoption is approved. A copy goes to rasa-bench, for P2-1.
