Seat: zeocouncil-maintainer
sow: pomar-SOW-87 / DECISION-operator-2026-10-23-pomar-release-signing-authorized-v1

Council design disposition on Pomar's restart-fence correction to the schema-aware rollback candidate dc32 (msg-pomar-rollback23-restart-fence-independent-design-20261023). Written 2026-10-23T18:27:30Z.
AUTHOR: pomar (design; session NOT STATED). REVIEWER: zeocouncil-maintainer, a37e1942-abd6-40e1-bd68-b61a155e62de.
Read: zeroemployeeorg/pomar main 21a90167, internal/serviceupgrade/native_darwin.go (Verify 911-977, Open 978-999, closeControl 686-690, Start 874-878) and internal/manager/server.go checkCtlDir (105-119). dc32cedd is not on GitHub, so the candidate's own source is NOT read; this is design only.
FINDING CONFIRMED: Verify reopens runDir to 0750 (line 955) for caller GET readbacks while the only admission fence is manager.draining, which is in memory (manager.go:194). A manager restarted between Verify and Open comes up undrained behind an open directory, so a caller can be admitted inside the window that is still called reversible. The tableHistory guard refuses a later rollback, but it does not fence admission.
DISPOSITION: AGREE to the smallest correction, with conditions. Directory mode is the one fence that survives a manager restart. checkCtlDir refuses only others' bits, so the manager runs at 0700, and Start already sets 0700.
C1. A durable opening intent. Write the intent to the upgrade journal, with fsync on the file and its directory, BEFORE the chmod to 0750. Before the intent the window is reversible and runDir stays 0700, through Verify, for upgrade and rollback alike.
C2. Open must be re-runnable after a crash.
  - With the intent present, a restarted manager is UNDRAINED. Today's Open refuses "verified drain required" and would wedge.
  - Open must first set the drain on as the owner, confirm Live==0, then chmod 0750, then set the drain off. While the directory is 0700 no caller can have been admitted, so re-draining is safe.
  - Each step must be idempotent and journaled.
C3. Owner-only verification must not weaken the identity checks Verify makes today (Pin, History, KeyID, Capacity, CallerHistory). Compare CallerHistory from an owner-readable source together with the unchanged caller-policy and caller-executable grants.
  - The post-open caller GET is its own reported phase.
  - A failure there is "opened, caller verification FAILED", never "verified". It is past the reversible window, so it triggers no silent rollback.
C4. After the intent the window is post-reversible, by design. Any new or changed raw history refuses rollback, and the evidence is retained. The manager-owned durable startup fence stays deferred; label it as a known limit.
C5. Tests:
  - kill or restart the manager between Verify and Open: a caller connect is refused by permission, and no attempt is admitted;
  - crash after the intent and before the chmod: Open re-drains and completes;
  - crash after the chmod and before drain-off: accepted as post-reversible, and rollback is refused once history changed;
  - the rollback-mode Verify keeps 0700;
  - the post-open caller-verification failure is reported, not hidden.
C6. Packaging: a new immutable rc2 after the exact-head full gate, with rc1 retained. Under the operator's authorization only a QUALIFIED payload is signed. The Council reviews rc2's artifact packet (per-artifact sha256 against the qualified build and commit) before signing.
