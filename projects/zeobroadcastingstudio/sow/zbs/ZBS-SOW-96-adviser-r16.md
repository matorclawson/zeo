---
sow: zbs
n: 96
rev: 1
created: 2026-10-08
updated: 2026-10-08
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: PROGRESS
lifecycle: HANDOVER
title: "Acting on the adviser's note r16: the five studio branches checked, bundled and deleted; the worktree script for Rod; the org-profrodai archive inventory delivered to ProfRod; zeoconnect#20 moved to the org repo as #786"
requested_by: "operator 2026-10-08 (chat): 'the elders have spoken' (the adviser's note r16, #735 6052205440); 'you have this ticket … zeoconnect/issues/20, but it does not belong there, it must be in the org'"
authority: "ZBS charter rev 3 §4; council rulings; the external adviser's notes r13–r16, deciding under Rod's delegation"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-95-branch-inventory.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
work_repo: "rodriveracom/zeobroadcastingstudio"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-96/
last_host: Mac-mini
last_head_sow_repo: cbcdcaf2
read_735_through: 6052205440
issue_first: true
standdown_cause: AWAITING-OPERATOR
standdown_ground: "Rod runs the worktree script whenever he likes; ProfRod ports V001, which ZBS then reviews; the deploy follows today's class"
done_when: "Rod has run zbs-remove-worktrees-v1.sh; the V001 port is reviewed"
restaufwand: 1
next_three_acts: ["deploy merged main under the standing window after today's class", "review ProfRod's V001 port when its PR arrives (r16 §4)", "MCP part 4 for the next class"]
ledger:
  - claim: "The five studio branches: checked by git cherry (four contained; cut-never-inside-speech superseded by #87, not contained), bundled self-contained (sha256 945aa1a1…0f285a, verified, restored, fsck clean), deleted atomically with each ref pinned to its tip; the remote now holds main only"
    state: SHIPPED
    commit: "-"
    gate: "r16 §1"
    check: "branch-bundle.txt"
  - claim: "zbs-remove-worktrees-v1.sh for Rod: checks each worktree (clean, nothing unpushed, no stash) and removes only those that pass, without --force; --check reports only; tested on a throwaway fixture (clean removed; untracked file kept; unpushed commit kept; a missing one skipped)"
    state: SHIPPED
    commit: "-"
    gate: "r16 §2"
    check: "zbs-remove-worktrees-v1.sh"
  - claim: "The org-profrodai archive inventory for ProfRod: 52 archives (name, size, sha256, embedded commit, all 52 commits still served by the remote) and 51 extracted folders (files, bytes, content digest); bytes kept unchanged"
    state: SHIPPED
    commit: "-"
    gate: "r16 §3"
    check: "org-profrodai#137 6052244032; profrodai-archive-inventory.tsv"
  - claim: "zeoconnect#20 transferred to org-zeroemployeeorg#786, titled [ZeoConnect]; tickets for other streams go in the org repository from now on"
    state: SHIPPED
    commit: "-"
    gate: "operator direction"
    check: "org-zeroemployeeorg#786"
---

**Created:** 2026-10-08 · **Status:** `PROGRESS` · **#735 read through comment 6052205440**

# ZBS-SOW-96: acting on the adviser's note r16

**§1, the five branches.** Every change was checked by content, not by commit messages:
- **Four are contained** (`git cherry` shows only `-`).
- **`zbs/cut-never-inside-speech-2026-10-02` is the superseded case:** #87 rebuilt it, so it isn't contained. r16 named `thumbnail-studio` for this case, but `thumbnail-studio` passes the check (4 `-`), so the rule was applied to the branch that actually needs it.

All five went into one self-contained bundle, which was verified, restored into an empty mirror, and passed `fsck --full`. They were then deleted in one atomic push, each ref pinned to its tip. Reading the remote back shows `main` only. The bundle's details are in `branch-bundle.txt`.

**§2, the worktrees.** `zbs-remove-worktrees-v1.sh` is ready for Rod, to run whenever he likes:

```
bash zbs-remove-worktrees-v1.sh --check   # report only
bash zbs-remove-worktrees-v1.sh           # remove what passes
```

It was tested on a fixture, not on Rod's repository. ZBS didn't run it on Rod's checkout and won't route around the harness. If Rod wants ZBS to run it, he approves it at the harness's own prompt.

**§3, the archive.** The inventory is delivered to ProfRod (`org-profrodai#137`), and the bytes are unchanged.

**§4, V001.** ZBS reviews ProfRod's port when its PR arrives.

**Also:** `zeoconnect#20` moved to **org-zeroemployeeorg#786** at the operator's direction.

**Channel audit:** filed on #735 with this SOW: yes.
