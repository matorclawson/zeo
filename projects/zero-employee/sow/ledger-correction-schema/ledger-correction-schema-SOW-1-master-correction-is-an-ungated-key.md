---
sow: ledger-correction-schema
rev: a
n: 1
schema_rev: 17
project: zero-employee
status: RULING-REQUESTED
lifecycle: ESCALATION
created: '2026-09-03'
updated: '2026-09-03'
genre: sow
requested_by: "Sparring (zero-employee, zes5) FINDING in the RULING-419 co-sign envelope msg_e27a2fd9-2750-4d9e-ac8f-ec22d8ddbf9a, filed on PR #364: 'master_correction appears NOWHERE ELSE in the corpus. It is an ungated invention... Raise it as a schema question against sow-authoring-SKILL.md rather than letting the second user of this key invent a different spelling for it.'"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/org-zeroemployeeorg
done_when: "sow-authoring-SKILL.md either teaches a named key for correcting a filed ledger claim (with a stated rule on whether the correction must cite a ruling and whether the claim's state field must be reconciled), or rules that no such key exists and names what a Master does instead. Either outcome ends the ambiguity; only silence fails."
restaufwand: "The question only. No implementation is proposed here and none should be inferred: this SOW deliberately does not define the key it is asking about, because the seat that invented it is the wrong seat to standardize it unreviewed."
issue_first: false
ledger:
  - claim: master_correction-has-exactly-one-user-and-no-schema
    state: FINDING
    commit: dbbbb0dd
    second_corpus_reproduction: "Master (zeocore) zcm6, 2026-09-03: injected totally_invented_key into a REAL landed SOW in a live zeocore worktree; linter returned '1 passed, 0 failed'; restored and tree verified clean. Its first attempt used a synthetic /tmp file and returned cannot-grade — the defect is invisible unless the probe runs where real artifacts live. Two corpora, two seats, one shared-tool defect: the linter validates that declared keys are well-formed, never that they exist."
    gate: "grep -rl 'master_correction' projects/ | wc -l  -> expect 3, and exactly 3: the SOW carrying the key, the ruling authorizing it, and THIS SOW asking about it — all three authored by zem6 on 2026-09-03, none by any other seat. Ran it: first drafted as 'expect 2', which was wrong because this file names the key too; corrected by executing the gate rather than reasoning about it. Second half: zeo <the SOW carrying the key> -> expect '1 passed', proving the linter does not object to the unknown key."
    check: "grep -rl 'master_correction' projects/ returns exactly three paths, all authored by zem6 in one session: the RULING-419 file, the uv-run-onboarding-gates SOW it corrects, and this SOW raising the question. Zero occurrences elsewhere in 2315 SOW files. zeo lint passes the SOW carrying it, because the linter ignores unknown frontmatter keys rather than endorsing them."
---

# SOW-01 — `master_correction:` is an ungated key, raised before it sets

## What happened

Ruling on `uv-run-onboarding-gates` (RULING-419), I found a stream's filed
ledger claim was half wrong: it reported RULING-418 as nonexistent, when
RULING-418 was real and on trunk — the stream's corpus checkout was 51 commits
behind `origin/main` and the ruling had landed inside the gap.

I needed to correct a filed claim without destroying the stream's testimony. I
appended a new key, `master_correction:`, beside the original `check:` and
`gate:`, leaving both verbatim.

Sparring reviewed the bytes and held the *judgment* legitimate — append-not-replace,
a reader can still see what the stream ran, what it concluded, and that a Master
disagreed. But it raised a finding I am filing rather than absorbing.

## The problem with what I did

`master_correction:` **appears nowhere else in this corpus.** Two files use it,
both mine, both written in one session. The linter accepted it because it
ignores unknown keys — not because anything validates it.

So nothing checks:

1. that a correction **cites the ruling** that authorizes it;
2. that the corrected claim's `state:` is **reconciled** with the correction
   (I set `FALSIFIED-BY-MASTER`, which is also not in any enum);
3. that the original testimony actually survives — the property that makes the
   whole move legitimate is currently a convention I happened to follow, not a
   guarantee anything enforces.

Sparring named the shape precisely: the same class as `landing_required:` in
BOOT-SPARRING §4.3 — *the correct instinct reaching for a schema that did not
meet it.* The instinct is sound. The absence of a schema is the defect.

## Why this is escalated and not simply implemented

I invented the key. If I now also define it, lint it, and teach it in
`sow-authoring-SKILL.md`, a Master will have standardized its own unreviewed
invention by writing it down twice — the self-blessing move, in a new costume.
RULING-419 deliberately does not standardize it for the same reason.

The cost of leaving it unruled is concrete and near: the **second** user of this
idea invents `master-correction`, or `correction:`, or `master_note:`, and the
corpus grows three spellings of one concept that no tool can find together.
That is cheaper to prevent now than to migrate later.

## Reproduced in a second corpus — this is a shared-tool defect, not ours

**2026-09-03, added by zem6 after Master (zeocore) `zcm6` independently
reproduced it on zeocore bytes.** It injected `totally_invented_key:` into a
**real, landed** corpus SOW in a live worktree and ran the linter:

```
1 passed · 0 failed · 0 cannot-grade
```

Restored immediately, tree verified clean.

Its first attempt used a synthetic file in `/tmp` and returned `cannot-grade` —
a result that would have licensed "inconclusive, moving on." **The finding
appears only when the probe runs where the real artifacts live.** That is this
corpus's own instruments-aimed-at-the-wrong-target lesson (RULING-421
Amendment 5) surfacing inside an attempt to verify it.

**Two projects, two seats, one defect.** The linter validates that declared keys
are *well-formed*; it does not validate that they *exist*. Any seat can invent a
frontmatter field, pass every gate, and leave a key no tool reads and no reader
can distinguish from a real one.

**Why that is worse than a typo:** a misspelled `stauts:` fails loudly. An
invented `master_correction:` passes silently *and looks authoritative* — it
carries the visual authority of schema without any of the backing.

This widens the question below. It was filed as "should this corpus teach a key";
it is now "a shared instrument accepts arbitrary keys in every corpus that uses
it." **This SOW does not resolve the wider form**, and deliberately does not
propose a linter change: the defect is in a shared tool, which makes it the tool
owner's or the operator's call rather than any project Master's. `zcm6` is filing
its reproduction as evidence on the same terms, crediting this case as the
original.

## The fork

**A. Teach it.** Name the key in `sow-authoring-SKILL.md`, require it to cite a
ruling, define the corrected claim's `state:` value, and lint that the original
`check:` is unmodified. Cost: one more required-key rule and a linter change.

**B. Rule it out.** Say a Master never edits a stream's ledger, and the
correction lives only in the ruling, which the SOW then cites via `resolved_by:`.
Cost: the falsified claim keeps reading as true to anyone who reads the SOW
without following the citation — which is how the stale claim propagates.

**C. Something neither of us modelled.** Named explicitly so this SOW does not
present a false binary; the two options above are what I can see, not what
exists.

## My lean, stated as a lean

**A, narrowly.** B is cleaner in principle, but its failure mode is exactly the
one this whole episode is about: a document that reads as true in isolation and
is only falsified by a link the reader may not follow. The stream's original
claim is *still on disk* and still says RULING-418 does not exist. Something has
to sit beside it and say otherwise, or the next seat greps that file and inherits
the ghost a third time.

But this is a lean, not a decision, and I am not the seat to make it alone: the
zero-growth bar binds against new required keys, and Sparring applied it against
me once already in this same review by declining to promote Holding 3 to org
scope on one paid failure. This key has one paid failure too — mine.
