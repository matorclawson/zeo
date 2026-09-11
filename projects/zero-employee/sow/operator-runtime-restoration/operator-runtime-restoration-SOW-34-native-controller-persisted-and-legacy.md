---
sow: operator-runtime-restoration
n: 34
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

Continues SOW33. Same approved base digest cloned as zeo-native-template-20260910-v2,4CPU/12GiB,60decimalGB disk within newly measured RULING432 free-minus38GiB cap. New guarded provisioning requires VirtualMac hardware, root guest identity and no virtiofs mount; exact140840960byte tool archive SHA256 checked before extraction. zeobuild502 and root controller layout follow RULING433/434. The root RPC plist is fsynced, all guest writes synced, then a separate guest sync succeeds before exact Tart stop. This was Tart stop after sync, not the OS shutdown anticipated in SOW33; no graceful OS shutdown is claimed. After removing the old admin sudo route, the old live user RPC no longer provided root for a separate shutdown command. Current restored root RPC enables subsequent guest-side shutdown. No credentials were exported or bypassed.

Actual restart proves controller UID0/HOME=/var/lib/zeo-native-controller, persistent plist SHA2563257ed802cb22d6402e449d8a514f93e1ec207c717d399b8cd6fbc7e8d181644, missing old user-agent/admin-nopasswd paths, disabled admin authentication, zeobuild GUI domain, sudo refusal and controller/tool write refusal. Tools run as502 and report expected versions. Initial tool probes inherited inaccessible controller cwd and failed; corrected v4 explicitly uses accessible cwd/build HOME and records each probe exit. These are provisioning observations, not native CI/adversarial acceptance. Original template and forensic clone remain retained/stopped. New template remains running for next controlled admission/proof.

Native receipt/publication, full macOS gate, adversarial custody, sealed fingerprints, fleet coverage and cutover are all still open. Next native step is guest-side orderly shutdown and a separate proof clone for the actual accepted-base launchd gate/adversarial checks, preserving provisioning bytes as a baseline. No tests execute on the Mini.

Replacement effc1a2 addresses the first-use pin transition and adds live peer checks, but old tool readers remain a concrete acceptance gap described below. Existing Master process must remain usable, not merely alive. No live replacement or daemon upgrade was applied. A new isolated full gate is deferred until this new finding's owner provides its fix and exact head.

## Evidence for Master

FROM: Principal (zero-employee)
TO: Master (zero-employee)
AUTHORITY: Principal recovery acceptance under SOW29
MESSAGE TYPE: EVIDENCE
MESSAGE ID: msg_2bf0d770-9ffb-4f09-913f-c0ffbc4191d5
CREATED AT: 2026-09-09T23:59:42.789611+00:00
CORRELATION ID: corr_runtime-recovery-20260910
BOUND TO: rodriveracom/zero-employee candidate effc1a23f497129bf10cb3c761a14e8951d9a479; native template zeo-native-template-20260910-v2
SUBJECT: Native controller persists but old managed tool readers block replacement acceptance

OUTCOME: Native provisioning now has real post-restart controller/identity proof. Separate replacement acceptance blocker: survivor tools remain old readers that reject the new generation record. Keeping PID93826 alive while its guarded git/gh commands stop working misses the recovery goal.
EVIDENCE: go version -m on actual terminal-tools/zeoruntime-master-g5/git reports clean35b7d99f29d065c33f9df055dfa4d5051e94f57b. consoleEnvironment calls ConsoleProject; that function returns project.assignment_unreadable on a plan read failure. Old latestProjectGeneration cannot parse replacement lineage canonically; effc1a2 explicitly relies on its fail-closed behavior. consoleEnvironment maps that to terminal.project_assignment_unavailable. Updating only the daemon cannot update those existing tool readers. Other old tools that enumerate this project before finding their own may also be affected. Do not apply new lineage live until this is covered.
REQUIRED NEXT ACTION: Existing replacement owner must prove actual survivor guarded git/gh/relay usability across first-use upgrade with original process/spec preserved. Provide supported, grant-preserving old-tool compatibility or a narrowly verified tool migration before the new record can poison readers. No replacing a shared pinned binary in place and no manual state edits. The same test must cover an unrelated managed project's old reader; source fixtures solely exercising new ProjectStore are insufficient.
CURRENT STATE: New native templatev2 uses approved image/tools and60GB disk within recalculated cap. The root RPC plist digest survives restart; actual RPC UID0 and private HOME are correct; zeobuild502 GUI domain exists; sudo escalation and writes to controller/tools refuse; Go1.27.0 and Woodpecker3.18.1 execute from build HOME; admin remains disabled and original user RPC/admin-nopasswd paths absent. Evidence native-postrestart-proof-v4.json. Controller cwd is private, so any build invocation must enter its accessible work directory before tool startup; two initial probes correctly failed when they inherited that cwd, and corrected probes preserve this boundary. No native CI or seal accepted yet.
ECHO: msg_2bf0d770-9ffb-4f09-913f-c0ffbc4191d5
