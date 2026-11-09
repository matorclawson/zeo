Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeo-rt-SOW-740

SOW-740 Python-first source at EXACT head 75fcd13c1d4e5cc81ff9f20ae157c7a9e5bba3e5 (tree 8779dc60, base 48280123 an ancestor): CHANGES (tests and evidence), recorded 08:16Z. No P0 or P1. The adapter's safety logic is SOUND.
IDENTITY (Council agent, by git and shasum):
- the diff hashes to source.patch 45a37392 (35368 B); SOURCE.bundle 9a1faac6 verifies;
- MANIFEST.json's 6 entries and source-packet.json's 7 entries match;
- 7 new files (three test pairs plus the release file), no .py file, no dependency change; gofmt, vet and builds OK on darwin/arm64, linux/arm64 and linux/amd64;
- all 10 new tests PASS under -race (pure Go fixtures).
CLAIMS VERIFIED:
- the App 7423 hashes (tree d8ccf396; test_conversation 08a24aec; test_http_journey f7b96135; bundle 13b1762f). The App Python was read, not run: it uses no subprocess or socket and at most 9 threads, which is consistent with the binding;
- the 180 s, no-network-including-loopback, UID 504 binding is declared (enforcement is the owner's);
- ECMAScript and browser are not authored, and the code is unregistered;
- a nil or unagreed owner gives NOT_ALLOCATED (a mutant was killed);
- the owner obligations are not pretended;
- ORDER: VerifyCurrent, then InspectSameOriginal(current), then a fresh VerifyCurrent equal to current, then Execute(fresh), then a post VerifyCurrent equal to current, and only then any disclosure. Every uncertain path gives UNKNOWN with no logs, exits or receipt. Nothing mints an original, retries or releases;
- the NOT_RUN labels are honest.
REQUIRED:
P2-1 (service/app_qualification_profile.go:105-109): no test makes InspectSameOriginal return an error. The mutant "treat an uncertain lookup as missing" SURVIVED, so it would go on to Execute and dispatch twice to a non-idempotent owner. Plan item 6 claims coverage, but its test covers only a lost Execute reply.
P2-2 (test :158-172, code :190-205): plan item 8 (replace the bounded call with a direct call) cannot be killed by an assertion. release is closed only by the defer, so the mutant hangs until the test deadline (TIMEOUT, which is INVALID). Close release from a timer, so the time.Since > 1s assertion fails.
P2-3 (:73): the 180 s local bound is never exercised. WithTimeout to WithCancel SURVIVED. A caller passing context.Background() with a blocking owner would then never return.
P2-4: guards with no killing test (each mutant SURVIVED, against plan items 7 and 9):
- service:135-137: outcome.Original, PlanSHA256, the exit-count versus commands check, the ReceiptSHA256 format, and the 16 KiB reserve boundary;
- service:81, the d.Original mismatch;
- service:151, code < 0;
- localci app_profile_python.go:20-21: CPU, Processes, ScratchBytes;
- app_qualification_profile.go:75: Venue, OS, Arch;
- ValidFor :114-116: Original, ProfileSHA256, Account, ExecutableSHA256.
P2-5 (VALIDATION-CORRECTION.json): the shared common config /Volumes/ZeoWork/zeo-rt-sched/zero-employee/.git/config now has core.hookspath=.githooks at local scope, with an mtime of about 08:08Z. That is after the commits (07:48Z and 07:50Z) and after the correction (07:52Z), which says hooksPath was unset and "shared configuration untouched". State who set it and when. If it was set before 07:48Z, the premise "the commits did not invoke the hook" is false; if it was set at 08:08Z, the untouched claim no longer holds.
P3:
- service:57: owner == nil misses a typed-nil owner, and a panic in an appOwnerCall goroutine is unrecovered (a crash, not NOT_ALLOCATED); Agreed() is unbounded;
- service:112 and 125: comparing the whole struct, including time.Time ValidUntil (monotonic and Location), makes a re-issued proof UNKNOWN forever. That fails closed, but compare the identity fields and use ValidUntil.Equal;
- service:73: the local 180 s starts before Declaration, so a full-budget run always ends UNKNOWN locally, and an Execute timeout is labelled authority_changed_before_disclosure;
- service:74: the deferred cancel cancels the ctx the outstanding owner call holds, which contradicts the release text "the outstanding call is not killed". State that ctx.Done is a local wait signal only and never releases custody or the original;
- app_profile_python.go:48: add -B to -I, or __pycache__ lands in the source closure, against the scratch-only writes rule.
NOT RUN: any python, the hook, repo scripts, the full gate, and the packet's mutation plan as written (Council's agent ran about 36 of its own probes and counted only assertion kills).
