---
ruling: "031"
title: "The merge queue serialized on LIVE divergence - rebase-coord's structure adopted, its 2026-07-12 numbers retired with a dated valid_to, the queue corrected to FIVE branches (three the charter listed are already merged), small replays first, seam-2 last as the only real replay, sb's instrument commit ruled outside the arch-sep fence, certification named per merge"
authority: master
scope: "program:ducktyper-merge-queue"
status: ACTIVE
supersedes:
requested_by: ducktyper/sow/rebase-coord/REBASE-COORD-SOW-01-serialized-rebase-onto-font-inclusive-main.md, ruling/SPARRING-SPAWN-DUCKTYPER-MASTER.md
created: 2026-07-19
updated: 2026-07-19
landing_commit: self
binds: [rebase-coord, speechbubble, llmals-hud, guide-sweep, d2, arch-sep, master]
genre: ruling
---
# RULING-031 - the merge queue, ruled on the live enumeration, not the charter's list
[BYTES-READ: REBASE-COORD-SOW-01 to EOF (111 lines); sb-SOW-16 to EOF (141 lines);
EDITORIAL-RECON rev-t to EOF (198 lines); the live branch map and divergence at block
DT-MASTER-RECON-07 sections [3]-[5], ducktyper@5cfe8ea4, fetched with --prune this
session. The divergence numbers below are that read, dated 2026-07-19.]

## 0 - THE QUEUE, CORRECTED AGAINST THE BYTES
The spawn charter (2026-07-19) listed seven pushed feat branches awaiting merge. The live
read shows THREE of them ALREADY ON MAIN: feat/editorial-design-density-matrix (merged
1d99e83c, confirmed by editorial-recon rev-t's own SHIPPED ledger), feat/sfx-vault, and
feat/d1-authoring-tooling, plus fix/lint-moments-clean and fix/tweetspotlight-inter-fonts.
The charter's cause was an instrument; the enumeration is the ground. The LIVE queue is
FIVE branches (behind-main / ahead-of-main, read 2026-07-19):
| branch | behind | ahead | character |
|---|---|---|---|
| feat/sb-bubble-motion | 2 | 1 | one ratified diagnostics commit |
| feat/llmals-hud | 9 | 1 | one commit |
| feat/guide-sweep | 5 | 2 | two commits |
| feat/d2-watcher-voice | 26 | 3 | small replay, voice-adjacent - recon first |
| feat/seam-2-brand-token-data | 10 | 13 | THE real replay, arch-sep's branch |
held/* and backup/* refs are outside this queue (deliberately held, durable at origin).

## 1 - REBASE-COORD SOW-01: STRUCTURE ADOPTED, NUMBERS RETIRED
The SOW's design is ratified as this queue's law: serialize (one branch at a time, never
simultaneous); trivial-or-small replays first, the only real replay LAST and only at a
committed pause; the rebase target is LIVE-READ at execution (`git rev-parse origin/main`),
never a SHA written in any document including this one; a branch counts as rebased only
when `git merge-base --is-ancestor <live-main> <branch>` returns 0 AND the gate is green;
conflicts resolve by content and non-trivial or cross-stream conflicts STOP and escalate.
Its section A divergence numbers (2026-07-12: "editorial-design ahead 0 behind 6,
pre-build"; "font fix lands first") are RETIRED with valid_to: 2026-07-19 - the font fix
and editorial-design are on main; section 0's table replaces them. The SOW's status moves
DRAFT -> its plan is ACTIVATED AS AMENDED BY THIS RULING; rebase-coord's next rev cites
RULING-031 and records the retirement.

## 2 - THE ORDER
1. **feat/sb-bubble-motion.** One commit (dd7543d1, the motion-cert instrument, ratified
   RULING-009 Amendment 2 per sb-SOW-16 section 2). Ruled explicitly: merging this commit
   does NOT breach sb's hold - SOW-16 section 3 fences bubble FIXES on arch-sep's surface
   (@sa/comic-primitives); the instrument lives in render-diagnostics and touches no
   bubble code. Fixes A/B remain HELD until step 5 lands.
2. **feat/llmals-hud.** One commit over nine of trunk.
3. **feat/guide-sweep.** Two commits. Content note, not a merge gate: the stream's next
   session reads the RULING-003 second amendment before executing its section-D table
   (RULING-015 Amendment 1 moved its items 3 and 5).
4. **feat/d2-watcher-voice.** Three commits over twenty-six. Master recons its content
   BEFORE clearing the merge (`git log --stat origin/main..origin/feat/d2-watcher-voice`):
   if it carries voice-path work RULING-033 depends on, it may be promoted ahead of steps
   2-3; the recon decides, filed in the master chain.
5. **feat/seam-2-brand-token-data.** Thirteen commits over ten - the only merge that can
   meaningfully conflict. arch-sep is at HANDOVER (a committed pause by definition), but
   the replay needs a STAFFED session to resolve conflicts by content: this merge waits
   for an arch-sep revival session or a Master-run replay with escalation on any
   non-trivial conflict. When it lands, sb's fix queue OPENS (SOW-16's stated trigger)
   and sb resumes per its own section 7.

## 3 - CERTIFICATION, PER MERGE (no exceptions)
Rebase-then-`--no-ff` from the main-holding clone, on Master's clearance, executed by
operator paste. Gate: `make verify-full` to completion, full depth, TWICE, pin ZERO,
nonzero exits enumerated from the full log. Render-touching merges (seam-2; later the sb
fixes) END WITH EYES ON FRAMES including the 0/25/50/75/100 motion-review protocol where
motion changed. EP 01 work (RULING-033) does not wait on this queue; the queue runs in
the gaps around it.

## 4 - WHAT THIS DOES NOT RULE
The held/ branches' revival (arch-sep revival is chartered under R-G4, staffed as capacity
allows after EP 01's path). Anything in quackverse. The corpus/board defects the queue's
paperwork will trip (KNOWN-FALSE-POSITIVE classes per RULING-026 s2 - Governance's lane).

## 5 - RECEPTION
Owed by: rebase-coord (next rev cites this ruling and retires its numbers), speechbubble,
llmals-hud, guide-sweep, the d2 stream, and the arch-sep successor - each cites RULING-031
in the SOW that records its rebase or merge. Master's session record carries each merge's
certification evidence.
- DUCKTYPER Master, 2026-07-19
