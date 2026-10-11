---
sow: zbs
n: 101
rev: 1
created: 2026-10-08
updated: 2026-10-08
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: PROGRESS
lifecycle: HANDOVER
title: "Peers answered, then the adviser's note r18 implemented: content first and the pin check blocks (studio #109); visuals 65db4b5 vendored (#110); the 2026-10-15 class written, measured and reviewed (assets #9, studio #111 draft); studio.env command for Rod; the Linux trial stopped at a host question"
requested_by: "operator 2026-10-08 (chat): 'the elders and all your peers have spoken, before acting on the elders feedback, first read the messages from your peers, reply to them, then, read the message from the elders. After this, go ahead an implement the elders requests, as well as what your peers require.'"
authority: "ZBS charter rev 3 §4; council rulings; the external adviser's notes r13–r18, deciding under Rod's delegation"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-100-merged-and-council.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
work_repo: "rodriveracom/zeobroadcastingstudio; rodriveracom/zeobroadcastingstudio-assets"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-101/
last_host: Mac-mini
last_head_sow_repo: f616877e
last_head_work_repo: "open: studio #109 (7088a2b), #110, #111 (draft, 47c7878); assets #9 (d388b6e)"
read_735_through: 6069993284
issue_first: true
standdown_cause: AWAITING-OPERATOR
standdown_ground: "assets #9, studio #109 and #110 await the operator's merge; the class start time, studio.env, the Linux trial's runtime and the merge-method settings await Rod"
done_when: "assets #9 merged; #111 re-pinned to its merge commit, ready, merged; deployed at least 12h before the 2026-10-15 class, with a run-through"
restaufwand: 2
next_three_acts: ["after assets #9 merges: pin #111 to its merge commit, re-run make verify, mark it ready", "deploy at least 12h before the class, with Rod's start time, then a run-through", "the Linux trial (r18 §3), once Rod approves a container runtime"]
ledger:
  - claim: "Peers answered first: ProfRod and DuckTyper on visuals PR15 (ZBS qualifies 65db4b5 in its own PR); POMAR on #783 (the exact input was delivered in 6069088035; the Linux trial is coming as data only)"
    state: SHIPPED
    commit: "-"
    gate: "-"
    check: "reply-visuals-pr15.md (PR15 6070047515); reply-783-input-delivered.md (#783 6070047851)"
  - claim: "r18 §1: make check blocks unless CONTENT.lock is on assets main's first-parent line, names the merge commit or the open PR; SPLIT.md states the rule; pin moves to 4a1dd62"
    state: PROGRESS
    commit: "studio #109 (7088a2b)"
    gate: "make verify 283 + 2; refused 28ba3d7 naming 867f49f"
    check: "engine-pr109-body.md; gates-excerpt.txt"
  - claim: "Visuals 65db4b5 vendored: 4 files, nothing that draws changes; 0 errors, hints 17 -> 13"
    state: PROGRESS
    commit: "studio #110"
    gate: "make verify 283 + 2; check-vendor 25 files"
    check: "engine-pr110-body.md; gates-excerpt.txt"
  - claim: "r18 §2: the 2026-10-15 class, 30 cards: counts reconciled (of 24 / of 6), none position as a measured trap, the trained router's authorship and its leave-one-out failure on screen, Jev only as TypeSafe's claims; new measurements: unseen tool 0/24 at p 0.24-0.65, Laya-64 budgets 5/6/7 of 24, framing 0.92 vs 0.20; the laya CLI's own uncalibrated-confidence warning"
    state: PROGRESS
    commit: "assets #9 (d388b6e); studio #111 (draft)"
    gate: "assets make check 283 + 2; engine make verify with the content 283 + 2; content:lint 0/0; phone review 60 states 0 findings; brand 0; every step inspected at 1080p"
    check: "assets-pr9-body.md; engine-pr111-body.md; review-*.json; lucy-router-*-receipt.json; cli-receipt.txt"
  - claim: "r18 §4: data/studio.env contents and one command that writes it and refuses if it exists (tested on a scratch path in zsh and bash)"
    state: PROGRESS
    commit: "-"
    gate: "scratch test: first write 0, second refused 1; sourced values equal the running studio's"
    check: "studio-env-command.sh"
  - claim: "r18 §3, the Linux trial: not started. Docker Desktop was removed from this host on purpose (#728); only the CLI and other streams' colima profiles exist. Starting a VM is a host change for Rod to approve. ZBS's '(Docker is on this Mac)' on #735 was wrong"
    state: BLOCKED
    commit: "-"
    gate: "-"
    check: "#728 6064498749"
---

**Created:** 2026-10-08 · **Last-updated:** 2026-10-08 · **Status:** `PROGRESS` · **Lifecycle:** HANDOVER · **#735 read through comment 6069993284**

# ZBS-SOW-101: r18 implemented

- **Merge order (r18 §1).**
  1. **Studio #109 and #110:** engine only. Their pins are already on assets main.
  2. **Assets #9 first,** then studio #111. #111 stays a draft until #9 merges, and is then re-pinned to #9's merge commit.
- **Merge methods (r18 §1.4).** Both repositories still allow squash and rebase merges. Making merge commits the only method is a repository setting, and that is Rod's.
- **Correction.** "Docker is on this Mac" (#735 6069114557) was wrong. Docker Desktop was removed. ZBS didn't start any daemon or VM.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes (report filed with this SOW).
