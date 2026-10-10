---
ruling: 467
amendment: 3
genre: ruling-draft
title: "The Architect approves; a merger App the operator owns merges what the Architect approved, under rules GitHub enforces; it goes live only after matorclawson has left every seat; the operator keeps the reserved list and a veto"
authority: operator
status: SUPERSEDED-BY RULING-467-amendment-3-architect-reviews-and-merges-DRAFT-r8.md
revision: 7
supersedes: RULING-467-amendment-3-architect-reviews-and-merges-DRAFT-r6.md
drafted_by: zeo-ledger
created: '2026-10-09'
updated: '2026-10-10'
amends: "ruling/RULING-467-golden-repos.md (current text), its rule that only the operator merges into gold; and the Architect's charter rev c section 6 may-not 1"
requested_by: "the operator, 2026-10-10, relayed by the Architect (msg-architect-merger-role-design-zeo-ledger): 'we need to create the role of the merger, be a dedicated github app or something similar to the recorder ... something that goes and merge the PR once you've indicated to do it, I don't want to spend time merging PRs'; the Architect's proposal in that message; ZEO-LEDGER's answer (ans_9569570caf72047e)"
in_force: "only when the operator signs this exact text AND the qualification in section 5 is recorded as passed; until then RULING-467 governs unchanged"
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-10 · **Status:** `SUPERSEDED-BY draft r8`, never in force · **Supersedes:** draft r6 · **Amends:** RULING-467

# RULING-467, amendment 3, draft r7: the Architect approves, a merger merges

**What r7 changes.** In r5 and r6 the Architect merged itself. The operator now wants a separate merger, so that
neither he nor the Architect presses the button. r7 splits the roles again, as r4 did: the Architect approves, and a
merger App merges what was approved. Unlike r4, the merger doesn't decide. It checks mechanically and merges. r6's
GitHub-enforced rules stand unchanged.

**Two facts shape r7,** both measured on 2026-10-10:
- Every open org PR is opened by `matorclawson`, and 29 of the last 30 org commits are its. GitHub refuses a review
  approval from a PR's own author.
- Until `matorclawson`'s token has left every seat session, any seat can act as the Architect.

## 1. Who does what

- **The Architect approves.** It posts a commit status, context `architect/approve`, on the exact head it reviewed, as
  `matorclawson`. A status binds to one sha and records its creator, whoever opened the PR. Once seats open PRs as their
  role Apps, a review approval on that head may replace the status.
- **The merger merges.** It is a GitHub App owned by the operator's account (working name `mator-merger`), with
  Contents and Pull requests write only. It is installed only on the gold repositories in scope, and is in no bypass
  list.
  - **It runs as a host service** under its own macOS user, holding its key in its own custody, and polls (no inbound
    webhook).
  - **It lives in its own repository.** Not zeorecorder, whose Recorder holds the mem- write key, and not
    zeoarchitect, the reviewed party.
- **`matorclawson`** stays `write`, not admin, and in no bypass list. It approves and merges nothing itself.

## 2. What holds every merge

**Enforced by GitHub, as r6 section 2 items 1 to 4, unchanged:**
- no account is an admin or in a bypass list;
- required checks come from named apps that are no seat's and none `matorclawson` controls;
- reserved paths need the operator's code-owner approval on the latest push, with stale approvals dismissed;
- no force-push.

**Checked by the merger, through the API, immediately before each merge:**
1. the PR is not a draft;
2. an `architect/approve` status created by `matorclawson` exists on the current head;
3. the required checks are green;
4. no reserved path is touched, or the operator's code-owner approval stands on the latest push;
5. the PR is not on `operator/veto-list.md`;
6. the PR was not opened by the merger, and touches neither the merger's repository nor its configuration;
7. the Architect's own work goes to the operator: a PR from the Architect's repository or seat is refused.

**It then merges with `sha` set to that head,** so a moved head fails.

**Every decision, merged or refused, gets a receipt:**
- the PR, the head, the checks it saw, the approving status's id and the time;
- written to an append-only log in the merger's home;
- once Recorder submit exists, also submitted as a `receipt` document to `mem-<org>`, the merger holding a submit grant
  for kind `receipt` only.

## 3. Reserved: the operator alone

As r6 section 3, unchanged. That includes a veto over any merge, before or after.

## 4. The limit, named

- **The Architect's approval is the trigger.** A wrong approval merges if GitHub's rules pass. The rules, the veto,
  receipts and weekly sampling limit it, as in r6 section 4.
- **"Never the Architect's own work"** is checkable only once seats commit as their role Apps. Until then every commit
  is `matorclawson`'s.
- **A compromise of the merger's account** merges only what passes GitHub's rules. A compromise of `matorclawson`
  forges approvals, which is why section 5 puts custody first.

## 5. Coming into force

**Only when all of these hold:**
1. The operator signs this exact text: his written "signed" with this file's sha256, recorded as a receipt.
2. **Qualification is recorded as passed,** by ZEO-RT's or POMAR-CC's tests:
   - **r6's readback:** roles, rules, required-check apps, CODEOWNERS and the veto list;
   - **`matorclawson` has left every seat session,** and is held only in `za-architect`;
   - **seats push and open PRs through their role Apps;**
   - **the merger's own:**
     - its key is owned by its own user, mode `0600`, and unreadable as `rodbot`, `za-architect` and each seat user;
     - its App's permissions read back as Contents and Pull requests write only;
     - it is in no bypass list;
   - **against a scratch repository, the merger refuses each case:**
     - a draft;
     - no approval status;
     - an approval status on an older head;
     - an approval status by another creator;
     - a red check;
     - a reserved path without the operator's approval;
     - a vetoed PR;
     - a moved head at merge time;
     - its own PR;
   - **receipts are written for both merges and refusals.**
3. **The elders have received it,** in the next council round.

**Until then,** RULING-467 governs: the Architect reviews, and only the operator merges.

## 6. Consequences

- **Charter rev c section 6 may-not 1** reads "approves; merges nothing; merges happen only through the merger of
  RULING-467 amendment 3".
- **r6, in which the Architect merged, is not adopted.**
- **Who builds the merger** is the council's or the operator's call. ZEO-LEDGER can build it as a Go service like the
  Recorder, with ZEO-RT owning its custody and launch.
