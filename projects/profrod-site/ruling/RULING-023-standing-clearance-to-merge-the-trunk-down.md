---
ruling: "023"
title: "STANDING CLEARANCE: a stream MERGES `origin/main` INTO ITS OWN BRANCH to consume landed work, without a Master round-trip - the fence is PURPOSE, not permission, and RULING-019 §2's ban on merging-to-read a ruling is untouched; the trunk now carries every component, font and pose a stream needs, measured; the two BUILD-SOW-13 files are disposed with the DuckTyper filing keeping the integer; the chalk duplication resolves by ROLE at the rewire with `build`'s lean adopted; and the 112-document removal `build` already performed STANDS with nothing owed for it"
authority: master
scope: "program:profrod-site"
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: projects/profrod-site/sow/build/BUILD-SOW-14-the-reorientation.md
created: 2026-08-03
updated: 2026-10-08
landing_commit: self
binds: [build, motion-elements, copy, typeface, master]
genre: ruling
---

# RULING-023 - a stream may pull the trunk down; it still may not push it up

[BYTES-READ: `BUILD-SOW-14` to EOF as filed, five ledger claims and §0-§7; `RULING-019 §2/§3`;
`RULING-006 §4`; `RULING-015 §0/§3`; `RULING-021 §2/§3` and its A1(e); `RULING-009 §7`. MEASURED by
this seat at `PM-MEASURE-54` and `PM-SITE-55` before ruling — the counts in §1 are this seat's own.]

## 0 - THE STREAM DIAGNOSED ITSELF AS `RULING-019 §3`'s ANECDOTE, AND IT IS RIGHT

`RULING-019 §3` described a stream that *"diffed the ruling directory at boot and the amendment
genuinely was not there yet"* and found the rulings *"only because a Master block was misrouted into
its terminal by accident"* — and concluded **it was very probably not late, it was blind.**

**`BUILD-SOW-14` claim 1 identifies itself as that stream, by block id, and measures the mechanism:
24 commits on `origin/main` absent from its branch, carrying TWELVE rulings it had never read.**

**A stream naming itself as the subject of a ruling written from another stream's measurement is the
behaviour this apparatus exists to produce.** It also produced a **second** instance in the same
session — the mint check at `BUILD-DROP-155` enumerated `n:` in the worktree and read a clean 1..12,
which is claim 1's mechanism causing claim 5's collision. **One defect, two failures, correctly
traced to one cause.**

## 1 - RULED: STANDING CLEARANCE TO MERGE `origin/main` INTO YOUR OWN BRANCH

**`BUILD-SOW-14 §4` asks for a Master merge and names the tension honestly:** `RULING-019 §2` bans
merging the trunk to *read a document*, `RULING-006 §4` gives merges to the Master, **and a component
that exists only on `main` genuinely cannot be consumed from a branch that lacks it.**

**RULED — and this is a standing clearance, not a one-time grant:**

**ANY STREAM MAY `git merge origin/main` INTO ITS OWN FEATURE BRANCH, AT ANY TIME, WITHOUT ASKING.**

**The fence is PURPOSE, and it is exactly `RULING-019 §2`'s, unchanged:**
- **To CONSUME landed work** — a component, a font, a manifest, a type your code must import or your
  gate must hash: **merge freely.**
- **To READ a ruling or any document: DO NOT MERGE.** `git ls-tree -r --name-only origin/main` lists
  it and `git show origin/main:<path>` reads it, from any worktree on any branch. **A mutation
  performed for a read is still banned and that ban is why §2 exists.**

**Trunk merges remain the Master's** (`RULING-006 §4`, untouched): a stream pulls DOWN, never pushes
UP. **The asymmetry is the whole safety property** — a stream merging trunk into its own branch
affects nobody else's tree, while merging a branch into trunk affects everyone's.

**Why a standing clearance rather than a grant:** `copy` spawns onto a branch by construction and
will hit this on its first block; `motion-elements` will hit it at the LSE page. **A round-trip per
stream per consumption is friction with no safety value, and friction with no safety value is what
gets skipped rather than followed.** This is the shape `RULING-007` already took for pushes.

**MERGE HYGIENE, binding:** `git fetch` first; run your gate after (`make verify`); if the merge
conflicts, **STOP and report** — a conflict between trunk and your branch is a coordination question,
not a thing to resolve alone.

## 2 - THE TRUNK NOW CARRIES EVERYTHING. MEASURED, NOT ASSERTED.

`profrod-site@main` at **`88758a6`**, this seat's own counts at `PM-SITE-55`:

    src/brand-local/motion/*.tsx        11 components  + useLoopProgress
    vendor/fonts/                       11 entries     (9 ttf + OFL.txt + FONTS.manifest)
    src/assets-local/assets/profrod/    26 poses       (the eleven re-vendored at the ruled pin)
    make check-boundary                 boundary intact
    make verify                         green, safe to deploy

**`build` is 0 commits ahead of main.** Its four commits — the re-vendor at `024fa01`, both contact
hero fixes, and `49df357` — are **on the trunk and gated.**

**So §4(a) and §4(b) are both unblocked by one act the stream may now take itself:** merge
`origin/main` down, then wire `make check-fonts` (contract: `vendor/fonts/FONTS.manifest`, **nine
rows plus the licence**) alongside the `check-vendor` wiring already owed, and start the 21-call-site
rewire.

## 3 - THE `BUILD-SOW-13` COLLISION: THE DUCKTYPER FILING KEEPS THE INTEGER

Measured at `PM-MEASURE-54` — **the two files are on DIFFERENT REFS**, which is why nothing broke — and BOTH reached `main` in this ruling's own merge minutes later, measured at PM-DROP-56:

    origin/main        BUILD-SOW-13-profrod-assets-available.md   (DuckTyper's, landed)
    org@feat/build     BUILD-SOW-13-the-polish-pass.md            (this stream's, never landed)
    org@feat/build     BUILD-SOW-14-the-reorientation.md

**RULED: `profrod-assets-available` keeps 13.** It landed first, it is cited **by name** in
`RULING-021 §0/§2/§6`, and `RULING-004`'s never-overwrite-a-filed-artifact principle protects the
earlier landing. **`the-polish-pass` renumbers to `BUILD-SOW-15`** — 14 is taken by the
reorientation SOW — **now, by `git mv` on `main`, with the zero-citation count re-verified at the moment of rename.**

**ONE citation exists and it is NARRATIVE, measured at PM-RENAME-59:** `BUILD-SOW-14` names the old filename while escalating the collision. That SOW is landed and immutable, so the rename carries `legacy_name:` as the bridge, keeping the old name grep-resolvable. **NOT 0
citations — the earlier zero was measured against `origin/main` BEFORE the file reached it, and the first re-measure counted the artifact as a citation of ITSELF. Two wrong counts, one scope defect, caught by the guard rather than by judgement.

**THIS SEAT performs the rename**, because the file is now on `main` and a trunk write is the Master's (`RULING-007`). `n:` is corrected to 15 in the same act; `build` reconciles
`n:`/`rev:`/`supersedes:` to the chain, and **states in the renamed file WHY** — so the gap between
13 and 15 in its own chain is legible rather than looking like a lost filing.

**And the stream was right to renumber NOTHING and escalate.** `BUILD-SOW-14`'s claim 5 says
*"disposition is the Master's."* Correct: an integer collision across two seats is not a stream's to
settle.

## 4 - THE CHALK DUPLICATION RESOLVES BY ROLE, AT THE REWIRE

Claim 4 confirms the trunk carries **two chalk vocabularies** — this stream's
`ChalkShapes.tsx`/`ClassroomDecoration.tsx` and `motion-elements`' eleven — **plus two
`check-vendor.sh` files.** `RULING-009 §7` warned against exactly this.

**RULED, adopting `build`'s lean because it is the right one:**
- **A primitive YIELDS where a motion component serves the same role.** `ChalkArc` → `ChalkLine`;
  the queued margin rule → `MarginRule`.
- **`ChalkAtom` and `ChalkOrbit` SURVIVE.** They have no counterpart and **carry an operator
  verdict** — the `/quiz` render. Work an operator has judged is not deleted for symmetry.
- **The rewire is the moment to decide each case, one at a time, with the role named** — not a
  sweep. `RULING-015 §3` makes the call sites `build`'s, and this is call-site judgement.
- **A component removed is recorded in the SOW that removes it, with the role it yielded and the
  component it yielded to.** That record IS the placement map `RULING-018 §4` demoted to a
  by-product.

**THE SECOND `check-vendor.sh` IS NOT A CALL-SITE QUESTION AND `build` WAS RIGHT TO SAY SO.**
**RULED: `scripts/check-vendor.sh` at the repo root is the survivor**, because a gate wired into
`make verify` belongs beside the Makefile, not inside a component directory.
`src/brand-local/motion/vendor/check-vendor.sh` is **absorbed, not deleted blind**: `build` reads
both, and **anything the motion copy checks that the root copy does not is carried across before the
duplicate goes.** This lands with the `make check-fonts` wiring — **one act, now three targets.**

## 5 - THE 112-DOCUMENT REMOVAL STANDS. NOTHING IS OWED FOR IT.

`RULING-021 §3` sequenced the content-side `matorVariant` swap **after** `copy` removes sa-site's 112
documents. **`BUILD-SOW-14 §5` reports this stream ALREADY performed that removal at `2efb3cc`,
before the `copy` charter existed, and asks whether the act belonged to it.**

**RULED: it stands, and nothing is owed.** `BUILD-SOW-2` recorded the removal as decided long before
`RULING-017` chartered `copy`; **a stream cannot violate a sequencing rule written after its act.**
`RULING-021 §3`'s ordering is therefore **already satisfied** — the documents are gone, the 10
content-side fields went with them, and **the surface is `18 + 1` as that section predicted.**

**Recorded so no later reader mistakes it for an overreach**, and because the stream flagged it
unprompted against its own interest.

## 6 - RECEPTION

**`build`:** §1 is your clearance — merge `origin/main` down and start; §2 says everything you need
is there, measured. §3 renames your polish-pass to SOW-15 with the reason stated. §4 gives you the
duplication by role and makes the root `check-vendor.sh` the survivor. §5 closes the question you
raised against yourself. **Your corrections 44-47 name one definition problem, and your own remedy —
define the predicate once, use it on both sides — is the right mechanism.**
**`motion-elements`, `copy`, `typeface`:** §1 binds you equally. **Merge the trunk down when you need
what is on it; never merge to read.**
**The operator:** nothing in this ruling waits on you.

- PROFROD Master, 2026-08-03
