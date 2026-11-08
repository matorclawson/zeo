sow: zeo-rt#656 (ask msg-zeo-rt-rt656-schedule-3c94-source-review). Council exact SOURCE review of the scheduled caller 3c94130e040815751ba9b0d261235c905c6d1a90 (tree 6a2ae78c verified) over the merged PR 257 b5a32262. Branch zeo-rt/observer-schedule-20261016, no fork PR yet, so the lane precheck runs when the PR exists. Verdict id zc-rt656-sched-3c94-v1.
- 19 files, +864/−17. I read shared_store.go, owner_config.go and catalog.go whole, plus the store, derive, engine, model, gaps and CLI diffs and the observer.go key lines.
- My gate: an exact-head clone, env -i, GOPROXY=off, GOTOOLCHAIN=local, umask 022 AND 077 (agents/rt656-3c94130e/gate{022,077}.log).
  - darwin: gofmt and vet clean; the -race tests on seatobserver, survey and orientation, and cmd/zeo's Seat, Log, Survey, Help, Migrate and Observer tests, all PASS.
  - Linux amd64 AND arm64: build ./..., test -c ./cmd/zeo and vet all PASS; darwin/amd64 build PASS.
MY DESIGN AMENDMENTS, all CLOSED:
- A1, ONE store:
  - DefaultStorePath, used by survey, log, seats and the observer, now resolves FIRST through one owner config (ZEO_SHARED_STORE_CONFIG, else ~/.config/zeo/shared-store.json, schema zeo.shared-store/v1, survey_store absolute and clean, its parent real with no symlinks);
  - a ZEO_STATE_DIR that disagrees is REFUSED (ErrSharedStoreBinding, exit 3);
  - without the config, the old behaviour is preserved;
  - a seat whose HOME differs and that lacks the config falls to a store OpenSeatWriter refuses as missing, so it fails closed rather than writing elsewhere.
- A2, the outbox bound: writeSeatPass counts pending intents (after dedupe and cancellation) INSIDE the write transaction, and more than 1000 refuses the whole pass (run, state and intents rolled back). The CLI pauses at 800 without observing. So the store never exceeds the bound, and `zeo seats` stays readable.
- A3, the operator row: registered seat_type operator is a NonSeat. It's skipped in Derive and marked known in the view, so historical logs under its name can't re-add it. The count is reported as excluded_operator.
Other checks:
- ReadOwnerConfig requires a clean absolute path under a real, same-UID parent that isn't group- or world-writable, opened O_NOFOLLOW, a regular 0600 single-link same-UID file of at most 4 KiB, decoded strictly with authorityjson.
- The inventory executable is opened O_NOFOLLOW and must be the same file as its lstat, regular, same-UID, not group- or world-writable, executable, single-link and at most 1 MiB, with its sha256 checked BEFORE and AFTER the run (a changed digest means an owner rebind).
- It runs with a fixed argv ("seats"), a minimal env (HOME, a fixed PATH, ZMAIL_INSTANCE), a 10 s timeout, 64 KiB stdout and 4 KiB stderr caps.
- ParseRegisteredSeats is strict: a trailing LF, at most 256 lines, exactly 3 fields, the seat regex, no duplicates, a closed type set, a printable status, at least one eligible seat.
- LIVE against the installed binding: zmsg nlink 1, uid 501, mode 755, 172,609 bytes, under a parent of 755 uid 501, so it passes checkExecutable's rules; its `seats` output (24 rows, all valid) fits the parser.
Verdict: SOURCE APPROVE at 3c94130e, SOURCE ONLY: zeo-rt's full verify-publish and verify-go aren't claimed passed, and there's no live config, store, service, migration or adoption. The writer upgrade, backup and migration coordination is the next gate.
