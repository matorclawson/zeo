---
sow: runtime-woodpecker-retirement
n: 2
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: RECON
created: "2026-09-14"
updated: "2026-09-14"
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator and elders issue703 comment5661049394
---

Latest governing disposition is issue703 comment5661049394, explicitly authorizing bounded discovery followed by first deployment when only CLI is found. User confirms deployment belongs locally on matormini. Inference remains parked.

PR122 exact head6ceb2389f2d823947300061ffa8dccbc3c3c5f06 was qualified by existing signed receipt46cd6b22d4312753901a40f4bef48bbedeb936f0f5807c4cc983e3aa3e5492e9 against basec77a44a220deb242d8146c6ac3c7f8360a712d24. Supported ci local publish verified and published App4796237 ci/zeo/runtime success at08:19:54Z. With independent approval and existing native check, normal protected merge succeeded08:21:24Z asbbed09f36c8d8a7c9c4311792959bc8e8e6f8e33. Provider readbacks retained. No bypass, rule change or Actions rerun. Historical native Actions checks still participated, so this is not an Actions-disabled acceptance merge. Runtime session branch rebased cleanly to merged main; no Runtime source edits yet.

Bounded local host/configuration and existing CI-owned zeoci guest inspection found only CLI artifacts, no server/agent deployment. Stopped historical containers were not started. The inspection guest was stopped again09:35:26BST. Existing production services and native proof VM preserved.

Provisioned private encrypted APFS sparsebundle on parent /Volumes/AIPEMedia1 UUID8A5FA18C-96EE-3D0E-85CB-26CEF0389E85. Maximum128GiB plus20-percent parent floor fit observed free space. Image mount /Volumes/ZeoCI20260914 UUID0CACC66A-796E-415E-9DA4-96EABE85136E has ownership enabled; /Volumes/ZeoCI20260914/runtime-ci is UID501 mode0700. Bootstrap instrument accepted actual mount, refused wrong UUID and actually detached image without fallback creation, and accepted remount. This remains bootstrap proof, not integrated Runtime workload admission. No candidate workload admitted. Secret values excluded from records.

New Colima wp-control in that private volume has1CPU,2GiB RAM,8GiB root+8GiB data, no host mounts or SSH-agent. Official Woodpecker3.18.1 release custody pinned. Linux server runs under systemd UID501,512MiB memory and75-percent CPU caps, closed registration and private persistent state/secrets. Initial unit failed217/USER because home suffix .guest was incorrectly treated as username; corrected unit uses verified UID501 and preserves original journal. Actual controlled restart succeeded, health200, anonymous user401. No agent enrollment, OAuth login, pipeline, host reboot recovery or acceptance claimed.

Actual external prerequisites: Tailscale Funnel disabled; route request returned authenticated enable URL https://login.tailscale.com/f/funnel?node=nE185K2BNX11CNTRL . Proposed public URL https://mac-mini.tail29b7b0.ts.net:8443 is not yet externally qualified. GitHub OAuth2 client ID/secret also absent; supported application needs that homepage and /authorize callback. No browser tool/provider registration authority available. Do not fabricate DB users or reuse restricted publisher App keys. Operator grant required for these exact authentication steps; directory names/routing chosen by Principal. Existing lack of repo-admin permission remains later cutover prerequisite, not source implementation blocker.

Full non-secret review and raw evidence: projects/zero-employee/recon/woodpecker-local-bootstrap-20260914-v1/review-v1.md and manifest-v1.json. Private state root /Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1 contains secret files and must never be copied wholesale. COLIMA_HOME /Volumes/ZeoCI20260914/runtime-ci/colima, profile wp-control; owned image must not be detached while VM running.

Next: integrated UUID/private-root/scratch/recovery/concurrency admission and guarded startup; supported OAuth/webhook enrollment, distinct isolated Linux agent, actual event to server to exact-source receipt to restricted publisher, failure/stale/unavailable refusals. Then native and release/receiving parity, protected freeze/cutover, remaining billed scope and seven actual UTC days. All100 acceptance cases remain NOT_RUN. This is a resting FINDING for bootstrapped infrastructure with named auth prerequisites, not completion of Increment1 or the commission.
