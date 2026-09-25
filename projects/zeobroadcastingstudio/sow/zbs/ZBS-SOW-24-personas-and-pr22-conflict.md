---
sow: zbs
n: 24
rev: 1
created: 2026-09-25
updated: 2026-09-25
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: SELF-CORRECTION
title: "The studio judges Prof Rod episodes against a retired persona contract; ZBS's class review (studio #21) did too. The frontier-lab profiles exist only as a profrod ruling draft, with contract v2 not yet frozen. Also: studio #22's conflict resolved"
requested_by: "operator 2026-09-25 (chat): 'i saw that you were working on personas, you must check there what currently profrod-site has. Remember that for profrod, we are now targeting those seeking to join frontier labs as members of the technical staff, that is our profile, we keep ben, priya and amanda but their profiles has shifted'; and the README conflict on studio #22"
authority: "ZBS charter rev 3 (#735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498) §3.2 (profrod-site and its records are read-only for ZBS), §3.7"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs
branch: zbs/docs-classes-2026-09-25 (the #22 merge commit); no branch for the persona finding
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-24/
last_host: Mac-mini
last_head_sow_repo: dfc7eece
last_head_work_repo: "783cf8d (main); fd5e90f86af7d6c9b5ef3a37e8134ab732c16c92 (PR #22 head after the merge)"
issue_first: true
standdown_cause: RULING-REQUESTED
standdown_ground: "which persona text the studio should hold, and when, is the operator's choice (§2); PR #22 needs his approval"
next_three_acts: ["on the operator's choice: either a studio PR that snapshots the frontier-lab profiles, provisional, or nothing until profrod freezes contract v2", "then fresh reviews of Prof Rod episodes against the new profiles, only when the operator asks (charter §5 items 11 and 12)", "confirm #22 and library #5 and #6 as they merge"]
ledger:
  - claim: studio PR #22's README conflict resolved by merging main, no history rewrite
    state: SHIPPED
    commit: fd5e90f86af7d6c9b5ef3a37e8134ab732c16c92
    gate: "make verify"
    check: "make verify exit 0 at the exact head: check-vendor 19 files match 65420a9, astro check 0 errors, 95/95 tests, build complete; GitHub reports #22 MERGEABLE"
  - claim: where the three Prof Rod personas are defined, and that the studio and ZBS's class review use the retired contract
    state: FINDING
    commit: this commit
    check: "readback-01: the studio's audiences.json at main 783cf8d (source pilot-v1 @ 2ff9f37); profrod-site main @ 895831f (personas *-v2.json, 2026-09-18); org-profrodai records/profrod @ 7c9db04, the ruling draft §6 and §0 with its sha256; a search finding no frozen contract v2"
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `HELD` · **Lifecycle:** SELF-CORRECTION · All times UTC

# ZBS-SOW-24: the Prof Rod personas, and studio #22

## 1. Studio #22

**What happened.** #22 conflicted with #19 on the same README line.

**The fix.** ZBS merged `main` into the branch (`fd5e90f`), with no history rewrite:

- the README line keeps both this PR's `python3` note and #19's `make verify` sentence;
- `docs/classes.md` step 5 now names `make verify`.

**Gate at the exact head:** `make verify` exit 0, 95/95 tests. GitHub reports it `MERGEABLE`.

**Library #5 and #6 are still open.** The operator said all branches were merged; those two were not.

## 2. The personas: where each version lives (readback-01)

| Where | What it holds | Date |
|---|---|---|
| **Studio**, `src/editorial/audiences.json` (`main` `783cf8d`) | Contract **v1**, snapshotted from profrod-site `quality/editorial/pilot-v1/personas` @ `2ff9f37`. Amanda turns a notebook into an app; Ben bounds implementations for a receiving team; Priya diagnoses AI applications | Issue 85 era |
| **profrod-site `main`** (`895831f`; the repo now answers as `rodriveracom/profrod-site`) | `quality/editorial/personas/{amanda,ben,priya}-v2.json`: the same profiles plus a U.S.-reader paragraph. Their "v2" is the American-audience revision, **not** the new contract. The site's tree has nothing about frontier labs | 2026-09-18 |
| **Profrod records**, `rodriveracom/org-profrodai` `records/profrod` @ `7c9db04` | A ruling draft, `…/PROFROD-SOW-09/02-ruling-rewrite-recon-verbatim.md`: `ruling: "XXX"` (number not yet bound), `status: ACTIVE`, from the operator's directive of 2026-09-24 | 2026-09-24 |

**What the ruling draft says.** Prof Rod is "the home for anyone preparing to apply for a member-of-technical-staff role at a frontier lab: applied AI and forward-deployed engineering as well as research and research engineering". Its §6 redefines the readers:

- **Amanda, the aspirant.** Data analyst, early-career data scientist or new CS graduate. She needs first-principles understanding she can rebuild at a whiteboard.
- **Ben, the crossover engineer.** Senior backend or full-stack, often forward-deployed. He needs intuition that changes his engineering decisions, and where it misleads.
- **Priya, the practitioner.** ML engineer or applied scientist. She needs correct, deep treatment with explicit assumptions.

It supersedes "the Issue 85 persona contract v1" and states: "No judge scores new or rewritten work against the retired v1 contract." Contract v2 is to be "drafted, reviewed and frozen before any automated scoring". **ZBS found no frozen contract v2.**

## 3. The self-correction

**ZBS's review of the 2026-09-24 class** (SOW-20, merged in studio #21) scored Amanda against the studio's snapshot, which is the retired v1. The class is new work. Its 80, and each gate reason, therefore describe fit to a reader the operator no longer targets.

- **The score stands as filed**, as a record of what was judged. It is **not a judgment of fit to the current Amanda.**
- The same applies to every stored Prof Rod review, all `self`, which charter §3.7 already treats as floors.
- The Rasa review is unaffected: its persona is Rasa's.

ZBS did not check the personas' currency before reviewing. **From now on, a review first checks that the studio's snapshot matches the current profile.**

## 4. Asked of the operator (on #735)

- **(A) Now.** A studio PR that snapshots §6's three profiles as `audiences.json` version 2, labeled provisional until profrod freezes contract v2.
  - Every Prof Rod review then goes stale, because the rubric hash changes, and `content:verify` turns red for those episodes. That is honest: they were judged against the retired reader.
  - No new score is produced until the operator asks for re-reviews.
- **(B) Wait** for profrod's frozen contract v2, then snapshot it. Meanwhile the studio keeps v1, recorded as retired.

ZBS changes nothing in the studio or in profrod-site until the operator chooses. The persona text is profrod's to freeze; the studio only copies it.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
