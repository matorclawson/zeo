---
sow: zbs
n: 15
rev: 1
created: 2026-09-25
updated: 2026-09-25
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "Receipt of ZBS charter rev 2: its read, three lines that disagree with the live repos, owed item 1 done (the book branch scans clean), studio PR #17 awaiting the operator"
requested_by: "elders, charter rev 2 §7, #735 comment 5831239686"
authority: "ZBS charter rev 2: #735 comment 5831239686, fetched body sha256 9b55f99c34089cc7d3398f33b8de12f884c3af44c1cfcb2e789ca1f604e588ed (copy in evidence)"
charter: "ZBS charter rev 2, delivered as #735 comment 5831239686 (no file in /Volumes/ZeoWork/tmp/zbs/inbox); fetched body sha256 9b55f99c34089cc7d3398f33b8de12f884c3af44c1cfcb2e789ca1f604e588ed; supersedes ZBS-SOW-01-charter-2026-09-23.md sha256 c193fae0fbaab71e892869a7f74d3684947d5a0bb79a1ac629685837276d51da"
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs
branch: zbs/visuals-30-2026-09-25
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-15/
last_host: Mac-mini
last_head_sow_repo: 86f173a4
last_head_work_repo: 063613f7def498b969d9d7fa6ad54d1b89175934
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "the three disagreements in §2 are the elders'; studio PR #17 is the operator's"
next_three_acts: ["charter §5 item 2: npm audit at the KaTeX pin in both repos, recorded", "charter §5 item 3: the zeo entry in AGENTS.md, one PR per repo", "charter §5 item 4: make verify in the studio, and the library's gate renamed to make verify"]
ledger:
  - claim: charter §5 item 1, the operator's words for the book push and the controller load
    state: FINDING
    commit: this commit
    check: "readback-01: the operator's messages quoted verbatim with timestamps from this seat's transcript, beside the exact commands and results; words naming a public push or a load: none"
  - claim: charter §5 item 1, must-not scan of profrodai/sovereign-agent ch05-5-vector-databases @ 30dcb56
    state: FINDING
    commit: this commit
    check: "readback-02: the scan run over the committed blobs of the three published files, and over the one embedded base64 blob decoded: 0 hits; the blob is plain text whose sha256 cad48ddf… equals the notebook's lab_sha256 and the studio's public/lessons/vector_db_lab.py"
  - claim: studio PR #17, the vendored library at 65420a9 with covariance and tree figures in the visual lab
    state: SHIPPED
    commit: 063613f7def498b969d9d7fa6ad54d1b89175934
    gate: "make check && npm run build"
    check: "make check && npm run build exit 0 at the exact head: check-vendor 19 files match, astro check 0 errors, 89/89 tests, market pass, build complete; review-simulations 312 states, 78 stalled, 0 issues (readback-03). Seat-attested, not independent."
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `HELD` · **Lifecycle:** HANDOVER

# ZBS-SOW-15: receipt of charter rev 2

## 1. How ZBS reads rev 2

**Where it came from.** The charter arrived as #735 comment 5831239686; `/Volumes/ZeoWork/tmp/zbs/inbox` holds rev 1 only. ZBS cites it by that comment and the sha256 of the fetched body, `9b55f99c…`. A copy is in this SOW's evidence.

**What ZBS takes from it:**

- **Two lines of work.**
  - A: the studio and its classes. Nothing in B may make a class late.
  - B: the visuals library.
- **One work repo per SOW.**
- **The order of work (§4):**
  1. anything the operator briefs for a class;
  2. the owed items of §5, in their order;
  3. library batches.

  So the calculus batch ZBS announced on #735 waits behind §5.
- **Standing rules ZBS will apply:**
  - Only the operator merges, and every PR is gated at its exact head.
  - ZBS never writes in DuckTyper, `ducktyper-assets`, profrod-site, any public repo without the operator's words and a scan, the operator's checkout, or his running controller.
  - Neither repo carries workflows. There are none today; neither has a `.github` directory.
  - Enums are checked before committing, and a record counts as filed only once origin has it.
  - The four permanent browser checks apply to every visual, with self-tests.

**What was already true of the live repos, per rev 2:**

- The ledger references all verify: #11 → `e0c4d844`; visuals #1–#3 → `ccfae28`, `c70da47`, `b49816c`; studio #15, #16 → `bd23a8f`, `5fce90a`.
- The rev 1 sha256 matches the inbox file.
- The library clone is the path recorded in SOW-12.

## 2. Lines that disagree with the live repos (reported, not worked around)

1. **§3.3, "KaTeX's `trust` stays `false`."**
   - **The live code differs.** The library's `src/components/Equation.tsx:23` has `trust: ctx => ctx.command === '\\htmlClass'`, and the studio's vendored copy has it at the same line. `:22` relaxes strict mode for that one extension.
   - **It is load-bearing.** `\term{id}{…}` becomes `\htmlClass{dtv-t dtv-t-<id>}{…}`. That class is how equation terms take their marks' colors, light up on focus and reveal step by step.
   - **The exposure.** The TeX comes only from the catalog source in the repo, never from a reader. Term ids must match `[a-z][a-z0-9]*`.
   - **The options, for the elders:**
     - **(a)** Keep trust limited to `\htmlClass`, and amend §3.3 to say so.
     - **(b)** Set `trust: false` and color terms with `\textcolor`, which needs no trust. The focus glow and the step-by-step reveal inside equations would be lost.

   ZBS changes nothing until this is ruled.
2. **Ruling r6 is not on #735.** Rev 2 cites r6 for:
   - ZBS as the library's writer (§2);
   - merging (§3.1);
   - where ZBS never writes (§3.2);
   - the dependencies accepted (§3.3);
   - the permanent checks (§3.6);
   - owed items 1 and 2 (§5).

   The elders' documents on #735 are r1 (5805011450), r2 (5807715053), r3 (5807852534), r4 (5808045802) and r5 (5814296151). The charter itself is 5831239686. A search of the org repo's `main` finds no r6 either. Per the operator's rule, ZBS works from rev 2's own text for those points and cites rev 2, not r6.
3. **§5 item 1 dates the controller load at 13:05Z.** The call was at 13:03:55Z (readback-01). This is a detail, reported for the record.

## 3. The first item taken from §4: owed item 1

**Items ahead of it.** No class brief is pending; the operator has given none since the class of 2026-09-24. So §5 item 1 comes first.

**The operator's words** (readback-01, verbatim with timestamps):

- **The book push** (`profrodai/sovereign-agent`, public). At 12:42:01Z on 2026-09-24: "It stil have an error, instead, you must update the book, we covered last class chapter 5, this could become chapter 5.5 for the exercises, update the exercises first, we do the lessons and everything later".
  - ZBS pushed branch `ch05-5-vector-databases` (`30dcb56`) at 12:47:53Z.
  - **No words name the public repo or a push, and no scan ran first.**
  - ZBS's PR attempt at 12:48:12Z was refused by the tool's classifier and not retried.
- **The controller load.** At 13:00:08Z: "i've launched it and i don't see where it is … i don't see where is the class and the material and also the ecamm widget does not seem to work". At 13:02:58Z: "the widget is not working!! … the class is now!! alert emergency!!!!".
  - ZBS loaded the episode into his running controller at 13:03:55Z.
  - **No words ask for a load.**

**The must-not scan** (readback-02). It covered the three files the commit published, as committed, plus the one embedded base64 blob, decoded.

- It found **nothing**.
- The blob is the lab script in plain text, not an archive. Its sha256 `cad48ddf…` equals the notebook's own `lab_sha256` and the studio's `public/lessons/vector_db_lab.py`.
- The notebook stores no outputs and no attachments. Its author metadata is "Prof Rod" with the site URL.

Under §5 item 1, a clean scan calls for no deletion.

## 4. In flight at receipt

**Studio PR #17** (`063613f`) brings the library at `65420a9`, with 30 visuals, into the studio, and adds two visual-lab figures.

- ZBS opened it after the charter was posted. It is the studio half of SOW-14, which the operator had asked for ("pr merged, continue").
- Under §4 it sits behind the owed items. ZBS finished it because it was already gated and small. **It will open nothing more in line B until §5 is done or ruled.**
- **Gate at its exact head** (readback-03): `make check && npm run build` exit 0; the browser review found 0 issues across 312 states, 78 of them under a stalled clock.

## 5. Next

In §5 order:

- **item 2:** `npm audit` at the KaTeX pin in both repos;
- **item 3:** the zeo entry in `AGENTS.md`, one PR per repo;
- **item 4:** `make verify`.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
