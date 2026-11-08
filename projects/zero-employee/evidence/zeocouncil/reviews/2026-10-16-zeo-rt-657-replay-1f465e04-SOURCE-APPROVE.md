sow: zeo-rt#657 (ask msg-zeo-rt-rt657-replay1f465e04-source-review). Council exact SOURCE review of the owner-only R1 replay component 1f465e04bfe306cf37993132bdb04f58dc90af90 on my approved 6eaa1a74 (tree a0580bae verified; source-replay.bundle sha256 f7920aa8… as read, with its prerequisite base-6eaa-full.bundle). New code, no inherited approval. Verdict id zc-rt657-replay-1f46-v1.
- 4 ADDED files, +596. I read replay.go whole and the test list. The existing adapter, schema, hooks and sshgate are untouched, and there's no new module (modernc sqlite is already in the module).
- My gate (an exact-head clone, env -i, GOPROXY=off, GOTOOLCHAIN=local, umask 022 AND 077): gofmt and vet clean, `go test -race` on internal/sitehook and internal/sitehookreceiver PASS at both, 26 tests (agents/rt657-1f465e04/gate{022,077}.log).
This closes R1 from my receiver design review, as amended in v2:
- PERSISTED and owner-only:
  - InitializeReplayStore O_EXCL-creates one 0600 file in an EXISTING 0700 directory owned by the euid, with every ancestor a real directory (no symlink);
  - OpenReplayStore never creates, changes modes or migrates;
  - both refuse a linked (nlink≠1), non-regular, wrong-mode, wrong-owner, corrupt or wrong-user_version store, and re-check the path after opening.
- PINNED policy: window at most 1h and capacity at most 1024, stored at initialization; a different policy can't reopen it (ErrReplayPolicy). There's no default.
- ATOMIC claim, in one BEGIN IMMEDIATE transaction with synchronous FULL and journal DELETE:
  - refuse a clock earlier than the persisted last_seen;
  - prune ONLY expired rows;
  - refuse if the original, entry OR nonce digest exists (three unique keys);
  - refuse at capacity WITHOUT evicting a live attempt;
  - insert, advance last_seen, commit.
  Any error or unknown commit outcome is a refusal, never success.
- Staleness is checked BEFORE the store: [entered, entered+window), with future and stale refused.
- Clock rollback holds even after pruning: the deletion commits only together with the advanced last_seen (a failed claim rolls the prune back), so rolling the clock back after a prune refuses (ErrReplayClock) instead of resurrecting an expired request.
- It's replay control only, not request, profile or identity authorization, as stated.
P3s (non-blocking):
- Every ancestor must be a non-symlink directory. On macOS /var, /tmp and /etc are symlinks, so the activation record must name a store path under /private/var/… (or another real root), or initialization refuses. The owner's install step should say so.
- Capacity is fail-closed, so 1024 live attempts within the window block intake until expiry: an intentional availability limit for same-UID callers (R4 territory). Name it in the activation record beside the admission cap.
Verdict: SOURCE APPROVE at 1f465e04, an owner primitive only: no caller, transport, ready profile, install, full 641, fork-ref or Runtime PR. R2, R3 and R4 and the receiver stay NOT_READY.
