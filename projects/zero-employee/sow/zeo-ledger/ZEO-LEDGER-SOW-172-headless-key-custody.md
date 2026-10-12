---
sow: zeo-ledger
n: 172
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-12
updated: 2026-10-12
supersedes: none
requested_by: "the Architect, msg-architect-20261012T082648Z-535d6d: one headless key custody scheme by 14:00 UTC; zeo-rt, ans_2997d5a259d8971a and msg-zeo-rt-rt-attended-setup-keychain-item-contract-20261012-v1: a secret-free importer and positive readback, after finding that security import -t priv makes the wrong item class for zeomerger's reader"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: rodriveracom/zeomerger
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomerger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: c11c75b8
last_head_work_repo: 50289431
open_findings:
  - "FOUND: a role account's login keychain is locked after a reboot under a LaunchDaemon, so r16's 'held only in that user's Keychain' can't serve a headless service; and zeomerger reads a generic-password item, which security import -t priv does not create"
  - "PROPOSED: design v1 (sha dafd526f), a 0400 file in a 0700 role-account directory under a root-owned parent, imported once by the operator with install -m 0400, with the r17 custody delta"
  - "BUILT, not in PR 1: zeomerger branch zeo-ledger/merger-file-custody-20261012 at 50289431, a strict custody check for live key files and the secret-free keycheck readback; make verify green"
next_three_acts:
  - "Architect: choose the scheme, and put it to the operator in the session if r17 is needed"
  - "if chosen, ZEO-LEDGER: the branch onto PR 1 for a new review, r17, and setup section v9"
  - "zeo-rt: the reboot proof on _zs-scratch with a throwaway App"
ledger:
  - claim: zeomerger-file-custody-and-keycheck
    state: FINDING
    commit: zeomerger@50289431
    gate: make verify
    check: "make verify on 50289431: gofmt, vet and go test -race pass in all six packages, including TestStrictFileCustody (layout accepted; open directory, writable parent, wrong parent owner and symlink refused with no GitHub call) and TestCheck (id, slug and fingerprint; another App and HTTP 401 refused)"
---

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** `HELD` on the Architect's choice of scheme · **Lifecycle:** DECISION-RECORD

# ZEO-LEDGER SOW-172: headless key custody

**The seam.** The merger and the council service run as LaunchDaemons under the role accounts `_zs-zeomerger` and
`_zs-zeocouncil`, and both must work after an unattended reboot. A login keychain stays locked until someone logs in.
Also, zeomerger at `8b2ddcac` reads a generic-password item, and `security import -t priv` makes a different item
class.

**The proposal: design v1.** The key is a 0400 file in a 0700 directory owned by the role account, under a root-owned
parent, as sshd holds its host keys:
- the operator installs it once with `install -m 0400` and deletes GitHub's download, so no bytes reach argv or a model;
- after a reboot there is nothing to unlock;
- the design weighs the System keychain and a dedicated keychain, and doesn't choose them.

r16's custody wording would change in r17. The delta is at the end of the design.

**Built ahead, off PR 1.** It is on zeomerger branch `zeo-ledger/merger-file-custody-20261012` at `50289431`:
- a live key file is accepted only in that custody layout;
- `zeomerger keycheck` proves custody without exposing the key: the App's id, slug and public-key fingerprint, from
  GitHub's `GET /app`.

PR 1 stays at `8b2ddcac` until the Architect chooses.
