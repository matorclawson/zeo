---
sow: zeo-rt
rev: t
n: 20
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-23
updated: 2026-09-23
supersedes: s
requested_by: "R-30 amendment 3 (operator 2026-09-23 evening; copy sha256 d0a1122b…): ZEO-RT is the acting integrator for org-zeroemployeeorg's open PR queue only; after the governance-pipeline PR (#733) merges, file one SOW listing every open org PR; merge each only after the operator approves its exact head and its check is green"
status: FINDING
lifecycle: RECON
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-r31-binding-20260923
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: 31e70db7
last_head_work_repo: 48ca68e9
issue_first: true
next_three_acts:
  - "operator (and the elders, since it widens delivery authority): choose how ci/zeo/org is posted again. Recommended: option A, a replacement org-repo server in re-pin 2"
  - "on option A: ZEO-RT prepares the plan, the publisher policy and the server policy, adds the server slot to re-pin 2 (SOW-21), and the operator writes the authorizing comment the publisher policy cites"
  - "#733 gets ci/zeo/org and is merged on the operator's approval of 798cddb9; then ZEO-RT files the open-PR list (SOW-22) and pushes to no PR branch until the operator answers"
ledger:
  - claim: r30-amendment-3-saved
    state: FINDING
    commit: 31e70db7
    check: "evidence/zeo-rt/ZEO-RT-SOW-20/R-30-amendment-3-as-received.txt sha256 d0a1122b8104918440235d9bf4cea7bc34d495140efb8cf8836abf513d31370a, the elders' value"
  - claim: org-queue-blocked-on-ci-zeo-org
    state: FINDING
    commit: 31e70db7
    check: "evidence/zeo-rt/ZEO-RT-SOW-20/org-required-check.txt: ruleset 21196718 requires ci/zeo/org from app 4796237 (strict), no bypass actors; its only publisher (launchd org.zeroemployee.zeo.ci.server.org.20260914) is not running, held github_app.provider_unavailable since 2026-09-16T15:16; its plan pins agent_id 1 and configuration_sha256 cd27dac7… (#733's workflow is 735e9d29…); its publisher policy admits author profrod-principal, reviewer profrod-sparring, prefix principal/, paths .woodpecker/** and projects/zero-employee/** only; all four open PRs (#726 #727 #731 #733) are matorclawson's, on master/ codex/ zeo-rt/, approved, mergeable, and without ci/zeo/org"
---

# ZEO-RT-SOW-20: the org PR queue cannot merge: nothing can post `ci/zeo/org`

R-30 amendment 3 was saved (sha256 `d0a1122b…`, matching the elders' value; in the evidence).
It makes ZEO-RT the acting integrator for org-zeroemployeeorg's open PR queue. Its first step is
"after #733 merges". **#733 cannot merge, and neither can any other open org PR.**

## The bytes

- **The required check is `ci/zeo/org`, not the Woodpecker context.** Ruleset 21196718 on
  `main` requires `ci/zeo/org` from app 4796237 (zeo-delivery), strict. It lists no bypass
  actors, so nobody can merge without it. The green `ci/woodpecker/pr/owned-corpus-governance-v7`
  on #733 is not what the ruleset checks. Amendment 3's line "the required context name does not
  change" is true of the Woodpecker context, but that context is not the required one.
- **Its only publisher is the 20260914 org server, and it is dead.** That is launchd label
  `org.zeroemployee.zeo.ci.server.org.20260914` (runtime root on `/Volumes/ZeoCI20260914`,
  policy `org-production-20260914-v2`).
  - It is not running: 1 run, last exit 0, `KeepAlive {SuccessfulExit: false}`.
  - It has been held `github_app.provider_unavailable` since 2026-09-16T15:16.
  - Its last candidate report was 2026-09-16T14:14:54Z, and it posted main's `ci/zeo/org` at
    14:15:02Z. That is the last `ci/zeo/org` anywhere in the repo.
- **Even if revived, it would refuse #733 and every open PR,** on three counts:

| Pinned in 20260914's plan or policy | #733 and the queue |
|---|---|
| Plan `agent_id: 1` (the canary, retired by amendment 3) | Ran on agent 4 |
| Plan `configuration_sha256: cd27dac7…` (main's workflow bytes; checked at `server_policy.go:136`) | #733's workflow is `735e9d29…`. After #733 merges, every PR carries it |
| Publisher policy: author `profrod-principal`, reviewer `profrod-sparring`, prefix `principal/`, paths `.woodpecker/**` and `projects/zero-employee/**` | Author `matorclawson`, reviewer `rodriveracom`, prefixes `master/`, `codex/` and `zeo-rt/`, paths `projects/sovereign-agent`, `projects/ducktyper`, `projects/profrod-site` and `.woodpecker` |

- **Re-pin 2 as ruled would remove even the dead publisher.** Amendment 3 boots out the 20260914
  label in re-pin 2. That changes nothing live, because it is not running, but after it nothing
  can post `ci/zeo/org` at all.

## The decision this needs (operator, and the elders because it widens delivery authority)

**A. Recommended: a replacement org-repo server, in re-pin 2.** It keeps `main`'s protection
unchanged, as R-30 requires. It has three parts, all shaped like the zero-employee controller that
posts `ci/zeo/runtime` today:
- a template plan `org-server-production-20260923-v1`, identical to 20260914's except
  `agent_id: 4` and `configuration_sha256: 735e9d29…` (#733's workflow);
- a publisher policy `org-server-publisher-20260923-v1` that admits:
  - the authors, reviewers, branch prefixes and paths the operator names. Today's queue needs
    author `matorclawson`, reviewer `rodriveracom`, prefixes `master/`, `codex/` and `zeo-rt/`,
    and paths `**`;
  - the evidence URL of the operator's authorizing comment;
- a server policy with `self_deploy: false`, run as a sixth server slot in re-pin 2, which
  replaces the 20260914 label that amendment 3 already boots out.

**Order under A:**
1. Re-pin 2.
2. The new server qualifies #733 on agent 4 and posts `ci/zeo/org`.
3. The operator approves `798cddb9`, and ZEO-RT merges it.
4. ZEO-RT files the queue SOW (SOW-22).
5. The operator marks PRs, and ZEO-RT runs update branch. That push dismisses the approval
   (`dismiss_stale_reviews_on_push`, `require_last_push_approval`).
6. Each PR runs on agent 4 and gets `ci/zeo/org`. The operator approves the new head, and ZEO-RT
   merges.

**B. Not recommended: the operator changes the ruleset** to require the Woodpecker context. That
is a change to `main`'s protection, which R-30 execution order 1 rules out now ("No ruleset change
now").

## What ZEO-RT does meanwhile

- It pushes to no PR branch and merges nothing. The open-PR list stays unfiled, per the
  operator's order, until #733 merges.
- It prepares re-pin 2 (SOW-21, renumbered from the SOW-20 named in SOW-19), held for the operator
  at matormini's screen. On option A, it adds the org server slot.
- zero-employee #149 awaits the operator's approval on `48ca68e9`. Re-pin 2's binary builds from
  its merge.

## Evidence

`projects/zero-employee/evidence/zeo-rt/ZEO-RT-SOW-20/`:
- the R-30 amendment 3 copy;
- `org-required-check.txt`: the ruleset; the check runs on `main` and #733; the 20260914
  server's plist, launchd state, hold, template plan and publisher policy, with their sha256 (the
  credential file is named by path only); the configuration check's source line; both workflow
  digests; the open queue.
