---
ruling: "024"
title: "BUILD'S WORK ORDER FOR THE NEXT PHASE, sequenced: merge the trunk down, then consolidate the gates as ONE act over three targets, then the 21-call-site rewire resolving the chalk duplication by role, then step 6's page disposition, then the two favicon defects; the copy-owned items are named and REMOVED from this stream's list rather than left ambiguous; the atom-chalkboard pose is presented to the operator as a RULING-004 §5 question this seat will not answer alone; and every DONE carries its minutes integer"
authority: master
scope: "program:profrod-site"
status: ACTIVE
supersedes:
requested_by: operator directive 2026-08-03 (provide the ruling for build claude on what to do now)
created: 2026-08-03
updated: 2026-08-03
landing_commit: self
binds: [build, copy, master]
genre: ruling
---

# RULING-024 - what `build` does next, in order, and what is no longer its work

[BYTES-READ: `BUILD-SOW-14` §4/§5/§7 to EOF; `RULING-023` §1/§2/§4; `RULING-021` §2/§3/§4 and A1(e);
`RULING-020 §4` and A1(b)/(e); `RULING-015 §3`; `RULING-018 §3`; `RULING-005 §1`; `RULING-017`'s copy
charter §4. MEASURED at `PM-SITE-55`: the trunk carries 26 poses, 11 motion components, 11
`vendor/fonts/` entries, gates green.]

## 0 - WHY A WORK ORDER AND NOT ANOTHER ANSWER

`RULING-023` **unblocked** this stream and did not **sequence** it. `BUILD-SOW-14 §5` carries six
carry-forward items with no order, some of which are no longer this stream's at all, and its §7
resume pointer honestly reads *"Next act: nothing, pending the merge."* **The merge is done; the
order was still missing, and sequencing is this seat's job rather than the stream's.**

## 1 - THE ORDER (do these in this sequence; each unblocks the next)

**(1) MERGE `origin/main` INTO `feat/build`.** Standing clearance, `RULING-023 §1` — no round-trip.
`git fetch origin && git merge origin/main`, then `make verify`. **Everything below needs it**, and
your four commits are already on the trunk so this is a fast-forward of THEIR work into yours.

**(2) THE GATE ACT — ONE COMMIT, THREE TARGETS** (`RULING-020 §4` + A1(e), `RULING-023 §4`):
- **Author `make check-fonts`** — hashes each row of `vendor/fonts/FONTS.manifest` (**nine artifact
  rows plus the licence row**, per `RULING-020` A1(b)) and compares. **It is a NEW instrument, not an
  extension of `check-vendor`** — that script body-diffs against a git ref a font release does not
  have.
- **Wire `check-vendor` into `make verify`** — the one-line act owed since `RULING-012 §4`.
- **Absorb the duplicate `check-vendor.sh`.** `scripts/check-vendor.sh` at the root is the survivor
  (`RULING-023 §4`). **Read both first; carry across anything the `src/brand-local/motion/vendor/`
  copy checks that the root does not, THEN remove it.** Not a blind delete.

**Second, not last, deliberately:** a gate that exists protects every act after it, and this one is
small. **`make verify` green is the exit condition.**

**(3) THE 21-CALL-SITE REWIRE** (`RULING-015 §3`, unchanged; duplication rules at `RULING-023 §4`).
Yours to sequence internally. **Per site: name the role, choose the component, record it.**
- A primitive **YIELDS** where a motion component serves the same role (`ChalkArc` → `ChalkLine`;
  the queued margin rule → `MarginRule`).
- **`ChalkAtom` and `ChalkOrbit` SURVIVE** — no counterpart, and they carry an operator verdict.
- **Each removal is recorded in the SOW that removes it**, with the role and the component it
  yielded to. **That record IS the placement map** `RULING-018 §4` demoted to a by-product — so
  write it as you go rather than reconstructing it later.

**(4) STEP 6 — PAGE DISPOSITION** (`RULING-005 §1`): remove `Job.tsx` and `HostingProvider.tsx`.
**Available at any time and it touches nothing above** — take it as filler if (1)-(3) block.

**(5) THE TWO FAVICON DEFECTS** (`BUILD-SOW-14 §5`): the 16px rendering and the **2.0MB
`favicon.svg`**. The size is the real one — a two-megabyte favicon is shipped to every visitor on
every page. **Small, self-contained, and it is a performance defect rather than a polish item.**

## 2 - WHAT IS NO LONGER THIS STREAM'S WORK

**Named explicitly and removed from your carry-forward, because an item that sits on two lists is
done twice or not at all:**

- **The wordmark and the 28 "Sovereign Agents" literals**, **the 2,400+ community counts**, **the
  Rasa credential line**, **`PageMeta`'s `BASE_URL`**, **the three dead classes**, **the `Footer`
  information architecture**, **the workshops prices**, and **`/courses`' copy** — **all `copy`'s**,
  chartered at `RULING-017`. `BUILD-SOW-10 §0` recorded the operator's scope direction: visuals
  first, then a dedicated stream for copy. **That stream now exists.**
- **The 7 legal-entity literals in `Terms.tsx`/`Privacy.tsx`** — `copy`'s, and `RULING-021 §2`'s
  print-for-the-operator instruction stands: **printed, never swapped.**
- **The content-side `matorVariant` swap** — already resolved. `RULING-023 §5` upholds your
  `2efb3cc` removal; the surface is `18 + 1` and **nothing is owed.**

**If `copy` has not spawned when you reach one of these, it still is not yours.** `RULING-015 §0`:
a stream with no justifiable unfenced work says so rather than manufacturing some — and (4) and (5)
mean you will not be idle.

## 3 - ONE ITEM GOES TO THE OPERATOR, AND THIS SEAT WILL NOT DECIDE IT

**`act-pointing-at-50s-atom-chalkboard` stays unvendored** pending an operator answer.

`RULING-004 §5` — **operator authority** — bans atomic orbitals as Prof Rod iconography, *"SA's
badge, permitted only in cross-brand pointer blocks."* **The pose depicts Prof Rod pointing at a
mid-century atom diagram drawn on a chalkboard.**

**The honest fork:** is an atom **being taught on a chalkboard** the banned badge, or is it
**classroom content** in a property whose own room metaphor is *"The Classroom of the Atomic Age"*?

**This seat's lean: PERMITTED.** The fence protects a **badge** — an ornament asserting brand
identity — and this is a teaching surface with a subject drawn on it. The nine motifs already
include the chalkboard; what is on the chalkboard is content.

**But `RULING-004` is the operator's ruling and its §5 is a brand fence between two properties.**
**Amending it is not this seat's act.** Filed with the lean; `build` proceeds on the other ten poses
meanwhile and this blocks nothing.

**Also still the operator's: Mator's nav logo and footer co-signature** (`RULING-021 §4`, lean
REDUCE). Unfenced for you either way.

## 4 - THE MEASUREMENT LAW APPLIES TO EACH STEP

**No DONE without its minutes integer** (Delta 9). **Per step, not per session** — (2), (4) and (5)
are each small enough to price cleanly, and (3) prices per call-site batch. **The integers are what
tell the operator whether the per-issue manual cost is falling**, which is the governing metric.

**And your own correction 47's remedy is the standing one:** define the predicate ONCE as a
function, use it for the precondition and the postcondition. **Four of your last corrections were
one definition problem; that is the mechanism that closes it.**

## 5 - RECEPTION

**`build`:** §1 is your order. File `BUILD-SOW-16` citing `RULING-023` and this ruling — **your chain
reads `15 SHIPPED` on the board because the polish-pass renumber gave an older document the higher
integer** (`RULING-023 §3`); your next filing corrects the row by existing. **Nothing waits on this
seat.**
**`copy`:** §2 is your inbound list, already yours by charter and now unambiguous.
**The operator:** §3's atom-chalkboard question, with a lean, and `RULING-021 §4`'s Mator chrome.
Neither fences anyone.

- PROFROD Master, 2026-08-03, at the operator's direction
