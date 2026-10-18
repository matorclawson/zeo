---
sow: zeo-ledger
n: 185
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-12
updated: 2026-10-12
supersedes: 184
requested_by: "the Architect, ans_a73f2337a23bdd14: the Recorder key in file custody under a new role account _zs-zeorecorder, as for zeomerger; key_path and the strict check ported as a PR to zeocouncil; the account script from zeo-rt; the operator's acts in one list"
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: rodriveracom/zeorecorder
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeorecorder-keyfile
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: d8e3a2b5
last_head_work_repo: fd270598
open_findings:
  - "RULED by the Architect: the zeo-recorder App key lives in a 0400 file owned by _zs-zeorecorder, in its 0700 home under the root-owned /private/var/db/zeo-service-users, the custody the operator chose for zeomerger"
  - "OPEN for the council: zeorecorder PR 11, https://github.com/rodriveracom/zeorecorder/pull/11 , head fd270598, the key read from /private/var/db/zeo-service-users/_zs-zeorecorder/zeo-recorder.pem with zeomerger's strict custody check ported, failing closed with no Keychain fallback; and PR 10, import-push, head c5a16444"
  - "ASKED of zeo-rt: the account script with _zs-zeorecorder as a third account, and its undo"
  - "REVISED Step 1, because with file custody only _zs-zeorecorder can mint and only sudo runs as it: part A (step1a-sync-and-bundle-v2.sh, sha256 0a7a452a), run by ZEO-LEDGER as rodbot, syncs, verifies and writes the twelve staged trees as git bundles in a 0700 folder with a read-only ACL for _zs-zeorecorder; part B (step1b-push-as-recorder-v2.sh, sha256 b6f7fe99), run once by the operator with sudo -u _zs-zeorecorder -H, clones the bundles into that account's home, checks every head and tree against part A, and runs import-push. step1-orgmem-push-v1.sh is superseded"
  - "OPERATOR LIST, through the Architect: sign storage r3; create the eight art- and tools- repositories; install the zeo-recorder App on them; run zeo-rt's account script; generate a new zeo-recorder App key and install it in custody; install the signed zeo-recorder; run part B"
next_three_acts:
  - "zeocouncil: zeorecorder PRs 10 and 11; zeo-rt: the account script"
  - "ZEO-LEDGER: once both PRs merge, build zeo-recorder for signing and run part A"
  - "operator, through the Architect: the list above, ending with part B"
ledger:
  - claim: recorder-key-file-custody
    state: FINDING
    commit: zeorecorder@fd270598
    check: "make verify in zeorecorder-keyfile at fd270598: gofmt and vet clean, go test -race ok in all four packages, including TestKeyFileCustody's 11 refusals with a FIFO that must not block, and TestReadKeyPrefersTheFile failing closed out of custody"
  - claim: step1-v2-scripts
    state: FINDING
    commit: d8e3a2b5
    check: "bash -n passes on step1a-sync-and-bundle-v2.sh and step1b-push-as-recorder-v2.sh; neither run yet: part A waits on PRs 10 and 11 and the role account, and part B on the operator"
---

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** `HELD` on the council's review of zeorecorder PRs 10 and 11, zeo-rt's account script, and the operator's acts · **Lifecycle:** DESIGN-MEMO

# ZEO-LEDGER SOW-185: the Recorder key in file custody, and Step 1 in two parts

The Architect ruled that the Recorder App's key gets the custody the operator chose for the merger this morning: a
locked-down file owned by its own hidden account, `_zs-zeorecorder`. zeorecorder PR 11 reads the key from there, with
the merger's checks ported unchanged. A key out of that layout is refused, never replaced by the Keychain.

That changes who can push. Only `_zs-zeorecorder` can read the key, and only `sudo` runs a command as that account. So
Step 1 splits in two:
- **Part A is mine.** I sync each org to today's legacy main, verify every document, and write each of the twelve staged
  trees as a git bundle. The bundles go in a folder that only the Recorder's account can read besides me.
- **Part B is the operator's one command.** It runs as the Recorder's account: it clones the bundles into that
  account's home, checks every one against what part A wrote, and pushes. A second run pushes nothing.

The operator's list, which the Architect puts to him as one list:
1. sign storage ruling r3;
2. create the eight `art-` and `tools-` repositories, empty;
3. install the zeo-recorder App on them;
4. run zeo-rt's account script;
5. generate a new App key and install it in custody;
6. install the signed `zeo-recorder`;
7. run part B.
