---
ruling: "364"
title: "Shared-main freshness — a git-fact is fresh at the moment you CITE it, not the moment you read it; derive last_head by command at write time"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: quackverse/sow/repo-hygiene/SOW-RepoHygiene-baseline-Rev19.md   # the fourth-instance variant that earned the sharpening
created: 2026-07-19
updated: 2026-07-19
landing_commit: self
binds: [all-streams, master]
genre: ruling
---

> **PROVENANCE NOTE (2026-08-22, filed by `zeocore-orphaned-rulings-renumber`).** This ruling
> was drafted 2026-07-19 as `RULING-002`, before RULING-200 (2026-08-02) reserved 200+ for
> org-scope rulings and before it was ever committed to this corpus. Found still untracked on
> disk 2026-08-22 and re-minted at this, the next free org-band integer, per RULING-200's own
> band rule — never landed under the old number, so this is a pre-commit mint correction, not a
> renumber-after-landing. Content and decision are unchanged from the original draft.

# Shared-main freshness

## The fork as posed
The existing §SHARED-MAIN discipline says *state a git-fact only after a content-addressed read,
never from memory.* Three prior payments (DOCS-SORT ×2, Track A ×1) were all the same variant:
a fact **stated from memory without a read**. repo-hygiene Rev 19 paid a fourth that the existing
rule does not cover — the stream DID read, correctly, and the fact still shipped stale.

## The bytes it was ruled against
- Rev 18 recorded `last_head_sow_repo: 77c98eb`, read at BOOT 00:54, cited in the filed SOW at 03:00.
- `git merge-base --is-ancestor 77c98eb 77e59a0` → 0: `77c98eb` is an ancestor but NOT the parent.
- 11 commits landed on the shared trunk in the 00:54→03:00 window; the true parent was `ddb9cc9`.
- `[BYTES-READ: repo-hygiene Rev 19 §C, `77e59a0`]`

## The ruling (imperative)
**Freshness is a property of the moment you CITE a git-fact, not the moment you read it.** On a
shared trunk, a read taken and then held across other actors' commits is stale at citation even
though the read was correct when taken. Therefore: **derive `last_head_*` (and any cited trunk
SHA) BY COMMAND at file-write/commit time, substituted into a placeholder — never typed from an
earlier read.** A SOW's `last_head_sow_repo` must be an ancestor of the SOW's own commit and
should be its parent; this is mechanically assertable (`merge-base --is-ancestor`) at file time.

## Why (so it is not re-litigated)
"Read before you assert" — the existing rule — is satisfied by a correct read and therefore cannot
catch this. The staleness is introduced not by skipping the read but by the *latency between reading
and citing* on a trunk that moves underneath. A typed SHA is a memory-value carrying an invisible
timestamp; the reader cannot tell a value read one second ago from one read two hours and eleven
commits ago. Deriving the value by command at the moment of write makes its freshness structural
rather than remembered — the same move as computing a count instead of carrying it (the recurring
lesson that every command-derived count held while every carried count drifted).

## What this does NOT rule
- It does not weaken §SHARED-MAIN's existing content-addressed-read requirement; it ADDS the
  citation-time-freshness clause the three prior instances did not surface.
- It does not require re-deriving immutable facts (a specific past commit's own SHA, a tag) — only
  facts that name a MOVING reference (a trunk tip, an upstream, a "current parent").
- It does not mandate a specific mechanism beyond "derive by command at write time"; the
  placeholder-and-substitute pattern repo-hygiene used (`git fetch origin && rev-parse`, then `sed`
  into a `DERIVE-AT-COMMIT` placeholder) is a sufficient, not exclusive, implementation.

## Execution it clears
Immediate: any SOW or ruling citing a moving trunk reference derives it at write time. DOCS-SORT
folds the citation-time clause into CLAUDE.md §15 §SHARED-MAIN and adds the linter check (a SOW's
`last_head_sow_repo` must be `merge-base --is-ancestor` of its own commit) to the frontmatter gate —
which stacks with repo-hygiene's Rev-18 frontmatter parse-gate seed toward the real sow-linter.
