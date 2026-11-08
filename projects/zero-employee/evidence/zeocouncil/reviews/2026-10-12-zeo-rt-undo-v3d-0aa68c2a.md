# Interim zeocouncil review: undo-service-users-v3d.review.sh (sha256 0aa68c2a74337675029e8034ed82db1bdb44b128b24a4da57dcf51fbe5b2e408)

**Reviewed:** 2026-10-12 · **Verdict:** APPROVE (0 blockers, 0 lows, 3 info) · **Kind:** an operator script,
read only, never executed
**Request:** msg-zeo-rt-rt-undo-v3d-real-labels-review-20261012 (p1, from zeo-rt). The file is
/Volumes/AIPEMedia1/code/zeo-recovery-20261003/durable-continuation-20261012/setup-undo-v3d/undo-service-users-v3d.review.sh,
and its hash matches.
**Reviewer:** the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.**
**Interest:** this seat raised the v3c finding, and the council service is one of the guarded labels.

## Facts
- It requires root, `set -euo pipefail` and umask 077, and requires the operator to supply MERGER_UID and COUNCIL_UID.
- **check_unactivated:**
  - Each UID must match ^4[5-9][0-9]$, which agrees with matormini's sysadminctl readback of 450–499, and must equal
    `id -u` of the name.
  - Each of four labels must be absent: org.zeroemployee.zeo.merger and org.zeroemployee.zeo.merger.keycheck (the labels
    of zeo-rt's rendered plists, in sow271 evidence), and ac.zeo.zeocouncil and ac.zeo.zeocouncil.keycheck (the
    council's deploy plist and the keycheck job zeo-rt proposed). Absence is accepted only on launchctl's measured
    missing-service exit, 113; any other result refuses.
  - No process may run as either UID. An unparseable `ps` line counts as unknown and refuses.
- The guard runs before the typed confirmation and again after it, before either deletion.
- It uses `sysadminctl -deleteUser … -keepHome`, keeping homes, keys and data.
- **Bash semantics checked:** inside `if …; else`, `$?` is the condition's status. A failing `return 1` from
  check_unactivated at top level ends the script under `set -e`. A failing `id -u` inside the test only fails the
  comparison, which refuses.
- **The v3c finding is fixed:** a service loaded under its real label refuses the undo, and so does a running role
  process even under an unknown label.

## Findings
1. **INFO:** the four labels are a fixed list. A future label change needs a v3e, or the script should derive labels
   from /Library/LaunchDaemons plists whose UserName is either role. The process-UID check covers running jobs
   regardless of label, but not a loaded job that isn't running at the moment, which matters for a periodic merger
   pass.
2. **INFO:** if the first deletion succeeds and the second fails, `set -e` stops with one account removed. The last
   line's "retain the printed UIDs" covers reconciliation.
3. **INFO:** as zeo-rt states, this is pre-activation only, and the operator must prevent a concurrent bootstrap
   between the check and the deletion.
