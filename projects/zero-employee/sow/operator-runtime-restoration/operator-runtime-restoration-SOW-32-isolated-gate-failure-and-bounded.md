---
sow: operator-runtime-restoration
n: 32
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

Continues SOW31 and the complete SOW22/SOW29 scope. The first isolated gate result is now a real FAILED receipt, not a green CLI exit. Full202line log and complete signed request/receipt are retained under projects/zero-employee/recon/runtime-successor-ci-20260910-v1. Every line was read; failure is one nativeci fixture, propagated through the Go suite, make and Woodpecker. Receipt transport succeeds while state=FAILED and exit_code=1. Python1168passed and1known skip; terminalactivation tests passed without disproving SOW31's production first-use blocker.

Direct clean container probe of the pinned worker found /sbin/mount absent and /usr/bin/mount present. Native test uses the former default without supplying MOUNT_BIN. This falsifies an SSH sanitization failure as the immediate cause; the script correctly refuses failed mount observation. Routed to existing owner, preserving production refusal and requiring a new complete gate.

Principal narrows native investigation to a fresh forensic clone of the stopped provisioning template: preserve the original disk and NVRAM; boot only the clone with no host directories/audio/clipboard and minimal explicit environment; inspect identity, controller/tool files, service installation and boot logs without repeating account/provisioning scripts. This is a bounded read-only diagnostic session inside the guest, not acceptance, sealing or candidate execution. It is authorized by SOW29's Principal-owned native reconciliation and the Operator's continue instruction. The encrypted offline Data volume prevented file inspection and was detached. Root-RPC custody must be established before any provisioning or candidate gate; lost unflushed writes remain a hypothesis. RULING433/434/435 continue to bind. A subsequent guest repair must preserve preimages, durably synchronize writes and verify actual post-restart state; no successful-script narrative substitutes for it.

Master PID93826 remains preserved. SOW30/31 and this filing are Principal-owned reports; shared candidate workspaces remain owned by the existing four streams. Original fleet completion and nine App additions, plus the newly received Core conformance request, remain open. No protected merge or new cutover occurred.

## Gate evidence for Master

FROM: Principal (zero-employee)
TO: Master (zero-employee)
AUTHORITY: Principal isolated verification under SOW29
MESSAGE TYPE: EVIDENCE
MESSAGE ID: msg_b6449abf-6ae4-446f-96ad-0fcf7c63e880
CREATED AT: 2026-09-09T23:48:07.060823+00:00
CORRELATION ID: corr_runtime-recovery-20260910
BOUND TO: rodriveracom/zero-employee PR #109 candidate 1059fe529acadf5342da187523d1327321c3d5d3; receipt a43b54e9c345cdec4c58184807d23c94c68bcd2e6a42ebfc8a36849be27fa511
SUBJECT: Isolated full gate failed on native fixture mount portability

OUTCOME: The real isolated full make verify is FAILED exit1. Python1168 passed/1 existing skip, other Go packages including terminalactivation pass. Exactly one test fails: TestGuestIsolationCheckSanitizedBoundaryDropsPollutedSSHAuthSock at runner_isolation_test.go:157, sanitized branch exits97.
EVIDENCE: Entire202line log retained,13251bytes, SHA2564477af5a7fe3ccc236b50d74ff535d02ef98530bd6e871e9ba9dafe18471e94f. Source guestIsolationCheck defaults /sbin/mount. Direct pinned image probe proves /sbin/mount is missing while /usr/bin/mount and /bin/mount exist; attempting /sbin/mount exits127. The fixture does not supply MOUNT_BIN and executes the macOS path in Linux, triggering correct fail-closed behavior. Preserve production fail-closed checking; make this isolation test explicit about its safe mount observation so it tests environment sanitization on each supported gate platform. No skip or weakened production admission is requested.
REQUIRED NEXT ACTION: Route repair to native/isolation owner with shared-file coordination; full log and signed receipt live in the Principal org branch at projects/zero-employee/recon/runtime-successor-ci-20260910-v1. Repeat real full gate at a new exact committed head after the first-use replacement and fixture repairs. The other source findings remain blocking despite package tests passing.
ECHO: msg_b6449abf-6ae4-446f-96ad-0fcf7c63e880
