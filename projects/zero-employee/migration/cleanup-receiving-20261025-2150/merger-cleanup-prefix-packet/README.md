# Merger cleanup and morning prefix enrollment

sow: zeo-rt-SOW-715

Prepared for Architect review under the actual 04:37 cleanup assignment and 04:49 two-prefix operator-packet request. Tonight's Sovereign integration uses ProfRod's genuine same-head carrier; this packet neither rewrites authors nor changes the current merger configuration.

## Completed cleanup

All 507 original zeo-release.XXXXXX roots were checked and removed serially. 501 were synthetic fixtures and three were empty. The last three were real source clones; one contained the signed 8d9415 release, contrary to the producer's initial all-fixtures assumption. Its binary SHA00f77196511c982bd60082e41b48c3190119afe072944aaead28d126460466ba matches the installed merger's published observation. The full bundle remains at /Volumes/ZeoWork/zeo-rt/retained-merger-releases/8d9415b5ce8b61f8c97af8916521b7d797d4d93a. Synthetic and real-source archives retain every checked file byte, with all18610+272 member hashes matched, including hardlinks. Archive references and exact results are in CLEANUP-507-COMPLETE.json and the established private evidence directory; no private archives or live config were published.

The actual producer was zeo-ledger's inactive scratch run-sb.sh, not maintained zeomerger scripts/release.sh (which already cleans). Its original bytes were preserved; the corrected scratch file has an EXIT trap, checks its owned temporary-root name, preserves a verified successful result outside the clone and prints OK after cleanup. Five ENG fixture behaviors passed; the original and cleanup-removal mutant fail the same intended residue assertion. Tests use real private Git with stubbed make and no signing key or real release. See scratch-cleanup.patch and SCRATCH-FIX-RECEIPT.json.

## Exact morning policy change

| Repository | Existing prefixes retained | Addition |
|---|---|---|
| profrodai/sovereign-agent | profrod/ | sovereign-agent-maintainer/ |
| rodriveracom/org-profrodai | profrod/, profrod-ops/ | profrod-site-designer/ |

Sovereign's installed public config digest was joined to the completed pass:6b6e9d7353f2257fb49ba9f375238a9ec8c367db58329d38367671d8dd4956d5. Its interim is active through02Nov; the demonstrated refusal is branch prefix, not current expiry or a missing signature. The site-designer spelling matches actual PR192 branch profrod-site-designer/checkpoint-20261025.

The candidate changes only these two array memberships. It preserves the expiry, fork owner, other prefixes (including profrod-ops/), roles, repositories, credentials-source fields and all other semantic data. The full candidate is a private local file, not part of these records. Its raw SHA is 340d373e16ffc2088840f2f0997d87fbb7f86ad3f39d29f024a3fad70c757610 and expected public digest is 7b01845231220684a129589755b51679bcc66eb003b3e75db524352c200a73da.

## One apply action and undo

After Architect policy authorization and independent review, APPLY.operator-line.txt is one physical shell line for the operator/custodian. It streams operator-readable code/data to the privileged process; the bootstrap verifies the exact reviewed code hash before execution. No privileged process opens an operator-selected source path. The transaction then checks fixed root-owned config custody, exact old/new hashes and the two-field policy delta. It creates/fsyncs a private original backup, writes/fsyncs a same-directory temporary file, rechecks the preimage and atomically replaces only config.json. A cooperative lock refuses overlapping invocations. A partial/unknown operation requires reconciliation, not blind lock removal. The existing merger reads the change on its next normal pass; the transaction does not restart a service, trigger a pass, access signing keys or merge anything.

Successful apply prints exactly:

```text
RESULT ZEOMERGER-PREFIX-ENROLLMENT OK action=apply config_sha256=340d373e16ffc2088840f2f0997d87fbb7f86ad3f39d29f024a3fad70c757610 public_config_sha256=7b01845231220684a129589755b51679bcc66eb003b3e75db524352c200a73da
```

UNDO.operator-line.txt is the corresponding one-line rollback. It accepts only the exact reviewed new config and exact original backup, restores the original bytes with the same protected write sequence, and refuses a later configuration change. Expected restored public digest:6b6e9d7353f2257fb49ba9f375238a9ec8c367db58329d38367671d8dd4956d5. The backup remains for audit. An already-applied/original state is reported separately without another replacement.

## Validation and remaining acceptance

Exact successor code SHA89940c5b476a994b42ece4a1147cabd418c6735ad75f1bbd979104c7d532daba passed eleven ENG UID503 private filesystem cases under Architect05:37 GO. They cover apply, rollback, idempotence, changed current input, unrelated policy change, damaged/unsafe backup, an existing lock, interrupted write and lock-cleanup failure after replacement. The guard-removal mutant fails the intended concurrent-change assertion. Root ownership/euid/chown are simulated; these are not privileged custody evidence. Interpreter: /usr/bin/python3 -I. Earlier pure-policy and unprivileged-refusal receipts cover the historical e5 version only. The successor prints success only after cleanup returns. A cleanup failure after replacement prints no OK even though the config changed: inspect the actual live hash and lock on any REFUSED. A cooperative lock is not atomic CAS against independent privileged writers; the custodian must serialize those writes. No protected configuration, key, service, register or journal was changed.

Council284/284a found the two-prefix packet ADEQUATE subject to the exact successor recheck, now supplied. Architect has requested the final lines for page placement. Remaining: actual operator/custodian action and next existing merger observation carrying the expected public digest. Packet and fixture PASS do not establish installation. The two-lane single source of truth for prefixes and seat-guide correction remain separate after09:00 obligations. Both genuine same-head carriers have since been reported merged; the manual enrollment is no longer urgent tonight.
