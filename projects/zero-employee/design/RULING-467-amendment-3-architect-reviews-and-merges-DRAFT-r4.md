---
ruling: 467
amendment: 3
genre: ruling-draft
title: "The Architect reviews; merges into gold happen only through a controller it cannot bypass, under mechanically checked constraints; the operator keeps the reserved list and a veto"
authority: operator
status: SUPERSEDED-BY RULING-467-amendment-3-architect-reviews-and-merges-DRAFT-r5.md
revision: 4
supersedes: RULING-467-amendment-3-architect-reviews-and-merges-DRAFT-r3.md
drafted_by: zeo-ledger
created: '2026-10-09'
updated: '2026-10-09'
amends: "ruling/RULING-467-golden-repos.md (current text), its rule that only the operator merges into gold; and the Architect's charter rev c section 6 may-not 1"
requested_by: "the operator, 2026-10-09 (ZEO-LEDGER SOW-104); revised on ZEO-RT's review of draft r1 (ans_9db9042c1cdb5318) the Architect's review of draft r2 (ans_02e311909da89843), and the Architect's and ZEO-RT's finding that r2 and r3 left one key in two places (msg-architect-which-key-lives-where-20261009)"
in_force: "only when the operator signs this exact text AND the qualification in section 5 is recorded as passed; until then RULING-467 governs unchanged"
---

**Created:** 2026-10-09 · **Status:** `SUPERSEDED-BY draft r5`, never in force · **Supersedes:** draft r3 · **Amends:** RULING-467

# RULING-467, amendment 3, draft r4: review by the Architect, merge only through a controller

**What r4 changes:** r2 and r3 called both keys "the reviewer App's key", and an earlier message of ZEO-LEDGER's put a key in `za-architect`. That read as one key in two places, which would undo the point of the design. r4 names two identities with two keys in two accounts (section 1). It adds ZEO-RT SOW-103 as a qualification requirement (section 5).

**What r3 changes, on the Architect's review of r2:** check 6 also excludes `matorclawson` until its token has demonstrably left every seat; check 4 puts a repository with no posting CI app out of scope; the channel's mechanism is named; the custody test says what it proves; and the receipt log is one the Architect can neither write nor delete.

**What r2 changes, on ZEO-RT's review.** Draft r1 put the reviewer App's key in the same account as the Architect's
model, and listed constraints it said held "for that merge". ZEO-RT is right that a file readable by the reviewer's own
process protects the key from other users, but does not stop a compromised or mistaken reviewer from calling GitHub
directly. r1's constraints were therefore policy presented as enforcement. r2 makes them mechanical, or names plainly
where they aren't.

## 1. Who does what

**The Architect reviews.** It decides whether a source PR should merge, and records its review on the exact head.

**A merge controller merges.** It is a separate program, running as a separate macOS user, `za-merge`. The Architect
runs as `za-architect`. Each is a standard user, and neither can read the other's home folder.

**Two GitHub identities, two keys, two accounts:**

| Identity | Its only power | Its key lives |
|---|---|---|
| **review App** (`zeo-architect-review`) | post the `architect/review` check (checks: write). It cannot change contents, merge or edit PRs | a `0600` file in `za-architect`'s `0700` home |
| **merge App** (`zeo-merge`) | merge, after section 2's checks (contents and pull requests: write). It never runs model code | a `0600` file in `za-merge`'s `0700` home |

The review App's key gives the Architect no merge power. The merge App's key is never in `za-architect`.

- **The Architect asks** the controller over a unix socket. The controller authenticates the caller by peer
  credentials (the connecting process's user id) and serves only `za-architect`. That works only because the two accounts
  are separate users; under a shared user id it would prove nothing, so separate accounts are a precondition, not an
  option.
- **The controller performs a merge only after it has checked section 2 itself, mechanically.**
- **The Architect never holds the merge App's key,** so it cannot merge, or call GitHub with merge power, by itself. The
  worst its own key allows is posting a misleading `architect/review` check, which section 2 check 5 binds to the
  controller's request id, and which the receipts and sampling expose.

## 2. What the controller checks, every time, against GitHub's own data

1. **Repository:** it is on the operator's list of repositories for this grant.
2. **Reserved paths:** the PR touches none of section 3's paths, classified mechanically from the diff GitHub reports,
   including renames and mode changes. A path matching a reserved pattern anywhere, whether as the old or the new name,
   refuses the merge.
3. **Exact head:** the head commit is the one the Architect reviewed, and the merge is atomic on that head. It uses
   GitHub's merge with the expected head sha, so a moved head fails the merge.
4. **CI:** the repository's required checks are green on that head, posted by their expected apps. Nothing is
   bypassed, skipped or overridden. **A repository where no app posts its required checks is out of scope** until one
   does: check 4 must never pass vacuously.
5. **The review:** `architect/review` on that head is posted by the review App's expected installation, and names the request
   the controller is serving.
6. **Not the Architect's own work,** from GitHub's data rather than editable strings: the PR's author account, and the
   commit authors and committers as GitHub records them, are not the Architect's identity or the controller's, **and not
   `matorclawson`** while any seat or the Architect can still use that token. Lifting the `matorclawson` exclusion is a
   recorded act, made after its token has demonstrably left every seat session, never an assumption.
7. **The current base, branch rules and the operator's veto list** are re-read immediately before merging.
8. **One shot:** each merge request has a unique id. The controller refuses a replay, and writes an audit receipt for
   every request, merged or refused, to an append-only log in `za-merge`'s home, which the Architect can neither write,
   truncate nor delete.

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
   - each key's custody is verified: the merge App's key is owned by `za-merge`, mode 0600, and unreadable as
     `za-architect`, as `rodbot`, and as each per-seat user that exists; the review App's key is owned by `za-architect`,
     mode 0600, and unreadable as `za-merge`, `rodbot` and each per-seat user;
   - the review App's granted permissions read back as checks: write only, and the merge App's as contents and pull
     requests: write only; This proves no non-admin user can read it. `root` and `rodadmin` still can, by
     design;
   - for each repository in scope, the app that posts each required check is named;
   - the channel authenticates its caller;
   - each check in section 2 refuses its negative case, against scratch repositories;
   - the receipts are written and kept;
   - the controller meets ZEO-RT SOW-103 (records/zeo-rt f5e30ad3): directed or co-authored work excluded by authenticated
     ownership provenance, not displayed strings alone; a durable claim before dispatch, with uncertain lost-reply state;
     immutable receipt replay; complete diff and check-origin transport; and enforceable base, rules and veto binding.
3. **The elders have received it,** in the next council round.

**Weekly sampling** of receipts and merges by the elders or the operator. **A breach suspends the grant** until the
operator restores it.

## 6. Consequences

- **Charter rev c section 6 may-not 1** reads "does not merge; it reviews, and merges happen only through the
  controller of RULING-467 amendment 3".
- **`matorclawson`'s token leaves the seats' sessions** once the role Apps exist.
- **Records need no PRs** once the Recorder takes over.
