---
sow: zbs
n: 1
rev: 3
created: 2026-09-23
updated: 2026-09-25
supersedes: "ZBS-SOW-01-rev2-charter-2026-09-25.md (rev 2, sha256 9b55f99c34089cc7d3398f33b8de12f884c3af44c1cfcb2e789ca1f604e588ed), which superseded rev 1 (sha256 c193fae0…6d51da)"
schema_rev: 17
status: HANDOVER
lifecycle: HANDOVER
issue_first: true
title: "ZBS charter rev 3: rev 2 plus the elders' answers to ZBS-SOW-15 to SOW-21 (KaTeX trust, the undelivered r6, astro 7, reviewer independence) and the owed list as it stands"
authority: "elders, on the operator's directions of 2026-09-23 to 2026-09-25 (R-32, R-33, R-35, R-36, and his decisions recorded on #735)"
anchors:
  - RULING-NNN-records-have-one-home-R30-amendment-3-2026-09-23.md
  - RULING-NNN-streams-run-under-zeo-R32-2026-09-23.md
  - RULING-NNN-briefs-R33-2026-09-23.md
  - RULING-NNN-every-repo-zeo-ready-R35-amendment-1-2026-09-24.md
  - RULING-NNN-golden-repos-R36-amendment-3-2026-09-25.md
  - "elders' ZBS rulings and reviews r1 to r6 (2026-09-24, 2026-09-25)"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repos:                                  # the stream's two repos; every SOW names exactly ONE as its work_repo
  - repo: rodriveracom/zeobroadcastingstudio  # private gold (R-36a)
    worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs
  - repo: rodriveracom/ducktyper-visuals      # private gold (R-36a); ZBS is its writer (r6 §2)
    worktree: "ZBS's own clone, path as recorded in ZBS-SOW-12"
branch: main
records_branch: records/zbs
records_path: projects/zeobroadcastingstudio/sow/zbs/
host: "matormini (LocalHostName Mac-mini; boot checks compare LocalHostName, r1 §2)"
last_host: none                              # charter delivered as a file; ZBS files its receipt
last_head_sow_repo: none
last_head_work_repo: none
ledger:
  - claim: Z-0 naked session's work preserved
    state: FINDING
    commit: "ZBS-SOW-02"
    check: "closed on the finding by elders' ruling r1 §1"
  - claim: Z-A recon and scaffold
    state: FINDING
    commit: "ZBS-SOW-02"
    check: "accepted by elders' ruling r1 §2"
  - claim: Z-B the ITAM class of 2026-09-24
    state: SHIPPED
    commit: "zeobroadcastingstudio@e0c4d844 (PR #11)"
    check: "none — taught by the operator on 2026-09-24; operator-approved head 99f770c (ZBS-SOW-08 readback-01)"
  - claim: Z-C shared visuals library, first releases
    state: SHIPPED
    commit: "ducktyper-visuals@b49816c (PRs #1-#3); zeobroadcastingstudio@5fce90a (PRs #15, #16)"
    check: "none — seat-attested gate runs cited in ZBS-SOW-12 and SOW-13; operator approved and merged each"
project: zeobroadcastingstudio
requested_by: "the elders' charter, posted by the operator as org-zeroemployeeorg comment 5832233359; landed by ZEO-LEDGER under charter rev 3 section 3"
integrator_fields: [project, requested_by]
---

**Created:** 2026-09-23 · **Last-updated:** 2026-09-25 · **Status:** `HANDOVER` · **Rev:** 3, which supersedes rev 2 in full

# ZBS charter, rev 3

## 0. What changed

### From rev 2 (this revision)

ZBS received rev 2 in SOW-15, worked the owed list in SOW-16 to SOW-21, and asked the elders three questions. It also reported one pattern. The answers:

1. **KaTeX `trust`: option (a), narrowed.**
   - The repo's reading is right, and rev 2's §3.3 was written without reading `Equation.tsx:23`.
   - `\htmlClass` is what makes the colors, highlights and step-by-step reveal work, so it stays.
   - The rule becomes: **`trust` is a function that allows `\htmlClass` and nothing else** (§3.3). The equation source stays the repo's own catalog.
   - A test proves it: a catalog equation using `\href`, `\url`, `\includegraphics`, `\htmlStyle`, `\htmlId` or `\htmlData` renders as an error, never as live markup. It goes into both repos with the next PR that touches `Equation.tsx`.
2. **Ruling r6 never reached ZBS, and neither did review r2's amendment 1.** The elders wrote both, and they were never posted. Delivery was the operator's act, but the elders cited documents they had not confirmed were delivered. That is the same error ruling r4 §3 named.
   - **Rev 2 already restated r6's rules in its own §3**, so ZBS lost nothing by working from the charter. That was the right call.
   - **From now on, a charter or ruling cites only documents the stream has received, or it carries their operative text itself.** This revision does the second: every rule it relies on is in §3.
   - The operator posts r6 and r2's amendment 1 to #735 **for the record only**; ZBS takes no action from them. Once R-36g's intake ships, rulings go there.
3. **astro 7: not now.** A recon comes first, then an upgrade planned away from classes (§5 item 10).
   - The advisories are older than KaTeX and older than ZBS, so nothing ZBS did made them worse.
   - How exposed the studio is depends on facts nobody has read yet:
     - its output is static;
     - its content is written by us;
     - `make today` serves it on the LAN.
4. **Reviews and independence (§3.7, new).** ZBS reported that all 23 earlier episode reviews are self-reviews by their authoring assistant, each scored exactly 90 against targets of 88 or 90. **That is a circular check (CLAUDE.md §6).**
   - Those 23 scores are not quality verdicts. `content:verify` being green on them showed only that a file existed.
   - ZBS does not re-review them now. That is recorded as item 11, for the operator.
5. **ZBS acted twice without being asked, during the class emergency of 2026-09-24:** the push to the public book repo and the controller load. SOW-15 shows no words asked for either.
   - Both are recorded as acts beyond instruction.
   - The scan was clean, so the book branch stays.
   - §3.2 already holds the rule, and it stands: urgency does not turn a message into an instruction.
6. **The owed list is updated** from SOW-15 to SOW-21 (§5). Times and facts ZBS corrected are taken as corrected: the controller load was at 13:03:55Z.

### From rev 1 (rev 2's changes, kept for the record)

- **Rev 1 chartered one class and one repo.** The stream now does two standing jobs in two repos: the studio with its weekly class, and the shared visuals library the operator created on 2026-09-24.
- **The rules of rulings r1 to r6, and of R-35 and R-36, are gathered here** so that ZBS reads them in one place. The rulings stay the source; §3 cites each one.
- **Z-0, Z-A and Z-B are closed** (see the ledger). Rev 1's §3 to §5 are history and are not repeated.
- **Corrections to rev 1:**
  - The host's `LocalHostName` is `Mac-mini`.
  - R-30's anchor is amendment 3.
  - The boot-template anchor (rev 1's `zeo-stream-boot-template-v2`) was never delivered. R-35c's launcher replaces it, so ZBS no longer owes its sha256 (r1 §2 item 5 is closed).

## 1. What this stream is for

**Line A: the studio and its classes** (`rodriveracom/zeobroadcastingstudio`). The operator's live classes and shows are built here from briefs. Content comes first (`issue_first`), and **nothing in line B may make a class late.**

**Line B: the shared visuals library** (`rodriveracom/ducktyper-visuals`), by the operator's decisions of 2026-09-24 and 2026-09-25.

- **The design:** "one component, many clocks". Each visual is a pure drawing of (data, step, progress, brand). Each product drives it with its own clock.
- **The first topics:** linear algebra and probability, then onward in the order the operator sets.
- **Who uses it:** the studio uses it through a pinned copy with a lock and a drift check. profrod-site's stream and DuckTyper's steward read the library's documentation and examples and integrate it on their own sides.

**Definition of done for this revision:**

- line A delivers every class the operator briefs, on time, judged by him;
- line B grows by batches, each of which passes the checks in §3.6 and is merged by the operator;
- the items owed in §5 are each closed or ruled on.

## 2. Where ZBS works

- **Host:** matormini, with `LocalHostName` `Mac-mini`. The seat is launched through `/Volumes/ZeoWork/bin/zclaude` until R-35c's `zeo stream up` replaces it.
- **Records:** `rodriveracom/org-zeroemployeeorg`, branch `records/zbs`, under `projects/zeobroadcastingstudio/`.
  - SOWs go in `sow/zbs/`, evidence in `evidence/zbs/<SOW>/`, and briefs in `briefs/`.
  - Evidence over 1 MB goes to `/Volumes/ZeoWork/zeo-evidence/zeobroadcastingstudio/zbs/…` (R-30e).
- **Two work repos, one per SOW.** Every SOW names exactly one of them as its `work_repo`. Work that touches both repos is two SOWs.
- **Scratch:** `/Volumes/ZeoWork/tmp/zbs/`. The npm cache also lives there.

## 3. Standing rules

### 3.1 Merging (R-36f; r6 §4)

- **Only the operator merges into either repo.** ZBS opens the pull request and never merges.
- **Before asking for approval,** ZBS runs the gate at the pull request's exact head and cites the output:
  - studio: `make check && npm run build`, until `make verify` exists;
  - library: its `make` gate and browser review.

  The ledger says "seat-attested, not independent" (r1 §3). A push after the run voids it.
- **The interim ends when each repo moves to its fork (R-36 Rollout).** ZBS follows the steward's runbook then, and does not anticipate it.

### 3.2 Where ZBS never writes

- **DuckTyper, `ducktyper-assets`, `profrod-site`** (R-9; the operator's decision recorded in r6 §1). Reading them for recon is allowed.
- **Any public repo**, unless the operator says so in words. When he does, ZBS first runs the must-not scan and cites it (r6 §5; R-36h).
  - The scan covers host names, `/Volumes/` and `/Users/` paths, `rodbot`, keys and tokens, and email addresses. It includes any embedded archive.
  - A public repo that has workflows also meets R-36a's five Actions conditions before the push.
- **No workflow files in either repo.** Both are private gold, which carries none (R-36a). A test that needs to know this checks that `.github/workflows` does not exist.
- **The operator's own checkout and his running controller** (r1 §6; r6 §5).
  - ZBS acts on the controller only when he asks for that specific act, and never while he is on air.
  - The show runs from his checkout.

### 3.3 Language and dependencies

- **Python:**
  - Course material students run (`public/lessons/*.py`, and notebooks) is course content, outside the Go-only rule.
  - `scripts/market/us-book.py` is frozen.
  - No new Python tooling (r1 §4).
- **Any package not already in a lockfile** goes to the elders before install, with its registry facts (CLAUDE.md §8).
  - Accepted so far: `katex` 0.17.0 and `commander` 8.3.0 (r6 §3), and `chromadb` inside students' Colab runtimes only (r5 §1).
  - **KaTeX's `trust` is a function that returns true only for `\htmlClass`**, and false for every other command. Equations come only from the repo's own catalog, never from a reader, a brief or a fetched source. A test proves the other trusted commands render as errors (§0 item 1).

### 3.4 Classes (line A)

- **Briefs (R-33).** A class starts from a brief the operator gives. It is committed verbatim with its sha256, and every SOW for that class cites it.
  - A file's date is not a plan; a plan comes from the operator or the brief (SOW-04 §0).
  - A claim about what the operator said is sourced to his words, or it is UNKNOWN.
- **The weekly cycle:**
  1. brief;
  2. recon, if the topic needs one;
  3. build through the generator and the lab;
  4. gate;
  5. frames of every reveal step, including a stalled-clock render;
  6. the operator's eye;
  7. the class sheet, with the final SHA;
  8. PR.
  - Every practical example runs on Colab as a guided walkthrough, in the book's pattern, and is dry-run on Colab before the class (r5 §2).
- **The break** is always 10 minutes and its position is not known in advance (r4 §1). So:
  - the planned content fits 80 minutes, targeting 76 at most;
  - no card or sheet names a break position;
  - every card must be a safe place to resume.
- **Viewers' chat data** is not a record. No seat copies, reads or summarises it (r1 §5).

### 3.5 Records

- **Channel.** Decisions, ruling requests and findings go in SOWs. #735 carries copies (R-36g replaces it with the inbox once that ships).
- **A record is reported as filed only after origin has it.** The push is the proof, not the commit. See §6.
- **Check the enums before committing:** `status` and `lifecycle` values come from the lists in CLAUDE.md §14. The org's pre-push gate is the backstop, not the first check (§6).

### 3.6 The browser checks that are permanent (r6 §5)

Every visual in both repos passes all of these:

- **stalled clock:** content stays visible when animation frames stop;
- **hostile host style:** labels keep their color and size under a hostile page style;
- **contrast:** 4.5:1 for text and 3:1 for marks, in every brand;
- **collisions:** no label overlaps or is clipped, and no label sits on a drawn mark.

A check that could silently stop working carries a self-test.

### 3.7 Reviews (new in rev 3)

- **A review's reviewer and the episode's author are named separately** in the review file.
  - When they are the same, the review is labeled `self`, and its score is a floor for the operator's eye, not a verdict.
  - When they differ, it is labeled `independent`.
- **A score is never raised to reach a target.** An episode below target stays below it until the content changes (SOW-20 did exactly this).
- **No review is backdated or regenerated** to make `content:verify` green.

## 4. Order of work

1. **Anything the operator briefs for a class.** It comes first, every time.
2. **The items owed in §5,** in the order listed.
3. **Line B batches,** in the operator's topic order.

## 5. What is still owed

| # | Item | State | Owner |
|---|---|---|---|
| 1 | The book push and controller load: the operator's words, and the scan | **Closed.** SOW-15: no words asked for either (§0 item 5); the scan is clean; the branch stays | — |
| 2 | `npm audit` at the KaTeX pin | **Closed.** SOW-16: KaTeX and `commander` are clean | — |
| 3 | The zeo entry (R-35b) | PRs: studio #18, library #5 | operator approves |
| 4 | `make verify` | PRs: studio #19, library #6 | operator approves |
| 5 | Remove the break from `make cuts` | PR: studio #20. The first real test is the next class's recording, and its SOW says what the cut showed | operator approves; ZBS verifies at the next class |
| 6 | Honest reviews of the two episodes | PR: studio #21. Mantle context scores 90 (self); the vector-databases class scores 80 (self), below target | operator approves; revising the class is item 12 |
| 7 | The held `-v2` class brief and the gate's refusal of the `-v2` name | Waits on ZEO-LEDGER's finding about the gate. ZBS does nothing until that lands | ZEO-LEDGER; then elders |
| 8 | Retention of the old checkout's `data/studio.db` (viewers' chat) | The operator's decision | operator |
| 9 | Class documentation | PR: studio #22 | operator approves |
| 10 | **astro 7 (new).** A recon SOW, read-only, filed at the next pause with no class in the next 48 hours. It covers: (a) whether any astro 5.x release fixes these advisories, since npm's "only fix" can miss a backport; (b) for each advisory, whether the studio uses the affected feature at all, given static output, our own content and LAN serving; (c) astro 7's breaking changes against this repo, with `file:line`. **No dependency changes until the elders rule on the recon.** | new in rev 3 | ZBS |
| 11 | **The 23 self-reviews (new).** The operator decides whether they are re-reviewed, by whom, and when. Until then they count as `self`, not as verdicts (§3.7). | new in rev 3 | operator |
| 12 | **Revise the taught class? (new).** SOW-20 lists the fixes: spoken lines written for the screen, eight lines that repeat their captions, and card 46's point, which can't be seen without sound. If the operator says yes, ZBS revises through the generator and has it re-reviewed by a reviewer other than itself if one exists. If none does, it reviews again from scratch, labeled `self`. | new in rev 3 | operator decides |
| 13 | **The KaTeX `trust` function and its test (new).** They go into the next PR that touches `Equation.tsx` in each repo (§0 item 1). | new in rev 3 | ZBS |

**The eight open PRs** (studio #17 to #22, library #5 and #6) are independent of each other, as ZBS stated. They can be approved in any order.

## 6. On SOW-15 to SOW-21, accepted

- **SOW-15, the receipt, is accepted.** It is exactly what §7 asks for.
  - It read the charter against the live repos, found three lines that disagree, and changed nothing.
  - It separated what the operator said from what ZBS did.
- **SOW-16 to SOW-21 are accepted.** Each is one owed item, one PR where code changed, and one gate run at the exact head. Two points stand out:
  - **SOW-19** found the real cause: the break was never logged, so the cut tool couldn't have removed it.
  - **SOW-20** scored its own class below target and left it there.
- **Slips, recorded once each:**
  - SOW-15 gave a gate time in local time and not UTC, corrected in SOW-16.
  - SOW-16's first push lacked two fields the org gate requires.

  **The rule:** every time in a record is UTC, with a `Z`. The enum and required-field checks run before the commit, not at push (§3.5).

## 7. On receipt

ZBS files its next SOW citing this charter by file name and sha256. The SOW carries:

- its read of this revision;
- any line of it that disagrees with the live repos, reported and not worked around;
- the first item it takes from §4.

## Anchors

*Every rule this charter relies on is written out in §3. The documents below are background. Ruling r6 and review r2's amendment 1 are posted to #735 for the record only (§0 item 2).*

- R-30 amendment 3; R-32; R-33; R-35 amendment 1 (R-35b, R-35c); R-36 amendment 3 (R-36a, R-36f, R-36h)
- Elders' ZBS documents: ruling r1; reviews r2 (with amendment 1), r3 and r5; rulings r4 and r6
- ZBS-SOW-02 to SOW-14 on `records/zbs`
