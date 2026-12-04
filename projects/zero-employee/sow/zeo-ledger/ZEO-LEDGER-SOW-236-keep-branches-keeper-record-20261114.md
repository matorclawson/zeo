---
sow: zeo-ledger
n: 236
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-11-14
updated: 2026-11-14
supersedes: 235
requested_by: "the Architect, branch rule relayed from the operator (plan and keep only, no seat deletes, every delete is his hash-pinned line cleared by both readers); the Architect asked for this record before his delete line"
status: HELD
lifecycle: HANDOVER
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: Mac-mini
last_head_sow_repo: 997730d329ebc1fe9c575bc0389016cece0d55cf
last_head_work_repo: 997730d329ebc1fe9c575bc0389016cece0d55cf
done_when: "the Architect gives the operator his hash-pinned delete line for the folded fork branches, both readers have cleared it, the operator has run it, and the keeper branches and bundles named here still read back equal to the hashes in this record"
restaufwand: "one delete line from the Architect, one operator run, and a read-back of the five keeper branches afterwards; the org-zeroemployeeorg fork (1.9 GB, 416 branches) is prepared by the Architect himself and is not in this record"
open_findings:
  - "org-zeroemployeeorg on matorclawson was stopped on the Architect's order; he prepares it from a shared bare repo; nothing was pushed to it by me. My branches zeo-ledger/integrate-20261019-1500 to 1506 and the new carrier branches 1507 to 1521 are heads of open or closed pull requests and must stay until he says otherwise."
  - "zeocontracts has one open PR (10, head zeo-ledger/zeoapp-organisation-ae84e864-20261110); it is a KEEP row in the plan, which I corrected to the Architect after the first plan listed it wrongly."
  - "Four forks have nothing to keep (zeomerger, tools-zeroemployeeorg, profrodai-resources, art-zeroemployeeorg); their PLAN.tsv rows list only branches already inside their default branch, for his delete line to pin."
next_three_acts:
  - "wait for the Architect's delete line and both readers; run nothing that deletes"
  - "after the operator runs it, read the five keeper branches back from GitHub and compare the tips with the table below"
  - "report any keeper that no longer matches to the Architect before anything else"
ledger:
  - claim: keeper-branch-art-ducktyperai
    state: SHIPPED
    commit: "art-ducktyperai@0ceafa99784d3266fa4f1b41daf0f3b316c62f23"
    check: "gh api repos/matorclawson/art-ducktyperai/git/ref/heads/zeo-ledger/keep-20261113 returned object.sha 0ceafa99784d3266fa4f1b41daf0f3b316c62f23 on 2026-11-14; shasum -a 256 -c SHA256SUMS in /Volumes/ZeoWorkCS/zeo-evidence/zeo-ledger/keep-branches-20261113/art-ducktyperai printed OK for all four files"
  - claim: keeper-branch-zeocontracts
    state: SHIPPED
    commit: "zeocontracts@134b4774f2c3937fad0af3717c9ae97e3c05ddd0"
    check: "gh api repos/matorclawson/zeocontracts/git/ref/heads/zeo-ledger/keep-20261114 returned object.sha 134b4774f2c3937fad0af3717c9ae97e3c05ddd0 on 2026-11-14; shasum -c SHA256SUMS in the zeocontracts folder printed OK for all four files"
  - claim: keeper-branch-tools-zeoledger
    state: SHIPPED
    commit: "tools-zeoledger@d7c127b6dda588436bd8c29f50538a57dc08cd18"
    check: "gh api repos/matorclawson/tools-zeoledger/git/ref/heads/zeo-ledger/keep-20261114 returned object.sha d7c127b6dda588436bd8c29f50538a57dc08cd18 on 2026-11-14; shasum -c SHA256SUMS in the tools-zeoledger folder printed OK for all four files"
  - claim: keeper-branch-art-rasahq
    state: SHIPPED
    commit: "art-rasahq@2743df1c61948e1f13cd7dd1519646a3f2d5f872"
    check: "gh api repos/matorclawson/art-rasahq/git/ref/heads/zeo-ledger/keep-20261114 returned object.sha 2743df1c61948e1f13cd7dd1519646a3f2d5f872 on 2026-11-14; shasum -c SHA256SUMS in the art-rasahq folder printed OK for all four files"
  - claim: keeper-branch-art-profrodai
    state: SHIPPED
    commit: "art-profrodai@ab65334523e473c92a765187d29e6171dceb6e6a"
    check: "gh api repos/matorclawson/art-profrodai/git/ref/heads/zeo-ledger/keep-20261114 returned object.sha ab65334523e473c92a765187d29e6171dceb6e6a on 2026-11-14; shasum -c SHA256SUMS in the art-profrodai folder printed OK for all four files"
  - claim: four-forks-with-nothing-to-keep
    state: FINDING
    commit: "none - command run"
    check: "keep.out of zeomerger, tools-zeroemployeeorg, profrodai-resources and art-zeroemployeeorg each ends with 'nothing to fold'; shasum -c SHA256SUMS printed OK for the two files in each folder; PLAN.tsv has 3, 8, 13 and 22 rows"
---

# ZEO-LEDGER-SOW-236: keep-branches keeper record, 14 Nov 2026

Supersedes SOW-235 as the seat's latest checkpoint for this subject only; SOW-235 is the 5 Nov git-access checkpoint and is not otherwise changed. Observed facts are labelled apart from what I was told. I read no text of the records I carry; I compare bytes with pins.

## The rule this record serves

**Peer-reported, relayed by the Architect, citing the operator:** the seat plans and keeps; no seat deletes a branch; every delete is the Architect's hash-pinned line, cleared by both readers and run by the operator. Before that line, the keepers it must not touch are named here with every sha and bundle hash.

## Keeper table (observed, 14 Nov 2026)

Each fork's keeper branch is a single branch that folds that fork's unmerged tips; each has an offline bundle and a list file in the evidence folder `/Volumes/ZeoWorkCS/zeo-evidence/zeo-ledger/keep-branches-20261113/<fork>/`.

| Fork (matorclawson) | Keeper branch | Keeper tip | Bundle sha256 | PLAN.tsv rows |
|---|---|---|---|---|
| art-ducktyperai | zeo-ledger/keep-20261113 | 0ceafa99784d3266fa4f1b41daf0f3b316c62f23 | cb272ba9bdfbd80da1e8f81fcf012f074e6fe98f9b46ebcc69277b76a3c60d35 | 6 |
| zeocontracts | zeo-ledger/keep-20261114 | 134b4774f2c3937fad0af3717c9ae97e3c05ddd0 | 1239528c61204d6e8d13350e24ad1a09add823c8916e367a7f11e627046252e5 | 7 |
| tools-zeoledger | zeo-ledger/keep-20261114 | d7c127b6dda588436bd8c29f50538a57dc08cd18 | 3ed9ab578cd669fa2840d02bed3904140da99e2f734e508598a50293572924f0 | 4 |
| art-rasahq | zeo-ledger/keep-20261114 | 2743df1c61948e1f13cd7dd1519646a3f2d5f872 | 0c054bc3a4e61f3e6bfe1971ee30efb571490ac33f52d9ee22ce4e9d80934354 | 9 |
| art-profrodai | zeo-ledger/keep-20261114 | ab65334523e473c92a765187d29e6171dceb6e6a | 23c605650386f28db8e56352bb0e0701a8481b29b770fc1a8e5a66cc9c90e864 | 6 |

Plan file hashes (sha256 of PLAN.tsv, for the Architect's pins): art-ducktyperai 64d3cf2c7df811d0b4b2e32d811f2c2c7db2c587b5d3b0a51f9eeae6c2ce10c9; zeocontracts 58b12b5f1e3884defbe5efb0836c6e7d6211e517ce242a52227b75dcb9260a2d; tools-zeoledger 57ddc4177d4fb82b1c5dc2d286ab1cbe731880b625179016f24232fba15d144a; art-rasahq 7037531876dbf6e9294263006fafe6a3a001eeec5546cb288995d30666392b3b; art-profrodai fa5d0d5d392f6e7ab552536485de736a6fdeae32d23e9ac69569b9514906d7c6.

Forks with nothing to keep (observed): zeomerger (3 plan rows), tools-zeroemployeeorg (8), profrodai-resources (13), art-zeroemployeeorg (22).

## Work table

| Work item | Stage | Evidence | Remaining action | Owner |
|---|---|---|---|---|
| Five keeper branches and bundles | Done, read back 14 Nov | ledger claims 1 to 5 | read back again after the delete line runs | me |
| Four forks with nothing to keep | Plan only | ledger claim 6 | the Architect pins their rows in his line | Architect |
| org-zeroemployeeorg fork (416 branches) | Stopped by order, not touched | open findings | the Architect prepares it from a shared bare repo | Architect |
| Delete line | Not written | none | Architect writes, both readers clear, operator runs | Architect, operator |

## Continuation

**Blocked:** on the Architect's delete line. **Not mine to do:** any delete, move or force push. No timer and no wake is registered; the mailbox hook wakes this session for new mail. Last full report to the Architect before this record: 23:12Z on 13 Nov; later reports went in the carry and merger messages of 14 Nov.
