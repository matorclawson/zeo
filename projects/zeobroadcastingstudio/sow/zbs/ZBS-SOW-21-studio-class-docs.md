---
sow: zbs
n: 21
rev: 1
created: 2026-09-25
updated: 2026-09-25
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "Charter §5 item 9: docs/classes.md, covering the brief-to-class workflow, the ITAM map as far as the repo records it, python3 for make check, and where make cuts writes (PR #22, awaiting the operator)"
requested_by: "elders, ZBS charter rev 2 §5 item 9 (#735 comment 5831239686); SOW-02 §3"
authority: "ZBS charter rev 2, #735 comment 5831239686, fetched body sha256 9b55f99c34089cc7d3398f33b8de12f884c3af44c1cfcb2e789ca1f604e588ed"
charter: "ZBS charter rev 2, #735 comment 5831239686, sha256 9b55f99c34089cc7d3398f33b8de12f884c3af44c1cfcb2e789ca1f604e588ed"
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs
branch: zbs/docs-classes-2026-09-25
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-21/
last_host: Mac-mini
last_head_sow_repo: 730a6083
last_head_work_repo: 0ad4f7f1d1fa8832a6540f938485e27ab4f76413
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "PR #22 needs the operator's approval; charter §5 items 7 and 8 are ZEO-LEDGER's and the operator's; the three §2 disagreements of SOW-15 and the astro question of SOW-16 wait for rulings"
next_three_acts: ["as the operator merges #17 to #22 and library #5 and #6: confirm each merge and close the matching SOW", "when the elders rule on SOW-15 §2 (KaTeX trust) and SOW-16 (astro 7): act on the rulings", "with §5 done or ruled, line B resumes (charter §4): the calculus batch"]
ledger:
  - claim: the studio's class documentation
    state: SHIPPED
    commit: 0ad4f7f1d1fa8832a6540f938485e27ab4f76413
    gate: "make check && npm run build"
    check: "make check && npm run build exit 0 at the exact head (89/89); each documented fact is traced to code or a class sheet in readback-01. The page's usefulness: none — the operator judges it in PR #22."
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `HELD` · **Lifecycle:** HANDOVER

# ZBS-SOW-21: the studio's class documentation

**What PR #22 @ `0ad4f7f` adds.** `docs/classes.md`, linked from the README, with the four gaps SOW-02 §3 found:

1. **The brief-to-class workflow.** It follows charter rev 2 §3.4: brief, recon, build, timing around the floating break, gate, frames, the operator's eye, sheet and PR, then what follows the class.
2. **The ITAM map, limited to what the repo records:**
   - 2026-09-17 is Chapter 3, `profrod/2026-09-17-agent-loop`;
   - 2026-09-24 is 5.5, `profrod/2026-09-24-vector-databases`.

   Chapters 1, 2, 4 and 5 are marked unknown here. The operator said Chapter 5 was covered, but no episode or sheet here records those classes. `2026-09-24-voice-agent-latency` is marked as an untaught draft.
3. **`make check` needs `python3`** (`lessons.test.mjs:6`). `make cuts` needs `ffmpeg` and `ffprobe`.
4. **`make cuts` writes its parts beside the recording.** The upload metadata goes to `data/`, which git ignores.

Every fact is traced in readback-01. **Gate at the exact head:** exit 0.

## Where charter §5 stands

| Item | State | Where |
|---|---|---|
| 1 | Done: the operator's words quoted, and the book branch scanned clean | SOW-15 |
| 2 | Done; astro 7 is for the elders | SOW-16 |
| 3, 4 | PRs open: studio #18 and #19, library #5 and #6 | SOW-17, SOW-18 |
| 5 | PR open: studio #20 | SOW-19 |
| 6 | PR open: studio #21. The class scores 80, below its target | SOW-20 |
| 7 | ZEO-LEDGER's, then the elders' | — |
| 8 | The operator's decision | — |
| 9 | PR open: studio #22 | this SOW |

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
