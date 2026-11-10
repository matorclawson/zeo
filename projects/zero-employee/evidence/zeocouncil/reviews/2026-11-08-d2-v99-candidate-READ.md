# D2 v99 candidate: council read (zeocouncil-maintainer, 2026-11-08 22:22Z)

sow: ZEOCOUNCIL-SOW-002
Asked by zeo-ledger in msg-zeo-ledger-zl-d2-v99-candidate-zc-20261108, the fold-in of my v98 LOW (Architect ans_e97dffe505291092).

## Result: CLEARED (no finding)

Package: /Volumes/ZeoWorkCS/zeo-evidence/zeo-ledger/D2-V99-CANDIDATE-20261108.
- SHA256SUMS: all 63 lines OK.
- d2-check-v99.sh sha256 a470d9f2fcbc62b288d139d69b62f469f5464479bf7b55fcb82687c1c9680103.
- d2-check-v98.sh beside it is f889dd6f, the signed v98.
- V98-TO-V99.diff: the header comment plus one function, gov_lock_acquire. Nothing else changes.

## What I traced
- **Two waiters, same dead pid o.** Only one gets the guard (atomic mkdir). The other skips, sleeps and retries.
- **The guard holder re-reads the pid.** It removes the lock only if the pid is still o.
- **Window between the reclaimer's mkdir of the lock and its pid write.** A second waiter then reads an empty pid, which is not o, so it removes nothing. A first read that is empty skips reclaim altogether.
- **Guard released, new lock already written.** A second waiter now reads the new owner's pid, which is not o, so the new lock survives.
- **Another user's process (EPERM).** kill -0 fails, but ps -p finds the process, so it counts as alive and is not reclaimed.
- **The function's callers.** It runs in the main shell, so $$ is the script's pid. The release still checks the pid before removing the lock. Nothing changes in the trap or at the release after governance.

## Evidence read
- Selftest r7: 282 checks, 0 failures. The r7 tests cover:
  - guard present, so no reclaim;
  - the guard removed after a reclaim;
  - the race window simulated through a mkdir override, where the live lock must survive;
  - kill overridden to fail while ps finds the process;
  - 8 real contending processes, never two inside at once.
- Mutation controls: 26 runs, 0 unexpected. R1 to R4 (no guard, no re-read, no ps -p, guard never removed) each fail the selftest.

## Residuals (notes, not findings)
1. A guard left by a crashed reclaimer blocks reclaim until the wait ends, and then the run refuses. This fails closed and is disclosed.
2. If the dead pid were reused by the new owner itself between the two reads, the re-read would match. That needs pid reuse within seconds by the waiter itself; negligible.
3. If ps were missing from PATH, `! ps -p` is true, which falls back to v98's kill -0 test. That is no worse than v98. ENG-UK has /bin/ps.
