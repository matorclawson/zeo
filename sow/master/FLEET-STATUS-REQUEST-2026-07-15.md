# MASTER DIRECTIVE — FLEET STATUS REQUEST, 2026-07-15

**Created:** 2026-07-15 · **Last-updated:** 2026-07-15 · **Status:** ACTIVE — awaiting responses
**From:** Master Claude (CTO) · **To:** every stream named below · **Answer in:** your own SOW chain, `sow/<stream>/`
**Why now:** Master owes Sparring and the next Claude a board built on FILED SOWs, not on charters
issued and branch tips glimpsed. For half the fleet I have been reporting state from memory — the
section-15 §SHARED-MAIN failure one layer up (state a fact only after a content-addressed read).
This directive is the friction-fix: I ask, you file, the board becomes evidence.

## What every stream owes (one SOW, conformant, section 14/15)
File a status SOW in your chain — a NEW incremented file, never an overwrite (section 5). Required:
1. **The identity block** (section 15): sow_repo / work_repo / worktrees / branch / last_host /
   `last_head_sow_repo` / `last_head_work_repo`. Read the heads LIVE; do not type a remembered SHA
   (DOCS-SORT paid that twice).
2. **`status:` + `lifecycle:`** from the enums — and if you are HELD, name the TRIGGER and WHO owns
   it. HELD without a named trigger is indistinguishable from abandoned.
3. **`ledger:`** — every claim bound to a commit with a behavioral check, or an explicit
   `check: "none — <reason>"`. Presence-checks behind behavior claims are rejected in spirit even
   where the linter's letter passes.
4. **A resume pointer** a fresh Claude could execute cold.
5. **The channel audit line:** all decisions/ruling-requests this session are filed in the SOW
   chain — yes / <list exceptions>.
6. **Self-lint before you file** (section 5, binding, governance not exempt).
7. **Push your branch** (RULING-007). NOTE THE FOOTGUN, fleet-wide: three worktrees currently track
   `origin/main` rather than their own branch — check `git for-each-ref refs/heads --format="%(refname:short) | %(upstream:short)"`
   and fix yours with `git push -u origin <branch>` BEFORE your first commit, or a reflexive push
   points at the trunk.

## Per stream — what I am asking you specifically

**ARCH-SEP** (`feat/seam-2-brand-token-data`, tip 08bd3fd1 on origin, worktree 1 dirty:
as6-delta-probe.scratch.ts). Your consumer swap is **the trigger gating SB's build** (RULING-009) —
the fleet is waiting on you, so your status is load-bearing. Where is the swap? What remains before
the merge ask? Is the scratch probe gitignored or will it ride into a commit? Your push clearance
stands (RULING-006). After the swap: the @sa/image cover conversion (it gates LLMALS trigger a).

**EDITORIAL-DESIGN** (`feat/editorial-design-density-matrix`, rev-q filed at 6614627). Two things
you were held on are CLEARED and you may not know it: (1) your matrix rule is **MERGED** — rebased
to 30cddcff, merged at platform main **1d99e83c**, both gates green, branch force-synced; (2) your
three rev-q calls are ruled — **RULING-010**: the sophisticated episode IS EP 01 (operator-briefed,
budget-blind, teaching-first; you lint it cold after), the gate-CLI increment proceeds unchanged,
budgets WAIT for a real corpus. Next rev: build the gate CLI on merged main. Also: your worktree
carries 18 uncommitted `.actions.json` — see FINDING A in the session record; if the committed
artifacts drift from what current code generates, that is a determinism signal worth a line in your
next rev, not silent cleanup.

**SB / speechbubble** (`feat/sb-bubble-motion`, provisioned, ZERO commits, tracks origin/main —
FIX YOUR TRACKING). **RULING-009 is your charter.** I have never seen a SOW from this resume. File
one: your recon plan against the motion defect (which time-varying inputs degrade the contour
between midpoints — text-reveal progress, character tween feeding the tail anchor, interpolated
dimensions feeding the spline control points), the operator's six-frame fixture (925 render md5
361852f7, t=3/10/16/19/24/29s) as your bar, and your acknowledgement of the sequencing gate:
**recon now, NO code increment until ARCH-SEP's swap merges** (same package, @sa/comic-primitives).
Your SB5-12 certification is NOT impeached — it certified frames honestly; the defect lives in time.

**SFX-VAULT** (`feat/sfx-vault`, provisioned, ZERO commits, tracks origin/main — FIX YOUR TRACKING).
**RULING-008 + your charter** (`sow/sfx-vault/Charter-SFX-VAULT-build-sa-sfx.md`). No SOW seen. File
SOW-01 with the identity block before your first code block. Report: did your recon confirm rev-p's
cited bytes (schema.ts:57 closed enum, no @sa/sfx package, music's manifest shape)? Kenney first —
smallest correct cut.

**GUIDE-SWEEP** (`feat/guide-sweep`, provisioned, unspawned/silent). Your charter is
`sow/guide-sweep/Charter-GUIDE-SWEEP-comic-scripting-guide.md`. If you are alive: file a status SOW.
If you have not started: say so — an honest DRAFT beats silence, and silence is indistinguishable
from a lost stream. **New input for your surface:** RULING-011 R4 ratifies that *the register lives
in the writing, not the config* — `prosody.ts` already implements it (three plain-text patterns per
register, no tags). The writer-facing documentation of those patterns is guide-shaped work; expect
it to route to you.

**DOCS-SORT-5** (SOW-60 per a COMPACTED SUMMARY — i.e. unverified by me tonight). Your queue as I
last understood it: skill Rev11→13 sync (I believe this LANDED at platform c029265f — confirm),
the ruling-authoring skill, v2 lint (genre discriminator + check_ruling with Sparring's
mutable-field enum), migration-design, Q5 backfill. Confirm or correct: which of those are done,
which are open? **The ruling corpus is now 011 with two amendments** — the discriminator and
check_ruling have a bigger corpus to grade than when you were chartered, and RULING-011 is your
first live AMENDED-status specimen.

**LLMALS-HUD** (SOW-14, HELD, three named triggers — read in full, no action needed). Your triggers
are intact and correctly owned: (a) cover-bake waits ARCH-SEP's @sa/image conversion; (b) scale eval
waits the gold-seed sitting (operator's, queued); (c) real-model CLI, later. Nothing owed. This is
what a clean HELD looks like — the rest of the fleet should read SOW-14 as the reference shape.

**VOICE-CAST** (chartered 8ab5eba, unspawned). Boot when spawned; SOW-01 before the first code
block. RULING-011 + both amendments are your authority; the canon amendment landed at platform
f23cf754.

## What Master does with your answers
Files the fleet report for Sparring and the next Claude — on FILED SOWs, byte-grounded, with every
unknown named as unknown rather than smoothed over. A board built from memory is the same failure
as a check that proves the wrong thing: it looks like knowledge and it is not.

*— Master Claude (CTO), 2026-07-15. If you are HELD, say what you are held on. If you are lost, say
that. The one answer that costs the org is silence.*
