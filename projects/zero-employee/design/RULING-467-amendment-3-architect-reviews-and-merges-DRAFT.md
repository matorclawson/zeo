---
ruling: 467
amendment: 3
genre: ruling-draft
title: "The Architect reviews and merges source PRs from its own account, under fixed constraints; the operator keeps the reserved list and a veto"
authority: operator
status: SUPERSEDED-BY RULING-467-amendment-3-architect-reviews-and-merges-DRAFT-r2.md
drafted_by: zeo-ledger
created: '2026-10-09'
updated: '2026-10-09'
amends: "ruling/RULING-467-golden-repos.md (current text), its rule that only the operator merges into gold; and, by consequence, the Architect's charter rev c section 6 may-not 1"
requested_by: "the operator, 2026-10-09 (ZEO-LEDGER SOW-104): 'i don't want to merge them as this takes a lot of time, and someone should be doing the PR review, right now nobody is doing it ... a seperate user account where the architect is running and there we have credentials that the others don't have access to, and the architect is responsible for doing the pr reviews'"
in_force: "only when the operator signs this text (his written 'signed' with this file's sha256), recorded by ZEO-LEDGER as a receipt; until then RULING-467 governs unchanged"
---

**Created:** 2026-10-09 · **Status:** `SUPERSEDED-BY draft r2`, never in force · **Amends:** RULING-467

# RULING-467, amendment 3: the Architect reviews and merges, inside fixed constraints

## 1. What changes

**RULING-467 says only the operator merges into gold.** This amendment adds one other merger, the Architect, for one
class of PR, under constraints that are part of the grant itself. It is not a separate list beside it. Everything in
RULING-467 not changed here stands.

## 2. The grant, and its constraints in the same sentence

The Architect may review and merge a **source PR** into a gold repository **only if all of the following hold for
that merge:**

1. **The PR changes source** in a repository the operator has listed for this purpose. It changes none of the reserved
   items in section 3.
2. **The PR's exact head commit** is the commit the Architect reviewed, and the merge records that commit.
3. **The repository's required CI has passed on that exact head,** with no bypass, no override and no skipped check.
4. **The PR is not the Architect's own work,** and not work it directed or co-authored.
5. **The PR is small enough to review whole.** A PR too large for that is sent back to be split, not merged.
6. **The Architect acts only through its reviewer GitHub App.** The App posts the required check `architect/review` on
   the exact head, then merges. Its key is a `0600` file in a `0700` directory inside the Architect's own macOS
   account, `za-architect`. No other seat's account can read it: they run as `rodbot`, which is not an administrator
   (tested on matormini, ZEO-LEDGER SOW-104 evidence).

**A merge that fails any of these is outside this grant** and is treated as unauthorised.

## 3. What stays with the operator alone

- rulings and charters;
- releases and tags;
- changes to CI workflows, to credentials or keys, and to branch rules or rulesets;
- any PR the operator marks as his to merge;
- **a veto** over any merge, before or after it.

## 4. Oversight

- **The risk is named: one model approving another's code.**
- **The elders, or the operator, sample the Architect's merges at least weekly,** against the constraints in section 2.
- **A breach suspends this grant** until the operator restores it.

## 5. Consequences

- **The Architect's charter rev c section 6 may-not 1** ("does not merge") is amended to "does not merge, except under
  RULING-467 amendment 3".
- **`matorclawson`'s token is removed from the seats' sessions** once the role Apps exist (pomar-cc's plan), so no
  seat can merge by misusing it. `matorclawson` authors seat PRs, so it can never be their independent reviewer.
- **Records need no PRs** once the Recorder takes over (org memory, ZEO-LEDGER SOW-101). This grant concerns source
  only.

## 6. Coming into force

**In force only when:**
1. the operator signs this exact text, by writing "signed" with this file's sha256, recorded by ZEO-LEDGER as a
   receipt;
2. the account `za-architect` and the reviewer App exist, as the Architect's click list sets out.

**The elders receive it in the next council round.**
