---
sow: zeoconnect-seat
n: 1
schema_rev: 17
project: zeoconnect
status: FINDING
lifecycle: RECON
created: '2026-10-08'
updated: '2026-10-08'
genre: sow
issue_first: true
requested_by: operator directive 2026-10-08
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zeoconnect
worktrees: [/Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect, /Volumes/AIPEMedia1/code/zeroemployeeorg/org-worktrees/zeoconnect-seat-sow-01-20261008]
last_head_main: e68fc98
last_head_sow_repo_base: 2a0bcbf35
done_when: Operator accepts or revises the proposed first deliverable and names the records home.
ledger:
  - claim: boot-and-identity
    state: FINDING
    commit: zeoconnect@e68fc98
    gate: "none — read-only recon probes; nothing landed"
    check: "gh api user --jq .login -> matorclawson; zeo relay whoami -> 'instance required'; zeo relay status -> instances: [] (seat=master NOT confirmable)"
  - claim: tree-level-with-origin
    state: FINDING
    commit: zeoconnect@e68fc98
    gate: "none — read-only recon probes; nothing landed"
    check: "git fetch origin; git rev-list --left-right --count HEAD...origin/main -> 0 0; git status --short -> empty"
  - claim: zeocore-0.12.0-candidate-lacks-youtube
    state: FINDING
    commit: zeocore@7124cae6
    gate: "none — read-only recon probes; nothing landed"
    check: "gh api compare 7124cae6...1ff5bf1e -> ahead 5 (YouTube #78/#79); candidate.diff sha256 057f8997... touches 7 non-Python files only"
---

# zeoconnect seat — SOW 01: recon and first deliverable

**Stream:** `zeoconnect-seat` · **SOW:** this file, rev 1 · **DoD:** an accurate picture
of zeoconnect's built, open and waiting state, plus one first deliverable the
operator can accept.

The work was recon only. Nothing was changed in any repository. No request was made
to Revolut. No credential was read.

## 1. Boot and location

- **Boot doctrine:** zeoconnect has no `CLAUDE.md`. The boot check used is
  `org-integrate/CLAUDE.md` §1 (Rev 17), plus the identity probes recorded in earlier
  master SOWs (`gh api user`, `zeo relay whoami`).
- **Account:** `matorclawson`. Confirmed.
- **Seat:** `seat=master` is **not confirmed**. `zeo relay whoami` requires an
  instance, and `zeo relay status` lists no instances. No relay instance was
  registered, because doing so is a mutation the operator did not ask for.
- **Remote:** `git@github.com:rodriveracom/zeoconnect.git`.
- **Branch and HEAD:** `main` at `e68fc98`, which is the merge of PR #21.
- **Against origin/main:** after `git fetch origin`, ahead 0 and behind 0. The tree is
  clean. No merge was needed.
- **The reported "12 behind" was already resolved before this seat booted.** The
  reflog shows `merge origin/main: Fast-forward` from `e26034e` to `e68fc98` at
  2026-10-08 03:24:32 BST, which is before this seat's first command. That covers 23
  commits (5 first-parent). This seat did not perform it, and no Claude hook explains
  it. The operator later pasted the branch-cleanup report from the session that
  posted #722 C72 (2026-10-08). That report covers deleting
  `principal/runtime-identities-20260921`, archiving to a bundle in
  `zeoconnect-branch-archive-20261008/`, and local cleanup of 9 merged branches and 2
  worktrees. It does not mention a fast-forward, but it is the likely source. Its
  recommendations to the elders match §3.
- **Other worktrees:**
  - three prunable runtime worktrees at `fc82b60`;
  - `zeoconnect-zcp4-native-20260909`;
  - `zeoconnect-connected-20260918`;
  - `zeoconnect-gmail-20260918`.

  None of them was touched.

## 2. What was built (on main, `e68fc98`)

**Foundation and connectors (PRs 1–7, 2026-09-18):**
- FastAPI hosted alpha;
- Supabase durable broker store;
- envelope custody (AES-256-GCM ciphertext; Vault holds only the DEK);
- shared connection setup and verified browser identity;
- Gmail acquisition and newsletter drafts;
- Kit draft reconciliation.

**Revolut and hosted security (PRs 8–17, 2026-09-20 to 09-22, all under #722):**
- Revolut Business and pending-connection vocabulary (8);
- tokens held behind a versioned pointer, with one coordinated refresh (9);
- unknown refresh outcome recorded (10), then permanently blocked, with no timer
  recovery (11);
- custody enumeration and reconciliation, with idempotent revoke (12);
- assisted enrollment service with ownership checks, as a service layer with no
  routes (13);
- runtime login identities and RLS for 16 tables, combined with enrollment (16, which
  supersedes 14 and 15);
- migration-receipt deploy guard (17).

**Other work:**
- GitHub Actions removed (18).
- YouTube `google.youtube@1` connector (19), with its upload relay off by default (21).
  This is ZBS work, outside #722.

**zeocore side:**
- PRs 69–71: Revolut read client, review points, hosted-service registry.
- PRs 73–74: local Revolut enrollment for individuals (#724), implemented, merged and
  reviewed. It is verified offline only.

## 3. What is open

**Never done live.** No request has ever reached Revolut. No sandbox enrollment has
run, so there is no proof for either #722 (hosted) or #724 (local). #724 stays open
until one live sandbox enrollment and one read are posted.

**Not built for the hosted Revolut path:**
- the Option B WEB→Broker interface and its permission model (draft 2 §5 P2 has no
  ruling);
- enrollment HTTP routes;
- the Broker composition root;
- the Revolut read dispatcher;
- zeocore's hosted Revolut binding;
- dreamhuggers-expenses integration;
- the three controls (admission, dispatch, refresh).

zeoconnect #20 states the same composition gap from YouTube's side: `create_app()`
starts without member services, and no route serves enrollment.

**Qualification gaps:**
- PostgreSQL, RLS and locking are deferred until there is an authorized venue.
- 12–13 opt-in Postgres tests have never run.
- On SQLite, `FOR UPDATE` is a no-op.
- Deleting a credential completely is not proven, because the DEK-only orphan is still
  open (KMS custody is the target).

**Known windows:**
- `_teardown` is not atomic;
- a stranded `exchanging` state is possible;
- nothing schedules `expire`.

**Deployment is frozen.** The receipt guard refuses every unreceipted migration, and
the elders said not to get around it by writing a receipt.

**Governance gap.** PR 16 merged on 2026-09-22. On 2026-09-25, #722 C69/C70 recorded
merge clearance as **WITHHELD**. The reason given was not the work: the elder could not
read links. They asked for these pasted as text:
1. the diff `de14dd58..31c36774` (or `f985858d..cf6cd99d`);
2. the merge-resolution diff at `cf6cd99d`;
3. `tests/test_migration_receipts.py` with its `pytest -v` output;
4. two one-line confirmations.

PR 17 also merged before review. **No reply to C69/C70 appears on #722.**

**Branch hygiene (C72, 2026-10-08).** Still waiting on an elders' decision:
- discard `principal/revolut-enrollment-r8-20260921`;
- keep `review-packet/pr8-11-1686d0e56216` or convert it to a tag (26 files are
  permalinked).

## 4. Waiting on whom

**Operator (Rod):**
- relay security draft 2 and the PR 16 bytes to the elder;
- decide on a non-production PostgreSQL venue (currently barred);
- state whether `make deploy` or `supabase db push` has ever run;
- provide a Revolut sandbox account and the fixed callback hostname
  (`connect.zeroemployee.org`? never answered);
- state the IP-allowlist status;
- name the #779 reviewer seat.

**Elders:**
- PR 16 clearance and retroactive review of PR 17;
- a ruling on 7.2 and §5 P2;
- the C72 branch decisions.

**This seat:**
- the C69/C70 paste packet;
- everything left to build on the hosted path.

**zeocore seat:**
- the hosted Revolut binding, once the operation ids are fixed;
- release ownership of 0.12.0 (#779).

**Revolut:** every live behaviour, which is unverified by policy until the sandbox is
authorised.

## 5. #779 (zeocore 0.12.0 candidate) — what affects zeoconnect

This section is impact only. It is not a review of the candidate.

- **The candidate is older than what zeoconnect already runs.**
  - The candidate `7f5f8394` sits on the prerequisite `7124cae6`.
  - zeoconnect pins zeocore at `1ff5bf1e`, which is 5 commits **ahead** of
    `7124cae6`. Those commits are YouTube #78/#79.
  - zeocore main is now `df97f86b`, 3 further commits ahead with YouTube retention
    #80.
  - A 0.12.0 wheel built from the candidate does not contain
    `zeo_core.integrations.google.youtube`.
  - zeoconnect's `app/connectors/youtube.py` imports that module lazily, so the app
    would start, but the YouTube connector would fail at runtime.
  - **Result:** zeoconnect cannot move from its git pin to the released 0.12.0 without
    regressing. It needs a release cut at `1ff5bf1e` or later.
- **Version label mismatch.** zeoconnect's `pyproject.toml` declares
  `zeocore[bluesky,google]==0.11.0` while the source override points at a git commit.
  That commit's version is still `0.11.0`, but it contains far more than 0.11.0. The
  label and the content disagree.
- **"Stricter hosted-operation matching".** `HostedServiceRegistry` now refuses
  requests containing operations outside a service registration. The code is already
  inside zeoconnect's pin, so the current suite runs against it. What remains to check
  when composition is built: every Revolut and YouTube operation the Broker dispatches
  must be registered.
- **"Fail-closed Revolut refresh/environment".**
  - The sandbox/production binding of stored files applies to zeocore's *local*
    profile, not to zeoconnect's custody.
  - zeoconnect imports `RevolutEnvironment` from the same module (`revolut_auth.py`,
    `revolut_credentials.py`, `revolut_enrollment.py`). Any change to that enum's
    values or semantics would reach zeoconnect.
  - "Unknown refresh blocked across fresh consent" matches zeoconnect's own PR 10/11
    semantics. No conflict was seen.
- **The candidate's own scope.** It changes 7 files (changelog, release notes, docs,
  `pyproject`, `uv.lock`). Its SHA256 `057f8997…` matched #779. It contains no
  production Python.

## 6. Records home

Before this SOW, there was **no zeoconnect-seat records home**:
- Earlier zeoconnect SOWs live in the org repo under
  `projects/zeocore/sow/hosted-readiness-zeoconnect-alpha/` (SOW-01..15, last dated
  2026-09-06) and `projects/zeocore/sow/native-zeoconnect-profile/`. Both are
  zeocore-seat streams.
- `projects/zeoconnect/` did not exist.

This file was first saved under `/Volumes/ZeoWork/tmp/zeoconnect/`. The operator then
ruled (2026-10-08) that **SOWs are stored in the org repo, never in tmp**, and the tmp
copy was removed.

It now lives at `projects/zeoconnect/sow/zeoconnect-seat/`:
- worktree `org-worktrees/zeoconnect-seat-sow-01-20261008`;
- branch `zeoconnect/seat-sow-01-20261008`, cut from org `main` at `2a0bcbf35`;
- committed locally only.

**Not pushed:** the standing limit bars pushes. Landing it needs the operator to push,
or to authorise a push and a records PR.

## 7. Proposed first deliverable

**The C69/C70 paste packet for PR 16 and PR 17 clearance.** This is read-only, and it
unblocks the governance gap that every later merge sits behind.

1. Produce the three diffs the elder named, as plain text from local git:
   - `de14dd58..31c36774`;
   - `f985858d..cf6cd99d`;
   - the merge resolution at `cf6cd99d`.
2. Produce the full `tests/test_migration_receipts.py`, and a fresh SQLite
   `pytest -v` run of it at `e68fc98`.
3. Map each R16-2 case to its test by name.
4. Verify and state the two one-line confirmations:
   - the guard on main is the R16-2 form;
   - the "no if exists" assertion is scoped to the binding migration.
5. Save the packet under the provisional path, ready to paste.

Posting it to #722 is an outward act, so it is left for the operator to approve or do.

There are no code changes, no Revolut contact and no database venue.

**Next after that,** subject to elder clearance: a design SOW for the Broker
composition root. It would cover Option B, enrollment routes, the Revolut read
dispatcher, and the `compose_youtube` hook from #20. It would be specified and tested
on SQLite only.
