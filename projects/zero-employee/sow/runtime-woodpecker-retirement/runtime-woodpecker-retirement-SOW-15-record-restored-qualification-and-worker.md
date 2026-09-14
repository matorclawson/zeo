---
sow: runtime-woodpecker-retirement
n: 15
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: RECON
created: "2026-09-14"
updated: "2026-09-14"
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Elders issue703 comment5666229249
---

Step1 is now complete at its bounded sources. Pipeline12 rejected the actually changed invalid SOW13 at507e047b, published failure from restricted App4796237 in ci/zeo/org, and direct older-success replay refused after that terminal failure. Restoration42c8083f4b0ea42257884ce343317909166239e5 then received its own independent pipeline13 full governance and corpus-gate pass, Runtime receipt and restricted-App success. Its request is687012a03a8248262c139da5fc5468b7ee1bfd6367a6768f62b2455a24e91737 and receipt digest sha256:4a9088c6022caf0df74aff29ea70d435ed9fffd5af45abd6cf974fec908623af. Original negative evidence remains unchanged. A mistyped full restoration SHA was refused as ci.head_changed before the correct Git-reported SHA was used. No receipt was inferred from the previous positive source.

Step2 implementation is in the existing Runtime worktree, not deployed: zeo ci worker install, serve and reconcile, with an independently installed policy and host-owned transport gate. Admission starts paused, holds the existing external-storage flock, records durable ownership before enabling, checks expected volume UUIDs/capacity, repository filter, concurrency/resource settings, actual service executable, complete unit/environment fingerprints, firewall and authenticated transport. The host owns both SSH legs and the proxy; process death closes its listener. Persistent ownership prevents automatic retry after a crash; explicit reconciliation requires provider and guest quiescence before release. Ordinary external local CI also refuses an interrupted worker's durable claim.

Boot-specific edges are part of the design: Lima's changing localhost port is consumed only as a bounded integer from the admitted volume's metadata; immutable SSH configuration and pinned host keys still own authentication. NoHostAuthenticationForLocalhost is explicitly disabled. Private OpenSSH control sockets provide supported ownership handles for retiring orphaned tunnels rather than guessing PIDs. Failure to reconcile those handles blocks admission. Production services and the existing canary transport have not yet been changed.

Initial isolated focused localci and CLI tests passed. The first full gate against an uncommitted overlay correctly failed cipolicymirror's source-identity check: that integration test requires vcs.modified=false, while an overlay necessarily marks the source dirty. No test or provenance guard was weakened. A clean isolated candidate commit ad456e7 was then used for a second full run, whose mirror case passed; that run is still being observed. Subsequent control-socket recovery changes require final qualification of the latest source before commit and host use. All full logs and versioned overlays are retained privately under woodpecker-retirement-20260914-v1. A passing older overlay does not qualify newer source.

The policy input and pinned SSH host keys have been prepared privately; manual verification of the strict worker SSH path succeeded. No new admission binary has been executed on the host. Next is final isolated verification, supported signed qualification/publication, installation of the canary startup service, and actual enabled interruption plus missing-prerequisite tests. Then follow the elders' order for unavailable/ambiguous/duplicate delivery and trusted-policy/credential negatives. Protected cutover remains gated; inference and general cleanup remain parked. This finding records intermediate work, not a consolidated acceptance return or a request for another Operator decision.
