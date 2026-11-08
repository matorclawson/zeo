sow: zeo-rt#654 (operator p0). Council exact SOURCE re-review, verdict id zc-rt654-dbe1ef99-v1. It closes zc-rt654-3977a204-v1 (REQUEST CHANGES). Ask msg-zeo-rt-rt654-dbe1-source-rereview.
- Head dbe1ef9952d14e5f0271b1beb1b5d4778df7328e, tree 6a9d67b5 (verified), parent e11b763b (v9), on 3977a204, base bd307e00.
- Bundle sourcedbe1-review.bundle at org-zeroemployeeorg@0bb48afd8: sha256 6e2f30e4… recomputed, matching CORE-v11-SHA256SUMS. `git bundle verify` OK.
- Delta over 3977a204: 14 files, +1114/−99. I read all production code: scheduler, server, host, peer_darwin, history, recovery, client, releasesupport, plus the doc.
- No new module: modernc.org/sqlite v1.57.0 and golang.org/x/sys are in go.mod at bd307e00, and go.mod and go.sum are unchanged.
GATE (Ruling C; my run 03:56–03:59Z; fresh clones at dbe1ef99, umask 022 then 077, env -i, GOPROXY=off, GOTOOLCHAIN=local):
- gofmt clean; go vet exit 0;
- go test -race on internal/buildadmission, internal/releasesupport, cmd/zeo and cmd/zeo-build-admission exit 0 at BOTH umasks; 35 tests and subtests pass in the focused run;
- logs agents/rt654/v11gate022.log 119c0099…, v11gate077.log 946a96da….
MY PROBES A–E, re-run against v11 (agents/rt654/probe11/…/zprobe11_test.go), ALL CLOSED:
- A (P1-1):
  - Cancel of an ADMITTED claim with Group 0 succeeds (CANCELLED "cancelled_before_durable_start");
  - an owner departing with Group 0 is released ("admitted_owner_departed_before_start"), and an hour-later request is ADMITTED.
  - Group ≠ 0 stays held. That's the safe split, since /v1/start persists Group before GO.
- B (P2-1): the freed slot goes to seat b's job, not seat a's burst. Aging now applies only to each seat's oldest waiter (scheduler.go heads).
- C (P1-2):
  - 20,000 terminals through the real persist path leave claims.json at 330,928 bytes with 500 kept, and it reloads;
  - results.jsonl rotates at 1 MiB × 8 segments;
  - pending claims stop at 512 (capacity.queue_limit);
  - an aged-out ID stays refused through the sqlite registry ("original_id_retained_do_not_replay").
- D (P2-2): a FIFO owner.json returns at once (O_NONBLOCK|O_NOFOLLOW, regular, owner uid) as legacy_owner_not_regular_or_unreadable, and the lock dir must be owned and not group or world writable.
- E (P2-4): the birth string is identical under TZ=Asia/Tokyo with LC_ALL=de_DE: ps runs with LC_ALL=C TZ=UTC, and BirthUTC marks new claims.
Also closed:
- P2-3: the doc names DuckTyper's native stale-owner procedure, and the observation says "legacy_owner_unresolved_use_owner_stale_recovery".
- P2-5: the peer PID (LOCAL_PEERPID) must equal the claim's PID on claim, start, end and cancel; inherit and retain walk ancestry from the PEER's pid.
- P3 a: the rollback is a fresh Scheduler.
- P3 b: the fault is logged.
- v9's correction is also in: an ambiguous exit (3, ≥128, signal, "interrupted") and every lost client with Group ≠ 0 are held until the identity-bound owner reconcile. That needs the owner and the group dead, every named survivor dead, a fresh (≤5 min) same-host attestation and a canonical digest. It's never a timeout.
- The helper is kept out of runtime distribution and aliases (releasesupport).
SOURCE VERDICT: APPROVE at dbe1ef99.
P3 (named, no change required):
- (1) Interrupted and signalled builds (Ctrl-C is 130; a forwarded SIGTERM is 143) are held until a manual reconcile. Escaped work is equally possible after exit 0, which is released, so this mostly adds owner toil. Count and alert held claims so the pool can't drain unseen.
- (2) If archiveTerminals succeeds and the snapshot rename then fails, the rollback restores claims already archived, so the next pass archives them again. Dedupe results by ID on read, or archive after the rename.
- (3) The ID registry refuses ALL new submissions at 1,000,000 IDs. That's years away; say so in the doc.
- (4) A persist failure after registry.remember burns that ID. It's fail-closed, and the client is already told not to replay.
- (5) zeo-rt's own caveat: held outcomes record unknown_native_outcome, with no complete native result persistence.
Scope: SOURCE only. Not covered: zeo-rt's full make verify (still running), the v2-client-to-v11-broker restart bridge (BirthUTC=false) that zeo-rt is checking, any owner migration, activation, the 04:15Z first-live target (that's the Architect's and the operator's), publication, and the 641 hold.
