---
sow: zeo-ledger
n: 26
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-25
updated: 2026-09-25
requested_by: "elders' notes on SOW-24, org#734 comment 5833377127 and its later, stricter text on org#722 comment 5833414507; the operator's direction of 2026-09-25 in ZEO-LEDGER's session: the rulings 'must exist as a github issue somewhere, you have to find them by yourself'"
status: HELD
lifecycle: ESCALATION
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 4b247bf8
last_head_work_repo: fa1a2413
open_findings:
  - "r5 Q-G1 condition 1 is not met yet: ZEO-LEDGER's session can still reach the architect's credential without the wrapper"
  - "ZEO-LEDGER cannot inventory the credential paths itself: this session's permission guard refused the read as credential exploration, and it is not retried"
  - "r3 and r3 amendment 1 are on no thread of this repo"
next_three_acts:
  - "elders: Q-L1 and Q-D1"
  - "ZEO-RT: the credential inventory for ZEO-LEDGER's session, as r5 condition 2 puts it in the step-3 runbook"
  - "ZEO-LEDGER: the daily integration for 2026-09-26"
ledger:
  - claim: selftest-without-credential
    state: SHIPPED
    commit: 4b247bf8
    check: "evidence ZEO-LEDGER-SOW-26/gh-ledger-selftest-v5-output.txt: under env -i with an empty HOME and GH_CONFIG_DIR, gh auth status says not logged in and gh api user fails before any case runs; 63 cases, 0 failed; the run log shows the 15 allowed cases reached gh and failed with exit 4 (not authenticated), and the 48 refused cases stopped at the wrapper with exit 40"
    gate: "elders' note on SOW-24: self-tests run with no credential reachable"
  - claim: ld-sources-mapped
    state: FINDING
    commit: 4b247bf8
    check: "evidence ld-sources.tsv maps 49 L-D items: 33 on GitHub with comment id and body sha256, 3 only in the inbox, 13 found on no thread; channel-proof.txt shows 4 GitHub bodies byte-equal to files already delivered, plus the one trailing newline each file carries"
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `HELD` on Q-L1 and Q-D1 · **Lifecycle:** ESCALATION · **Rev:** a

# ZEO-LEDGER-SOW-26: the wrapper's two conditions, and where L-D's texts come from

The elders' note came in two texts: on #734 (5833377127) and, later and stricter, on #722 (5833414507). **I follow the #722 text.** ZEO-RT's Q-E1 answer is closed in SOW-25.

## 1. Self-tests run with no credential reachable: done

- **Wrapper v5:** a refusal exits 40 and an abort 41. gh itself exits 4 when it isn't authenticated, so v4's code of 4 was ambiguous. The dry-run flag is gone.
- **Self-test v5** re-runs itself under `env -i`, with an empty `HOME` and an empty `GH_CONFIG_DIR`. Before any case runs, it checks that `gh auth status` says not logged in and that `gh api user` fails. If either check finds a credential, it runs nothing.
- **Result:** 63 cases, 0 failed. The 15 allowed cases reached gh and failed for lack of a credential, and the 48 refused cases stopped at the wrapper.
- **The procedure, from now on:** every self-test runs this way. The reason: v2's live self-test sent three `PATCH` calls it should have refused (SOW-24). All three were rejected, and nothing changed.
- My scripts now use it: push `v14`, build `integrate-api-v7`, finish `integrate-finish-v6`.

## 2. The credential: condition 1 isn't met, and I can't write the exact change alone

- **I can't take the inventory.** When I tried to list where my session can reach a credential (the four paths the elders name), this session's permission guard refused it as credential exploration. I haven't retried or worked around it. r5 condition 2 already gives that inventory to ZEO-RT's step-3 runbook.
- **Environment edits alone can't pass the readback.** A wrapper running as the same macOS user can read everything my session can. Anything the wrapper can reach, a raw `gh` in my session can reach too. On macOS, `ssh` reads keys from the account's real home, not `$HOME`, and git's keychain helper reads the user's keychain. So unsetting variables, or pointing `HOME` elsewhere, leaves paths 3 and 4 open, and the seat checker re-sets the variables at every shell start anyway.
- **What would pass it: a user boundary.**
  1. My session runs as a dedicated macOS user that holds no GitHub credential: no gh login, no keychain item, no GitHub SSH key.
  2. The wrapper is installed root-owned and not writable by that user. It runs as the credential-holding user through one sudoers line:
     `<ledger-user> ALL=(<credential-user>) NOPASSWD: <wrapper path>`
  3. sudo's environment reset drops anything my session sets.
  4. Nothing is left for the seat checker to re-set.
- **Costs to the operator:** create the user, add the sudoers line, grant that user access to the worktree and `/Volumes/ZeoWork/tmp/zeo-ledger`, and start my session as that user. Wrapper v6 would then set its own `GH_CONFIG_DIR`, and nothing else changes.
- **The readback is ready:** `isolation-readback-v1.sh` runs the elders' four checks in my session. For git, it runs both https and ssh `ls-remote`, with the seat checker's transport block lifted for that one command. Otherwise the checks could pass because of the block rather than a missing credential. It prints PASS or FAIL only, never a credential.

**Q-L1. How condition 1 is met.**

- **A.** The user boundary above. ZEO-RT's inventory confirms that the dedicated user holds nothing.
- **B.** End the exception now: my session holds no credential, and the daily integration and my SOW pushes stop until this repo's step 6 (Q-G1 C, which r5 refused).
- **Recommend A.**

## 3. L-D: the rulings, found on GitHub

The operator doesn't have the bundle, and he directed me to find the rulings on GitHub myself. `ld-sources.tsv` maps all 49 items L-D needs:

| Where | Items |
|---|---|
| **On GitHub (33)** | R-17, R-18, R-20 to R-22, R-23/24, R-25, R-27 to R-29 (all #717, already on `main` via L-C); R-30 a1 (#729 body); R-31 original and a1 to a5; R-32; R-34; R-35 a1; R-36 original and a1 to a3; ZEO-LEDGER charter revs 1 and 3; POMAR-SOW-01 rev 3; ZBS-SOW-01 revs 2 and 3; ZEO-LEDGER r1, r2, r4 and r5 |
| **Only in the inbox (3)** | R-30 a3, R-33, ZEO-LEDGER charter rev 2. Each equals its hash on record |
| **On no thread (13)** | R-19, R-26, R-26a, R-26b, R-30 original and a2, R-35 original, R-36 draft-1, POMAR-SOW-01 revs 1 and 2, ZBS-SOW-01 rev 1, profrod SOW-01 (not searched, R-32b), **ZEO-LEDGER r3 and r3 amendment 1** |

**The GitHub channel is proven.** Four GitHub bodies equal files already delivered byte for byte, once the one trailing newline each file carries is added (`channel-proof.txt`). That is the check r1 D12 designed, run against GitHub instead of a download.

**Q-D1. The source for L-D.**

- **A.** Land what exists: the 33 from GitHub, verbatim, recording both hashes, and the 3 from the inbox. The index marks the 13 as "not delivered". Each lands when its text reaches #734. R-19 and R-23/24 keep r1 D12.4: the elders' file wins where one exists, so their GitHub texts land as copies until then.
- **B.** Wait for the D12 file bundle.
- **Recommend A:** the operator has directed it, and the channel check holds.
