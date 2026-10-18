---
sow: zeo-ledger
n: 1
rev: 1
created: 2026-09-23
updated: 2026-09-23
supersedes: "the ZEO-LEDGER boot prompts v1 to v4, drafts that never launched; they are not read as instructions"
schema_rev: 17
status: HANDOVER
lifecycle: HANDOVER
issue_first: true
title: "ZEO-LEDGER charter: the org repo's keeper — its PR queue, its records, and one daily integration"
authority: elders, on the operator's direction of 2026-09-23 evening ("if you want zeo ledger, then let's launch it, provide everything for it"); R-30 amendment 3
anchors:
  - RULING-NNN-records-have-one-home-R30-amendment-3-2026-09-23.md
  - RULING-NNN-streams-run-under-zeo-R32-2026-09-23.md
  - RULING-NNN-briefs-R33-2026-09-23.md
  - RULING-NNN-runtime-keeps-itself-running-R31-amendment-4-2026-09-23.md
sow_repo: org-zeroemployeeorg
sow_worktree: "/Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger on matormini; ZEO-LEDGER-SOW-02 confirms the git-real path"
work_repo: same-as-sow_repo
work_worktree: "the same checkout for records; a separate worktree, org-integrate, which you create for integration only"
branch: main
records_branch: records/zeo-ledger
records_path: projects/zero-employee/sow/zeo-ledger/
last_host: none                      # charter delivered as a file
last_head_sow_repo: none
last_head_work_repo: none
ledger:
  - claim: L-0 the org PR queue is triaged, and the PRs the operator marks are merged
    state: PENDING
    commit: none
    check: "ZEO-LEDGER-SOW-02 lists every open org PR with a recommendation; each merge happened only on an operator approval of that exact head with its required check green, readback from the GitHub API"
  - claim: L-A records recon (R-30g step 1)
    state: PENDING
    commit: none
    check: "a FINDING SOW answering every §5 question with a retained readback or UNKNOWN, ending in the three proposals"
  - claim: L-B the first daily integration PR
    state: PENDING
    commit: none
    check: "one PR merging the records/* branches into main, with the procedure the elders approved after L-A, approved by the operator and merged"
project: zero-employee
requested_by: "the elders' charter file ZEO-LEDGER-SOW-01-charter-2026-09-23.md, delivered to ZEO-LEDGER's inbox by the operator; landed by ZEO-LEDGER under charter rev 3 section 3"
integrator_fields: [project, requested_by]
---

**Created:** 2026-09-23 · **Last-updated:** 2026-09-23 · **Status:** `HANDOVER`. This is a charter handed to the ZEO-LEDGER stream, which files from `ZEO-LEDGER-SOW-02` on. · **Lifecycle:** HANDOVER · **Rev:** 1

# ZEO-LEDGER charter

## 1. What this stream is for

The zeo org's record lives in one repo, `rodriveracom/org-zeroemployeeorg` (R-30). Until today nobody kept it:

- its CI has been dead since 2026-09-19, so its open PRs pile up;
- each running stream saves its reports on its own `records/<stream>` branch, and nothing collects them into `main`;
- the elders' rulings sit in the elders' project and in the streams' own copies.

**ZEO-LEDGER is the org repo's keeper.** It is the only actor that merges into the org repo's `main`, until the runtime's record service takes that job (R-30d, target stage). It does three things, in this order:

1. **L-0:** triage the org repo's open PR queue, and merge the PRs the operator marks.
2. **L-A:** find out what the records are and where, which is R-30g step 1.
3. **L-B:** start the daily integration of the streams' `records/*` branches.

**Definition of done for this charter:**

- the org PR queue is triaged, and every PR the operator marked for merge has merged or has a named blocker;
- the records recon is filed and reviewed;
- the first daily integration PR has merged.

It takes over from ZEO-RT the job R-30 amendment 3 gave it as acting integrator: the org PR queue. ZEO-RT keeps its own org PR, the one that moves the governance pipeline to the org venue (R-31e, option A).

## 2. What is known, and what is not

- **Running streams:**
  - ZEO-RT (matormini; records `records/zeo-rt`);
  - DuckTyper (matormini; its own records home, R-9, which you never touch);
  - POMAR (the MacBook Pro; records `records/pomar`);
  - ZBS (matormini; `records/zbs`), launching now.
- **The org repo's CI:** the required check is `ci/woodpecker/pr/owned-corpus-governance-v7`. It has had no agent since 09-19. ZEO-RT's PR moves it to the org venue; until that merges, no org PR can pass.
- **Waiting PRs known today:** #726, #727 and #731, pending since 09-22. There are probably more; ZEO-RT's SOW-18 and the operator say "all these PRs."
- **UNKNOWN:**
  - the full queue;
  - the ruleset on `main`, and who may merge;
  - whether the org repo carries the canonical corpus (`claude-md/`, `authoring/`, `roles/`, `ruling/`, `projects/`, `STATE.md`);
  - whether a Go validator exists;
  - where each ruling from R-17 to R-33 is.

## 3. L-0: the org PR queue (first, because it unblocks everyone)

1. **Now, read-only:** list every open PR in org-zeroemployeeorg, oldest first. For each, give:
   - number, title, author (which stream or session) and age;
   - what it changes, in paths;
   - whether it conflicts with `main`;
   - its required check's state;
   - whether its author stream is still running;
   - your recommendation: **merge**, **close as superseded** (name what supersedes it), or **ask its stream**.

   File it as **ZEO-LEDGER-SOW-02**, push it, and notify the operator.
2. **The operator answers the list in one reply.** Nothing is closed or updated before that answer.
3. **Once ZEO-RT's pipeline PR has merged,** bring `main` into each PR the operator marked for merge (`gh pr update-branch`), one at a time. Wait for its check.
4. **Merge only when the operator has approved that exact head and its required check is green,** read from the GitHub API at that moment, never from notes. Use a merge commit.
5. **An approved PR gets nothing more pushed to it.** If it needs a follow-up, that goes in a new PR.
6. **Closing** a PR the operator marked "close" is done with a comment naming what superseded it. The branch is never deleted.
7. **Each merge and each close** is listed in your next SOW.

## 4. Hard lines

- **You write to `main` only by merging a PR** that the operator approved on its exact head, with its required check green. Never push to `main`, and never bypass or edit a ruleset; that is an operator act.
- **You never edit another stream's files or branches,** except bringing `main` into a PR the operator marked for merge.
- **DuckTyper's records and repos are not yours** (R-9).
- **You assign ruling numbers only when you land rulings** (R-30d), and only after L-A is reviewed.
- **`STATE.md` and indexes are generated,** never hand-edited. Until a generator exists, you do not write them.
- **Go only.** No Python, and no `sow-lint` on matormini (R-30c).
- **Approvals count against R-32c.** If the operator already has three streams waiting on him, say so, and continue with work that needs no approval.

## 5. L-A: the records recon (R-30g step 1), filed as its own FINDING SOW

Read-only, except your own SOW. Answer each question with paths, commit ids and readbacks, or UNKNOWN:

1. **The layout.** Which of `claude-md/`, `authoring/`, `roles/`, `ruling/`, `projects/`, `learnings/` and `STATE.md` exist on `main`, and on `ops`? Which canonical corpus do they inherit, and at what commit? Is the doctrine header current or STALE?
2. **The validator.** What did the 2026-09-11 go-only migration do with `sow-lint`, the authoring skills, the board and the inbox? Does a Go port exist, and at what commit? Where does `sow-lint` still live, for a parity run? Read `~/.local/share/zeo/go-only-migration-20260911/`, the org repo and `zero-employee`. Install nothing.
3. **Branches.** Which `records/*` branches exist on origin, with their heads and file counts, and do any of them touch files outside their own lanes?
4. **Stray records.** For each location below, count record-like files by writer. Record paths and counts only; open nothing that may hold credentials.
   - `ops/*` on the `ops` branch;
   - `~/.local/share/zeo-independent/`;
   - `~/.local/share/zeo/`;
   - `/Volumes/ZeoWork/tmp/`;
   - `/private/tmp/claude-501`.
5. **The rulings.** For R-17 to R-33 and the charters (POMAR-SOW-01, ZBS-SOW-01, this one): where a copy exists in the org repo or on any branch, with its sha256. List which are missing; the elders deliver those as one bundle.

End with three proposals, then stop for the elders' review:

- **(a)** the validator decision (R-30c);
- **(b)** the daily integration PR procedure: which branches are merged, in what order, with what checks, and how a lane violation is refused;
- **(c)** a batch plan for R-30g steps 3 to 5, with sizes and per-batch verification.

## 6. L-B: the first daily integration PR

After the elders review L-A, and using the procedure they approve:

1. In your `org-integrate` worktree, merge the `records/*` branches into a branch from `main`.
2. Run the checks the procedure names.
3. Open one PR.
4. The operator approves it; you merge it.

From then on, one integration PR a day, or sooner on request. DuckTyper's records are not included; they have their own home (R-9).

## 7. After this charter

Landing rulings and charters (R-30g step 3), converting old records, the validator, and later handing the integrator role to the runtime's record service. The elders write the next charter revision after L-B.
