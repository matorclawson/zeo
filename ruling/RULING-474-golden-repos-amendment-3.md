---
ruling: 474
legacy_name: "RULING-467 amendment 3"
genre: ruling
title: "The council approves PRs, through an approver App whose key only the council's own service user zs-zeocouncil holds; a merger App the operator owns is the only identity that updates gold's main, and only for what the council approved, under rules no one bypasses; the Architect runs the org and approves nothing; the operator keeps the reserved list and a veto"
authority: operator
scope: org
status: HELD
landing_commit: self
drafted_by: zeo-ledger
created: '2026-10-09'
updated: '2026-10-12'
amends: "ruling/RULING-467-golden-repos.md (current text), its rule that only the operator merges into gold; the Architect's charter rev c section 6 may-not 1; ruling/RULING-471-one-actor-permissions-policy.md section 1 and its section 3 approval row, who approves (section 6 here); and the council's role, from adviser to the delegated approver of PRs, for that one function only"
requested_by: "the operator, 2026-10-10, relayed by the Architect (msg-architect-merger-role-design-zeo-ledger): a dedicated merger; revised on the Architect's review of r7 (ans_65288ad6c775836f), which folds in ZEO-RT SOW-141's six corrections; and ZEO-RT's status-binding point relayed by the Architect (msg-architect-r8-status-binding-from-rt); and the Architect's merge queue v1 (msg-architect-merge-queue-v1-announce, QUEUE-SPEC-v1); aligned with QUEUE-SPEC-v2 (msg-architect-queue-spec-v2-for-zeomerger, sha256 bd0964f5), which folds in ZEO-RT SOW-148; and ZEO-LEDGER's check of the merger against ZEO-RT SOW-150's seven boundaries, after the operator's decision 2 that the merge key stays outside ZEOconnect (ZEO-LEDGER SOW-143); and the operator, 2026-10-12 about 03:10 UTC: 'i don't want to be merging prs anymore, this is something that should be automated and we should be doing our commits etc on the matorclawson forks!', with the Architect's plan v1 (projects/zero-employee/design/PLAN-forks-and-automated-merging-v1-2026-10-12.md) and its ask for r13 aligned with RULING-471 (msg-architect-20261012T031127Z-32ab08); and the Architect's ruling on ZEO-LEDGER SOW-159, option 2, merger first (ans_d8c2b411a2f34db9), after the operator said at about 03:20 UTC 'I won't do prs anymore'; and the operator, 2026-10-12 about 04:15 UTC, relayed by the Architect (msg-architect-20261012T041417Z-e45a8e): 'i want that the council reviews the prs, give their feedback and ultimately approve them, they should be the ones giving the greenlight, not you, you should focus on running the org and making sure everyone delivers and looking at how we improve. Alone the PRs is a full time occupation once the org has a certain size'; and zeocouncil's finding, relayed by the Architect (msg-architect-20261012T061223Z-c63f1e), that r15 still named architect/approve and za-architect in places; and the operator, about 09:12 UTC, choosing 'Locked-down file', the file custody of ZEO-LEDGER's headless key custody design v1 (sha256 dafd526f), relayed by the Architect (ans_8b3b581315d5129e); and zeocouncil's finding, raised by zeo-rt (msg-zeocouncil-ruling-approver-read-permission-v1), that the council's service reads each PR it approves, with the Architect's ruling A at about 12:10 UTC (ans_bfad8c02e8c799a3): the approver App also gets Pull requests read-only; and the Architect's review of r18 (ans_484f3fd65054ae06): the key file's group is staff, and the reboot readback is recorded, not a condition"
source_text: "projects/zero-employee/design/RULING-467-amendment-3-architect-reviews-and-merges-DRAFT-r18.md, revision 18"
source_file_sha256: beb660d537fc85d07e4e888247d4beeb5f339a1f0e65a9b67d04bcaebd749d8c
source_commit: 56ff6db83cab689cfc4ab7f5ee5b85ec2243ba6f
adopted_by: "the operator signed this exact text on 2026-10-12 between about 22:37 and 22:39 UTC: \"signed beb660d537fc85d07e4e888247d4beeb5f339a1f0e65a9b67d04bcaebd749d8c\", relayed verbatim by the Architect (msg-architect-20261012T223729Z-7b2e72); receipt at projects/zero-employee/evidence/zeo-ledger/RULING-474/operator-signature-receipt.md"
in_force: "signed 2026-10-12 about 22:37 UTC; in force only when all three conditions of section 5 hold: the signature (met), the separate adoption of the merger's delegation (not yet recorded) and the qualification recorded as passed (not yet recorded); until then RULING-467 governs unchanged"
numbered_by: "zeo-ledger, the integrator (R-30d), under its own number because RULING-467 already has a live text: the signed amendment amends it, and the corpus rule allows one live claimant per number, as RULING-469 did for R-42 amendment 1"
integrator_fields: [ruling, legacy_name, genre, scope, status, landing_commit, source_text, source_file_sha256, source_commit, adopted_by, in_force, numbered_by, integrator_fields]
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-12 · **Status:** `DRAFT` revision 18, not in force · **Supersedes:** draft r17 · **Amends:** RULING-467, and RULING-471 sections 1 and 3

# RULING-467, amendment 3, draft r18: the council approves, the merger alone updates main

**What r18 changes, on the Architect's ruling A of about 12:10 UTC (ans_bfad8c02e8c799a3), one grant, and two corrections:**
- **the approver App also reads pull requests, read-only.** The council's service reads each PR it approves, at the exact
  head: the PR, its files and its commits. With commit statuses alone, every decision failed at the first PR read.
  Read-only grants no write to code or to PRs. Its tokens request exactly pull requests read and commit statuses write,
  and nothing else (section 1, "The approver App", and the section 5 readback);
- **two corrections on the Architect's review (ans_484f3fd65054ae06):**
  - the key file's group is `staff`, the role accounts' primary group; no group is named after an account;
  - the custody readback is `keycheck`, run by the LaunchDaemon at load as the role account with no login session.
    A real reboot is recorded at the next planned reboot. It is no longer a condition for coming into force: file
    custody has no unlock step, and the Architect waived the cold-boot gate this morning;
- nothing else changes.

**What r17 changes, on the operator's choice of about 09:12 UTC, custody only:**
- **both App keys are held as locked-down files, not in a Keychain.** A role account's login keychain stays locked after
  a reboot, so a headless service could not read its key. Each key is now a mode 0400 file owned by its role account
  `_zs-zeomerger` or `_zs-zeocouncil`, in that account's own 0700 home under the root-owned
  `/private/var/db/zeo-service-users`, installed once by the operator with `install -m 0400` (section 1, "Key
  custody");
- **section 5's custody readback is `keycheck`,** which shows the App's id and the public key's fingerprint, and
  nothing secret. It must survive a reboot with no one logged in;
- nothing else changes.

**What r16 changes, on zeocouncil's finding (msg-architect-20261012T061223Z-c63f1e), corrections only:**
- **the earlier drafts' notes move to a closing appendix marked not operative.** r15 kept r14's and older notes at the
  top, and they still said `architect/approve`, `za-architect` and "the Architect approves". Sections 1 to 6 alone
  govern: the context is `council/approve`, the approver App's key is held by `zs-zeocouncil` alone, and `za-architect`
  holds no approval key;
- **the council's service user is named `zs-zeocouncil`** wherever r15 said "the council's own service user";
- nothing else changes.

**What r15 changes, on the operator's words of about 04:15 UTC:**
- **the council approves PRs, not the Architect.** zeocouncil's review lane reviews each PR, gives its feedback, and
  approves. Its approval drives the approver App. The Architect approves nothing; it runs the org, makes sure everyone
  delivers, and looks at how the org improves;
- **the approver App's key is in the council's custody:** its own service user, used by nothing else. Not
  `za-architect`, not a seat's user and not `rodbot`;
- **the status is renamed `council/approve`.** The merger accepts it only from the approver App's bot user. A status
  named `architect/approve` approves nothing;
- **an interim delegation, named and ending:** until the council's review lane qualifies (section 5), the Architect's
  reviews feed the same approver App, through the council's service, as the council's delegate. That ends when the lane
  is recorded as live;
- **the council stays an adviser on everything else.** PR approval is the one function delegated to it here;
- **RULING-471 sections 1 and 3 are amended** to match (section 6);
- **r14's lines about the Architect approving are replaced,** and are kept in the appendix as history.

## 1. Who does what

- **A seat** pushes its branch to its prefix `<seat>/...` on `matorclawson`'s fork of the golden repository. **`mator-pr`**
  opens and edits the fork-to-gold PR, for the Broker, on that seat's behalf (RULING-471 sections 1 and 6b). Until the
  Broker route is live, the seat does both with the shared credential, under RULING-471 section 4's named transition.
- **The council approves.** zeocouncil's review lane reviews each PR and gives its feedback to the author. When it
  approves, it does two things:
  1. it writes an **approval receipt**, an immutable record naming the repository id, the PR number, the exact head sha
     and the target base branch (`base_ref`), with the base commit and policy revision recorded as context;
  2. it posts the status `council/approve` on that head **as the approver App**, carrying the receipt's id in its
     description.

  **The council stays an adviser on everything else.** Approving PRs is the one function this amendment delegates to
  it. The reserved list and the veto stay the operator's (section 3).

  **The approver App** (working name `mator-approver`):
  - is owned by the operator's `rodriveracom` account, and installed only on the golden repositories in scope;
  - has commit statuses write, pull requests read and metadata read, and nothing else: no contents, no pull request
    write, no checks and no administration. It reads only what it approves, at the exact head;
  - has one key, held only by **the council's own service user, `zs-zeocouncil`** (macOS account `_zs-zeocouncil`),
    as a file in custody (below), and held nowhere else. That user is used by nothing but the council's review lane:
    not `za-architect`, not a seat's user, not `rodbot`, not the merger's user and not the Broker.

  **Key custody, for both App keys.** Each App's private key is held only by its service's own role account:
  `_zs-zeocouncil` for `mator-approver`, and `_zs-zeomerger` for `mator-merger`. It is a file owned by that account,
  mode 0400, directly in the account's home, which the account owns with mode 0700, under the root-owned parent
  `/private/var/db/zeo-service-users`: `/private/var/db/zeo-service-users/_zs-zeocouncil/mator-approver.pem` and
  `/private/var/db/zeo-service-users/_zs-zeomerger/mator-merger.pem`. It is readable by no other user, and it is
  not held in any Keychain, in the Broker or in any seat's user. The operator installs it once from GitHub's download
  with `install -o <account> -g staff -m 0400` and deletes the download, so no model sees its bytes. A service
  that reads it refuses a file in any other shape. The readback is `keycheck`: it shows the App's id, its slug and
  the public key's fingerprint, and nothing secret. A later move to a System-keychain item, limited by ACL to the
  signed binary, is allowed by a later amendment once that binary is signed and qualified.

  The status alone is not authority: a context name is settable by any writer.

  **The interim delegation, named and ending.** Until the council's review lane qualifies (section 5 item 5), the
  Architect reviews PRs as the council's delegate. Its approvals go to the council's service, which writes the receipt
  and posts `council/approve` as the approver App. The Architect never holds the App's key. The delegation ends when
  the council's lane is recorded as live, and from then on only the council's lane approves.

  **Where the receipt lives:** in the merge register, an append-only log, written by the council's service for each
  approval. A line in it that anyone else wrote authorises nothing, because the merger also requires the approver
  App's status naming that receipt. Once Recorder submit exists, each receipt is also a `receipt` document in
  `mem-<org>`.

  **The approver App's status is the only approval.** No review approves, whoever submits it: not `matorclawson`'s,
  and not `mator-pr`'s, which gold's rulesets do not accept as a required approval (RULING-471 section 6b). A status
  named `council/approve` posted by anyone other than the approver App approves nothing. A status named
  `architect/approve` approves nothing, whoever posts it.
- **The Architect runs the org.** It makes sure everyone delivers, and looks at how the org improves. It approves no
  PR, except as the council's delegate during the interim.
- **The merger merges.** It is the GitHub App `mator-merger`, App id `5279341`, owned by the operator's account.
  - **Its grant:** Contents write, plus read of metadata, pull requests, commit statuses, checks and administration
    (rulesets). Nothing else. Not Pull requests write, because the merge endpoint needs only Contents write. **Not
    Statuses write, so it can never mint its own qualifying status.**
  - **Its tokens** are single-repository installation tokens. It has no other credential and no fallback.
  - **It runs as a host service under its own macOS user,** which the operator creates and nothing else uses: no seat,
    no product and no person: `_zs-zeomerger`. **Its private key is held only by that account, in custody as above,**
    with no copy anywhere else. It is outside the Broker, as RULING-471 section 6b says. It polls.
- **`matorclawson`** stays `write`, not admin. It posts no approvals, and it updates no protected branch (section 2
  item 1).

## 2. What holds every merge

**Enforced by GitHub:**
1. **Only the merger updates `main`.** A ruleset on each gold default branch restricts updates. Its only bypass actor
   is the merger, so `matorclawson`, any seat App, `mator-pr` and anyone with write cannot push to `main` directly.
2. **No one bypasses the checks.** A separate ruleset carries:
   - required checks from named apps that are no seat's and none `matorclawson` controls;
   - code-owner review on reserved paths, with stale approvals dismissed and the latest push approved;
   - no force-push and no deletion;
   - **a pull request is required:** no commit reaches `main` except by merging a PR.

   It has **no bypass actor, the merger included.**
3. **`matorclawson` is not an admin** on any gold repository.

**Checked by the merger, immediately before each merge call:**
1. the PR is not a draft;
2. a `council/approve` status exists on the current head, whose creator is the approver App **by its bot user's
   numeric id**, which GitHub ties to that one App, not by login or name, and whose approval receipt **names this repository's id, this PR's number, this head and
   this base branch**. A receipt for another PR sharing the commit, or for another base branch, does not qualify;
3. the required checks are green;
4. no reserved path is touched, or the operator's code-owner approval stands on the latest push;
5. the PR is not on `operator/veto-list.md`, re-read now;
6. the base is re-read, and the repository's reviewed base policy holds: either the required checks have passed
   against the current base (GitHub's strict up-to-date rule, or required checks on the merge result), or the base
   still equals the reviewed base. With no reviewed policy, the merger refuses;
7. the PR was not opened by the merger, and touches neither the merger's repository nor its configuration;
8. **provenance:** every commit is attributed to a seat's role App, or to the Architect's own identity once the
   council's lane is live (section 3). Author and committer strings are forgeable and are not used. **Unresolved
   provenance holds the merge.** While the interim delegation stands, a commit attributed to the Architect refuses the
   merge, because the Architect would be approving its own work.

   **Interim provenance, a named, expiring transition.** While seats push with the shared credential, no commit can
   carry role-App provenance. Until the transition ends, the merger accepts instead, and only when all hold:
   - the PR's head repository is `matorclawson`'s fork of this golden repository;
   - the PR's head branch lies under one seat's prefix `<seat>/...`, as `actors.yaml` lists that seat for this
     repository, and that seat is not the Architect;
   - the PR's head equals the head named in the approval receipt (item 2).

   **It ends** for a repository when the Broker route is live for it, or at the operator's expiry date for this
   transition in `actors.yaml`, whichever comes first. From then on item 8's role-App provenance alone applies, and
   unresolved provenance holds the merge again. **A transition past its expiry fails the drift check** (RULING-471
   section 4). Each receipt names which provenance rule it applied.

**Immediately before the call,** it re-reads the register and the approval status, so an approval withdrawn in the
meantime stops the merge. It then journals its intent (receipt id, head, base) durably, in its own journal, separate
from the register.

**It then merges with `sha` set to that head.** It never issues a second merge call for one receipt. On a timeout or an
unclear answer, it reads the PR to learn whether and at which commit it merged, and records that. That binds the head only, not the base, the veto list or the policy,
which is why items 5 and 6 are re-read immediately before.

**In-flight cutoff:** a veto that lands after the merge call is sent is answered by a revert, not prevented.

**Every decision, merged, refused or held, gets a receipt:**
- the PR, the head, the base, the veto list's revision, the checks seen, the approving status's id and creator id, the
  provenance rule applied, and the time;
- written to an append-only log in the merger's home;
- once Recorder submit exists, also submitted as a `receipt` document to `mem-<org>`, with a submit grant for kind
  `receipt` only.

## 3. Reserved: the operator alone

**As r6 section 3, including a veto over any merge.**

**The Architect's own PRs are approved by the council like any seat's,** once the council's lane is live, and the
merger merges them. While the interim delegation stands, they wait for the council's lane. The merger refuses them
then (section 2 item 8), because the Architect would be its own approver.

## 4. The limit, named

- **The council's approval is the trigger,** or the Architect's as its delegate during the interim. A wrong approval
  merges if GitHub's rules pass. The rules, the veto, receipts and weekly sampling limit it.
- **A token generation ends cleanly:**
  - a replaced merger generation's key is revoked before its successor mints;
  - one key exists, in one custody;
  - a minted installation token lives up to an hour, so a revoked generation's last token can act for at most that
    long.
- **A compromise of `zs-zeocouncil` or of the approver App's key forges approvals.** That is why section 5
  checks the key's custody first: the approving issuer must be unreachable from every seat, from `rodbot`, from
  `za-architect` and from the merger.
- **During the interim, a compromise of `za-architect` can feed false approvals** to the council's service, as the
  delegate. It still cannot post the status itself, and the delegation ends when the council's lane is live.
- **A compromise of `matorclawson` does not forge approvals.** It can push to forks, open PRs and post a status named
  `council/approve`, and the merger ignores that status. It still cannot update `main` (section 2 item 1).
- **A compromise of the merger** merges only what passes GitHub's rules, and only into repositories it is installed on.
- **The interim provenance rule binds the branch prefix, not the author.** While seats share one credential, the fork's
  prefix rules cannot keep one seat out of another's prefix, so the prefix shows where a commit was pushed, not which
  seat wrote it. The approval receipt and the head check are what bind it, and the transition expires.

## 5. Coming into force

**Only when all of these hold:**
1. The operator signs this exact text: his written "signed" with this file's sha256, recorded as a receipt.
2. **The merger's delegation is adopted separately.** Runtime's governance today requires the merger to be the
   session's author (`validateMerger`). The merger needs its own adopted delegation, not a global waiver.
3. **Qualification is recorded as passed,** by ZEO-RT's or POMAR-CC's tests:
   - **custody of the approver:**
     - the approver App's key is in custody as section 1 says, owned by `_zs-zeocouncil` with mode 0400, and is
       unreadable as `rodbot`, `za-architect`, each seat user and the merger's user;
     - `keycheck`, run by the LaunchDaemon at load as `_zs-zeocouncil` with no login session, shows the approver App's
       id and the public key's fingerprint; a real reboot is recorded at the next planned reboot;
     - the council's service posts `council/approve` only for an approval from the council's lane, or, during the
       interim, from the Architect as delegate;
     - its permissions read back as exactly `{"metadata":"read","pull_requests":"read","statuses":"write"}`;
     - its installations read back as the golden repositories in scope, and nothing else;
   - **rulesets read back** on each gold repository in scope:
     - the restrict-updates ruleset, with the merger as its only bypass actor;
     - the pull-request requirement in the no-bypass ruleset;
     - the check, review and code-owner ruleset, with no bypass actor;
     - `matorclawson` not admin;
   - **the merger's own:**
     - its key is in custody as section 1 says, owned by `_zs-zeomerger` with mode 0400, with no copy elsewhere, and
       is unreadable as `rodbot`, `za-architect` and each seat user;
     - `zeomerger keycheck`, run by the LaunchDaemon at load as `_zs-zeomerger` with no login session, shows App
       `5279341` and the public key's fingerprint; a real reboot is recorded at the next planned reboot;
     - a key file in any other shape is refused before GitHub is contacted;
     - its permissions read back exactly as section 1;
     - its tokens are single-repository;
     - a replaced generation can no longer mint;
   - **against a scratch repository, the merger refuses each case:**
     - a draft;
     - no approval status;
     - a status on an older head;
     - a status by another creator id;
     - a `council/approve` status posted by `matorclawson`, with a valid receipt;
     - an `architect/approve` status posted by the approver App, with a valid receipt;
     - while the interim delegation stands, a commit attributed to the Architect;
     - a valid receipt for another PR whose head is the same commit;
     - a receipt naming another base branch;
     - a red check;
     - a reserved path without the operator's approval;
     - a vetoed PR;
     - a moved base under the unchanged-base policy;
     - a repository with no reviewed base policy;
     - an approval withdrawn between the decision and the call;
     - a lost merge answer, settled by reading, with no second call;
     - a moved head at merge time;
     - its own PR;
     - unresolved provenance;
     - under the interim rule: a head branch outside every seat prefix, a head branch under the Architect's prefix, a
       head repository other than `matorclawson`'s fork, and the interim rule applied after its expiry;
   - **a direct push to `main` by `matorclawson`, by a seat App and by the merger itself is refused;**
   - **receipts are written for merges, refusals and holds.**
4. **The elders have received it,** in the next council round.
5. **The interim delegation ends** when the council's review lane is recorded as live, by ZEO-RT or POMAR-CC, with this
   readback:
   - the lane reviews a scratch PR, gives its feedback, and approves it;
   - its approval reaches the council's service, which writes the receipt and posts `council/approve`;
   - the merger merges that scratch PR.

   From that record on, the council's service refuses the Architect's approvals. The merger then accepts the
   Architect's own PRs on the council's approval (section 3). Until it is recorded, the merger runs under items 1 to 4,
   with the Architect as delegate.

**Until items 1 to 4 hold,** RULING-467 governs: the Architect reviews, and only the operator merges.

## 6. Consequences

- **Charter rev c section 6 may-not 1** reads "approves no PR, except as the council's delegate until the council's
  review lane is live; merges nothing; merges happen only through the merger of RULING-467 amendment 3".
- **RULING-471's references to "amendment 3 r12"** (its frontmatter, sections 1, 3, 6b and 7) are, once this text is in
  force, to this amendment as signed. r16 keeps the elements of r12 that RULING-471 relies on: only the merger updates
  `main`, and every change arrives by PR. Who approves changes, as the next item says.
- **RULING-471 section 1 is amended.** Its line "`matorclawson`, the Architect's identity, approves only through the
  `architect/approve` status (amendment 3 r12), and administers nothing on gold" reads: "PRs are approved only through
  the `council/approve` status created by the approver App of RULING-467 amendment 3. zeocouncil's review lane drives
  that App from the council's own service user `zs-zeocouncil`, and the Architect is the council's delegate until that lane is live.
  `matorclawson`, the Architect's identity, posts no approvals, and administers nothing on gold".
- **RULING-471 section 3's row** "approve, by the `architect/approve` status" reads "approve, by the `council/approve`
  status". The Architect's column becomes "only as the council's delegate, until the council's lane is live", and the
  council holds that row.
- **The council's role:** it stays an adviser on everything except approving PRs, which this amendment delegates to
  it. The operator's reserved list and veto are unchanged.
- **r6, r7, r12, r13 and r14 are not adopted.**
- **Who builds the merger** is the council's or the operator's call. ZEO-LEDGER can build it, with ZEO-RT owning custody
  and launch.

## Appendix: history of earlier drafts (not operative)

These notes record what each earlier draft changed, kept so the record shows why the text has its shape. They are not
operative. Where they say `architect/approve`, `za-architect` or that the Architect approves, r15 and r16 replaced
them: sections 1 to 6 above alone govern.

**What r14 changes, on the Architect's ruling for merger first (ans_d8c2b411a2f34db9):**
- **the approving issuer is an App, not `matorclawson`.** The approver App (working name `mator-approver`) has commit
  statuses write and metadata read, nothing else. It is owned by the operator's `rodriveracom` account and installed on
  the golden repositories in scope, and its key is held only in `za-architect`'s Keychain. The merger accepts
  `architect/approve` only when that App created it (section 2 item 2). Every seat can hold `matorclawson` and still
  cannot approve;
- **so the merger can go live while seats still push with the shared credential.** Section 5's custody item now asks
  for the approver App's key in `za-architect`, not for `matorclawson` to have left every seat. The interim provenance
  rule of section 2 item 8 now governs live merges until the Broker route is live;
- **the merge register written from `rodbot` is harmless:** a `ready` line without the approver App's status merges
  nothing;
- **RULING-471 section 1 is amended** to match (section 6): the Architect approves only through the approver App's
  status, from `za-architect`. `matorclawson` posts no approvals;
- these replace r7's trigger and go-live lines listed under "Unchanged from r7" below.

**What r13 changes, aligning with RULING-471 (in force since 2026-10-12 about 01:09 UTC):**
- **the merger's custody is named:** its own macOS user, used by nothing else, with the private key of the `mator-merger`
  App (App id `5279341`) in that user's Keychain alone. r12 said "in that user's custody alone"; section 5's key check
  follows, and only that check changes there;
- **seat PRs are opened and edited by `mator-pr`,** for the Broker, on a seat's behalf (RULING-471 section 6b). The merger
  never opens a PR, and a review by `mator-pr` never counts as an approval;
- **the Architect approves only through the `architect/approve` status,** as RULING-471 section 1 says. r12's "a review
  approval on that head may replace the status" is removed;
- **an interim provenance rule,** a named, expiring transition under RULING-471 section 4: while seats push to their forks
  with the shared credential, the merger accepts a commit by its fork branch prefix in place of role-App provenance.
  It ends when the Broker route is live for that repository, or at the operator's expiry date in `actors.yaml`,
  whichever comes first (section 2 item 8);
- **section 5's refusal list gains the interim rule's cases,** so the new check is tested like every other;
- **RULING-471's references to "amendment 3 r12"** are to this amendment as signed (section 6).

**What r12 changes.** The merge endpoint needs Contents write, and Contents write can also push commits. r11 made the
merger the only bypass of the restrict-updates ruleset, but the no-bypass ruleset did not require a pull request, so a
stolen merger key could push to `main` directly. r12 adds **require a pull request** to the no-bypass ruleset: every
change to `main`, the merger's included, arrives by merging a PR. It also records the operator's decision 2: the
merger's key stays in its own custody, outside ZEOconnect, which keeps the seats' push and PR keys.

**What r11 changes, aligning with the Architect's QUEUE-SPEC-v2:**
- **a moved base is allowed only where checks prove the new combination.** Each repository has a reviewed base policy:
  checks on the current base, through GitHub's strict up-to-date rule or checks on the merge result; or, where
  neither exists, an unchanged base. r10's "a moved base sha alone does not void the approval" was too loose;
- **the register is advisory until cutover,** and a `ready` event and a matching issuer-verified status are each
  needed, neither enough alone;
- **the merger journals its intent before the call** and never issues a second merge call for one receipt. A lost
  answer is settled by reading.

**What r10 changes, on the Architect's merge queue v1:**
- the receipt binds the target **branch** (`base_ref`), not the base commit. The base commit is recorded as context. In
  a stack the base moves each time an earlier PR merges; the head pins the content, and staleness is GitHub's to
  refuse;
- the receipt store is named: the Architect's merge register (`events-v1.jsonl` under `QUEUE-SPEC-v1`), whose
  `receipt_id` is `apr1-<repo_id>-<pr>-<head>`. It must be writable only by `za-architect` before the merger acts on it.

**What r9 changes, on ZEO-RT's point relayed by the Architect:**
- a status binds to a commit, and one commit can head two PRs, so an approval is bound to the repository, the PR, the
  head and the base through an immutable approval receipt;
- a status context is not authority in itself: its issuer is pinned by numeric id, and is unreachable from the seats
  and the merger, which is the reason go-live waits for custody;
- the merger can never mint a qualifying status.

**What r8 changes, on the Architect's review of r7 and ZEO-RT SOW-141:**
1. the merger's grant is Contents write plus named read permissions, not Pull requests write;
2. who may update `main` is stated apart from who may bypass checks;
3. identities are checked by GitHub's numeric ids, and the Architect's own work by role-App provenance;
4. what `sha=head` does not bind is named, with an in-flight cutoff;
5. token generations end cleanly;
6. the Architect's own PRs route to the operator, and the merger needs its own adopted delegation.

**Unchanged from r7:**
- the trigger: a commit status `architect/approve` by `matorclawson` on the exact head, since GitHub refuses an
  author's own review and every open PR is `matorclawson`'s;
- go-live only after `matorclawson` has left every seat session and the role Apps carry seat PRs;
- the merger's own repository, `rodriveracom/zeomerger`, user and key.

