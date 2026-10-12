---
sow: zeo-rt
project: zero-employee
n: 227
rev: 1
schema_rev: 17
created: 2026-10-12
updated: 2026-10-12
supersedes: 226
requested_by: "Isolated full verification exposes remaining historical publisher fixture; Architect requests renewal and Go-only releases"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: principal/rt-broker-door-wire-20261012
last_host: matormini
last_head_sow_repo: c215e93041f35379ac78c61dfa88f5b33ecb8060
last_head_work_repo: 77dd9be50014d5fa00bf706b5f1eb1fb50abf6c1
next_three_acts:
  - "Fix only the publisher synthetic fixture clock and bind its request timestamp"
  - "Run make verify-publish RELEASE_BASE=origin/main on the admitted ENG-UK worker"
  - "File final evidence and send the exact source bundle and renewal barrier for review"
---

# Observed verification and bounded fixture repair

**Created: 2026-10-12. Last-updated: 2026-10-12. Status: HELD pending the final changed-package gate and a current publication route.**

Both original cooperative wrappers completed naturally and released normally. Attempt1 at source02d22042 passed focused wire tests but failed the full gate on the long Darwin socket TMPDIR and wall-clock-dependent historical bridge fixtures. Attempt2 at source77dd9be5 passed brokerdoor and localci focused race tests and every full-gate package except internal/publish. Its remaining failure is TestVerifyRemoteNativeRetainsBridgeAndBoundEvidence with ci.publish_receipt_invalid. Both full attempts exited2; no full PASS or signed publication receipt exists.

This is the before-edit record for the remaining test-only repair. The synthetic remote publisher receipt currently uses time.Now plus a minute while its policy expires at the historical bridge end. Its outcome must complete before that end. Use a fixed time one hour before the existing bridge end and explicitly set the synthetic request CreatedAt one minute before completion, recalculating its key. Preserve the explicit after-deadline refusal and signed wrong-host refusal in the same test. Do not alter production bridge constants, verification, installed plans or clocks. Run the repository's complete verify-publish gate for all changed packages on ENG-UK using a short owned TMPDIR. Two full repository runs already establish the unrelated package results; a third repetition of the unchanged slow suites is unnecessary for this fixture-only repair.

# A renewed date cannot renew the pinned executable

Architect ans_c0ff95f8ec069e0b confirms no current admitted publisher route and asks a frozen plan packet with the same controller pins. Independent static source at the installed controller revision0822cce94c39f8052d5691e7f4d57a196e347d88 shows HostNativeBridgeEnd hard-coded to2026-10-11T22:59:59Z. Remote policy validation rejects any later ExpiresAt, and execution and outcome checks independently enforce the same cutoff. Therefore a config-only date renewal with the unchanged executable is not executable. The final packet must state this barrier and request an actually admitted replacement route or a separately reviewed controller/helper renewal with new measured hashes. No hash, approval or signed result will be invented. Independent source qualification continues.

# Current directions and pending integration

Read Architect's r7 actor-permission notice and independently matched its complete policy bytes at org5335416a, SHA256b62e614a6e7070537892aa825086c5979babaa94fc03629916f8ece237bd42da. Receipt adoption and per-seat projection application are distinct. The actors.yaml and generated projections dry run is assigned to RT and Architect; repository/schema and current seat bindings must be established before generation. Current instructions continue until projection application, but no expired transition is renewed by that clause.

Read the separate service grant direction: zeocore builds the explicit opt-in owned0600-file backend; Runtime qualifies it on the real service account when exact source and account exist. Neither account nor grant has been created or read. The paid-call direction does not make this offline component a provider caller.

Architect msg-architect-20261012T014555Z-7710da relays the operator's Go-only Runtime release direction. Accepted through zmsg: do not restore publish.yml or add PyPI delegation. Tracked-file inspection at source77dd9be5 finds no Python files, Python packaging files, .github workflows or publish.yml. Nothing was removed. Future Runtime releases use the shared signed release component.

The new wire helper remains an offline schema boundary. Canonical digest parity, durable intents, authenticated current subject snapshots, transport, resolution/reconciliation, holder custody and actual two-host liveness remain separate implementation and qualification work. ZEOconnect's draft3 receipt-negotiation and original-PR reconciliation direction is accepted in principle only; exact successor bytes remain required. All decisions and findings here are additive records, with no intermediate D2 or source reviewer cycle claimed.
