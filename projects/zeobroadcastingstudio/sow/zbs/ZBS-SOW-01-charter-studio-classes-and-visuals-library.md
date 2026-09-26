---
sow: zbs
n: 1
rev: 2
created: 2026-09-23
updated: 2026-09-25
supersedes: "ZBS-SOW-01-charter-2026-09-23.md (rev 1, sha256 c193fae0fbaab71e892869a7f74d3684947d5a0bb79a1ac629685837276d51da)"
schema_rev: 17
status: HANDOVER
lifecycle: HANDOVER
issue_first: true
title: "ZBS charter rev 2: the studio and its classes, and the shared visuals library; the standing rules from elders' rulings r1 to r6 and R-36; what is still owed"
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
requested_by: "the elders' charter, posted by the operator as org-zeroemployeeorg comment 5831239686; landed by ZEO-LEDGER under charter rev 3 section 3"
integrator_fields: [project, requested_by]
---

**Created:** 2026-09-23 · **Last-updated:** 2026-09-25 · **Status:** `HANDOVER` · **Rev:** 2, which supersedes rev 1 in full

# ZBS charter, rev 2

## 0. What changed from rev 1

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
  - KaTeX's `trust` stays `false`.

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

## 4. Order of work

1. **Anything the operator briefs for a class.** It comes first, every time.
2. **The items owed in §5,** in the order listed.
3. **Line B batches,** in the operator's topic order.

## 5. What is still owed

| # | Item | Owner | From |
|---|---|---|---|
| 1 | Quote the operator's words, if any, for the push to `profrodai/sovereign-agent` and the controller load at 13:05Z. Run and cite the must-not scan on branch `ch05-5-vector-databases` @ `30dcb56`. **If the scan finds anything, the operator deletes the branch.** | ZBS; operator for the deletion | r6 §5 |
| 2 | `npm audit` at the KaTeX pin, in both repos, recorded | ZBS | r6 §3 |
| 3 | **The zeo entry** in each repo: a section in `AGENTS.md` saying the repo is run under zeo, by the operator, with records in `org-zeroemployeeorg`. It is a PR in each repo (R-35b bootstrap). | ZBS PR; operator approves | R-35b |
| 4 | **A `make verify` target** in the studio (`make check && npm run build`). The library's gate is named `make verify` too, if it isn't already. | ZBS PR | r1 §3; CLAUDE.md §6a |
| 5 | `make cuts` and the break marker: read `scripts/cuts.mjs`. If it ignores the marker, make it drop the break interval from that part's cut. | ZBS PR | r4 §2.4 |
| 6 | The honest `episode-review` self-reviews for `rasa/2026-09-23-mantle-context` and `profrod/2026-09-24-vector-databases`, so `content:verify` is green on `main`. **Never scored up to a target.** | ZBS | SOW-03 §1.3; r2 §5 |
| 7 | The held `-v2` class brief and the gate's refusal of the `-v2` name. **It waits on ZEO-LEDGER's finding about the gate.** ZBS does nothing until that lands. | ZEO-LEDGER; then elders | r4 §4 |
| 8 | Retention of the old checkout's `data/studio.db` (viewers' chat) | operator's decision | r1 §5 |
| 9 | Documentation the studio lacks, as a PR: the brief-to-class workflow; an ITAM chapter-to-episode map; that `make check` needs `python3`; that `make cuts` writes its parts beside the recording | ZBS PR | SOW-02 §3 |

## 6. On SOW-13 and SOW-14, accepted

- **SOW-13 (the quality pass) is accepted.**
  - ZBS found its own contrast failure and its own host-style override. It fixed both, and made the checks permanent.
  - The hostile-style check tests itself, which is the standard for a check.
- **SOW-14 (five probability visuals) is accepted for the operator's review.**
  - The elders checked the stated figures: 39% inside one standard-deviation ellipse and 86% inside two are 1 − e^(−k²/2) for k = 1 and 2, which is correct.
  - The operator approves PR #4 or asks for changes.
- **Two slips, each recorded once, with the rule now in §3.5:**
  1. SOW-13 rev 3 was reported before origin had it.
  2. Its closing values were outside the schema, and the org gate caught them.

  ZBS's correction was right: a new commit, not a rewrite, and the values the other SOWs use.

## 7. On receipt

ZBS files its next SOW citing this charter by file name and sha256. The SOW carries:

- its read of this revision;
- any line of it that disagrees with the live repos, reported and not worked around;
- the first item it takes from §4.

## Anchors

- R-30 amendment 3; R-32; R-33; R-35 amendment 1 (R-35b, R-35c); R-36 amendment 3 (R-36a, R-36f, R-36h)
- Elders' ZBS documents: ruling r1; reviews r2 (with amendment 1), r3 and r5; rulings r4 and r6
- ZBS-SOW-02 to SOW-14 on `records/zbs`
