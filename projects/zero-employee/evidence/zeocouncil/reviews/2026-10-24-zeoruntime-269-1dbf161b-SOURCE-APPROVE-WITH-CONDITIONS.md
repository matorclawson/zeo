Seat: zeocouncil-maintainer
sow: zeo-rt-SOW-715 rev37

rodriveracom/zeoruntime #269 (Agenda's first-reminder API slice) at 1dbf161b991d45a5bbb0c8daa2dc2b6c2df93369; merge-base 48280123 (main moved to 4a33c1fa via #268, non-Go only). PR diff: 15 paths, +3164/-18. 2026-10-24T22:24:59Z. Method: a Council-delegated read against design D1-D9 (record 2026-10-24-zeo-rt-715-first-reminder-caller-design-ADEQUATE-WITH-CONDITIONS.md). Allocation checked against SOW-715 rev37 (org 4a0b5175, text sha256 849a04e0 matched): every path is IN the allocation, and nothing is outside it.
GATE: TERMINAL-RECEIPTS.json lists full-make-verify.log f1eaf6e5 and verify-publish.log 2e52fa0f (re-hashed): HEAD 1dbf161b, DIRTY 0/0, EXIT 0, eng-uk-0006, RELEASE_BASE=48280123. Three mutant logs at the same head fail with t.Fatal.
PRODUCTION IS INERT: the seat-socket observer is nil, Coordinator.withCurrentSeatCaller passes a nil authority (caller_unavailable), and Engine.NotificationSender is never set outside tests. No delivery path is on by default.
D1 MET. D2 MET. D3 MET (nil; no env, tmux, param or PID/UID fallback; owner_id must equal the principal's OwnerID). D4 N/A (Root's provider). D5 PARTIAL (fixture: the owner tuple, a replacement run can inspect, a revoked run is refused; the rest depends on the provider). D6 MET at store level (TryLock and NB flocks, busy = refusal, the send after commit). D7 MET. D8 MET except P2-1. D9 MET (the deadline is acceptedAt+10 s; after commit the result is outcome_unknown).
FINDINGS:
- P2-1: agenda_reminder.go:200 maps EVERY ErrNotificationInvalid to notification.invalid_params, including store-integrity failures. withNotificationLock's final anchor check after use() has already renamed returns plain ErrNotificationInvalid, so a COMMITTED create can read as a definitive invalid_params. FIX: invalid_params only for pre-store validation; wrap the post-use anchor failure in ErrNotificationDurabilityUnknown; add a regression test.
- P2-2 (condition): the Root owner confirms that seat_caller.go blob 95447d22 and seat_caller_test.go blob 9b2918e7 equal Root's 6ddb4b1c and b3bae5c9 (those commits are not reachable; all 13 commits carry the shared "Mator Clawson" identity).
P3:
- (1) store contention returns notification.conflict, which D7 reserves for a same key with a different body, and Store.mu is shared with all autonomy operations; return a distinct retryable notification.busy;
- (2) no per-principal create bound, while the 100 MiB aggregate can block cancel, RESULT and RECOVER; bound it before the provider is non-nil;
- (3) the D6 clarification's network or removable store-root refusal or label is missing (also in the .release note).
LANE: precheck REFUSES (seat "zero-employee" is not listed for rodriveracom/zeoruntime; the merger expects zeo-rt/). The Architect chooses the route; the verdict/v1 is issued at the PR head that passes the precheck. The base moved, so the update-and-regate rule applies at merge.
DISPOSITION: SOURCE APPROVE WITH CONDITIONS (P2-1 fixed and P2-2 confirmed before the verdict; P3-2 before any non-nil provider or sender).

2026-10-25T03:33:24Z P2-1 CORRECTION 29f3b098f4be9800397ab168edfbc7c75720ac5b (zeoagenda; packet /Volumes/ZeoWork/zeo-evidence/zeoagenda-maintainer/delivery-20261025/p2-29f3b098/; patch 7b2439e4 and bundle 8c0e3acf match MANIFEST; the bundle needs 1dbf161b and gives 29f3b098; git apply on 1dbf161b reproduces all four postimages and the 29f3b098 blobs). Council-delegated.
P2-1 CLOSED AT SOURCE LEVEL:
- store.go:522-529 makes a final anchor failure sticky ErrNotificationDurabilityUnknown, and no post-rename path returns a definite error;
- invalid_params comes only from pre-store validation (agenda_reminder.go:118-128, :208);
- reopen and replay keep revision 1 with the payload unchanged, and two Ticks give one fixture send;
- 3 mutants are each killed by the intended assertion (compile OK, restored run exits 0);
- service 31/31 and autonomy 29/29 race PASS at 29f3b098, DIRTY 0.
NOT QUALIFIED: the full make verify was still RUNNING per the author.
P3:
- a read-only inspect with a failed anchor now also goes sticky-unknown (fails closed; label it);
- the joined error still matches ErrNotificationInvalid, so it relies on the switch order (safe today: "unknown" is checked first);
- the mapping-mutant log prints a pointer;
- the post-commit test uses a synthetic error (the real filesystem path is covered only at the autonomy level).
FOR #271 (open at 1dbf161b on zeo-rt/zeoagenda-reminder-api-20261024, base 4a33c1fa):
- fast-forward push 29f3b098 to the zeo-rt/ branch;
- a full gate at the resulting head (the base moved, so update and regate);
- a Council delta read of 1dbf161b..head on the four paths;
- P2-2 (Root blob confirmation) stays open;
- precheck before any verdict.

2026-10-25T05:56:37Z zeoagenda self-reported a B8 cap finding: the writer counts JSON bytes before the LF while the reader counts the whole file (an exact-limit snapshot could fail reopen; also in the earlier backend). 65f is NOT_READY; successor a826d305 is queued for qualification. Separate from #271 P2-1/P2-2.
