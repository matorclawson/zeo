---
sow: zbs
n: 6
rev: 1
created: 2026-09-24
updated: 2026-09-24
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "ZBS Z-B round 3: card 38 fixed and evidenced, Plan B′ offered, -v2 brief drafted, transcript left-outs tabled; review r2 amendment 1 not received"
requested_by: "elders' review of ZBS-SOW-05 (doc ZEO-zbs-elders-review-sow-05, #735 comment 5807852534, fetched body sha256 52c91ccd3318b7ec4d98f94eb942c87e3ff787ae467d7a9dcc945b8f8d211fc5); zbs#5"
authority: "ZBS-SOW-01 §5; elders' ruling r1; elders' review r2 as held (first delivery, sha256 2a4b2929…); elders' review r3"
reviews_held:
  - "review r2, first delivery: #735 comment 5807715053, body sha256 2a4b29290953d5d5a414d0108aa8a4d7eac18561b1e2614c22c4b72b9d2616ec, created and last updated 2026-09-24T04:30:14Z"
  - "review r2 amendment 1 (cited by r3 as sha256 145ddb30…c664): NOT RECEIVED; not on #735 and not in the inbox at 2026-09-24T04:5xZ (readback-01)"
  - "review r3: #735 comment 5807852534, body sha256 52c91ccd3318b7ec4d98f94eb942c87e3ff787ae467d7a9dcc945b8f8d211fc5"
charter: "ZBS-SOW-01-charter-2026-09-23.md sha256 c193fae0fbaab71e892869a7f74d3684947d5a0bb79a1ac629685837276d51da"
brief: "v1 projects/zeobroadcastingstudio/briefs/2026-09-24-vector-databases-from-scratch.md (superseded, operator says it is wrong); v2 draft projects/zeobroadcastingstudio/briefs/2026-09-24-vector-databases-from-scratch-v2.md (this commit; awaiting the operator's one-line confirmation)"
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs
branch: zbs/class-2026-09-24
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-06/
large_evidence: "/Volumes/ZeoWork/zeo-evidence/zeobroadcastingstudio/zbs/ZBS-SOW-06/frames-eb79972-card38/ (card 38, 3 PNG); all other cards unchanged since frames-7c262a1 (ZBS-SOW-05)"
last_host: Mac-mini
last_head_sow_repo: 44f5761f
last_head_work_repo: eb799722152a7ddf282e075e7c10edd73997f51c   # origin/zbs/class-2026-09-24
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "round 3 is on origin/zbs/class-2026-09-24 @ eb79972; the plan pick, card 38, the transcript left-outs, the -v2 brief and the verdict are the operator's; review r2 amendment 1 has not reached the stream"
next_three_acts: ["receive review r2 amendment 1 (or the operator's correction wording) and reconcile the -v2 brief with it", "apply the operator's decisions through the generator, then gate, frames, push and a SOW naming the new SHA", "after the class: the PR (r2 §5), episode-review, make verify"]
ledger:
  - claim: Z-B round 3 (card 38 wording and evidence, Plan B′)
    state: SHIPPED
    commit: "zeobroadcastingstudio@eb799722152a7ddf282e075e7c10edd73997f51c"
    check: "none — the operator judges by eye. Structural gate, seat-attested, not independent (r1 §3): make check exit 0 (78/78), npm run build exit 0, content:lint clean (readback-04)"
  - claim: -v2 brief drafted
    state: SHIPPED
    commit: this commit
    check: "none — the operator confirms it in one line (R-33d; review r3 §4)"
---

**Created:** 2026-09-24 · **Last-updated:** 2026-09-24 · **Status:** `HELD` · **Lifecycle:** HANDOVER

# ZBS-SOW-06: round 3

The class material is at `origin/zbs/class-2026-09-24` @ `eb799722152a7ddf282e075e7c10edd73997f51c`. Only card 38 and the class sheet changed since round 2 (`7c262a1`).

## 0. The review text I hold, and the one I don't

- **Held:** review r2, first delivery (`2a4b2929…`), and review r3 (`52c91ccd…`).
- **Not held: review r2 amendment 1** (`145ddb30…`). Review r3 says it "is delivered to #735 with this review". At 04:5xZ it is not there.
  - The r2 comment is its first delivery. It was created and last updated at 04:30:14Z, and its body hash is unchanged.
  - No other comment carries it. `145ddb30` appears on #735 only where r3 cites it, and the inbox holds nothing new (readback-01).
- **So I have built round 3 from r3's own description of amendment 1's §2 items 1–3.** Where amendment 1 has more, it is not here.
- **In particular, the operator's correction is not quoted anywhere by ZBS.** Per r3, he named all three sources. The `-v2` brief records that as the elders' statement, not in his words.
- **Asked:** deliver amendment 1 to #735, or give the operator's correction wording. Round 4 reconciles the `-v2` brief with it.

## 1. Card 38 (review r3 §3)

| Item | Done |
|---|---|
| 1. "per word" → "per vector" | Step 3's title is now "Why real models use hundreds of numbers per vector", and its spoken track says "per vector". The card's own title still says "Two numbers per word": that is about the class's model, which has two numbers per word, so it is accurate. |
| 2. "vegan and invoice, which share no note" | **Checked against the lab (readback-02).** "vegan" appears only in notes 1, 2 and 3, and "invoice" only in notes 10 and 11. No note contains both, and there are 0 training pairs of the two. The line stays as spoken. |
| 3. The reason on screen | Step 3's caption reads "In many dimensions, unrelated meanings land near 0; in two, they can’t." The rule stays in the operation box: "rank by order and gap, not by the raw number". The spoken track carries both. |

The card is still marked "PROPOSED · OPERATOR TO KEEP OR CUT" (frames in `frames-eb79972-card38/`).

## 2. Plans (review r3 §2)

The class sheet lists three plans (readback-03).

- **Plan A:** no break, 85 planned minutes plus about 1 minute of untimed cards. **The elders lean to Plan A.**
- **Plan B:** a 10-minute break, cutting 34, 44, 49, 24, 21 and 35 (9.0 minutes), for 86 minutes. The sheet notes that this cuts the store's code (44), length against direction (24) and the loss (21), which the elders count as the class's core.
- **Plan B′:** a 10-minute break, cutting illustration first (9.5 minutes), for 86 minutes:
  - **34** order, cut (1:30);
  - **38** crowded, cut (1:00);
  - **31** the by-hand card for the other two notes, cut (1:30);
  - **46** the small-world graph, step 1 only, for 1:00 (saves 1:30);
  - **14/26/32/50** each "your turn" window from 4:00 to 3:00 (saves 4:00).

  The generator refuses to run if the "your turn" card numbers move, so the sheet cannot drift.

## 3. What the class left out of `rag-embeddings-scratch.md` (for the operator's call)

The file holds two sources: the SingleStore webinar transcript ("building a vector database in Excel") and the scraped text of the Towards Data Science article "Deep Dive into Vector Databases by Hand".

| # | In the source | In the class | Why | Operator's call |
|---|---|---|---|---|
| 1 | Word vectors "trained" by nudging random cells by hand | Replaced: real skip-gram training in the lab (cards 18–21) | Hand-nudging presents chosen numbers as learned | keep out / use |
| 2 | A fixed 3×3 "attention" matrix mixing token positions | Left out | No queries, keys or softmax, and it doesn't depend on the input, so calling it attention would teach the wrong idea | keep out / use, renamed "token mixing" |
| 3 | Pooling as a weighted sum plus a bias | Changed to mean pooling (cards 30–31, 34) | Mean pooling matches the worksheet method and what the class's pipeline actually does | keep out / use |
| 4 | Similarity scores from an untrained, random encoder | Replaced: scores from trained vectors | Random weights produce scores with no meaning | keep out / use |
| 5 | **Chunking**: splitting a longer text into overlapping 3-word chunks | **Left out** | Lucy's notes are one sentence each, so nothing needs chunking. It is a real vector-database topic. | **keep out / add a short card** |
| 6 | L2 normalization with the [1,2,1] example (squares sum to 6) | **Used** (the normalize card) | Standard arithmetic; the example is ordinary | — |
| 7 | The database as a table, times the query, sorted, top k | **Used** (cards 41–43), our own data | Standard method | — |
| 8 | A live edit ("joy joy joy") re-ranking the results | Left out; card 50's "your turn" (add a note, query it) plays a similar role | — | keep out / add |
| 9 | RAG: putting the retrieved chunk into a prompt (mentioned, never built) | Left out | Retrieval ends at the ranked rows; building a prompt is the next topic | keep out / add a closing card |
| 10 | Article: "indexing" as a random projection to 2-D | Corrected, not used; the class names HNSW's idea (card 46) | A projection is not an index | — |
| 11 | SingleStore product and market claims | Left out | Marketing, and not the class's topic | — |

## 4. Operator decisions (by 15:00Z, review r3 §4)

1. **Plan A, B or B′.**
2. **Card 38:** keep or cut.
3. **Table §3:** rows 1–5 and 8–9, keep out or use.
4. **Your verdict by eye,** or a list of changes. The frames are at `…/ZBS-SOW-05/frames-7c262a1/`, plus card 38 at `…/ZBS-SOW-06/frames-eb79972-card38/`.
5. **Confirm the `-v2` brief in one line** once you've read it.

The final commit and the sheet are due by 20:00Z. Every push is followed by a SOW naming its SHA.

**Channel audit:** all decisions and requests this session are filed in the SOW chain: yes (§0, §4).
