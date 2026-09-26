---
sow: zeo-ledger
n: 1
rev: 2
created: 2026-09-23
updated: 2026-09-24
supersedes: "rev 1 of this charter (sha256 df1c3161…), in full; and the ZEO-LEDGER boot prompts v1 to v4, drafts that never launched"
schema_rev: 17
status: HANDOVER
lifecycle: HANDOVER
issue_first: true
title: "ZEO-LEDGER charter: the org repo's keeper — its PR queue, its records, the GitHub-issue backlog, and one daily integration"
authority: "elders, on the operator's directions of 2026-09-23 evening ('if you want zeo ledger, then let's launch it, provide everything for it') and 2026-09-24 00:06 ('during the time that the org was down, we've been issuing the github issues as a place to store rulings, sows, etc … we need that something goes through it and documents it back in the org'); R-30 amendment 3"
anchors:
  - RULING-NNN-records-have-one-home-R30-amendment-3-2026-09-23.md
  - RULING-NNN-streams-run-under-zeo-R32-2026-09-23.md
  - RULING-NNN-briefs-R33-2026-09-23.md
  - RULING-NNN-runtime-keeps-itself-running-R31-amendment-5-2026-09-23.md
  - "ZEO-LEDGER-SOW-02, the queue list (local commit 549946d1 at filing, SOW blob sha256 f30aa654…)"
sow_repo: org-zeroemployeeorg
sow_worktree: "/Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger on matormini"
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
    check: "ZEO-LEDGER-SOW-02 lists every open org PR with a recommendation; each merge happened only on an operator approval of that exact head with ci/zeo/org green, read from the GitHub API at the time"
  - claim: L-A records recon (R-30g step 1)
    state: PENDING
    commit: none
    check: "a FINDING SOW answering every §5 question with a retained readback or UNKNOWN, ending in the three proposals"
  - claim: L-C the GitHub-issue backlog is inventoried, and after review landed as records
    state: PENDING
    commit: none
    check: "an inventory FINDING SOW listing every issue and PR conversation in scope, each item classified, with its source URL, comment id, author, timestamp and body sha256; then, after the elders review the mapping, every item marked for landing is on records/zeo-ledger with its body sha256 equal to the source's"
  - claim: L-B the first daily integration PR
    state: PENDING
    commit: none
    check: "one PR merging the records/* branches into main, with the procedure the elders approved after L-A, approved by the operator and merged"
project: zero-employee
requested_by: "the elders' charter file ZEO-LEDGER-SOW-01-charter-rev2-2026-09-23.md, delivered to ZEO-LEDGER's inbox by the operator; landed by ZEO-LEDGER under charter rev 3 section 3"
integrator_fields: [project, requested_by]
---

**Created:** 2026-09-23 · **Last-updated:** 2026-09-24 · **Status:** `HANDOVER`. This is a charter handed to the ZEO-LEDGER stream, which files from `ZEO-LEDGER-SOW-02` on. · **Lifecycle:** HANDOVER · **Rev:** 2, replacing rev 1 in full

**What changed from rev 1:**

1. **A new task, L-C** (§7). While the org repo was down, the org's rulings, reports and working notes were posted in GitHub issues and PR conversations. They are inventoried, then landed as records.
2. **The facts in §2 are corrected** from ZEO-LEDGER-SOW-02:
   - the required check is `ci/zeo/org`, not the Woodpecker context;
   - the queue is exactly four PRs, and the operator has marked them;
   - the host's LocalHostName is `Mac-mini`.
3. **The push route is ruled** (§4). Until the old tmux seat checker is retired, you push `records/zeo-ledger` through the GitHub git-data API, with SHA equality.
4. **§3's update-and-approval sequence is stated as the ruleset forces it.** A "merge" mark authorizes one update-branch, and a re-approval follows.
5. **The order of work** is now L-0, L-A, L-C, L-B.

# ZEO-LEDGER charter

## 1. What this stream is for

The zeo org's record lives in one repo, `rodriveracom/org-zeroemployeeorg` (R-30). Until 2026-09-23 nobody kept it:

- its required check has had no publisher since 2026-09-16, so its PRs could not merge;
- each running stream saves its reports on its own `records/<stream>` branch, and nothing collects them into `main`;
- the elders' rulings sit in the elders' project, in the streams' own copies, and in GitHub comments;
- while the repo was down, GitHub issues and PR conversations served as the filing cabinet.

**ZEO-LEDGER is the org repo's keeper.** It is the only actor that merges into the org repo's `main`, until the runtime's record service takes that job (R-30d, target stage). It does four things, in this order:

1. **L-0:** triage the org repo's open PR queue, and merge the PRs the operator marks.
2. **L-A:** find out what the records are and where, which is R-30g step 1.
3. **L-C:** bring the GitHub-issue backlog into the record.
4. **L-B:** start the daily integration of the streams' `records/*` branches.

**Definition of done for this charter:**

- the org PR queue is triaged, and every PR the operator marked for merge has merged or has a named blocker;
- the records recon is filed and reviewed;
- the GitHub-issue backlog is inventoried, and every item marked for landing is on a records branch, verbatim;
- the first daily integration PR has merged.

ZEO-RT keeps one org PR of its own, #733, which moves the governance pipeline to the org venue.

## 2. What is known, and what is not

- **Running streams:**
  - ZEO-RT (matormini; records `records/zeo-rt`);
  - DuckTyper (matormini; its own records home, R-9, which you never touch);
  - POMAR (the MacBook Pro; records `records/pomar`);
  - ZBS (matormini; `records/zbs`), not yet launched.
- **The host.** Its LocalHostName reads `Mac-mini`; it is matormini.
- **The org repo's required check is `ci/zeo/org`.** Ruleset 21196718 sets it strict, with no bypass, and dismisses a stale approval on every push.
  - Its only publisher is dead.
  - A replacement ships as the sixth slot of re-pin 2 (R-31 amendment 5). Until then no org PR can merge.
  - The Woodpecker context, moved by #733, is not the gate.
- **The queue is exactly four PRs** (ZEO-LEDGER-SOW-02). The operator's marks:
  - #733: merge first;
  - then #726, #727 and #731: merge. On Q1, neither R-9 nor R-32b holds #731; it records work the operator directed, in new files only.
- **UNKNOWN:**
  - whether the org repo carries the canonical corpus (`claude-md/`, `authoring/`, `roles/`, `ruling/`, `projects/`, `STATE.md`);
  - whether a Go validator exists;
  - where each ruling from R-17 to R-33 is;
  - how many GitHub issues and comments hold records, and in which repos.

## 3. L-0: the org PR queue

1. **Done:** the queue list, ZEO-LEDGER-SOW-02.
2. **Done:** the operator's marks (§2).
3. **When ZEO-RT reports re-pin 2 live,** merge #733 first. It is current with `main`, so it needs no update. Merge it once `ci/zeo/org` is green on its head and the operator's approval of that head stands.
4. **Then, one PR at a time, for each PR marked "merge":**
   1. bring `main` in with one `gh pr update-branch`;
   2. wait for `ci/zeo/org` on the new head;
   3. notify the operator. The push dismissed his approval, so he approves the new head;
   4. merge once that exact head is approved and green.

   Read both from the GitHub API at that moment, never from notes. Use a merge commit.
5. **Bringing `main` in is the only push you make to a marked PR.** Content follow-ups go in a new PR.
6. **Closing** a PR the operator marked "close" is done with a comment naming what superseded it. The branch is never deleted.
7. **Each merge and each close** is listed in your next SOW.

## 4. Hard lines, and the push route

- **You write to `main` only by merging a PR** that the operator approved on its exact head, with `ci/zeo/org` green. Never push to `main`, and never bypass or edit a ruleset; that is an operator act.
- **You never edit another stream's files or branches,** except bringing `main` into a PR the operator marked for merge.
- **DuckTyper's records and repos are not yours** (R-9).
- **You assign ruling numbers only when you land rulings** (R-30d), and only after L-A is reviewed.
- **`STATE.md` and indexes are generated,** never hand-edited. Until a generator exists, you do not write them.
- **Go only.** No Python, and no `sow-lint` on matormini (R-30c). The old seat checker, `~/.local/bin/zeo-tmux-seats.py`, is not yours to run or change; ZEO-RT retires it after re-pin 2.
- **Approvals count against R-32c.** If the operator already has three streams waiting on him, say so, and continue with work that needs no approval.
- **The push route (operator decision, 2026-09-24).** Your pane's git transport is switched off by the old seat checker, which lists no seat for it. Until ZEO-RT retires that checker, you push `records/zeo-ledger` through the GitHub git-data API, as `matorclawson`:
  1. Recreate each local commit exactly: blobs, trees, parents, author, committer, dates and message.
  2. Check that each recreated commit's SHA equals the local one.
  3. Only then create or fast-forward `refs/heads/records/zeo-ledger`. Never force it.
  4. If any SHA differs, create nothing and report it.
  5. Each push's SOW records the ref's old and new SHAs.

  The route covers `records/zeo-ledger` only. It is never used for `main` or for any other branch.

## 5. L-A: the records recon (R-30g step 1), filed as its own FINDING SOW

Read-only, except your own SOW. Answer each question with paths, commit ids and readbacks, or UNKNOWN:

1. **The layout.**
   - Which of `claude-md/`, `authoring/`, `roles/`, `ruling/`, `projects/`, `learnings/` and `STATE.md` exist on `main`, and which on `ops`?
   - Which canonical corpus do they inherit, and at what commit?
   - Is the doctrine header current or STALE?
2. **The validator.**
   - What did the 2026-09-11 go-only migration do with `sow-lint`, the authoring skills, the board and the inbox?
   - Does a Go port exist, and at what commit?
   - Where does `sow-lint` still live, for a parity run?

   Read `~/.local/share/zeo/go-only-migration-20260911/`, the org repo and `zero-employee`. Install nothing.
3. **Branches.** Which `records/*` branches exist on origin, with their heads and file counts? Do any of them touch files outside their own lanes?
4. **Stray records.** For each location below, count record-like files by writer. Record paths and counts only; open nothing that may hold credentials.
   - `ops/*` on the `ops` branch;
   - `~/.local/share/zeo-independent/`;
   - `~/.local/share/zeo/`;
   - `/Volumes/ZeoWork/tmp/`;
   - `/private/tmp/claude-501`.

   GitHub issues are covered by L-C, not here.
5. **The rulings.** For R-17 to R-33 and the charters (POMAR-SOW-01, ZBS-SOW-01, this one), say where a copy exists in the org repo or on any branch, with its sha256. List which are missing; the elders deliver those as one bundle.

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

## 7. L-C: the GitHub-issue backlog

While the org repo could not merge, the streams, the elders and the operator used GitHub issues and PR conversations to hold rulings, SOW-like reports, evidence, directives and compiled notes. R-30 says comments are projections, not records. L-C turns what is in them into records, without losing or changing a word.

### Step 1: inventory, read-only, filed as a FINDING SOW

1. **Scope.** Every issue and every PR conversation, open or closed, created or commented on since 2026-09-14, in:
   - `rodriveracom/org-zeroemployeeorg`;
   - `rodriveracom/zero-employee`.

   If you find records-bearing threads in any other repo, list the repo and the thread numbers; they are not in scope until the elders say so.
2. **For each thread:**
   - number, title and state;
   - who posted in it: which streams, which seats, the operator;
   - the comment count.
3. **For each comment, and each issue or PR body,** give:
   - its URL and comment id;
   - its author and timestamp;
   - its length;
   - the sha256 of its body, exactly as the API returns it.
4. **Classify each item as exactly one of:**
   - **ruling:** an elder's ruling or amendment. Name its `legacy_name` (R-17, R-31 amendment 5, …);
   - **charter**;
   - **report:** a stream's SOW-like report, finding, handover or ruling request. Name the stream;
   - **evidence:** logs, readbacks, tables;
   - **directive:** an operator instruction or decision;
   - **projection:** a doorbell or notification that points to a record already on a branch. Name that record;
   - **discussion:** anything else.
5. **Duplicates.** Where the same text appears more than once, or also exists on a records branch, name every copy and compare the sha256s.
6. **Credentials.** Scan every item for credential patterns. Report hits by location only, never by content. **A real credential found in an issue is an incident:** stop L-C, notify the operator at once, and write nothing else about it.
7. **Size.** Give the totals: threads, items, and bytes per class.

End with **a mapping proposal**: for every item except projections and discussion, where it lands (below), and in what batches. Stop for the elders' review.

### Step 2: landing, after the elders approve the mapping

- **Where it lands.** Everything goes into your own lane, as imports. You don't write into other streams' directories, so no stream's numbering can collide with yours:
  - reports, evidence and directives: `projects/<project>/imported/github/<repo>-<number>/<comment-id>.md`;
  - rulings and charters: `projects/zero-employee/imported/github/rulings/<legacy-name>-<comment-id>.md`. They are staged there for R-30g step 3, which lands them in `ruling/` with numbers, after L-A.
- **Each imported file has a frontmatter block, then the body verbatim:**
  - `source_url`, `comment_id`, `author`, `posted_at`, `body_sha256`;
  - `class`;
  - `imported_by: zeo-ledger` and `imported_at`.

  Fix nothing in the body, reflow nothing, and summarize nothing. After writing, check that the body's sha256 still equals the source's. A mismatch is refused.
- **An index SOW per batch** lists every file with its source and sha256.
- **After a batch is on origin,** post one comment per thread linking where its items landed. Close nothing and edit nothing on GitHub; closing issues is the operator's decision.
- **Anything that would put private material into a public repo** goes nowhere. Both repos in scope are private; if a thread links out to a public repo, say so and stop for the elders.

## 8. After this charter

Landing rulings and charters (R-30g step 3), converting old records, the validator, and later handing the integrator role to the runtime's record service. The elders write the next charter revision after L-B.
