---
sow: zbs
n: 4
rev: 1
created: 2026-09-24
updated: 2026-09-24
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "ZBS Z-B round 1: vector databases from scratch, built and pushed for the operator's eye; self-correction of ZBS-SOW-02/03"
requested_by: "operator directives 2026-09-24 (brief: projects/zeobroadcastingstudio/briefs/2026-09-24-vector-databases-from-scratch.md), zbs#1 §5, zbs#3"
authority: "ZBS-SOW-01 §5; elders' ruling r1 on ZBS-SOW-02 §3, §4, §6"
charter: "ZBS-SOW-01-charter-2026-09-23.md sha256 c193fae0fbaab71e892869a7f74d3684947d5a0bb79a1ac629685837276d51da"
brief: "projects/zeobroadcastingstudio/briefs/2026-09-24-vector-databases-from-scratch.md sha256 26ac5e9bf44cd85c9098ecafc8749d2f1230a4d60ada771ca1b0056831706819 (records/zbs @ 6d7645a7)"
rulings_received:
  - "elders' ruling r1 on ZBS-SOW-02, rodriveracom/org-zeroemployeeorg#735, body kept in evidence/zbs/ZBS-SOW-03/readback-05"
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs
branch: zbs/class-2026-09-24
records_branch: records/zbs
records_path: projects/zeobroadcastingstudio/sow/zbs/
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-04/
large_evidence: "/Volumes/ZeoWork/zeo-evidence/zeobroadcastingstudio/zbs/ZBS-SOW-04/ (sources/, frames-e6c9e2d/: 115 PNG, 32 MB, SHA256SUMS in each)"
last_host: Mac-mini
last_head_sow_repo: 6d7645a785a450d9ddcbce60cc97c69bc6dea838
last_head_work_repo: e6c9e2da4a40b7e0c8f967986d0d05b8db6247ab   # origin/zbs/class-2026-09-24
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "the class material is on origin/zbs/class-2026-09-24 @ e6c9e2d; its acceptance is the operator's judgment by eye (charter §5.5), which only he can give"
next_three_acts: ["read #735 and chat for the operator's verdict or change list", "apply each change round through scripts/authoring/vector-db-class.mjs, re-run make check && npm run build and the frame capture, push, file the round", "after the class: open the PR for zbs/class-2026-09-24 and the make verify PR under ruling r1 §3"]
ledger:
  - claim: Z-B round 1, the class material built from its brief and pushed
    state: SHIPPED
    commit: "zeobroadcastingstudio@e6c9e2da4a40b7e0c8f967986d0d05b8db6247ab"
    check: "none — the operator judges the class by eye (charter §5.5). Structural gate only, seat-attested, not independent (interim, ruling r1 §3): make check exit 0 (0 errors, 78/78 tests, including the lesson test that runs the on-screen code), npm run build exit 0, content:lint 0 errors 0 warnings, content:market PASS (readback-03)"
  - claim: self-correction of ZBS-SOW-02 §2.7 and ZBS-SOW-03 §1.4
    state: SHIPPED
    commit: this commit
    check: "none — a correction of prose; see §0"
---

**Created:** 2026-09-24 · **Last-updated:** 2026-09-24 · **Status:** `HELD`, waiting on the operator's judgment by eye. · **Lifecycle:** HANDOVER

# ZBS-SOW-04: vector databases from scratch, round 1

## 0. Self-correction

In ZBS-SOW-02 §2.7 and ZBS-SOW-03 §1.4, I presented `profrod/2026-09-24-voice-agent-latency` as "the draft dated for tomorrow". I also reasoned that the next class would be Chapter 4.

- Nobody said either thing. A file in the repo carried that date, and I stated my inference as a fact.
- The operator corrected both on 2026-09-24: Chapter 5 has already been taught, and this class, vector databases from scratch, came out of it.
- ZBS-SOW-03's "sequence conflict" and its open question Q2 are withdrawn.

The rule I'm taking from this: a file's date is not a plan. A plan comes from the operator or the brief.

## 1. The brief and its sources

- **The brief** is the operator's chat directives, transcribed verbatim and committed at `projects/zeobroadcastingstudio/briefs/2026-09-24-vector-databases-from-scratch.md`, sha256 `26ac5e9b…`, commit `6d7645a7`. There was no R-33 file. The operator has not yet confirmed the transcription.
- **What the operator added in chat afterwards:**
  - "content for 90 minutes";
  - "we are not using chroma live";
  - "students should be able to follow completely by just looking at the cards, even if the audio is out";
  - "ultra polished animations that are interesting and engaging and entertaining", not slides.

  These are quoted here because chat is not the record. A `-v2` brief should hold them if the operator wants them there.
- **Sources** are kept on the work volume, listed with their hashes in readback-01. They were read as data:
  - `vectordb.pdf`: Tom Yeh's "AI by Hand" vector-database worksheet. I used its method with our own numbers, credited on every by-hand card. One correction: the worksheet calls its projection step "indexing", and a projection is not an index.
  - The "Building an RNN from Scratch" note gave the teaching method: integers, then one-hot, then an embedding matrix, then weights learned from a loss.
  - `rag-embeddings-scratch.md` is an auto-caption webinar transcript plus a scraped article. Not borrowed: its hand-nudged "training", its fixed "attention" matrix, and its similarity scores computed from random weights.

## 2. What was built (all on `origin/zbs/class-2026-09-24`)

| Commit | What |
|---|---|
| `647864c` | Two new studio instruments. **MATRIX LAB** lays matrices out as an equation, with a sliding focus band, values flowing into result cells, staggered cell entrances and crossed-out ReLU zeros. **EMBEDDING SPACE** has gliding points, rotating arrows, sweeping angle arcs, links that draw on, and stacked labels for crowded points. The schema, renderer, CSS, gallery examples, tests and docs are included. No new dependency. |
| `6308186` | **The lab**, `public/lessons/vector_db_lab.py`. It uses only the Python standard library (`argparse`, `json`, `math`, `random`), course content under ruling r1 §4.1. It has:<ul><li>skip-gram training of 2-number word vectors on 12 constructed notes from Lucy's shop;</li><li>note vectors built by mean pooling and normalization;</li><li>a store shaped like Chroma's API (`add`, `query`, `update`, `delete`, `where`), with the three distances Chroma documents;</li><li>the stale-note demonstration;</li><li>the by-hand pipeline;</li><li>a small navigable-small-world graph search with an `ef` setting.</li></ul>**The generator**, `scripts/authoring/vector-db-class.mjs`, turns `--json` output into 54 cards and `CLASS-ITAM-2026-09-24.md`, so no number on screen is typed by hand. **The lesson test** runs the Python shown on 5 cards. **The execution receipt** is in `docs/editorial/lesson-evidence.md`. |
| `e6c9e2d` | Fixes from the rendered review (§3). |

**Structure:** 84 planned minutes on timed cards, in four cuttable parts plus an opening and a close. The generated `CLASS-ITAM-2026-09-24.md` has the card script.

- Part 1, "A word is not a number": integer ids, one-hot vectors, and the embedding lookup as a matrix product.
- Part 2, "Learning where words live": a sliding window makes training pairs, one real gradient step, 120 epochs animated, the loss, cosine, length against direction, normalization.
- Part 3, "One vector per note": the by-hand pipeline for three notes, what mean pooling forgets, what a trained model does differently, notes on the unit circle.
- Part 4, "Store and retrieve, like Chroma": search by hand (25/9 against 9/9 and 3/9), the whole store as one product, our code morphing into Chroma's, graph search with ef=1 against ef=3, "the nearest memory may be wrong", filter or delete.

Each part has a four-minute "your turn" card that shows its task and prediction on screen, and an answer card follows it.

**Sound-off:** every animation step carries its title and caption on screen, and every exercise has an on-screen answer.

**Not asserted:** production model quality, database speed, or any Chroma behavior beyond its documentation (readback-06). Chroma is not installed or run, as the operator confirmed.

## 3. Rendered review (seat's structural check, not a quality verdict)

- **Capture:** every cue and every reveal step, 115 frames at 1920×1080, from a controller on loopback only. Frames at `e6c9e2d` are in `frames-e6c9e2d/` (readback-05).
- **Fixed in `e6c9e2d`:**
  - The 24-column lookup was illegibly small and clipped. It now shows six columns times a column vector.
  - On the unit circle the graph links were invisible. The graph is now a diagram built from the lab's own graph and search.
  - The Chroma line clipped at the panel edge.
  - The "Σ÷3" operator overlapped a grid.
  - Two readouts printed "1" and "0.5"; they now show two decimals.
  - The matrix header called lab-computed values "authored".
- **Known and accepted:**
  - At epoch 0, 15 points sit near the origin. That is the true starting state, with labels stacked.
  - The loss stat card rounds 1.617 to 1.6.
- **Not done:**
  - Phone-size checks.
  - A reading aloud against the planned durations.
  - An evidence-bound self-review (`episode-review`). So `content:verify` would fail for this episode, as it already does for `rasa/2026-09-23-mantle-context` (ZBS-SOW-03 §1.3).
  - The operator's judgment, which is the only acceptance.

## 4. Show day (ruling r1 §6)

In the operator's own checkout:

```
cd /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio
git fetch origin
git checkout --detach origin/zbs/class-2026-09-24
make today
```

- **The commit you should be on:** `e6c9e2da4a40b7e0c8f967986d0d05b8db6247ab`, which `git rev-parse HEAD` prints. It is also named in the class sheet, via ZBS-SOW-04.
- **After the show:** `git checkout main && git pull --ff-only`.
- **Nothing new on show day:** no `yt-auth`, and schedule the broadcast the way 09-17 was scheduled.
- **The break is optional.** The class sheet has skip rules for it.

## 5. Ruling items carried

- **r1 §2 item 5:** the boot template is still to be delivered after the class. Its sha256 goes in the next SOW.
- **r1 §7:** done in ZBS-SOW-03 §4.
- **r1 §3:** no PR opened yet. After the class:
  - the PR for `zbs/class-2026-09-24`, under the interim merge rule, with the gate output cited at its head;
  - the `make verify` PR.

  Each counts against R-32c.

## 6. Resume pointer

- Read the operator's verdict on #735 or in chat.
- Every change goes through the generator or the lab, never by hand-editing a card, then:

```
node scripts/authoring/vector-db-class.mjs && make check && npm run build
```

- Recapture with `/Volumes/ZeoWork/tmp/zbs/scratch/capture-class.mjs` against `make start`, never `make today`. Push, and file the round.

**Channel audit:** all decisions and requests this session are filed in the SOW chain: yes. The operator's four chat constraints are quoted in §1.
