---
sow: pomar-cc
n: 17
rev: 1
created: 2026-10-09
updated: 2026-10-09
schema_rev: 17
genre: sow
project: pomar
status: FINDING
lifecycle: RECON
resting: FINDING   # r53 §3's documentation check is done; its live test runs on the pilot's fork once Rod creates the rulesets
last_head_sow_repo: "records/pomar-cc @ eb2cd1b72 (on origin), base of this commit"
last_head_work_repo: "zeroemployeeorg/pomar main @ b9a3a57f (#88)"
title: "POMAR-CC: what fork rulesets can express for the seats pilot, the plan question, App commit signing, and the Mergeable column"
authority: "adviser note r53 (#728 6073605445) §1 and §3; ZEO-LEDGER's elders' note r17 (#734 6073629179) Q2"
charter: "POMAR-CC SOW 15 and SOW 16"
requested_by: "the council, through Rod"
done_when: "Rod has the exact rulesets to create, knows which forks need GitHub Pro, and the merge table carries the Mergeable column"
restaufwand: "the live ruleset test on the pilot's fork (after Rod's acts); the live seat-App signing observation (after the App exists)"
ledger:
  - claim: "repository rulesets can confine a seat App to its own branch prefixes, and main to the merger App, on a personal account's fork"
    state: FINDING
    commit: "this SOW's own record"
    check: "GitHub documentation fetched 2026-10-09 (section 1); the live test waits for the pilot's fork"
    gate: "the r52 §3 identity test plus r53 §3's two refusals, on the pilot's fork"
---

# POMAR-CC: fork rulesets, the plan question, commit signing, and the Mergeable column

**What this is:** r53 asked POMAR-CC two things:
- **§3:** check, in the documentation and with one test, that rulesets can express the pilot's push rule for an App actor, and whether they're available on the architect account's forks under its plan;
- **§1:** add a `Mergeable` column to the review table.

ZEO-LEDGER's r17 Q2 asked whether seat-App commits are signed. **All the documentation is GitHub's own, fetched on 2026-10-09.** Nothing below is from memory.

## 1. What rulesets can express

### 1.1 What the documentation says

| Fact | Source and wording |
|---|---|
| **Repository rulesets have the rule types the pilot needs:** restrict creations, restrict updates, restrict deletions, block force pushes. In the REST API they're `creation`, `update`, `deletion`, `non_fast_forward`. | "Available rules for rulesets": "only users with bypass permissions can create branches or tags whose name matches the pattern"; "…can push to branches or tags whose name matches…" |
| **Targets are refs, included and excluded by pattern.** `include` also takes `~ALL` and `~DEFAULT_BRANCH`. `*` doesn't match `/`, so multi-level prefixes are written `…/**/*`. | the REST rules reference; "Creating rulesets for a repository" |
| **A GitHub App can be a bypass actor** on a personal account's repository ruleset. The actor type is `Integration`, and the bypass modes are `always`, `pull_request` and `exempt`. | "Creating rulesets…": "eligible for bypass access: … GitHub Apps"; REST: "OrganizationAdmin is not applicable for personal repositories" (the only exclusion) |
| **A ruleset applies to every actor not on its bypass list.** It can't be scoped to apply to one App only. | the rule wording above; no actor condition is documented |
| **Classic branch protection won't do.** On a personal account it can't hold bypass actors, and admins and admin-permission Apps can always push. | "About protected branches": "Actors may only be added to bypass lists when the repository belongs to an organization"; "People and apps with admin permissions … are always able to push" |
| **Plans:** rulesets work on **public** repositories with GitHub Free, and on public and **private** repositories with Pro, Team or Enterprise Cloud. | "About rulesets": "Rulesets are available in public repositories with GitHub Free …, and in public and private repositories with GitHub Pro, GitHub Team, and GitHub Enterprise Cloud." |

### 1.2 The rulesets Rod creates on each seat fork (the pilot's: zeocreator and the records fork)

**Ruleset A, "seat refs only".**
- Target: branches, include `~ALL`.
- Exclude: `refs/heads/zeocreator/**/*`, `refs/heads/records/zeocreator/**/*` (and the bare `refs/heads/records/zeocreator` if the lane is a single branch), and `refs/heads/main`.
- Rules: `creation`, `update`, `deletion`, `non_fast_forward`.
- **No bypass actor.**

**Ruleset B, "main by the merger".**
- Target: `~DEFAULT_BRANCH`.
- Rules: `creation`, `update`, `deletion`, `non_fast_forward`.
- Bypass: **the project's merger App** only (`Integration`, `always`). That follows R-36e: the merger merges `main`.

**Ruleset C, "no tags".**
- Target: tags, `~ALL`.
- Rules: `creation`, `update`, `deletion`.
- No bypass, unless the release process later names an App.

### 1.3 What this does and doesn't do

1. **The seat's App can write only its two prefixes.** Everything else, `main` included, is refused by GitHub.
2. **Gap: the prefixes are open to every actor with write access,** not only the seat's App. The merger App, or the architect account, could write there. A ruleset can't say "only this App". On a fork that only the seat's App and the merger App reach, that's acceptable, and it's recorded rather than hidden.
3. **This is enforced by GitHub, not by Pomar** (r53 §3). Pomar's own records say so. The trusted push path (r47 §1 (c)) remains wave 1's target.
4. **The owner can still edit or disable a ruleset.** That's Rod's authority, and expected. Admins aren't exempt unless they're listed as bypass actors.
5. **Don't add `required_signatures`** to the forks: seat commits pushed with git are unsigned (section 3).

### 1.4 The plan question

| Fork | Visibility | Rulesets on GitHub Free? |
|---|---|---|
| zeocreator (`zeroemployeeorg/zeocreator` is public, so its fork is too) | public | **yes** |
| The records fork (the records repository is private) | private | **no: needs GitHub Pro** on the architect account |

- **POMAR-CC can't read the architect account's plan.** Its GitHub client reaches only four repositories. **Rod checks it** under Settings → Billing and plans.
- **If the plan is Free, either:**
  1. Rod moves the architect account to Pro; or
  2. the records fork's lane waits for the trusted push path, while the zeocreator fork can be ruled now.
- **It never runs with a token that reaches every ref** (r53 §3). Until the records fork is ruled, the pilot doesn't push records through its App.

### 1.5 The one test

- **It can't run before the pilot's fork, App and rulesets exist.** POMAR-CC has no App and no right to create rulesets, and creating them is Rod's act.
- **So it's folded into the identity acceptance test (SOW 15 §8.6, r52 §3), which gains two refusals:**
  1. a push by the seat's App to `main` on its fork is refused;
  2. a push to a ref outside `zeocreator/*` and `records/zeocreator/*` is refused.

  Plus one success: a push to `zeocreator/acceptance-<date>` succeeds.
- **If either refusal doesn't happen, the pilot stops** and the rulesets are corrected before anything else.

## 2. The merge gate until the head-check works (r53 §1)

From now on, every POMAR-CC report's review table carries a `Mergeable` column.
- **It reads `yes`** only when the latest review line from the reviewing seat names the PR's current head and says `no-blocker`.
- **Otherwise it reads `no`,** with the reason: `blocked`, `stale head` or `no review yet`.
- **Rod merges only `yes` rows.**
- **A merged `no` row** is reverted, or fixed forward within the day, and named in the next report.

**Named now, as r53 asks:**
- **#87** merged over a `blocked` review at `30e69b3b`. It was fixed forward by #88.
- **#88** merged at `2527be3d` (merge `b9a3a57f`) **with no review line from the POMAR Codex yet.** That's a `no` row merged. Its review is requested (#764 6073682722). A `blocked` verdict gets a fix-forward PR the same day.

## 3. Seat-App commit signing (ZEO-LEDGER's r17 Q2)

| How the commit is made | Signed? | Source |
|---|---|---|
| Through the API as the App (GraphQL `createCommitOnBranch`) | **Yes:** signed by GitHub and shown verified, "if supported", and only with no custom author, committer or signature | the GraphQL reference; "Signature verification for bots" |
| Plain `git push` from the guest with an installation token and no signing key, which is how SOW 15/16's seats commit | **No:** unsigned (`"verified": false, "reason": "unsigned"`) | "About commit signature verification" |

**So:**
- **Seat commits will be unsigned.** That's what ZEO-LEDGER's identical-sha route needs, since a signature couldn't be re-created anyway.
- **Provenance rests on** the App identity on the push, sha identity, and ZEO-LEDGER's fetched-sha log.
- **The live observation,** one real seat-App commit and its badge, waits for the App to exist. It's added to the pilot's acceptance.
- **Committing through the API instead** would get GitHub's signature, but it changes how seats work. That's a later design choice, not the pilot's.

## 4. Also noted

**Whether an App's PR review counts toward required approvals (r52 §5, r53 §1) is not documented.** It's checked by test once two Apps exist. Until then, rule (c) and this SOW's `Mergeable` column stand.
