---
sow: zbs
n: 3
rev: 1
created: 2026-09-24
updated: 2026-09-24
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: RECON
title: "ZBS Z-B recon: how to structure a 90-minute 'vector databases from scratch' class in this studio; ruling r1 §7 hook readback; content:verify already red on main"
requested_by: "operator directive 2026-09-24 ('we want to teach vector databases from scratch for our class tomorrow … do a hard recon to identify how to best structure the 90 minutes'), zbs#1 §5, elders' ruling r1 on ZBS-SOW-02 (issue #735) §6-§8"
authority: "ZBS-SOW-01 §5; elders' ruling r1 on ZBS-SOW-02"
charter: "ZBS-SOW-01-charter-2026-09-23.md sha256 c193fae0fbaab71e892869a7f74d3684947d5a0bb79a1ac629685837276d51da"
rulings_received:
  - "elders' ruling r1 on ZBS-SOW-02 (doc ZEO-zbs-elders-ruling-sow-02-recon), rodriveracom/org-zeroemployeeorg#735 comment 3, created 2026-09-24T00:05:25Z; body copied verbatim in evidence readback-05"
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs
branch: main
records_branch: records/zbs
records_path: projects/zeobroadcastingstudio/sow/zbs/
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-03/
last_host: Mac-mini
last_head_sow_repo: d9d3b9ee35e7b9339258b1efea439dd9fbee8ea9
last_head_work_repo: a3326a993e4239ca56418da06679588613bdd162
issue_first: true
ledger:
  - claim: Z-B structure recon for a 90-minute vector-databases class
    state: FINDING
    commit: this commit
    check: "every constraint in §1 cites a repo file:line or a readback in evidence/zbs/ZBS-SOW-03/; the plan in §2 is a proposal and is not built; the operator's brief governs where it differs"
  - claim: ruling r1 §7 pre-push hook readback
    state: FINDING
    commit: this commit
    check: "readback-01: .githooks/pre-push sha256 e7c7c20d… equals the pinned entrypoints/pre-push-entrypoint-v1.sh; the pinned wrapper sha256 6e692246… equals the digest hard-coded in the hook; bin/zeo-org-governance sha256 67c32c2f…; what the wrapper executes is UNKNOWN, since the ruling said not to read further"
  - claim: Z-B the ITAM class of 2026-09-24, built from its brief
    state: HELD
    commit: none
    check: "none — waiting on the operator's two brief files and their sha256 in /Volumes/ZeoWork/tmp/zbs/inbox/; the operator judges the material by eye"
---

**Created:** 2026-09-24 · **Last-updated:** 2026-09-24 · **Status:** `HELD`, waiting on the operator's brief files. · **Lifecycle:** RECON

# ZBS-SOW-03: how to structure the 90 minutes

The operator's directive (2026-09-24): *"we want to teach vector databases from scratch for our class tomorrow … do a hard recon to identify how to best structure the 90 minutes."* The operator has two files for the stream, and they have not arrived yet. This SOW is the recon. It is a proposal, and the brief overrides it wherever they differ.

**On numbering.** The elders' ruling r1 (§8) expected ZBS-SOW-03 to be the delivery SOW. The operator asked for this recon first, so the recon is SOW-03 and the delivery will be ZBS-SOW-04. It carries ruling r1 §2 item 5 (the boot template, after the class).

**Clock** (readback-04). The class is at 2026-09-24 18:00 America/Mexico_City, which is 2026-09-25T00:00Z. At filing (about 03:05Z) that is about 21 hours away.

**Sources.** Three read-only recon passes over the work repo at `a3326a9`, checked by hand where they bore on a decision. The readbacks are in `evidence/zbs/ZBS-SOW-03/`. Paths below are in the work repo.

## 1. What constrains the structure

### 1.1 The two formats this studio already has

| | ITAM live class (precedent: 2026-09-17) | Book workshop (19 `book-ch*` episodes) |
|---|---|---|
| Length | "80 min · 4 cuttable parts" (`CLASS-ITAM-2026-09-17.md:3`); 76.75 planned minutes on timed cards (readback-03) | exactly 6 × 15:00 = 90:00 (`scripts/book-series/author.mjs:60-93`) |
| Per part | Part 1: 12 cards, 16.0 min. Part 2: 15 cards, 20.25 min. Part 3: 15 cards, 18.0 min. Part 4: 18 cards, 21.0 min. Opening: 1.5 min (readback-03). | section 0:30 → mechanism visual 3:30 → inspect or demo 3:00 → viewer investigation 6:00 → reveal 2:00 (`author.mjs:49`, `docs/book-series/README.md:35`) |
| Break | ☕ BREAK 10 after Part 2, about 40 minutes in (`CLASS-ITAM-2026-09-17.md:25`) | none |
| Learner work | polls and questions inside the parts | 36 minutes of investigation (6 × 6) |
| Shape | SECTION → QUESTION → slides/code/diagram/replay → TAKEAWAY; one deliberate "break it" part; one real-failure part | the same five cards in every part |
| Enforced by | nothing (convention) | `validateBookPlan` (`src/book-series/schema.ts:11-22`), only for episodes with a `book:` block (series `sovereign-agent-19`, chapter 1–19). A vector-databases class is not a book chapter, so nothing enforces either format. |

### 1.2 What the studio can show

The card kinds are listed at `src/content.config.ts:37`. The ones that fit this topic:

- **`retrieval` simulation.** It fits nearest-neighbour ranking: 2–4 documents, a score from 0 to 1, re-ranking, and at most one selected result (`src/visuals/schema.ts:19-22,112-114`).
  - There is a ready-made precedent, **"The nearest memory may be wrong"** (`src/visuals/examples.ts:32-40`). An old 2023 refund policy outranks the current 2026 one on similarity (0.92 vs 0.78) until date and scope re-rank it.
  - Its scores are supplied, not computed (`docs/visuals/README.md:11`). For a from-scratch class, the displayed scores should come from the lab's printed output.
- **`diagram` with packets and state pills.** This is the only native way to show index structures: centroids, inverted lists, and a query hopping between nodes (`src/components/overlay/Diagram.tsx:94-121`).
- **`code` cards with scrollycoding,** at most 16 lines and 46 characters per line in a panel, 68 in `mode: wide` (`src/lib/live-model.ts:99,127-131`).
- **`replay`.** A `.log` file works; `asciinema` is not installed (readback-04). A `.log` captured from a real lab run is honest, recorded output.
- **`stat`** for comparison counts, **`compare`** and **`ledger`** for vectors side by side, **`poll`**, and **`question`/`takeaway`**.
- **No native 2-D scatter plot, vector arrows, angle or Voronoi graphic.** Diagram layout snaps x/y to a grid (`src/lib/diagram-layout.ts:20-43`).
  - The workable path is a square SVG or PNG generated from the lab's own fixture vectors, placed under `public/episodes/profrod/<id>/`, and shown on an `image` card with zoom and circle/arrow marks (`content.config.ts:104-114`). The marks layer stretches, so the image must be square (`src/components/overlay/Panels.tsx:42-44`).
  - Generating it uses the repo's Node toolchain. It is not new Python tooling (ruling r1 §4.3), and needs no new dependency.

### 1.3 What the editorial contract demands of a new episode

- **The `editorial:` block** is strict Zod (`src/editorial/schema.ts:4-37`). It needs audience, promise, misconception, scope exclusions, objectives with checks, evidence with kind, source, locator, claim and limitation, beats, and a takeaway.
- **Every cue needs `teaching`** (`:74`). Every lesson cue needs `notes` and a positive `duration` (`:88-89`). Every beat and objective must be used by at least one cue (`:91-92`). `visual.form` must match the cue kind (`:58-62`).
- **Audience:** `amanda`. She knows Python, data analysis and experimentation; her job is turning a notebook into an application she can run, test and explain (`src/editorial/audiences.json:8-9`). This matches ITAM precedent (`2026-09-24-voice-agent-latency.yaml:33-40`).
- **Lesson code:** Python, standard library only, deterministic and offline (`README.md:32`; `public/lessons/*.py` import only stdlib modules). The course content is allowed by ruling r1 §4.1.
  - Displayed code is tested by running the slide's code body against the lesson module in `scripts/editorial/lessons.test.mjs:6-22`. A new case must be added there, because the paths are hard-coded.
- **U.S. conventions:**
  - `content:market` fails on British spellings. This topic is exposed on "normalise" and "centre", which must be "normalize" and "center" (`src/editorial/market.ts:29-33`).
  - Any money must be labelled USD, in integer cents.
- **Honesty rules:**
  - constructed vectors are examples, not measurements;
  - no invented sources or benchmarks (`.agents/skills/broadcast-brief/SKILL.md:26`; `docs/editorial/README.md:26`);
  - no lived experience attributed to the Prof Rod character (`.agents/skills/broadcast-voice/SKILL.md:10,28`).
- **`content:verify` is already red on `main`** (readback-02). `rasa/2026-09-23-mantle-context` from PR #10 has no stored review. Every other episode passes with a self-review scoring 90.
  - It is not part of the named gate (`make check && npm run build`, ruling r1 §3), so it blocks nothing.
  - A new episode would need its own honest, evidence-bound self-review to pass it (`.agents/skills/episode-review/SKILL.md`). A review is never fabricated to reach 88.

### 1.4 Continuity with the course

- **Vector search is new material.** Nothing in the repo computes embeddings, dot product, cosine or nearest neighbours.
- **Its home in the arc** is ch05's "selection" stage. ch05 covers durable memory: persistence, selection and delivery are separate stages. Deleted memory can come back through older results. Context assembly is bounded by session and byte budget (`src/content/episodes/profrod/book-ch05-durable-memory.yaml:71-89`).
  - A vector store is one way to do selection. A from-scratch class can reuse ch05's rules: provenance stays with each result, sessions are isolated, a deletion must also leave the index, and similarity is not truth.
- **Running example:** Lucy's ice-cream shop. The agent drafts orders and never purchases (`CLASS-ITAM-2026-09-17.md:49`). SKUs are `SKU-VANILLA`, `SKU-STRAWBERRY` and `SKU-CHOCOLATE`. Money is USD integer cents, for example 250 and 275 (`docs/editorial/AMERICAN-AUDIENCE.md:42`).
- **Sequence conflict:** the 09-17 outro promised "Chapter 4: durable state in SQLite … Next class, we give it a memory that survives" (`src/content/slides/profrod/2026-09-17-agent-loop/65-outro.md:5-9`). A vector-databases class breaks that promise unless its opening says why. This is open question Q2.

## 2. Proposed structure

**The recommendation is Plan A:** the ITAM live-class shape (four cuttable parts and a break), with book-workshop investigation windows inside each part.

Why this plan:

- It is the precedent for this slot, show and audience.
- It keeps the break the operator used on 09-17.
- It gives four standalone videos for `make cuts`.
- It still gives about 20 minutes of real learner work, where the 09-17 class had mostly polls.

### Plan A: 90:00 with the break inside

| Clock | Part | Beat and visible proof | Learner work | Takeaway (draft) |
|---|---|---|---|---|
| 0:00–0:04 | Opening | standby, title, "why vectors, and why after ch05" (Q2), subscribe CTA, intro | — | — |
| 0:04–0:21 | **1 · Nearness is a number** | Question: a customer asks for "something like vanilla, but dairy-free", and a keyword search over Lucy's notes finds nothing. Turn notes into vectors: a constructed 2-D plot (image card), then dot product, length and cosine on a scrollycoded card. Replay a real lab run. | 5 min: predict the nearest note for three queries, then run `vector_lab.py` | You choose the metric before you trust a ranking. |
| 0:21–0:38 | **2 · The smallest vector database** | A row is (id, vector, text, source, session, created). Insert refuses a wrong dimension or NaN with `ValueError`, in the course's style. Exact top-k counts its comparisons (stat card). A metadata filter covers session isolation (ch05). | 5 min: add a note, predict the new top 3, run it | Exact search is the answer every faster index is measured against. |
| 0:38–0:48 | ☕ BREAK 10 | Director button; the drift display reads about +10:00 afterwards (`Prompter.tsx:36-41`) | — | — |
| 0:48–1:05 | **3 · Faster, and what it costs** | Comparisons grow with n × d, counted by the lab, not timed. Build a small IVF index: k-means centroids with a fixed seed, and probe `nprobe` lists (diagram with packets). Measure recall@k against exact search. **The break-it moment:** at `nprobe=1` the index misses the true neighbour. HNSW is named only through its paper (Q5). | 5 min: change `nprobe`, predict recall and comparisons | An index trades recall for work. Report both numbers. |
| 1:05–1:22 | **4 · The nearest memory may be wrong** | The `retrieval` instrument, fed with the lab's scores: the old refund policy outranks the current one. A deletion leaves the vector in the index, the ch05 leak re-enacted, then a tombstone or rebuild fixes it. Provenance travels with each result. | 5 min, the transfer task: a new query on new data, and a malformed vector rejected | Search selects candidates. Provenance and deletion decide what reaches the model. |
| 1:22–1:26 | Close | recap cheat card, community CTA, outro naming the next class | — | — |
| 1:26–1:30 | Buffer | 4 minutes. On 09-17 the plan was 76.75 minutes against an 80-minute slot (readback-03). | — | — |

- **Budget:** about 68 planned minutes of teaching, a 10-minute break, 8 minutes of opening and close, and a 4-minute buffer. That makes about 45–55 cards (09-17 had 65 in 80 minutes).
- **Skip rules for the sheet:** if the class is more than 3 minutes over entering Part 3, cut the HNSW paper card and one poll. If it is more than 3 minutes over entering Part 4, shorten the Part 4 investigation to 3 minutes.

### Plan B: the book workshop, 6 × 15:00, no break

Six parts:
1. nearness;
2. the metric;
3. exact search;
4. the index;
5. recall;
6. forgetting and provenance.

It gives 36 minutes of learner investigation and six 15-minute videos. Pick it only if the students code along live for the whole class and the operator drops the break (Q1, Q3). It is more work to author: 30 cards, but every one with a reveal and an investigation.

### What gets built for either plan

- **`public/lessons/vector_lab.py`:** standard library only (`math`, `random` with a fixed seed, `argparse`, `json`). It holds:
  - constructed fixture vectors, labelled as constructed;
  - optionally, a hashed bag-of-words embedder. It is a real computation, and honest about being lexical, not semantic, which shows the difference between keywords and meaning;
  - cosine, exact top-k, IVF build and search, recall@k, and delete with a tombstone;
  - `self_test()` and a `--self-test` flag, in the `latency_lab.py` pattern.
- **One new case in `scripts/editorial/lessons.test.mjs`** that runs the displayed code. It must also be added to `npm test`.
- **The episode** `profrod/2026-09-24-vector-databases` (id to be confirmed), with an `editorial:` block and one card per file, on branch `zbs/class-2026-09-24`.
  - The existing `2026-09-24-voice-agent-latency` draft is not touched.
- **Replays** as `.log` files captured from real lab runs.
- **A square scatter image** generated by a Node script from the lab's fixture vectors.
- **`CLASS-ITAM-2026-09-24.md`** in the 09-17 format, with the ruling r1 §6 show-day lines and the final SHA.
- **Gate:** `make check && npm run build`; `content:lint` and `content:market` for the episode; a rendered-cue and reveal-step review with `make phonecheck` on a loopback-only controller (`make start`, never `make today`) in the stream's worktree; and an honest self-review.

### Delivery targets

- **Draft branch pushed by 2026-09-24T15:00Z,** nine hours before the class, so the operator has time to judge it by eye and ask for a round of changes.
- **Final SHA and class sheet by 2026-09-24T20:00Z.**
- If the brief arrives after about 06:00Z, the stream reports the new targets at once.

## 3. Open questions for the operator

The brief answers these; the stream asks rather than guesses (R-33e item 7).

1. **Does the 90 minutes include the 10-minute break?** Plan A assumes it does.
2. **Where does the class sit in the course?** Is it "Chapter 4" or an interlude? The 09-17 outro promised SQLite. And does it take the ITAM playlist and the date `2026-09-24` in place of the voice-latency draft?
3. **Do students code along live** with Python 3 on their own machines, or watch and run it afterwards? This sets the investigation minutes, and chooses between Plan A and Plan B.
4. **Real embeddings?** A real embedding model needs a model or an API, a network, credentials and a dependency. It is excluded unless the brief says otherwise. The proposal uses constructed vectors plus a lexical hashed embedder, both labelled as such.
5. **Named products** (pgvector, FAISS, Chroma and the rest) and HNSW:
   - Product claims need current primary sources (`broadcast-brief/SKILL.md:26`).
   - Unless the brief supplies sources, products are out of scope. HNSW is named only by its paper, which the operator verifies before air: Malkov and Yashunin, arXiv 1603.09320. I have not checked that reference against the source in this session.
6. **Depth:** stop at exact search with metadata and deletion, or build the IVF index as in Plan A?

## 4. Ruling r1 §7: the pre-push hook (readback-01)

| Item | Value |
|---|---|
| Hook | `org-zbs/.githooks/pre-push` (`core.hooksPath=.githooks`), last changed at 13726226 on 2026-09-12, "Select qualified private Go governance hook"; sha256 `e7c7c20d82c91894810b81f47d0c6b9e3c6bb6eb818354bf7362ed17af8536b3` |
| Pin root it resolves | `$HOME/.local/share/zeo/org-governance-hook-v1` (mode 700). It checks ownership, mode and the digest of the wrapper before `exec`. |
| Wrapper it executes | `wrappers/pre-push-batch-v7.sh`, sha256 `6e6922466fe72284a704bb342df4f8f87d56309fda6b3f878ca7e609d0ddc8c2`, which equals the digest hard-coded in the hook |
| Other files in the pin | `entrypoints/pre-push-entrypoint-v1.sh`, sha256 `e7c7c20d…`, byte-identical to the hook; `bin/zeo-org-governance`, 12,904,098 bytes, sha256 `67c32c2f9910e30f28ecaf328efbcd251c7747aebd649a623d5af877293e662c`; `pin-v1.txt`, not read |
| What the wrapper runs | UNKNOWN. Not read, per the ruling. That `bin/zeo-org-governance` is the Go check that printed "exact Go governance passed" is likely, not verified. |

## 5. Resume pointer

- **Next act:** when the operator names the two files and their sha256:
  1. Hash-check each file.
  2. Commit them verbatim under `projects/zeobroadcastingstudio/briefs/2026-09-24-<slug>[-N].md` on `records/zbs`, and push.
  3. Reconcile §2 with the brief.
  4. Build on `zbs/class-2026-09-24` from `origin/main`.
- **The work worktree** has `node_modules` installed. The gate line is in ZBS-SOW-02 §4.

**Channel audit:** all decisions and questions this session are filed in the SOW chain: yes (§3; ruling r1 is cited, and its body is kept in readback-05).
