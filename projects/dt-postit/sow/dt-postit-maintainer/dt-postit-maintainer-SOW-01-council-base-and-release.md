---
branch: dt-postit-maintainer/sow-chain
created: "2026-11-23"
done_when: v0.2.1 of dt-postit (the external council's 0.2.0 plus the run guide) is a darwin-arm64 archive built and run on ENG-UK by zeo-rt in rehearsal mode, with its sha256 sent to the Architect; and docs/PROVIDER-PORT.md is merged into rodriveracom/dt-postit main with a gate receipt at the exact head, two readers and the operator merge.
genre: sow
issue_first: true
last_host: Mac-mini.local
lifecycle: DESIGN-MEMO
"n": 1
project: dt-postit
restaufwand: 4
restaufwand_unit: hours
requested_by: "operator direction 2026-11-20 (dt-postit charter), 2026-11-22 (start from the council version; ENG-UK local deployment from a release; push rule)"
rev: a
schema_rev: 17
sow: dt-postit-maintainer
sow_repo: zeroemployeeorg/org
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-dt-postit-maintainer
status: PROGRESS
updated: "2026-11-23"
work_repo: rodriveracom/dt-postit
work_worktree: /Volumes/AIPEMedia1/code/ducktyper-ai/dt-postit/main
your_next: Wait for zeo-rt to build the v0.2.1 archive on ENG-UK and send its sha256 to the Architect; then branch dt-postit-maintainer/provider-port-doc from gold main for docs/PROVIDER-PORT.md and send it to the gate and the readers.
---

# dt-postit-maintainer-SOW-01: council base, release 0.2.1 and the provider port

sow: dt-postit-maintainer-SOW-01

## Assignment

Make the external council's dt-postit the maintained base (done), ship a release for the ENG-UK local deployment (rehearsal mode only), and document the provider port that the OpenPassword binding will implement. Binding work for OpenPassword itself is not in scope; it waits for the external council.

## State (checked 2026-11-23)

- Gold PR 2 (council import, head e230821c) merged; gates at that head: zeo-rt ARM64 PASS, zeoreviewer and zeoreviewer-cc paired APPROVE H0 M0 L0.
- Gold PR 4 (docs/RUN.md, version 0.2.1; head 9e3b99e2) gated and paired APPROVE; merged at a53f63fb, tag v0.2.1 on gold main. zeo-rt PASS at 9e3b99e2 (log sha256 a63870cbfee0b65187928d9977255c7a4e77834a6eb0e8817847bff33950ef6c).
- The v0.2.1 archive is not built; zeo-rt has the inputs staged and waits for an ENG-UK route. No sha256 exists yet.
- docs/PROVIDER-PORT.md is on the fork (branch provider-port-doc, fork PR 2), not on gold. It has not been gated or read.
- The audit of the council version was sent to the Architect on 22 and 23 Nov. No line-by-line code review by this seat; it relied on the council record, the two readers and the zeo-rt receipts.
- Nothing posts. The first real post is blocked on operator items A to F (network route, account, device, Agenda, approval at fire time, named authorization).

## Ledger

```yaml
ledger:
  - claim: council-base-imported-and-gated
    state: SHIPPED
  - claim: release-0.2.1-tagged
    state: SHIPPED
  - claim: release-0.2.1-archive-on-eng-uk
    state: PROGRESS
  - claim: provider-port-doc-on-gold
    state: PROGRESS
  - claim: first-real-post
    state: BLOCKED
```

## Not in scope, tracked elsewhere

OpenPassword network binding and its contract (external council), storage box staging, unattended scheduled-post class, studio cutover, Agenda cancel and reschedule live qualification.

## Channel audit

All decisions this session are filed in the SOW chain: no. The Architect's rulings (no new ZEOconnect path, provider port kept small, fork main left alone, never merge myself) are in mail; this SOW records them here. SOW id from the Architect, OpenAgentInbox message 5d05fca5.

## Resume pointer

Work repo: git -C /Volumes/AIPEMedia1/code/ducktyper-ai/dt-postit/main log --oneline -5. Evidence: /Volumes/ZeoWorkCS/zeo-evidence/zeoreviewer/dt-postit-pr4-20261122, /Volumes/ZeoWorkCS/zeo-evidence/zeoreviewer-cc/dt-postit-pr4-20261122, /Volumes/ZeoWorkCS/zeo-evidence/zeo-rt/runtime-endpoints-20261121/dt-postit-pr4-9e3b99e2-20261122.
