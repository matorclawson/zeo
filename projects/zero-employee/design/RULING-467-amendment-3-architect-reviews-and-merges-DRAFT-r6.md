---
ruling: 467
amendment: 3
genre: ruling-draft
title: "The Architect, as the only holder of matorclawson, reviews and merges into gold within rules GitHub enforces; every other seat commits through its App; the operator keeps the reserved list and a veto"
authority: operator
status: SUPERSEDED-BY RULING-467-amendment-3-architect-reviews-and-merges-DRAFT-r7.md
revision: 6
supersedes: RULING-467-amendment-3-architect-reviews-and-merges-DRAFT-r5.md
drafted_by: zeo-ledger
created: '2026-10-09'
updated: '2026-10-10'
amends: "ruling/RULING-467-golden-repos.md (current text), its rule that only the operator merges into gold; and the Architect's charter rev c section 6 may-not 1"
requested_by: "the operator, 2026-10-10: 'this one will have matorclawson and all the others will only commit via github app' (relayed by the Architect, msg-architect-onboarding-architect-holds-matorclawson-20261010), and his answer to ZEO-LEDGER the same day that the Architect merges itself, guarded, rather than through r4's controller; revised on the Architect's review of r5 (ans_69652ec0cdb69167)"
in_force: "only when the operator signs this exact text AND the qualification in section 5 is recorded as passed; until then RULING-467 governs unchanged"
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-10 · **Status:** `SUPERSEDED-BY draft r7`, never in force · **Supersedes:** draft r5 · **Amends:** RULING-467

# RULING-467, amendment 3, draft r6: the Architect holds matorclawson and merges within GitHub-enforced rules

**What r6 changes, on the Architect's review of r5,** which declared its conflict of interest and looked for
where r5 gives it too much. Four gaps GitHub can close are closed: no seat App and no app `matorclawson` controls may
be a required check's source (item 2); a later push cannot outrun the operator's reserved-path review (item 3); the
veto list has a home only the operator can change (item 7); and "work it directed" is listed as policy only (section
4). Qualification also exercises a stale head.

**What r5 changes, on the operator's decision of 2026-10-10.** r4 kept merge power away from the reviewing model: a
review App posted a check, and a separate controller in a separate account (`za-merge`) merged. The operator decided
instead that the Architect's own account is the only holder of `matorclawson`, that every other seat commits only
through its GitHub App, and, asked directly, that the Architect merges itself. r5 drops the review App, the controller
and `za-merge`. It keeps r4's constraints and moves their enforcement from a controller to GitHub's own rules wherever
GitHub can enforce them, and names plainly the ones only sampling can catch (section 4).

**The decision is the operator's.** r4's separation was ZEO-LEDGER's and ZEO-RT's (SOW-103) design, not a ruling; the
operator has chosen the other side of the trade-off it named, with the risk stated to him (section 4).

## 1. Who does what

- **The Architect** runs as the standard macOS user `za-architect`. It is the only holder of the `matorclawson` token,
  stored by `gh --insecure-storage` in a `0600` file in its `0700` home, because a headless account cannot read a
  locked login keychain.
- **Every other seat** pushes only to its own fork, through its role App's short-lived installation tokens. It cannot
  open, approve or merge a PR in gold.
- **The Architect opens fork-to-gold PRs** (POMAR-CC SOW-22), reviews them, and merges them under section 2.

## 2. What holds every merge

**Enforced by GitHub,** so they hold even if the Architect is wrong or compromised:

1. **`matorclawson` is not an admin** on any gold repository, and is in no ruleset's or branch rule's bypass list. Its
   role is `write`. (Read back on 2026-10-10: `write` on `org-zeroemployeeorg` and `zeorecorder`.)
2. **Required checks** on each gold default branch: named checks, each bound in the ruleset to its source app's
   integration id, green on the head. **No source app is a seat's role App, or an app `matorclawson` controls,** so no
   seat and not the Architect can turn its own PR green. **A repository where no such app posts its required checks is
   outside this grant;** only the operator merges there.
3. **Reserved paths need the operator:** a `CODEOWNERS` file names the operator, and only the operator, for section
   3's paths, including `CODEOWNERS` itself and the veto list. `matorclawson` is never a code owner. The ruleset
   requires code-owner review, **dismisses stale approvals on push, and requires approval of the most recent push,**
   so a commit pushed after the operator's approval needs his approval again. Every other path needs no approval.
4. **No force-push and no deletion** of the default branch.

**Kept by the Architect, checked by sampling** (section 4):

5. **Exact head:** it merges with the head sha it reviewed, so a moved head fails the merge.
6. **Never its own work:** it does not merge a PR with any commit authored or committed by `matorclawson`, or work it
   directed. With every seat committing as its App's bot, GitHub's commit data shows the difference. The Architect's
   own changes, including to `zeoarchitect`, are merged by the operator.
7. **The veto:** it re-reads the operator's veto list just before merging, and never merges a PR he has marked as his.
   **The list lives in `operator/veto-list.md` on `rodriveracom/org-zeroemployeeorg`'s `main`,** a reserved path under
   item 3, so no seat and not the Architect can change it without the operator's approval. A label is not used: any
   account with write access, `matorclawson` included, can remove one.

## 3. Reserved: the operator alone

- rulings and charters;
- releases and tags;
- CI, gate and workflow code and its support scripts;
- credentials and keys;
- branch rules, rulesets and `CODEOWNERS`;
- any PR the operator marks as his;
- a veto over any merge, before or after.

## 4. The limit, named

**No controller stands between the model and the merge.** Within section 2's GitHub-enforced rules, the Architect can
merge anything that passes CI and avoids reserved paths, including a PR it should have refused under items 5 to 7.
Those three are policy, not enforcement. In item 6, the `matorclawson`-authored test reads from GitHub's commit data,
but "work it directed" is observable from nothing GitHub records; it is trust, checked only by sampling. A compromise of `za-architect` gives the same power.

**What limits it:** `matorclawson` is not an admin, no rule is bypassable, reserved paths need the operator, every
merge is in GitHub's own record, the elders or the operator sample merges weekly, and any merge can be reverted. **A
breach suspends the grant** until the operator restores it.

## 5. Coming into force

**Only when all of these hold:**
1. The operator signs this exact text: his written "signed" with this file's sha256, recorded as a receipt.
2. **Qualification is recorded as passed** by ZEO-RT's or POMAR-CC's tests:
   - `za-architect` exists;
   - the `matorclawson` token file is owned by `za-architect`, mode `0600`, and unreadable as `rodbot` and as each
     per-seat user that exists (`root` and `rodadmin` still can, by design);
   - `matorclawson` reads back as `write`, not admin, and in no bypass list, on each gold repository in scope;
   - each in-scope repository's rules read back as section 2 items 2 to 4: each required check's integration id named
     and none a seat App's or a `matorclawson`-controlled app's; code-owner review, stale-approval dismissal and
     most-recent-push approval on; the operator the only owner of every reserved path, `matorclawson` none;
   - `operator/veto-list.md` exists on `org-zeroemployeeorg` main, under the operator's code ownership;
   - against a scratch repository: a red check refuses the merge; a reserved-path change refuses it without the
     operator's review, and again after a push that follows his approval; a merge naming a stale head sha is refused;
     and a force-push is refused;
   - each seat pushes to its fork through its App and cannot open a gold PR;
   - `matorclawson` is signed out of every seat session, as the last onboarding step (zeoarchitect PR 2's order).
3. **The elders have received it,** in the next council round.

**Until then,** RULING-467 governs: the Architect may review, and only the operator merges.

## 6. Consequences

- **Charter rev c section 6 may-not 1** reads "merges into gold only under RULING-467 amendment 3 section 2, and never
  its own work".
- **r4's review App, merge controller and `za-merge` are not built.** The council-list item "who builds the merge
  controller" (ZEO-LEDGER SOW-111 section 4) is withdrawn.
- **Records need no PRs** once the Recorder takes over.
