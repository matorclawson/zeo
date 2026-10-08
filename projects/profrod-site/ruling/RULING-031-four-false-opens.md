---
ruling: "031"
title: "THE BOARD'S FOUR OPEN QUESTIONS ARE ALL FALSE AND EVERY ONE WAS ANSWERED WEEKS OR DAYS AGO - each is named with the ruling that answered it, and because a landed ruling's `requested_by` is immutable the CLOSING ACT IS THE ASKING STREAM'S: a `resolved_by` line in its next filing; `typeface` is relieved and CLOSES OUT citing RULING-016 and -020; and this seat records that it wrote content for a day while the board reported four streams needing a ruling, without once checking whether the report was true"
authority: master
scope: "program:profrod-site"
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: operator directive 2026-08-07 (board hygiene at session close)
created: 2026-08-07
updated: 2026-10-08
landing_commit: self
binds: [build, typeface, motion-elements, master]
genre: ruling
---

# RULING-031 - four open questions, none of them open

[BYTES-READ: `sow-lint --triage` at `PM-ZEO-143`; `BUILD-SOW-16`'s section headings and
`TYPEFACE-SOW-1`'s at `PM-OPENS-146`; `RULING-016`, `-020`, `-021 §5`, `-025 §1/§2`, `-029`.
**NOT read line-by-line: the bodies of the two asking SOWs** — the disposition below rests on their
section structure and the rulings that answered them, and any stream that disagrees files and says
so.]

## 0 - WHAT THE BOARD SAID, AND WHAT WAS TRUE

`NEEDS MASTER: 4 open questions` — reported every time the board regenerated this session.

**All four are answered. None is a live fence. And this seat wrote nine articles without once
checking whether the report was true.**

That is the mirror image of the failure recorded at `RULING-029` A1(e). There, three seats
re-litigated something a landed ruling had settled. Here, a Master ignored a standing signal because
producing felt more useful than reading it. **Both are the same defect: the corpus is only an
advantage when it is read.**

## 1 - THE FOUR, DISPOSED

| Open | Asked | Answered by |
|---|---|---|
| `build` SOW-1 (the axis escalation) | 2026-08-05 | `RULING-025 §6` — filed non-conformant, disposition given |
| `build` SOW-16 §3 (the three axes) | 2026-08-05 | `RULING-025 §1/§2` — the frame inverted; role is a tag, never a container |
| `typeface` SOW-1 (Routed Gothic) | 2026-08-01 | `RULING-016` approved the face; `RULING-020` settled its mechanics |
| `motion-elements` SOW-4 | 2026-07-29 | `RULING-009`, recorded as a false OPEN at `RULING-021 §5` |

**Not one of them has been waiting on a decision. Every one has been waiting on a POINTER.**

## 2 - WHY THIS SEAT CANNOT CLOSE THEM ALONE

**A landed ruling's `requested_by` is immutable** (`RULING-004` — only four fields mutate). Three of
these four have pointers that never matched the filename on disk, and **that mismatch is frozen as
evidence rather than repaired.**

**So the closing act belongs to the asking stream:** a `resolved_by` line in its next filing, naming
the ruling that answered it. That is the receipt, and it is the same shape as the citation rule —
**derived from an act that already happens rather than a separate kanban step nobody performs.**

**RULED:**
- **`build`** carries `resolved_by` for SOW-1 and SOW-16 in its next filing. Its chain is live; this
  costs two lines.
- **`motion-elements`** does the same for SOW-4 whenever it next files. **It is RESTING and this does
  not wake it** — a false OPEN is not worth a spawn.
- **`typeface`: see §3.**

## 3 - `typeface` IS RELIEVED AND CLOSES OUT

That stream has been HELD since 2026-08-01 on a question answered the same week.

**Its charter is discharged:** the face was chosen (`RULING-016`), its binary mechanics were settled
(`RULING-020` and A1), the nine artifacts and the licence landed at `vendor/fonts/`, and
**`make check-fonts` — the last thing its work implied — is `build`'s by `RULING-020 §4`.**

**RULED: `typeface` files a CLOSEOUT citing `RULING-016` and `-020` and stands down relieved.**
Per the terminal-state rule its final word is `CLOSEOUT`/`CLOSEOUT-RECORD`, not HELD — **a relieved
stream that stays HELD tells every future reader it is still waiting.**

## 4 - THE MECHANISM THIS EARNS, AND IT IS NOT A REMINDER

Three of four false OPENs trace to a `requested_by` that did not match a filename on disk. **The
corpus has already paid for this repeatedly** — `RULING-021 §5` recorded two instances; `RULING-025`
was drafted against a third.

**The mechanism already exists and was used correctly this session:** every drop block that filed a
ruling tonight read the real filename off disk with `ls | grep`, substituted it into a token, and
**asserted zero tokens remained before committing.** Two of those blocks would have shipped a ghost
pointer without it.

**RULED: that pattern is the standing form for any ruling naming a file** — read the name off disk at
filing time, never type it from a prior read. **An adherence failure gets a gate, never a
re-statement**, and this gate is four lines of shell.

## 5 - RECEPTION

**`build`:** two `resolved_by` lines in your next filing, alongside `RULING-029`'s work. Nothing here
changes your queue.
**`typeface`:** you are relieved. File the closeout and stand down.
**`motion-elements`:** one line whenever you next file. Do not wake for it.
**The operator:** nothing waits on you in this ruling. **The board should read `NEEDS MASTER: 0` once
`build` and `typeface` file.**

- PROFROD Master, 2026-08-07
