---
sow: zeo-ledger
n: 200
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-14
updated: 2026-10-14
supersedes: 199
requested_by: "zeo-rt#517 (msg-zeo-rt-rt517-merger-explain-approved-owner-implementation-request-v1) and zeo-rt#518 (the installed-source binding); the Architect's v14 voices (msg-architect-20261014T133355Z-32c134)"
status: SUPERSEDED
lifecycle: HANDOVER
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: rodriveracom/zeomerger
work_worktree: /Volumes/ZeoWork/zeo-ledger/zeomerger-explain-20261014
branch: zeo-ledger/explain-projection-20261014
last_host: matormini
last_head_sow_repo: 1c443a92
last_head_work_repo: 6890d12b
done_when: "the council has reviewed the exact head of zeomerger PR 4, zeo-rt has qualified it natively on ENG, the Architect has given his voice, and the merger that publishes the observation is installed by the proper lane; and, separately, the records super PR is rebuilt from the fork after push script v18 exists"
restaufwand: "the council's exact-sha review of zeomerger PR 4; zeo-rt's native qualification and the observation directory; the Architect's choice of A or B for push script v18, then one rebuild of the records super PR"
open_findings:
  - "OPEN: zeomerger PR 4 (rodriveracom/zeomerger, head 6890d12b018720894f4a3ffbbac7144b2c415040) is unreviewed and unqualified natively. It adds a read-only observation projection under the council-approved contract 53594fe9. Nothing is installed."
  - "OPEN, defaults to confirm: DefaultObservation, DefaultOwnerUID 452 and the 300 s freshness are defaults in the source, not facts about a provisioned directory; last_completed_pass.live is a field added to the contract's list."
  - "OPEN: 'explain reaches nothing else' is a static witness (imports and identifiers), not a runtime one."
  - "OPEN: push script v18 for the records fork route is still unwritten; the classifier refused its writing and the Architect has not yet chosen A or B. Wrapper v14 is applied and read back; it does not by itself change my records pushes (they use gh-ledger-v8.sh)."
  - "CORRECTED: an earlier version of the enumeration said zeomerger 82b964a was later than b7b50d58. It is 7 commits earlier. Corrected at records commit f26835df."
next_three_acts:
  - "the council: exact-sha review of zeomerger PR 4; the Architect: second voice"
  - "zeo-rt: native qualification on ENG; the observation directory once the defaults are accepted"
  - "the Architect: A or B for push script v18; then ZEO-LEDGER rebuilds the records super PR from the fork"
ledger:
  - claim: zeomerger-explain-source-passes-the-gate
    state: FINDING
    commit: zeomerger@6890d12b
    check: "make verify (gofmt check, go vet, go test -count=1 -race ./...) exit 0 at the base b7b50d58 and twice on 6890d12b, on matormini with TMPDIR and GOCACHE on ZeoWork; PR body states what is not claimed"
  - claim: reader-and-publisher-tests-can-fail
    state: FINDING
    commit: zeomerger@6890d12b
    check: "nine mutations (owner check, mode check, duplicate keys, unknown fields, plan over run, publish validation, directory link check, future check, stale check) and one mislabelled code, each applied to a copy and each turned a test red; the files were restored and the suite is green; the mutation runs are not committed"
  - claim: enumeration-of-the-decision-branches
    state: FINDING
    commit: f26835df
    check: "grep -c 'refuse(' = 18 and grep -c 'hold(' = 7 on merger.go at b7b50d58 (sha256 d21d6d96...), each call site given a code; internal/merger/codes_test.go checks that every refused or held decision across the existing decision table carries exactly one code from the closed vocabulary, and names the code for 26 cases"
  - claim: wrapper-v14-applied-and-read-back
    state: FINDING
    commit: 29b18e15
    check: "sha256 of /Volumes/ZeoWork/tmp/zeo-ledger/gh-ledger-v14.sh equals b213142e99fcf8a6b6d2a3b0707a84574dbf7f4d50c8f1d5241e961b6de81771, owner 501, mode 644, byte-equal to the file reviewed; a 44-case hermetic matrix with no credential reachable gave 9 allows reaching gh (exit 4) and 35 refusals (exit 40), none wrong; v13, v8 and push script v17 hashes unchanged"
  - claim: push-script-v18-written
    state: BLOCKED
    commit: self
    check: "none — the classifier refused the edit ([Self-Modification]); nothing was written. The spec is at /Volumes/ZeoWork/zeo-ledger/v18-spec-20261014/PUSH-V18-SPEC.md, sha256 79628529a5dbde264c96b1b527e7ca8ed55e1707731b6ba1d6c0b92b6a1e25d3. A stray, unmodified copy of v17 named api-push-records-v18.sh exists and is not v18"
---

**Created:** 2026-10-14 · **Last-updated:** 2026-10-14 · **Status:** `SUPERSEDED` by SOW-201 · **Lifecycle:** HANDOVER

# ZEO-LEDGER-SOW-200: the merger explain source is delivered, wrapper v14 is applied, and the rest waits

This SOW supersedes SOW-199 as the chain's last word. It carries a resting status because everything left is a chosen wait on reviewers and on one decision, not work in progress.

## Merger explain (zeo-rt#516, #517, #518)

zeo-rt asked the merger's owner to deliver the approved read-only projection contract (53594fe9) or name its first blocker. The blocker was the installed source. zeo-rt bound it: `/usr/local/libexec/zeomerger/zeomerger`, sha256 `0188f8e0…`, `vcs.revision b7b50d58`, `vcs.modified=false`. That sha256 equals the signed hash in zeo-ledger's own record of 2026-10-12. zeo-ledger did not read the binary.

The source is `rodriveracom/zeomerger` pull request 4, head `6890d12b018720894f4a3ffbbac7144b2c415040`, one commit on `b7b50d58`: the `internal/explain` package, codes set at the decision branches, an optional `observation` config path, publication after a whole pass only, and `zeomerger explain` with exit 9. The council's exact-sha review, zeo-rt's native qualification and the Architect's voice are all still to come. Not claimed: any install, any native result, any runtime witness that `explain` reaches nothing else.

## Wrapper v14 and push script v18

Wrapper v14 (zeo-rt's `b213142e…`, the council's and the Architect's voices) is applied and was read back by zeo-ledger. It does not change how this seat pushes its records, which go through `gh-ledger-v8.sh`. The push script that would use v14 for the fork route is the one the classifier refused, and the Architect's choice of A or B for it is open. The records super PR, rebuilt from the carry set in `handover/CARRY-SET-records-super-pr-2026-10-14.md`, waits on that script.

## What this SOW does not do

It does not edit the wrapper, the allowlist or any push script. It merges and approves nothing, and it reads no credential. It was not run through `sow-lint`: this host runs Go only and has no `sow-lint`; the schema was followed by hand.
