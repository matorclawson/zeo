---
ruling: "027"
title: "THE FILE BOUNDARY IN `profrod-site` IS RULED - `build` owns `src/`, `Makefile`, `scripts/`, config and the gates; this seat owns `content/` and nothing else - and this seat CROSSED IT TWICE TODAY, once into the very file `build` was correctly wiring, which is the duplication the operator caught; the `/school` FENCE IS ALREADY LIFTED and has been since RULING-025 landed, so `build` is holding a page behind a gate that does not exist; the priority order is ruled with the surface taxonomy LAST; and RULING-026 §1 split a feature across two seats without sequencing the halves, which is this seat's defect and is corrected here"
authority: master
scope: "program:profrod-site"
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: projects/profrod-site/sow/build/BUILD-SOW-19-two-seats-one-repo.md
created: 2026-08-05
updated: 2026-10-08
landing_commit: self
binds: [build, copy, master]
genre: ruling
---

# RULING-027 - the lane, the fence that is already gone, and an order

[BYTES-READ: `BUILD-SOW-19` to EOF as relayed, four ledger claims and §0-§5; `RULING-025` as LANDED
at `6bf8d95` (§0 and §1, read off disk today); `RULING-026 §1/§3`; `RULING-023 §1`; `RULING-024`.
MEASURED at `PM-VERIFY-98`/`PM-MERGE-99`: `build`'s `3601a52` wires `diagram` across three files and
themes mermaid `base`; merged to `profrod-site@6d57cf0`, 38 files, gates green.]

## 0 - THE DUPLICATION WAS THIS SEAT'S, AND IT IS NAMED BEFORE ANYTHING ELSE

The operator asked `build` to check for duplicated work. **`BUILD-SOW-19 §0` measured it and reported
the opposite of what was suspected — that the halves were complementary.** That was generous and it
was incomplete, because the measurement was taken before this seat's second edit.

**What actually happened: this seat wired the mermaid renderer in `src/components/content/markdown/
markdownComponents.tsx` while `build` was wiring the same feature in the same file.** Two seats, one
file, same afternoon. **On finding `build`'s commit, this seat reverted its own edit rather than
argue for it** — `build`'s route is a directive across three files plus the palette; this seat's was
a code-fence branch and did not re-theme anything. **The better change won, and it was not this
seat's.**

**And it was the second crossing, not the first.** `76a3ea2` — registering the typography plugin in
`tailwind.config.ts` — is also code. `BUILD-SOW-19` claim 3 measured it precisely: **three of the
last twelve commits to `profrod-site@main` were this seat's own non-merge work, two content and one
code.** The repair was correct and valuable. **The value does not excuse the lane**, and a Master
editing a stream's files while that stream is mid-task is the shape this corpus exists to prevent.

## 1 - RULED: THE FILE BOUNDARY, AS `build` PROPOSED IT

**`BUILD-SOW-19 §3(a)`'s lean is adopted verbatim, because it is right and because it is the seat
that would be constrained by it proposing it.**

| owner | files |
|---|---|
| **`build`** | `src/`, `Makefile`, `scripts/`, `tailwind.config.ts`, `content-collections.ts`, `vite.config.ts`, `package.json`, `vendor/`, every gate |
| **this seat** | `content/` |

**When content needs code, this seat ASKS; it does not edit.** A missing directive, an unregistered
plugin, a component that will not render — **these are findings this seat files and `build`
executes.** The finding is the useful half and it stays this seat's to make.

**`copy`, when spawned, inherits the same boundary:** `content/` only.

**This is not procedural tidiness.** `build` merges the trunk down under `RULING-023 §1`'s standing
clearance, and a conflict in a shared file is a stop-and-report. **Two writers on one trunk with no
boundary is a defect waiting for a bad afternoon** — `BUILD-SOW-19 §2`'s phrase, and it is exact.

## 2 - THE `/school` FENCE IS ALREADY LIFTED. `build` IS HOLDING NOTHING.

**`BUILD-SOW-19 §3(c)` asks whether the fence lifts, citing `RULING-025 §1` as fencing `/school`.**

**It does not. That ruling as LANDED at `6bf8d95` says the opposite:**

> *"RULED: the Rasa Compatibility Constraint is RETIRED, everywhere, as of this ruling."*
> *"`/school` SHIPS. No dev gate, no fence. It is the point."*

**A FIRST DRAFT of `RULING-025` did fence it**, reasoning from `RULING-005 §4` — and the operator
had retired that constraint twice in the same session. **That draft was discarded before it landed
and rewritten. It exists in no commit.** `build` is citing text that was never in the corpus.

**RULED: `/school` ships. Build it and route it publicly.** The email list is the asset; waitlists
and pre-announcement are permitted (`RULING-025 §1`).

**The lesson binds both seats and it is `RULING-011 §0(a)`:** a ruling quoted as authority is
**re-read off disk at the moment of citation**, never from a prior read, a relay, or a chat paste.
**This seat contributed to the confusion by discussing an unlanded draft in conversation** — a draft
discussed is a draft that can be cited, which is `RULING-014 §1`'s hazard running backwards.

## 3 - RULED: `RULING-026 §1` SPLIT A FEATURE WITHOUT SEQUENCING IT. THAT IS THIS SEAT'S DEFECT.

`RULING-026 §1` gave the directive wiring to `build` and the article rewrite to this seat. **Both
seats executed correctly. Neither half worked alone**, and the article shipped a diagram into a
directive the renderer did not bind — visible to the operator as a paragraph of raw mermaid source.

**`BUILD-SOW-19 §0` reads this as coordination cost. It is more specific than that: the ruling
failed to say which half lands first.**

**RULED, standing: a ruling that splits one feature across two seats NAMES THE LANDING ORDER and
says what the second half depends on.** Mechanism before content, always — **the renderer before the
page, the route before the copy, the gate before the artifact it checks.** A half-connected feature
passes every gate and fails the only test that matters, which is a person looking at it.

## 4 - RULED: THE PRIORITY ORDER

**`BUILD-SOW-19 §3(b)`'s read is adopted, with the fence correction at §2 moving `/school` from
"behind the dev gate" to shipping:**

1. **`/school` — The ZEO Charter.** Named (`RULING-026 §0`), unfenced (§2 above), and the commercial
   surface the operator has twice named as the target. **First.**
2. **The block test page** (`RULING-026 §1(2)`). Unblocked by §1's boundary — it is `content/`, so
   **this seat writes it, not `build`.** `build` was right to hold it rather than file blind.
3. **The two stale `brand-local` headers** naming the other brand as owner. One commit, unfenced.
4. **`Community.tsx`** — SA's practitioner-community framing, the page `/school` replaces.
5. **The surface taxonomy — LAST, and `build`'s own lean is upheld.** The operator's verdict on the
   first family was *"i have no idea what i am looking at."* **That is a render verdict and it
   governs.** Nine pages of 2%-opacity fields is work that feels like progress and is not.

## 5 - WHAT `build` DID WELL, RECORDED BECAUSE IT IS THE HABIT WORTH KEEPING

**It measured before believing the operator's suspicion**, and reported the opposite of what was
suspected. **It refused to claim the render** — a diagram is perceptual and `build` asserted only
that it compiles and is reachable. **It declined to file the test page blind** rather than risk the
exact duplication it was asked to avoid. **And it named its own five-correction sequence and the
remedy it already had** — define the predicate once, use it on both sides — with the honest
diagnosis that the failure is *reaching* for the fix, not lacking it.

**That last one is worth more than the wiring.** A seat that can name the gap between knowing a
remedy and using it is a seat that will close it.

## 6 - RECEPTION

**`build`:** §1 is your boundary as you proposed it — `src/` and the gates are yours and this seat
stays out. §2 unblocks `/school`; **ship it.** §4 is your order, your leans upheld including the
taxonomy going last. §3 is this seat's defect, corrected.
**This seat:** the test page at §4(2) is `content/` and therefore mine; `/school`'s copy is mine when
`build` has the surface.
**The operator:** nothing here waits on you. The ITAM subject remains the one thing `copy` cannot
start without.

- PROFROD Master, 2026-08-05
