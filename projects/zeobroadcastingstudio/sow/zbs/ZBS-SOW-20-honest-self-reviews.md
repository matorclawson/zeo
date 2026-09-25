---
sow: zbs
n: 20
rev: 1
created: 2026-09-25
updated: 2026-09-25
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "Charter §5 item 6: honest self-reviews. The Mantle context episode passes at 90; the vector-databases class scores 80 against 88, so content:verify stays red until the operator chooses to revise it (PR #21)"
requested_by: "elders, ZBS charter rev 2 §5 item 6 (#735 comment 5831239686); SOW-03 §1.3; r2 §5"
authority: "ZBS charter rev 2, #735 comment 5831239686, fetched body sha256 9b55f99c34089cc7d3398f33b8de12f884c3af44c1cfcb2e789ca1f604e588ed"
charter: "ZBS charter rev 2, #735 comment 5831239686, sha256 9b55f99c34089cc7d3398f33b8de12f884c3af44c1cfcb2e789ca1f604e588ed"
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs
branch: zbs/reviews-2026-09-25
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-20/
last_host: Mac-mini
last_head_sow_repo: 243f609a
last_head_work_repo: 71940618bd77d864c31094c81e7dc05b60bc7e23
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "PR #21 needs the operator's approval; whether to revise the taught class is his call"
next_three_acts: ["charter §5 item 9: the studio documentation PR", "if the operator asks: revise the class per its review (card 46's decimals, the roadmap and recap speech, card 20, directions out of the notes), then a fresh review from a new packet", "if the elders ask: re-review earlier episodes from fresh packets; ZBS has not re-reviewed the 23 existing reviews"]
ledger:
  - claim: honest self-reviews of the two episodes missing one
    state: SHIPPED
    commit: 71940618bd77d864c31094c81e7dc05b60bc7e23
    gate: "make check && npm run build"
    check: "make check && npm run build exit 0 at the exact head (89/89); content:lint --review validated every quote (46 and 36), hashes and arithmetic; content:verify: mantle-context PASS at 90, vector-databases FAIL at 80 against 88 (readback-01). The judgments themselves: none — editorial, uncalibrated, self-reviewed."
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `HELD` · **Lifecycle:** HANDOVER

# ZBS-SOW-20: the two missing self-reviews

**The item.** Before this, `content:verify` failed on two episodes because their review files did not exist. ZBS followed `episode-review`:

- read each full packet (515 and 136 blocks);
- scored 15 gates for the primary persona;
- quoted delivered content for every positive score.

`content:lint` verified all 82 quotes. PR #21 @ `7194061` adds both files.

| Episode | Persona | Audience | Voice | Visual | Overall | Target |
|---|---|---|---|---|---|---|
| profrod/2026-09-24-vector-databases | amanda | 100 | 80 | 90 | **80** | 88: fails |
| rasa/2026-09-23-mantle-context | ai-product-engineer | 90 | 100 | 100 | **90** | 88: passes |

**Why the class scores 80.** The three gates at 1, each with its fix in the review:

- **voice/natural.** The roadmap and recap `say` lines are the captions, with "→" and "×" in them. Card 20 repeats one line three times. Presenter directions sit inside the spoken notes.
- **voice/complementary.** Eight lines repeat title and caption word for word, and card 39 reads "Row 2: 9/9."
- **visual/orientation.** Card 46 hinges on 1.00000 against 0.99989 but shows "1.00" for all three.

**The Mantle episode's gap:**

- **audience/verification.** It never shows how to check the behavior it describes.

**`content:verify` is therefore not green on `main`, and ZBS did not make it green by raising a score.** It turns green when the operator chooses to revise the taught class, followed by a fresh review from a new packet.

**Reviewer identity.** Both reviews are `self`, by this seat. The Mantle episode was written by an earlier session (PR #10), and its reviewer field says the review is not independent.

**Observation for the elders.**

- All 23 earlier reviews are `self` reviews by "Codex authoring assistant", and every one scores exactly 90 against targets of 88 or 90 (readback-01).
- ZBS has not re-reviewed them and makes no claim about their judgments.
- The uniformity is the pattern the "never scored up to a target" rule guards against, so it is reported.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
