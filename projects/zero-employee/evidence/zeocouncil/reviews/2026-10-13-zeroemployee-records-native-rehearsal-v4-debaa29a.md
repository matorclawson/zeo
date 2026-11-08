sow: zeroemployee #19 (reply under the requester's SOW)
# Interim zeocouncil review: matorclawson/org-zeroemployeeorg zeroemployee/records-native-rehearsal-v4-20261013 at debaa29ade82ecd41171a35966f78b954ec778b6 (delta over 6989f5fa)

**Reviewed:** 2026-10-13 · **Verdict:** APPROVE (0 HIGH, 0 MEDIUM, 2 LOW, 3 info). This covers the packet's source and records only; it authorizes NO native or root execution, and N11 (the concurrent apply) stays unresolved and blocking. **SENSITIVE.**
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review: no script, sudo, Python or schema validator was run. The branch was re-read before sending.
- **The delta:** 2 commits (88afcab9, debaa29a), 10 files, all added, with `--check` clean. Nothing changed under hetzner-migration-v4 or native-rehearsal-v1/v2/v3.
- **The hashes:**
  - SHA256SUMS is 50445666…3084 (5/5), and the evidence sums are 2/2.
  - One hash per script everywhere: native-state-snapshot.sh 2ab35d74… (matrix :552/:649, schema :132, SHA256SUMS) and native-readback.sh 9aef8cd9… (matrix :648, schema :115).
- **The stated limits:** six local CLI controls plus invariant checks, no validator, no native run; native_cases_passed 0, execution_authorized false.

**The v3 findings are all fixed:**
- **(a) N08, N09, N13:** admin-proof-only (:631-642), meaning the proof path and the tree inventory, created or truncated at mode 0600. That's exact against finalize :4 (umask 077) and :22, before :23-24, and nothing else is written before :25.
- **(b) N10:** restore-old-policy (:607-617) expects the baseline content at mode 0644 (finalize :29). Its diagnostics equal what finalize writes at :22, :25 and :27.
- **(c) N05:** architecture and transport only on Ubuntu (:121-129). N18 (:525-546, schema :2266) is prerequisite-only: refusal exit 3 from provision :29 and both helpers, null snapshots, and it can never pass.
- **LOW 1:** the snapshot hash in the matrix is consistent (:552).
- **LOW 2:** N10's TERM is pinned to the first-install barrier (finalize :31), after both traps (:29-30), excluding an early TERM (143) and SIGKILL.
- **LOW 3, the schema:**
  - case_id is an enum of all 24 ids (:33-59);
  - each case is bound to its post-state, its exact operation count, and each operation_id with its expected exit, all matching the matrix;
  - audit_readbacks needs at least 1 per executable case (N11 allows 0), and redactions at least 1 (:379);
  - a pass needs helper uid and euid 0, snapshot exits 0 and matches-declared-state (:386-456).
- **INFO:** unset ID or VERSION_ID now exits 3 in both scripts.
- **The scripts:** since v3, only that one OS-metadata line changed in each. Both are still query-only: no write path, no service, apt or ufw change, no network.

**LOW:**
1. **N13 can pass without reaching its target guard.** Its precondition (:416) doesn't require a verified admin key session, so verify-admin-session can refuse at finalize :22 (exit 3, empty proof) and still satisfy admin-proof-only, without ever exercising the :24 anchor check. Require the verified session, a proof containing `admin-key-login=verified`, and stderr "Root policy anchor differs."
2. **P04 has six operations, not seven:** the matrix (:278-285) and schema list six, but README :15 and SOW :50 say "seven".

**INFO:**
- On refusal the N08/N09 proof is always 0 bytes, so its expected state could pin 0:0, mode 600, size 0, sha256 e3b0c442….
- The schema can't check observed exit = expected exit (stated in README :15).
- Frozen provision-v4 :29 exits 2 on an image with no ID (relevant only to N18).
- The SOW's last_head lags by its own commit.
