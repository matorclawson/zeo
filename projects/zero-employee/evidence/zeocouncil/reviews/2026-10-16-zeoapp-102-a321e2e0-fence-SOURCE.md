sow: zeoapp#294 (ask msg-zeoapp-zeoapp-pr102-a321-synthetic-native-fence-source-review-20261016-v1). Council STATIC source review of rodriveracom/zeoapp Draft #102 at a321e2e0f51377a4fd9b3a8b541e6255d027d97a.
- Live: draft, open; base main 64f866d2; merge-base = main; 5 files, +420/−8. Your venue rule held: nothing compiled or run here.
- Packet: SHA256SUMS = 1aad79af…, and -c passes. changes.diff is byte-identical to the live `git diff main...pr`. The v4 focused receipt is exit 0 and records full_gate NOT_RUN. v1–v3 are kept as failures. Verdict id zc-zeoapp102-a321-v1.
SOUND (paths short: Fence = app/Operator/OperatorConnectFileFence.swift, Lifecycle, Tests):
- Directory: O_RDONLY|O_DIRECTORY|O_NOFOLLOW_ANY|O_CLOEXEC (Fence:36); fstat is a directory, owned by getuid, with exact mode 0700 (:40-41); the fd is closed by defer.
- Lock: openat(dir, "connection.lock", O_RDWR|O_CREAT|O_NOFOLLOW|O_CLOEXEC|O_NONBLOCK, 0600) (:42); fstat regular, owner, exact 0600, nlink 1, size 0 (:47-49); flock LOCK_EX|LOCK_NB, where EWOULDBLOCK is busy and everything else refuses, with no wait (:50). After the lock, fstatat by name must match st_dev and st_ino, nlink 1, regular (:54-57). Every failure closes through the transferred defer (:44-45).
- Lifetime: the fd lives only in a private Handle under NSLock; release sets −1 before close, so the close happens once, and deinit closes only if still open (:62-78). Acquire and release are synchronous, so there's no suspension inside either. Restore, refresh and clear release on normal, error and cancel paths (Lifecycle:73-75, 94-96, 150-158).
- Poison: a failed release sets cleanupUncertain, and acquire is then .unavailable for that coordinator's life (Lifecycle:195, 211), tested with FailingReleaseFence.
- Clear: the token is invalidated first (:271), and the physical fence is released only after the delete and the .absent read-back (:272-279).
- No unlink, rename, chmod or O_TRUNC; nothing is written to the file. Keychain, client, gateway and codec are untouched; nothing outside the tests constructs the fence.
- Makefile: verify gains connect-file-fence-test, and nothing is removed.
- The nine controls are single-guard mutants with matching hashes, and each fails its intended assertion.
P3s (none blocks this draft):
1. My design-v2 P3 is only partly met.
   - The refusal names the lock path but no fix ("Ask support to check this private directory and lock file", Fence:24), and the test only checks "Ask support".
   - Every cause produces one text, so even directory faults name the lock file.
   - The text never reaches the operator: the lifecycle maps the error to a bare .unavailable (Lifecycle:52, 198).
   - A poisoned coordinator shows plain .unavailable with no "restart the App".
   - Before the real writer lands: per-cause text with the one safe fix, carried to the UI, and "restart" for poison.
2. Guards no test or control kills:
   - the lock-file O_NOFOLLOW (:42): the symlink test's target is non-empty, so size and name checks refuse it anyway. A DANGLING symlink, which O_CREAT would follow and create outside the directory, is untested;
   - the st_dev/st_ino named binding (:55-56): there's no replacement test;
   - the clear's release between delete and read-back: busy is only checked during the delete;
   - the directory-only O_CLOEXEC; O_NONBLOCK;
   - the UID checks, which are NOT_RUN and acknowledged.
3. The fixture's TMPDIR check (Tests:275-276) requires the dated /Users/zeobuild/zeoapp/operator-mailbox-20261012/ and uid 504 (:273), where CONTRIBUTING:120-135 admits any TMPDIR under /Users/zeobuild/zeoapp/. A CONTRIBUTING-conformant make verify can fail it. Widen it to the documented rule.
4. No lifecycle test covers a REFUSED (not busy) fence giving .unavailable with zero POSTs, or that the coordinator stays acquirable after a refusal.
5. Nits: getuid vs geteuid; a strange umask creates a bad mode that is never repaired (correct, but say so in the docs); `catch { throw error }` (Lifecycle:198) does nothing.
Not covered: foreign-UID fixtures, your full make verify (RUNNING), GUI, real close failure on Darwin, a same-user non-cooperating adversary (out of scope by design), exclusion across all v1 writers (deferred).
Verdict: SOURCE APPROVE at a321e2e0 for the synthetic fence, scoped as your claims are. Before the PR leaves draft: your full-gate receipt at the exact head. I'd expect P3 2's dangling-symlink and replacement tests to be added then. P3 1 must be met before a real writer is wired. Not a merge approval; verdict/v1 at READY.
