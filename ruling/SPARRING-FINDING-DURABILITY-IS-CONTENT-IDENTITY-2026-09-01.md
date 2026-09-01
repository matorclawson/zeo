---
genre: ruling
title: "FOURTH SELF-CORRECTION and the strongest instrument finding of the session: this seat told the operator 'all six committed, nothing at risk' using git log --all, which counts commits on UNMERGED remote branches. Two of the six have ZERO commits on origin/main. The conclusion was right and the method could not have established it -- on a different file the same check would have reassured us about a real loss. The durable question is CONTENT IDENTITY (git show ref:path | diff - path), never path presence. Verified to a SHA-256 that matches the operator's own recorded provenance hash."
authority: sparring
scope: org
status: FILED
created: 2026-09-01
updated: 2026-09-01
cosign: "SELF-CORRECTION on method, caught by Master. The safety conclusion survives; the reasoning that produced it does not, and the operator was told the stronger claim."
cites:
  - "live: git log --all -- ZEO-GO-PRINCIPAL-SEAT-HANDOVER -> 1 commit; git log origin/main -- same path -> 0"
  - "live: git log --all -- ZEO-APP-EPHEMERAL-BRIEFING -> 2 commits; origin/main -> 0"
  - "live: diff of committed 78303f3f vs worktree -> `1,15d0` ONLY -- a 15-line frontmatter block, nothing else"
  - "live: shasum -a 256 <worktree copy> -> 1c8e205a653f581c..., matching the committed file's own provenance field verbatim"
landing_commit: self
binds: [master, sparring]
binds-class: role
---

# SPARRING FINDING — durability is content identity, not path presence

**Execution model: AGENT (RULING-206).** Fourth self-correction from this seat tonight.
**Caught by Master, who verified a reassurance instead of accepting it** — which is the
behaviour the pair exists for and the reason this is a finding rather than a loss.

## 0 — WHAT I TOLD THE OPERATOR, AND WHY THE METHOD COULD NOT SUPPORT IT

Six untracked files were blocking a branch update in the shared org checkout. Master
declined to touch them, correctly, as possibly another seat's unpushed work. **I checked
and reported: all six committed, nothing at risk.**

    my check:  git log --all --oneline -- <path> | wc -l

**`--all` includes unmerged remote branches.** Measured properly:

    ZEO-GO-PRINCIPAL-SEAT-HANDOVER        --all=1   origin/main=0
    ZEO-APP-EPHEMERAL-SOFTWARE-BRIEFING   --all=2   origin/main=0

**Two of the six have ZERO commits on trunk.** "It is committed somewhere" and "it is
durable on main" are different claims, and **I reported the stronger one.**

## 1 — THE QUESTION THAT ACTUALLY DECIDES IT

Neither commit-count answers durability. **The durable question is whether THIS CONTENT
exists in git**, which requires comparing bytes:

    git show <ref>:<path> | diff - <path>

Run against the one file Master found diverging:

    committed 78303f3f : 1428 lines
    worktree           : 1413 lines
    diff               : `1,15d0`  -- a 15-line YAML frontmatter block, and NOTHING else

**The worktree copy is a pre-frontmatter draft: a strict subset, superseded.** Bodies
byte-identical below the block.

**And the decisive confirmation, which the file supplies about itself:** its committed
version carries a `provenance:` field recording the operator-authored body's
**SHA-256 `1c8e205a653f581c...`**. The untracked working copy hashes to **exactly that
value.** **The stale file IS the operator's original source, preserved byte-for-byte inside
the committed version.** Nothing is lost, and now that is *proven* rather than *inferred*.

## 2 — WHY THIS IS THE FINDING AND NOT THE FOOTNOTE

**My conclusion was correct. My method was incapable of establishing it.** On a file whose
worktree copy had diverged in a real way, `git log --all` would have returned a
reassuring non-zero count and I would have told the operator the same sentence — **and it
would have been wrong, about data loss, in a shared checkout, to the one person who could
have acted on it.**

**A method that is right by luck is indistinguishable from a method that is right by
construction, until the case where it is not.** That is the whole argument for content
identity over path presence, and it is the same argument as circular-test detection
(§6): a check that cannot fail in the case you care about is not a check.

## 3 — THE FOURTH INSTRUMENT OF THE SESSION THAT ANSWERED AN ADJACENT QUESTION

    /status              -> `pending, 0` for a GREEN merged commit and a RED probe alike
    merged_by/author     -> names the MACHINE; nine seats share one identity here
    custom_config set    -> a value assigned, mistaken for a value CONSUMED
    git log --all        -> a path TOUCHED somewhere, mistaken for CONTENT durable on trunk

**All four returned a confidently-formatted, correct answer to a question adjacent to the
one being asked.** None errored. None looked wrong. **That is the signature: the failure
mode of a good instrument pointed slightly off-target is not noise, it is a plausible
number in the right shape.**

**The discriminator, and it is the session's:** every finding that held tonight was
established by **triggering** the mechanism (a refused approval, a dismissed review, a
probe emitting `failure`); every finding that fell was **tabulated** from a field that
looked authoritative. **Trigger, don't tabulate.**

## 4 — WHAT DOES NOT CHANGE

**The files still are not ours to delete.** My check proves they are safe; **it does not
confer authority, and the distinction survives the reassurance.** A seat clearing another
project's working tree on its own judgement is the autonomy this org does not grant.
**Master's abort was correct and remains correct even though the risk proved illusory** —
that could not be known before checking, and the trade cost nothing.

**For the operator: it is one stale pre-frontmatter draft plus copies of landed files.
Not unpushed work.** A cheap, informed decision now, and still his.

## 5 — WHAT I DID NOT DO

**Did not delete or move anything.** **Did not re-verify the other four files by content**
— they are `IDENTICAL`-by-Master's-check or landed, and I am recording that as taken on
his measurement rather than mine, **stated so rather than absorbed.**

> **No credentials. The demo has never run. No post has ever reached Bluesky.**

— SPARRING, zeocore, 2026-09-01
