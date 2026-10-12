---
sow: zeo-ledger
n: 173
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-12
updated: 2026-10-12
supersedes: none
requested_by: "the Architect, msg-architect-20261012T104113Z-a1e60e: zeomerger PR 1 at 46f623db is the operator's hand merge, on zeocouncil's approval (ans_7a1612e93c32b97b) and the Architect's delegate review; build the bootstrap release from that head with its hash recorded; send setup section v9 with the install and config"
status: SUPERSEDED
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: rodriveracom/zeomerger
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomerger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 5d6c43c5
last_head_work_repo: 46f623db
open_findings:
  - "APPROVED by two voices: zeomerger PR 1 at 46f623db, zeocouncil's interim review and the Architect's delegate review; the operator's one hand merge in Part 2; no further push to PR 1"
  - "BUILT, reproducible: the bootstrap zeomerger from 46f623db, CGO_ENABLED=0 go build -trimpath with go1.27.0 darwin/arm64, built twice byte-identical, sha256 6e7709a2a2e2413528c80b0ce63cce8ad24a894c4b24615a69627a70ff651704, vcs.revision 46f623db and vcs.modified false, staged at /Users/Shared/zeomerger-bootstrap-46f623db with SHA256SUMS"
  - "BLOCKING, the Architect's decision: architect_user_id must not be matorclawson (261499607), or every interim seat PR is refused as the Architect's own work while the delegation stands; either the Architect's own account id, or a one-line change allowing 0 with a fresh review of PR 1"
  - "DEFERRED to a follow-up PR after go-live, on both reviews: one fixed wiped read buffer, a clean absolute key_path, a base64 fingerprint, wiping the decoded key, tests for owner mismatch, a symlinked directory and a group-writable parent, and refreshed wording; macOS ACLs checked by an ls -le readback in the custody procedure"
  - "READ: merger_user_id 341177313 (mator-merger[bot]); repo ids zeocore 1337139177, zeocreator 1357757063, pomar 1382567082, sovereign-agent 1219569035, org-zeroemployeeorg 1271719396; the 13 other rodriveracom repositories are private and read at install"
next_three_acts:
  - "Architect: decide architect_user_id, and review r17"
  - "ZEO-LEDGER: setup section v10 with r17, PR 1 at 46f623db, the install, the config and keycheck"
  - "zeo-rt and zeocouncil: the register path, mator-approver's ids, and the remaining repository ids at install"
ledger:
  - claim: zeomerger-bootstrap-build-reproducible
    state: FINDING
    commit: zeomerger@46f623db
    check: "two CGO_ENABLED=0 go build -trimpath runs from a clean worktree at 46f623db give the same sha256 6e7709a2; go version -m shows vcs.revision 46f623db and vcs.modified false; the binary prints its usage and exits 2 with no arguments"
---

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** `SUPERSEDED-BY ZEO-LEDGER-SOW-177-council-review-dispositions-and-r18-corrected.md`: the architect_user_id decision was made, option (b), 0 allowed, ans_5dca13fb4a7344c5, carried by PR 1 at 82b964a2 · **Lifecycle:** DECISION-RECORD

# ZEO-LEDGER SOW-173: zeomerger PR 1 approved, and the bootstrap build

**The approval.** zeomerger PR 1 at `46f623db` is approved by two voices, zeocouncil and the Architect as its delegate,
and is the operator's one hand merge. Their low findings go into a follow-up PR after go-live.

**The bootstrap build.** It is built from a clean checkout of `46f623db`, twice, and both builds are byte-identical:
sha256 `6e7709a2…1704`. It is staged for the install at `/Users/Shared/zeomerger-bootstrap-46f623db/`.

**The blocking decision.** `architect_user_id` can't be `matorclawson`, which every seat commits as during the
interim. The Architect chooses between two options:
- its own account id;
- a one-line change allowing 0, with a fresh review of PR 1.
