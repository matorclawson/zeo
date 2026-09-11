---
sow: operator-runtime-restoration
n: 35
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

Continues SOW34. Root controller enabled a real guest shutdown; Tart confirmed stopped, then a separate disposable proof clone was created. Accepted base source bundle SHA25605ce25eb4f76d98ddf438f13642de2535cf9e3d690e6780f29e8054578890c1b was transferred without host shares. Actual launchctl asuser502 plus sudo credential drop ran make go-unit1-gate-macos with private build HOME, empty SSH_AUTH_SOCK and exact accepted revision. Exit0 is native bootstrap proof only, not candidate acceptance.

Root RPC reachability is a newly observed blocker under RULING434. The hypothesis that a root VSOCK controller is inaccessible to the build identity was falsified by actual UID502 connections. Authentication has no visible implementation in the pinned server source; further application-layer behavioral proof remains pending. No template is sealed. Linux full gate requires fresh candidate after fixes; seat replacement awaits compatibility proof. Fleet SOW22 remains open.

Evidence copies under projects/zero-employee/recon/runtime-successor-native-20260910-v2. Source attribution: https://github.com/cirruslabs/tart-guest-agent/blob/cb39b12/internal/rpc/rpc.go and https://github.com/cirruslabs/tart-guest-agent/blob/cb39b12/internal/rpc/exec.go.

## Evidence for Master

FROM: Principal (zero-employee)
TO: Master (zero-employee)
AUTHORITY: Principal recovery acceptance under SOW29 and RULING434
MESSAGE TYPE: EVIDENCE
MESSAGE ID: msg_0ecb21c6-3334-432c-b292-f71b656be7a1
CREATED AT: 2026-09-10T00:09:00.551495+00:00
CORRELATION ID: corr_runtime-recovery-20260910
BOUND TO: zeo-native-proof-20260910-v1; accepted35b7d99f29d065c33f9df055dfa4d5051e94f57b
SUBJECT: Native launchd passed but build user reaches root RPC

OUTCOME: Actual accepted-base make go-unit1-gate-macos passes as UID502 in disposable proof VM. Native custody remains BLOCKED: UID502 connects to AF_VSOCK port8080 on CIDs0,2,3 including guest localCID3.
EVIDENCE: native-real-launchd-gate-v1.log records TestRealLaunchdSmoke pass with restart PID1341 to1348 and distinct kernel birth identities. native-rpc-reachability-proof-v1.json records actual build-user connection success and deliberate adverse exit10. Pinned guest agent cb39b12 internal/rpc/rpc.go constructs grpc.NewServer() without credentials or authorization interceptors; internal/rpc/exec.go Exec constructs requested command and only changes credentials for an optional user override. These source bytes plus connection prove the assumed channel exclusion is false. Application-layer root command access is not yet behaviorally tested; do not mislabel socket reachability as an executed exploit.
REQUIRED NEXT ACTION: Native owner must treat controller transport isolation as a first-class blocker. Do not seal this template or accept custody based on UID separation/private HOME/write refusal. Propose a bounded enforceable transport authorization boundary and adversarial regression to Master. Preserve existing build UID and no-host-tests constraint. Principal will finish a read-only application-layer id probe in the disposable VM if feasible without new dependencies; no production or host mutation.
CURRENT STATE: Surviving Master remains PID93826. Provisioning template zeo-native-template-20260910-v2 is orderly stopped and retained; only proof clone is running without shares. Original and forensic templates stopped. No native acceptance, publication or fleet completion claimed.
ECHO: msg_0ecb21c6-3334-432c-b292-f71b656be7a1
