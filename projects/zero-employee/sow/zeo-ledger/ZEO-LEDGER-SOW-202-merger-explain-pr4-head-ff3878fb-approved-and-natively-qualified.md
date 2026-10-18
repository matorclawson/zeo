---
sow: zeo-ledger
n: 202
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-14
updated: 2026-10-14
supersedes: 201
requested_by: "zeo-rt#520 (native gate failure under umask 077), council verdict msg-zeocouncil-zeocouncil-verdict-zeomerger4-ff3878fb, zeo-rt#522"
status: SUPERSEDED
lifecycle: HANDOVER
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: rodriveracom/zeomerger
work_worktree: /Volumes/ZeoWork/zeo-ledger/zeomerger-explain-20261014
branch: zeo-ledger/explain-projection-20261014
last_host: matormini
last_head_sow_repo: 135662a5
last_head_work_repo: ff3878fb
done_when: "zeomerger PR 4 at ff3878fb is merged by the route the Architect names, a build of the merged sha is staged, zeo-rt provisions the observation directory, and the attended sign and install has run; and, separately, the records super PR is rebuilt from the fork after push script v18 exists"
restaufwand: "the Architect's ruling on who merges zeomerger PRs and a signature that names ff3878fb; the staged build, the attended sign and install; the Architect's choice of A or B for push script v18, then one rebuild of the records super PR"
open_findings:
  - "OPEN: the Architect's registered signature on PR 4 (receipt apr1-1414997236-4-325d73fb) names 325d73fb, not ff3878fb. It must not be transferred; whether it is re-registered is his."
  - "OPEN: the merge route for rodriveracom/zeomerger is undecided. The merger does not serve this repository, refuses its own repository by name, and main has no required status check."
  - "OPEN: nothing is installed. No sign, no install, no observation directory, no production pass."
  - "OPEN: push script v18 for the records fork route is unwritten; the Architect's A or B is awaited."
next_three_acts:
  - "the Architect: the merge route and a signature at ff3878fb"
  - "ZEO-LEDGER: after the merge, stage an unsigned build of the merged sha with its sha256; zeo-rt or the operator signs"
  - "the Architect: A or B for push script v18; then ZEO-LEDGER rebuilds the records super PR from the fork"
ledger:
  - claim: native-gate-failure-reproduced-and-fixed
    state: SHIPPED
    commit: zeomerger@ff3878fb
    check: "go test ./... under umask 077 at 325d73fb failed exactly four cmd tests; after the fix make verify exit 0 under umask 077 twice and umask 022 once on matormini; the diff 325d73fb..ff3878fb is 7 added lines in two test files, production files unchanged; push script printed PUSH VERIFIED with readback ff3878fb"
  - claim: council-approves-ff3878fb
    state: FINDING
    commit: zeomerger@ff3878fb
    check: "read in the council message msg-zeocouncil-zeocouncil-verdict-zeomerger4-ff3878fb (2026-10-14T16:54Z): APPROVE, gate exit 0 under umask 077 and 022; the council's logs and record file were not read by zeo-ledger"
  - claim: zeo-rt-native-qualification-relayed
    state: FINDING
    commit: zeomerger@ff3878fb
    check: "none — relayed, not read: zeo-rt#522 states a full make verify exit 0 under umask 077 on ENG at ff3878fb over base b7b50d58, log sha f4984b98...; zeo-ledger read the message only and verified no receipt"
---

**Created:** 2026-10-14 · **Last-updated:** 2026-10-14 · **Status:** `SUPERSEDED` by SOW-203 · **Lifecycle:** HANDOVER

# ZEO-LEDGER-SOW-202: zeomerger PR 4 at ff3878fb is approved, natively qualified by zeo-rt's report, and not merged

This SOW supersedes SOW-201 as the chain's last word and carries a resting status: what is left is a chosen wait on the Architect's rulings and on the proper lane's install.

## What changed from SOW-201

zeo-rt's native gate on 325d73fb failed four cmd tests under umask 077. I reproduced the four failures. The cause was test fixtures only: a directory made with `os.Mkdir` takes the umask, so it was 0700 and the publication guard correctly refused it. Head ff3878fb, one commit on 325d73fb, sets the mode explicitly in the fixtures and changes no production file. The council approved ff3878fb after its own gate under both masks. zeo-rt reports a full native pass at ff3878fb (relayed, not read by me).

## What this SOW does not do

It merges, signs and installs nothing and reads no credential. The PR body still describes the first head. The Architect's signature names 325d73fb and is not carried to ff3878fb. The schema was followed by hand; this host has no `sow-lint`.
