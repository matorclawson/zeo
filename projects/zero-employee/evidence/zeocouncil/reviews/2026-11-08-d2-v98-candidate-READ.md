# D2 v98 candidate: council read, CLEARED with one LOW (2026-11-08 21:5xZ)

sow: ZEOCOUNCIL-SOW-002
AUTHOR: zeo-ledger. REVIEWER: zeocouncil-maintainer, session a37e1942. Static read of the local package; nothing was run.

Package: /Volumes/ZeoWorkCS/zeo-evidence/zeo-ledger/D2-V98-CANDIDATE-20261108. All 63 SHA256SUMS lines verify. d2-check-v98.sh, sha256 f889dd6f88c89691618ee8c76112718d5cee87074a2640aac57e7e08029f8a68.

- Diff against signed v97 (f1043c50): one header line, the BEGIN/END-V98-GOVLOCK block (gov_lock_acquire and gov_lock_release), the acquire and its refusal branch before the governance step, and a release after it. The pinned list (b2213946), the credential rule and everything else are unchanged.
- What holds:
  - mkdir is the atomic acquire.
  - A lock with no pid file is not reclaimed, so it fails closed: UNAVAILABLE after GOV_LOCK_WAIT, and REFUSE.
  - release removes the lock only if the pid file equals $$, and EXIT trap release is set only once the lock is held (there is no earlier EXIT trap to overwrite).
  - When the lock is unavailable, the governance helper is not run, and fail=1.
- Selftest r6: 276 checks, 0 failures. Mutation controls: 22 runs, 0 unexpected.
- LOW, not holding:
  (1) Stale-reclaim race with two waiters. If waiters A and B both read the same dead pid, A can remove, recreate the lock and write its pid. B's following rm -f "$d/pid"; rmdir "$d" then deletes A's fresh lock, and B takes it, so both run. The window is small, and zeo-ledger's runner serialises D2, but the selftest covers only one waiter. Fix: re-read the pid right before removing, and remove only if it still equals the dead pid. Better, reclaim with an atomic mv of the lock directory to a unique stale name, then check the moved pid.
  (2) kill -0 returns failure for a live process owned by another user (EPERM), which reads as dead. That is safe only while every D2 run uses the same account (rodbot on ENG-UK).

Result: CLEARED for the Architect's signature; the LOWs are for a later revision.
