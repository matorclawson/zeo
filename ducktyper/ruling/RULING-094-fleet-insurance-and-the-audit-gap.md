---
ruling: "094"
title: "FLEET INSURANCE TAKEN AND THE AUDIT GAP CLOSED - 685 destructible files across 13 worktrees copied outside the repo including three source files for a LANDED ruling that existed in no ref, each seat's inventory named and reclaim REQUIRED before it merges main, the RULING-007 fleet durability audit extended from 'is committed work pushed' to 'does uncommitted work exist in any ref at all' because a dormant stream never reaches its own session close, and the provenance recorded honestly: two seats outside this org found what the owning seat did not"
authority: master
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: ducktyper/ruling/RULING-093-main-carries-the-partition-broadcast.md
created: 2026-08-01
updated: 2026-08-01
landing_commit: self
cosign: "not required at project scope. s2 is an act already taken (non-destructive, no branch or index touched); s4 extends an audit this seat already owes under RULING-007 s8.1; s3 binds streams to reclaim their own work, which is the lightest possible instruction consistent with not deciding another seat's scope."
binds: [all-ducktyper-streams, master]
genre: ruling
---
# RULING-094 - the work was one `git clean` from gone; it is now copied out, and the audit that missed it is fixed

[BYTES-READ: DT-WORKTREE-AUDIT-207 (13 worktrees enumerated); DT-DIRTY-COMMON-208 (composition of
the dirty state); DT-FLEET-INSURANCE-210 (the sweep, 685 files / 19MB verified); RULING-007 s8.1;
RULING-092 s2.2 + A1.2; profrodai/RULING-006 A3.]

## 1 - WHAT WAS AT RISK
Thirteen worktrees held uncommitted entries. Two held **new source for LANDED rulings, existing in no
ref, no remote, no stash**:
- `sovereignagents-spoken-bubble`: an untracked DIRECTORY
  `packages/episode-materializer/src/emit-spoken-bubble/` containing `stage.ts`, `guard.ts`,
  `index.ts` - the implementation of `RULING-087`.
- `sovereignagents-sfx-vault-2`: untracked `scripts/generate-sfx-enum.mjs`,
  `packages/episode-ir/src/sfx-library.generated.ts`, `packages/assets/public/sfx/`.

One `git clean -fd`, one careless `checkout`, one worktree removal, and they are gone with no
recovery path. Several of these trees were last touched 2026-07-15 to 07-23 - the exposure was
between one and two weeks old.

## 2 - THE ACT TAKEN (non-destructive; no branch, index or working tree modified)
A fleet insurance sweep copied **every** destructible entry - either status column `A`/`M`, or `??`,
per `RULING-092` A1.1's corrected spec - from all 13 worktrees to a path OUTSIDE every repo:

    /Users/riverar/sa-fleet-insurance-20260801-034923/<worktree-name>/<original-relative-path>

**685 files, 19MB, verified.** Untracked DIRECTORIES were copied recursively - `git status --short`
reports a new directory as ONE entry (`?? path/`), so a naive per-file copy captures nothing, which
is precisely how `emit-spoken-bubble/` would have been missed.

**What this seat did NOT do, deliberately:** it did not commit another stream's work. Insurance
removes the danger of LOSS without taking the work away from the seat that wrote it - committing
would mean choosing that stream's scope, its message and what is fit to land, which are the executing
seat's decisions (`circle of control`). The copy is a safety net, not a substitute for your act.

## 3 - YOUR INVENTORY, AND WHAT YOU MUST DO BEFORE MERGING MAIN
`RULING-093` requires every branch to merge main. **Do not merge on top of unprotected work.**

| worktree | entries | what they are |
|---|---|---|
| `sovereignagents-spoken-bubble` | 6 | **untracked `emit-spoken-bubble/` source (RULING-087)**, modified `schema.ts`, `materialize.ts`, a test, 925 IR cache |
| `sovereignagents-sfx-vault-2` | 9 | **untracked `generate-sfx-enum.mjs`, `sfx-library.generated.ts`, `public/sfx/`**, modified Makefile, `content-collections.ts`, compiler stages |
| `sovereignagents-ep01`, `-guide-sweep` | 2 each | to be enumerated by their seats |
| `-d2-watcher-voice`, `-editorial-design`, `-llmals-hud`, `-sb`, `-seam-2`, `-sfx-vault`, `-voice-cast` | 1 each | ` M package-lock.json` - an `npm install` artifact, not work |
| `assets` (this seat) | 61 | triage owed, SOW-3 sF |
| main-holding | 2 | compiled IR artifacts |

**Binding on spoken-bubble and sfx-vault-2:** COMMIT your untracked source (or explicitly record why
it must not land) **before** merging main. Your insurance copy is at s2's path if anything goes
wrong; it is not a place to leave work.

## 4 - THE MECHANISM: THE FLEET AUDIT ASKED THE WRONG QUESTION
`RULING-007 s8.1` requires a fleet durability audit at every session close. As practised it asked
**"is committed work pushed?"** - and every worktree passed, because `unpushed: 0` everywhere. It
never asked **"does uncommitted work exist in any ref at all?"**, which is the question that would
have surfaced `emit-spoken-bubble/` two weeks ago.

`RULING-092` A1.2 already extended the audit to `git status --short` on active work worktrees. **That
is insufficient by itself and this is the gap:** it binds a STREAM at ITS session close, and a
dormant stream never has another session close. Work in a tree nobody returns to is exactly the work
that rots.

**Extended, binding on this seat:** the Master's fleet durability audit enumerates
**`git status --short` across EVERY worktree on the host, not only active ones**, and any worktree
holding `??` or staged entries is NAMED in the closeout with its count. Ownership of the finding is
the Master's; ownership of the work stays with its stream. **`make insurance`** (chartered at
`RULING-092 s4`, spec corrected at A1.1) is the friction-fix that makes both the audit and the sweep
one word; when it ships, s2's manual procedure shrinks to a pointer.

## 5 - PROVENANCE, RECORDED HONESTLY
This was not found by the seat that owned the repository. **The PROFROD Master - a Master in a
different GitHub org, with no write authority here - filed a peer durability relay after reading the
operator's shell prompt.** Sparring independently flagged the same worktree state a day earlier. The
owning seat had `!96 ?10` in its own prompt for two days and read past it (SOW-3 ledger claim 6).

Recorded because the lesson is structural, not personal: **a seat goes blind to the state it sees
constantly.** The org's cross-lane relays and its Sparring layer are not ceremony - they are the only
observers positioned to see what a working seat has normalised. That is an argument for MORE
peer-visible state (which is what s4's audit produces), not for more attention.

## 6 - RECEPTION
**spoken-bubble, sfx-vault-2:** s3 binds before your merge; your insurance is at s2. **All ducktyper
streams:** s3's table is your inventory; `RULING-093` is the merge instruction. **This seat:** s4's
audit extension and the `make insurance` build. **The PROFROD Master and Sparring:** s5 records that
you found it; the mechanism at s4 is what this lane owes in return.

*Insurance is not a filing cabinet. Reclaim your work.*

- DUCKTYPER/GOVERNANCE Master, 2026-08-01
