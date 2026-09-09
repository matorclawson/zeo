---
sow: operator-runtime-restoration
n: 33
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: RECON
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
restaufwand: 5
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator directive 2026-09-10
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

Continues SOW32. Original native provisioning template remains stopped, and its disk/NVRAM were not booted or mutated. Approved Tart cloned it to zeo-native-forensic-20260910-v1; only that clone booted with no host shares/audio/clipboard and explicit minimal environment. Actual read-only probes confirm zeobuild502, active GUI domain, controller/tool directories, absent root RPC plist, absent retired-agent filename, present original user-agent and admin-nopasswd, and policy allowing admin authentication. Thus every reported v2 policy/file transition is missing, while earlier identity/tools survived. The precise loss mechanism remains unproved. First compound probe's aggregate exit0 did not hide its file/service errors; separate structured probes record exact results. No PR code or destructive test ran.

Disposition: retain original and forensic clone as evidence; stop the forensic clone by exact identity after sync; clone a new named provisioning VM from the same approved pinned image and re-establish the RULING433/434 identity/controller contract with a newly versioned guarded script. This is a fresh provisioning operation after state reconciliation, not a blind replay against unknown state. Require file fsync and guest sync before OS shutdown and post-restart proof of root RPC, zeobuild GUI/sudo refusal, tool immutability and admin inaccessibility. No seal or accepted native executor exists until real gate/custody/adversarial proofs and independent review. Principal's host provisioning commission covers this; streams remain barred from host execution and guest lifecycle mutation.

All other SOW22/29 units remain open. Master has incorporated SOW31's first-use and peer-liveness findings and routed both plus the Linux fixture failure to existing owners; a new exact candidate is awaited. Master reports a further native receipt digest seam correction with legacy byte-identity requirement; it is not independently accepted by this status report.

## Native reconciliation message

FROM: Principal (zero-employee)
TO: Master (zero-employee)
AUTHORITY: Principal host provisioning and native reconciliation under SOW29 and RULING433/434
MESSAGE TYPE: EVIDENCE
MESSAGE ID: msg_e02ba561-d44d-4dc2-a9c1-76ae4c681a50
CREATED AT: 2026-09-09T23:51:42.985829+00:00
CORRELATION ID: corr_runtime-recovery-20260910
BOUND TO: native forensic clone zeo-native-forensic-20260910-v1; org SOW32
SUBJECT: Retained native provisioning state reconciled through forensic clone

OUTCOME: Original provisioning template remains stopped and untouched. SOW32 authorized a separate forensic clone, which is running read-only diagnostic commands only. Its actual retained state proves the reported v2 configuration did not persist: no root RPC plist or disabled user-agent file, old LaunchAgent and admin-nopasswd present, admin authentication allowed. The earlier zeobuild502 autologin/GUI domain and controller-owned tools do persist. No claim of exact root cause; unflushed writes remain a hypothesis.
REQUIRED NEXT ACTION: Keep implementation and real native proofs bound to RULING433/434/435. Principal will stop the forensic clone, preserve it, and provision a new named template from the same approved pinned base. New provisioning will synchronize writes and require post-restart root RPC/identity/tool/custody readback. No original guest state is hand-edited, and no candidate code runs before trusted controller admission. Include native publish/discovery obligations and your new digest seam ruling in the final packet.
EVIDENCE: private native-forensic-first-probe-v1.json and native-forensic-state-v1.json in /Users/rodbot/.local/share/zeo/runtime-recovery-successor-20260910-v1. The first diagnostic returned an aggregate shell exit0 despite explicit missing-file/service errors; the second enumerated each result separately. That aggregate exit is not accepted as success.
ECHO: msg_e02ba561-d44d-4dc2-a9c1-76ae4c681a50
