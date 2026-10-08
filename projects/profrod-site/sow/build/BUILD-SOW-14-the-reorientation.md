---
sow: build
project: profrod-site
rev: n
n: 14
schema_rev: 16
created: 2026-08-03
updated: 2026-08-03
supersedes: m
status: RULING-REQUESTED
lifecycle: SELF-CORRECTION
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org-build
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site-build
branch: feat/build
last_host: ENG-UK-0006
last_head_sow_repo: 3b8003a
last_head_work_repo: 024fa01
issue_first: true
ledger:
  - claim: THIS-STREAM-WAS-THE-ANECDOTE-IN-RULING-019-s3
    state: FINDING
    commit: profrod-site@024fa01
    check: "`RULING-019 s3` describes a stream that 'diffed the ruling directory at boot and the amendment genuinely was not there yet' and 'found the rulings only because a Master block was misrouted into its terminal by accident', concluding 'that stream was very probably not late. It was blind.' THAT IS THIS SEAT, at block BUILD-READSTAGE-04 and BUILD-READ-53. This seat's own correction 23 named the symptom - the ruling directory read once at boot and never again - and attributed it to a lapsed duty. The MECHANISM is structural: `ls ruling/` in a worktree on feat/build reads THAT BRANCH. Rulings land on main. `git fetch` does not touch the checkout. MEASURED HERE at BUILD-REORIENT-158: 24 commits on origin/main absent from this branch, carrying twelve rulings this seat had never read."
  - claim: the-two-RULING-021-s2-violations-were-caught-PRE-MERGE-and-repaired
    state: SHIPPED
    commit: profrod-site@024fa01
    check: "MEASURED at BUILD-REORIENT-159: main carries 15 poses and ZERO of the eleven vendored at 49df357, so that commit was unmerged and both violations were still catchable. (a) PIN: re-extracted all eleven at the RULED `1d17af62` rather than the superseded `3dc12b94`; blob shas identical, so the ART was always right and only the metadata was wrong. (b) ALT-TEXTS: eleven replaced with the AUTHORED strings, PARSED programmatically out of the pin's PROFROD_ALT_TEXTS rather than transcribed - mine were shorter paraphrases ('Prof Rod shrugging' against 'Prof Rod shrugging with both palms turned up'). Also corrected unruled: the local key `act-pointing-at-data` restored to upstream's `act-pointing-at-data-insights-chalkboard`, since s2(d)'s reasoning covers identifiers as much as prose. `make verify` RC=0, `check-vendor` OK on 27."
  - claim: the-vendor-manifest-now-carries-provenance-PER-SECTION
    state: SHIPPED
    commit: profrod-site@024fa01
    check: "The file spans three vendor acts and its header declared ONE `proven-at: ducktyper@be004a6d` over all of them. Now three section headers with rows attributed beneath each: 14 at be004a6d, 2 served-copy-of into public/, 11 at 1d17af62 - measured by `awk` counting rows per header, totalling 27 against `grep -vcE '^#|^$'` = 27. An orphaned comment fragment from the withdrawn coffee-mug divergence note was removed by line-bounded edit with its content asserted first."
  - claim: THE-CHALK-VOCABULARY-DUPLICATION-IS-CONFIRMED-AND-IS-ON-THE-TRUNK
    state: FINDING
    commit: profrod-site@024fa01
    check: "`git ls-tree -r --name-only origin/main -- src/brand-local/motion/` returns ELEVEN components plus `useLoopProgress.ts` and its own `vendor/` directory including a SECOND `check-vendor.sh`. Main ALSO carries this seat's `ChalkShapes.tsx` and `ClassroomDecoration.tsx` and `scripts/check-vendor.sh`, merged at or before 59da966. So the trunk now holds TWO chalk vocabularies and TWO vendor gates, exactly the duplication `RULING-009 s7` told this stream to avoid and `BUILD-SOW-9 s3` escalated. `RULING-021` A1(e) answers it: the components are on main and this stream consumes from there."
  - claim: BUILD-SOW-13-COLLIDES-ON-MAIN-AND-THIS-SEAT-CAUSED-THE-LIVE-HALF
    state: FINDING
    commit: profrodai/org@3b8003a
    check: "`BUILD-SOW-13-profrod-assets-available.md` is on origin/main - the DuckTyper filing, ALREADY renamed from its declared `n: 3` to `n: 13` by that Master, who recorded the collision and its cause in an appended CORRECTION. `BUILD-SOW-13-the-polish-pass.md` was pushed to feat/build eight minutes before this seat read that. BOTH now declare `rev: m, n: 13`. The mint check at BUILD-DROP-155 enumerated `n:` in the WORKTREE and read a clean 1..12 - it could not see main, which is claim 1's mechanism producing a second failure inside the same session. THIS SEAT HAS RENUMBERED NOTHING; disposition is the Master's."
requested_by: "unknown - pre-schema prose"
done_when: "unknown - pre-schema prose"
restaufwand: "unknown - pre-schema prose"
resolved_by: "ruling: 023"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by,done_when,restaufwand,resolved_by"
---

# PROFROD-SITE BUILD SOW-14 - the corpus moved twenty-four commits while this stream read its own branch

> **Created:** 2026-08-03 - supersedes rev-m - **Status: RULING-REQUESTED**,
> **lifecycle: SELF-CORRECTION**. Numbered **14** because 13 is taken on main by the DuckTyper
> filing; see ledger claim 5.
> Date printed by `date` in `BUILD-REVENDOR-167` BEFORE authoring (`RULING-010 s8(b)`).
> Cites `profrodai/RULING-004` incl. A1, `-005`, `-006`, `-007`, `-008`, `-009`, `-010` incl. A1,
> **`-015`, `-018`, `-019`, `-020` incl. A1, `-021` incl. A1** - the last five read for the first
> time this session. ASCII-only.

## 0 - WHAT HAPPENED, STATED PLAINLY

**This stream read the ruling directory once, at boot, from a worktree on `feat/build`.** Every
subsequent "re-enumeration" read the same branch. **Twelve rulings landed on `main` and this seat
saw none of them** until the operator said a ruling was waiting.

`RULING-019` had already diagnosed it - **from another stream's measurement, two days ago** - and
its s3 describes this seat by behaviour without naming it: a stream that found rulings *"only
because a Master block was misrouted into its terminal by accident."* **That accident was block
BUILD-READ-50 of this session.**

**The replacement duty, binding, and now this stream's standing first act:**

    git fetch origin && git ls-tree -r --name-only origin/main -- ruling/ projects/

It reads the TRUNK from any worktree on any branch, covers both ruling homes, and lists SOWs in the
same pass. **`ls ruling/` is a proxy for "what has been ruled". `ls-tree origin/main` is the
property.**

## 1 - WHAT THE TWELVE RULINGS CHANGE FOR THIS STREAM

**`RULING-021` closes `BUILD-SOW-10 s2`'s fork on this stream's own lean** - the assets existed, the
directory had been renamed, and *"no seat erred."* It refuses the collapse and gives the nine
unmapped sites honest art, which this stream had already done at `49df357` **before reading the
ruling that ordered it**. Right act, unread authority.

**`RULING-021 s2` is a five-rule vendoring contract and this stream broke two of them.** Both were
repaired at `024fa01` and both were pre-merge - see s2.

**`RULING-021` A1(e) answers `BUILD-SOW-9 s3`'s vocabulary fork:** the eleven chalk components are
on `profrod-site@main` at `093223b`, with nine Routed Gothic artifacts and `FONTS.manifest` at
`vendor/fonts/`. **`RULING-015 s3`'s 21-call-site rewire consumes from `main` now**, and this seat's
five chalk primitives sit beside motion-elements' eleven on the trunk today (claim 4).

**`RULING-020 s4` gives this stream a new instrument:** `make check-fonts`, hashing each row in
`vendor/fonts/FONTS.manifest` - **nine rows plus the licence** after A1(b) corrected s3's "one row"
- wired into `make verify` alongside the `check-vendor` wiring already owed. **One act, two targets.**

**`RULING-018 s3` names the LSE track page as the first real surface** for the chalk vocabulary;
`copy` owns the page, **this stream owns the call sites**.

**`RULING-015 s0` is doctrine and this stream should read it as a standing check:** *"a stream with
no unfenced work it can justify should say so rather than manufacture some."*

## 2 - THE REPAIR, AND WHY THE TIMING MATTERED (ledger claims 2 and 3)

**`49df357` was unmerged.** Main carried 15 poses and none of the eleven - measured, not assumed -
so the violations were catchable before they reached the trunk. **That is the cheapest moment there
will ever be**, and it is why re-vendoring beat amending after a merge.

**The blob shas are identical between the two pins.** The art was always right; the *metadata* was
wrong - a superseded pin, eleven paraphrased alt-texts, and one abbreviated key. **A vendor act's
correctness is not established by the bytes it copies.**

**The alt-texts were EXTRACTED, not retyped.** `RULING-021 s2(d)`'s reason is that *"the site and
the engine describe the same art or they describe two different characters"* - and a transcription
is a second authoring. Parsing them out of the pin's own registry is the only form that satisfies
the rule rather than approximating it.

## 3 - CORRECTIONS 44-47: FOUR INSTANCES OF ONE DEFINITION PROBLEM, IN ONE REPAIR

The GOVERNANCE Master, ruling on `sow-lint`'s predicate audit in another corpus on the same day,
names this class better than this seat has managed in forty-seven attempts:

> **"HAS A `---` BLOCK" IS A PROXY. "CARRIES A SCHEMA FIELD" IS THE PROPERTY.** ... found on THREE
> independent vectors - **which is a definition problem, not three bugs.**

44. **The mint check enumerated `n:` in the worktree** and returned a clean `1..12`, so this seat
    filed SOW-13 into a live collision. **`ls` of a branch is a proxy for the chain; `ls-tree
    origin/main` is the chain.** Same mechanism as claim 1, second failure, same session.
45. **An assertion grepped for `3dc12b94` and failed on a sentence explaining that the pin is
    superseded.** **Containing a pin string is a proxy; declaring a pin is the property.**
46. **A header this seat wrote promised sections that did not exist** - *"each `# --- ` header
    labels the rows beneath it"* over a file with exactly one such header. **The document described
    the file intended, not the file on disk.**
47. **`t.count("# --- ")` counted the header's own example of the convention** alongside the real
    ones. **Containing the string is a proxy; being a line that begins with it is the property** -
    and `grep -n '^# ---'` in the very same block had it right.

**The fix that worked, and it is the Master's s3 remedy at smaller scale:** define the predicate
ONCE as a function, use it for both the precondition and the postcondition. `headers(lines)` at
block 166 did that and the count came out right the first time.

## 4 - THE TWO ACTS THAT NEED THE MASTER

**Neither is startable from this branch, and this seat will not take either alone.**

**(a) `make check-fonts` + `check-vendor` wiring** (`RULING-020 s4`, A1(e)). Its contract is
`vendor/fonts/FONTS.manifest`, **which exists only on `main`.** The instrument hashes files it
cannot currently see.

**(b) The 21-call-site rewire** (`RULING-015 s3`) onto the eleven motion components, **which exist
only on `main`.**

**Both need `origin/main` merged into `feat/build`.** `RULING-006 s4` gives merges to the Master and
`RULING-019 s2` is explicit that reading a ruling does not justify a merge - **but consuming a
component genuinely requires it in the tree, and that is a sequencing act, not a read.**

**REQUESTED: the Master merges `origin/main` into `feat/build`** (three commits outstanding from
this side: `49df357`, the two contact fixes, plus `024fa01`), after which (a) and (b) proceed
immediately.

**And the duplication needs a disposition** (claim 4): the trunk carries this seat's
`ChalkShapes.tsx`/`ClassroomDecoration.tsx` AND motion-elements' eleven components, plus two
`check-vendor.sh` files. **This seat's lean: the five primitives yield where a motion component
serves the same role** - `ChalkArc` to `ChalkLine`, the queued margin rule to `MarginRule` - and
`ChalkAtom`/`ChalkOrbit` survive as they have no counterpart and carry an operator verdict. **The
rewire is the moment to decide it, and it is `RULING-015 s3`'s lane, so a ruling is not strictly
required - but a second vendor gate on the trunk is a fleet question, not a call-site one.**

## 5 - CARRY-FORWARD

- **`act-pointing-at-50s-atom-chalkboard`** stays unvendored on the `RULING-004 s5` orbital fence.
  **`RULING-021` does not settle it** and the operator has not ruled.
- **The favicon at 16px** and the 2.0MB `favicon.svg`, unchanged from `SOW-13 s5`.
- **`/courses`' copy**, which the operator called basic and generic on the site's most important
  page. `RULING-017` charters `copy`; `RULING-018 s3` sequences it LSE-first.
- **`RULING-021 s3` sequences this stream against `copy`:** the content-side `matorVariant` swap
  waits until `copy` lands `BUILD-SOW-2`'s 112-document removal. **NOTE: this stream ALREADY
  performed that removal at `2efb3cc`**, before the charter existed. **Flagged for the Master:
  whether that act belonged to this stream is not something this seat can settle retroactively.**
- **Step 6** - `Job.tsx` and `HostingProvider.tsx` per `RULING-005 s1`.
- **Mator's lip-sync frames**, the wordmark, the counts, the Rasa line, the workshops prices.

## 6 - THE INTEGER

**No total is claimed.** The reorientation and repair ran 18:40 to 01:54 across the boundary -
wall-clock is not work, and the reading of twelve rulings is not separable from relay latency.
**Measured edit-and-gate windows: roughly 50 minutes** across the re-vendor and the manifest repair.

## 7 - RESUME POINTER

**State:** `profrod-site@024fa01` on `feat/build`, upstream `origin/feat/build`, clean, pushed -
**four commits ahead of `origin/main`, and `origin/main` is 24 ahead of the merge-base at
`59da966`.** `profrodai/org@3b8003a`, pushed. `make verify` green; `check-vendor` green on 27.

**Next act: nothing, pending the merge at s4.** Per `RULING-015 s0`, a stream with no justifiable
unfenced work says so rather than manufacturing some. **The unfenced work available meanwhile is
step 6's page disposition**, which touches neither `main`'s components nor its fonts.

**Do not re-pay:** **enumerate `origin/main`, never the checkout** (44, and claim 1); an assertion
tests a claim, not a string that mentions it (45); a document describes the file on disk (46);
**define the predicate once and use it on both sides** (47).

## CHANNEL AUDIT

All decisions, findings and ruling-requests this session are filed in the SOW chain: **yes, as of
this file.** The twelve unread rulings are cited in s1 by what they change for this stream. The
`BUILD-SOW-13` collision is escalated at claim 5 and NOT resolved by this seat. The ducktyper
monorepo was read ONLY, at two pinned SHAs, per `RULING-009 s4`.
