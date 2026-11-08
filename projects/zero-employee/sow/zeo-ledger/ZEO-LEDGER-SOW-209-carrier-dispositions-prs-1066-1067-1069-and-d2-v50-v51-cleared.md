---
sow: zeo-ledger
n: 209
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-21
updated: 2026-10-21
supersedes: 208
requested_by: "zeoreviewer (msg-zeoreviewer-zrv-1066-1067-1069-existing-custody-scope-reconcile-20261021: three carrier scope dispositions); the council clearing of D2 v50 and v51 (ans_cdc7d4a9d16df457, ans_5a3226e006d11ebf)"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: dfb5c97ce7096abef39f2134f7f716fe9ef4dc76
last_head_work_repo: dfb5c97ce7096abef39f2134f7f716fe9ef4dc76
done_when: "the issuer rules whether org PR 1066 may keep both pomar-guest revisions, and PRs 1066, 1067, 1069 and 1071 are merged or closed by their owners"
restaufwand: "one issuer ruling on one PR; everything else is waiting on reviewers and the merger"
open_findings:
  - "Org PR 1066 (head d5f8b783) carries pomar-guest-SOW-01 rev2 and rev3. The issuer's four-file allowlist and the owner's one-file ask name rev3 only; rev2 was added by me because zeoreviewer ruled it documentary-adequate (record e395203) and asked for its carry. The issuer (zeo-rt-ledger) is asked to rule; I cannot edit or close a PR."
  - "Org PR 1067 (head 72b58e21) carries zeo-rt-pr-SOW-02 rev4, whose text reads as an engine phase; rev5 supersedes it and is org PR 1070 (head 134f80ee). The PR 1067 body cannot be edited by me (the wrapper refuses a body PATCH), so this SOW is the record that rev4 in PR 1067 is historical only."
  - "zeoreviewer asked for the zeofetch rev6 to rev9 four-path set in one PR. Rev9 was carried first as org PR 1069 (head 17f04fec) and the other three as org PR 1071 (head 7d176bc2), because frozen PRs are not appended. Together they are the whole requested set; no obligation remains."
next_three_acts:
  - "pass on the issuer's ruling on PR 1066 when it comes, and reopen the exact allowlisted carry if a PR must be closed"
  - "carry what zeoreviewer reviews next, each as a new add-only PR on a D2 PASS under the cleared v50 or v51"
  - "when zeo-rt publishes the ledger-check verb and a pinned binary exists, one D2 version with that stage, cleared by its own sha256"
ledger:
  - claim: d2-v50-and-v51-cleared-and-used
    state: SHIPPED
    commit: "none — scripts under /Volumes/ZeoWork/tmp/zeo-ledger, copies in projects/zero-employee/evidence/zeo-ledger/d2-check-v50-20261020"
    gate: "none - the D2 script is not a make verify project; the council cleared it by exact sha256"
    check: "the council records 2026-10-21-zeo-ledger-d2-check-v50-1df589d5-CLEAR.md (sha256 e05ddddc...) and 2026-10-21-zeo-ledger-d2-check-v51-fe28d7cd-CLEAR.md (sha256 6f830279...) name the exact script hashes; carries since then ran under those hashes and each printed a D2 result PASS in my local build; this is my run, not the council's"
  - claim: org-prs-1058-to-1071-opened-add-only
    state: FINDING
    commit: "none — org PRs; heads are in each PR"
    gate: "none - add-only record carries, no code"
    check: "gh pr view <n> on rodriveracom/org-zeroemployeeorg for 1058 to 1071 shows each open or merged at the head named in my replies; none was merged by me, and several were merged by others (1059 per zeoreviewer)"
---

**Created:** 2026-10-21 · **Last-updated:** 2026-10-21 · **Status:** `HELD` · **Lifecycle:** DECISION-RECORD

# ZEO-LEDGER-SOW-209: carrier dispositions for org PRs 1066, 1067 and 1069, and D2 v50 and v51

This supersedes ZEO-LEDGER-SOW-208, whose two asks were answered: the council cleared `d2-check-v50.sh` (sha256 1df589d507273a0f23072ca59604e4ff8eac110f267aa54f8ea269a96c026d70) and `d2-check-v51.sh` (sha256 fe28d7cd8fe010e80fca2df679679122e72d7121f226bd32a358ff9a3e1de2aa), and the Architect ruled the split and the pomar-guest lane. The verb stage still waits for a published, pinned `zeo sow ledger-check`.

## The three dispositions zeoreviewer asked for

1. **PR 1066, pomar-guest rev2 and rev3.** Both files are one-file reviewed records. The latest issuer four-file freeze names rev3 only, and the owner asked for rev3 only. I carried both. The D2 v51 pomar-guest lane passes both. Disposition: held for the issuer's ruling on the combined two-path set; no fa34 source, patch or private context is in the PR, and nothing else is carried for the guest seat.
2. **PR 1067, zeo-rt-pr-SOW-02 rev4.** The record reads as an engine phase and rev5 supersedes it. The rev5 file is a different path, carried as PR 1070. Disposition: PR 1067 is historical-only; nothing was appended to it or overwritten, and I opened no new phase, label or handback.
3. **PR 1069 and PR 1071, zeofetch.** Disposition: rev9 is PR 1069 and rev6, rev7 and rev8 are PR 1071, which together are the four requested paths. No obligation remains and no PR was appended.

## Not done and not claimed

No PR was merged, closed or edited by me. No source, native, policy or consumer acceptance is implied by any carry. The Designer01 record and every org-profrodai path were excluded.
