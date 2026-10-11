---
ruling: 467
amendment: 3
genre: ruling-draft
title: "The Architect reviews; merges into gold happen only through a controller it cannot bypass, under mechanically checked constraints; the operator keeps the reserved list and a veto"
authority: operator
status: SUPERSEDED-BY RULING-467-amendment-3-architect-reviews-and-merges-DRAFT-r3.md
revision: 2
supersedes: RULING-467-amendment-3-architect-reviews-and-merges-DRAFT.md
drafted_by: zeo-ledger
created: '2026-10-09'
updated: '2026-10-09'
amends: "ruling/RULING-467-golden-repos.md (current text), its rule that only the operator merges into gold; and the Architect's charter rev c section 6 may-not 1"
requested_by: "the operator, 2026-10-09 (ZEO-LEDGER SOW-104); revised on ZEO-RT's review of draft r1 (ans_9db9042c1cdb5318)"
in_force: "only when the operator signs this exact text AND the qualification in section 5 is recorded as passed; until then RULING-467 governs unchanged"
---

**Created:** 2026-10-09 · **Status:** `SUPERSEDED-BY draft r3`, never in force · **Supersedes:** draft r1 · **Amends:** RULING-467

# RULING-467, amendment 3, draft r2: review by the Architect, merge only through a controller

**What r2 changes, on ZEO-RT's review.** Draft r1 put the reviewer App's key in the same account as the Architect's
model, and listed constraints it said held "for that merge". ZEO-RT is right that a file readable by the reviewer's own
process protects the key from other users, but does not stop a compromised or mistaken reviewer from calling GitHub
directly. r1's constraints were therefore policy presented as enforcement. r2 makes them mechanical, or names plainly
where they aren't.

## 1. Who does what

**The Architect reviews.** It decides whether a source PR should merge, and records its review on the exact head.

**A merge controller merges.** It is a separate program, running as a separate macOS user, `za-merge`, that holds the
reviewer App's key. The Architect runs as `za-architect`. Each is a standard user, and neither can read the other's
home folder.

- **The Architect asks** the controller over an authenticated local channel.
- **The controller performs a merge only after it has checked section 2 itself, mechanically.**
- **The Architect never holds the key,** so it cannot merge, or call GitHub with merge power, by itself.

## 2. What the controller checks, every time, against GitHub's own data

1. **Repository:** it is on the operator's list of repositories for this grant.
2. **Reserved paths:** the PR touches none of section 3's paths, classified mechanically from the diff GitHub reports,
   including renames and mode changes. A path matching a reserved pattern anywhere, whether as the old or the new name,
   refuses the merge.
3. **Exact head:** the head commit is the one the Architect reviewed, and the merge is atomic on that head. It uses
   GitHub's merge with the expected head sha, so a moved head fails the merge.
4. **CI:** the repository's required checks are green on that head, posted by their expected apps. Nothing is
   bypassed, skipped or overridden.
5. **The review:** `architect/review` on that head is posted by the expected App installation, and names the request
   the controller is serving.
6. **Not the Architect's own work,** from GitHub's data rather than editable strings: the PR's author account, and the
   commit authors and committers as GitHub records them, are not the Architect's identity or the controller's.
7. **The current base, branch rules and the operator's veto list** are re-read immediately before merging.
8. **One shot:** each merge request has a unique id. The controller refuses a replay, and writes an audit receipt for
   every request, merged or refused, to a log the Architect cannot write.

**Any failed check refuses the merge,** with the reason recorded in the receipt.

## 3. Reserved: the operator alone

- rulings and charters;
- releases and tags;
- CI, gate and workflow code and its support scripts;
- credentials and keys;
- branch rules and rulesets;
- any PR the operator marks as his;
- a veto over any merge, before or after.

The controller's pattern list for these is part of the qualification in section 5.

## 4. The limit, named

**Until the controller exists and is qualified, the Architect may review but nothing merges except by the operator.**
Draft r1's arrangement, with the key held by the Architect's own process, is not adopted.

**Even with the controller, a compromise of the `za-merge` account itself defeats it.** That account runs no model and
no seat, takes requests only over its authenticated channel, and its receipts are sampled. This is the residual risk,
and it is named.

## 5. Coming into force

**Only when all of these hold:**
1. The operator signs this exact text: his written "signed" with this file's sha256, recorded as a receipt.
2. **Qualification is recorded as passed** by ZEO-RT's or Pomar's tests:
   - the two accounts exist;
   - the key's custody is verified: owned by `za-merge`, mode 0600, and unreadable as `za-architect` and as `rodbot`;
   - the channel authenticates its caller;
   - each check in section 2 refuses its negative case, against scratch repositories;
   - the receipts are written and kept.
3. **The elders have received it,** in the next council round.

**Weekly sampling** of receipts and merges by the elders or the operator. **A breach suspends the grant** until the
operator restores it.

## 6. Consequences

- **Charter rev c section 6 may-not 1** reads "does not merge; it reviews, and merges happen only through the
  controller of RULING-467 amendment 3".
- **`matorclawson`'s token leaves the seats' sessions** once the role Apps exist.
- **Records need no PRs** once the Recorder takes over.
