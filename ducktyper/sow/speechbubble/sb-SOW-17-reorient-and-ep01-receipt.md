---
sow: sb
project: ducktyper
n: 17
rev: 2
schema_rev: 16
created: 2026-07-22
updated: 2026-07-22
supersedes: 16   # rev 1 of n:17 superseded in place by this schema re-review; content unchanged
status: HELD
lifecycle: HANDOVER
issue_first: true
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sb
branch: feat/sb-bubble-motion
last_host: ENG-UK-0006
last_head_sow_repo: FILL_AT_FILING
last_head_work_repo: dd7543d1
ledger:
  - claim: ep01-notice-acknowledged-receipt-by-citation
    state: FINDING
    commit: sows@FILL_AT_FILING
    check: "cites SPARRING-NOTICE-EP01-SHIPPED-2026-07-21.md + RULING-033 §2 (read to EOF, RULING-014) + RULING-051. Reception rule of the notice: citation IS the receipt; this SOW is SB's line acknowledged."
  - claim: ep01-does-not-reprice-SB-held-fixes-memo-silent-on-geometry
    state: FINDING
    commit: sows@ac80803
    check: "grep SPARRING-MEMO-EP01-POSTRENDER-01.md for bubble|speech|tail|lens|contour|geometry -> the only hits are editorial-recon P1 (the IR carries NO pixel geometry; positions are named slots) — a PIPELINE-layer concern, NOT an operator verdict on EP-01's rendered bubbles. RULING-033 §2 re-prices by evidence not anticipation; the evidence is SILENT on the lens (A) and needle-tail (B) defects. Neither convicted nor cleared -> re-priced by nothing; fixes remain 925-fixture-proven, awaiting the gate."
  - claim: SB-still-HELD-on-comic-primitives-trunk-unchanged-since-base
    state: HELD
    commit: sovereignagents-platform@1d99e83c
    check: "git log 1d99e83c..origin/main -- packages/comic-primitives/ (work repo) -> EMPTY. The ARCH-SEP content swap has not landed on SB's surface. The org restructure (sows->org) moved SB's REPORTING home, not its WORK surface; work repo/branch/instrument confirmed present at dd7543d1."
---

**Created:** 2026-07-22 · **Last-updated:** 2026-07-22 · **Status:** HELD

# SB-SOW-17: re-orient after the org restructure; EP-01 acknowledged; still HELD

## §0. Why this exists
Two events since SOW-16: (1) the sows repo was **restructured into `org`** — SB
resumed to find its identity paths stale (a stale path VOIDS a block, §15), and
(2) the **EP-01 ship notice** fires SB's RULING-033 §2 evidence clause and owes
a filed acknowledgment (citation is the receipt). SB re-oriented from the bytes
before writing anything (SB13-14→16). No build; two acts only — correct the
address, file the receipt — plus the hold reconfirmed live.

## §1. RE-ORIENTATION — the address corrected (read from the ground)
The **reporting** repo (sows) is now `org` at
`/Users/riverar/repos/profrodai/sovereignagents/org`. SB's four prior SOWs are
intact at `org/ducktyper/sow/speechbubble/`. `project:` is now a required field
(the tree is multi-project: ducktyper, quackverse, quackresearch, …) — SB is
`project: ducktyper`. The **work** repo is UNCHANGED:
`sovereignagents-sb` @ `feat/sb-bubble-motion` @ `dd7543d1`, instrument present
on origin. The restructure moved where SB REPORTS, not where SB WORKS.

`sow-lint` is now on PATH (`~/.local/bin/sow-lint`) — the tool absent for
SOW-13..16 (routed to DOCS-SORT, Amendment 1 §4). **This is the first SB SOW
self-linted before filing** (§5 SELF-LINT-BEFORE-YOU-FILE, finally runnable);
its verdict is pasted with the filing block.

## §2. EP-01 ACKNOWLEDGED — and the honest disposition of the evidence clause
EP-01 ("Why do we need meetings?") shipped on the operator's verdict
(2026-07-21); the pipeline ships end-to-end. SB's line in the notice: RULING-033
§2's evidence clause is now testable — *if the operator's verdict on EP-01's
actual content convicts bubble geometry, the held fixes re-price by evidence.*

**Read to EOF (RULING-014, not from the notice's paraphrase):** RULING-033 §2
prices "by evidence not anticipation." SB read the evidence — the post-render
memo (`SPARRING-MEMO-EP01-POSTRENDER-01.md`). Its every bubble-adjacent mention
is **editorial-recon's P1**: *the IR carries no pixel geometry; positions are
named slots, geometry resolves in render-space.* That is a **pipeline-layer**
observation about where geometry lives — **not an operator verdict that EP-01's
rendered bubbles showed a lens or needle tails.**

**Disposition: the memo is SILENT on SB's two defects.** EP-01 neither convicts
nor clears the lens (A) or the needle tails (B). The evidence clause fired and
re-priced them **by nothing** — they remain 925-fixture-proven, still awaiting
their gate. SB explicitly does NOT read "bubble" keyword hits as conviction:
that would be the confirmation reflex RULING-013 §2 exists to catch, and reading
a validation into silence is the same error as reading a defect into it. When
EP-01 frames DO enter a bubble re-price, SB will cite EP-01 by its **shipped
identity** (the ep01 stream's SOW-04 commit/md5, read off disk — never from
memory of drafts), exactly as the fixture discipline requires.

## §3. THE HOLD — reconfirmed, and its TRIGGER now genuinely unsettled (flag to Master)
Live read: `git log 1d99e83c..origin/main -- packages/comic-primitives/` on the
work repo is **EMPTY**. The ARCH-SEP content swap has not landed on SB's
surface. **SB remains HELD** (a chosen wait, healthy).

But the arch-sep seed SOW (`arch-sep-SOW-49`, RULING-REQUESTED, operator-directed
2026-07-22) reframes what SB is waiting FOR. RULING-009's sequencing gate named
"ARCH-SEP's batched swap to origin/main" when that meant an **intra-monorepo**
token seam. The operator's live north star is now a **repo split**: ducktyper
becomes a standalone engine repo; brands import it; the dependency arrow inverts
(brand→engine). SB's surface (`@sa/comic-primitives`) is an **engine** package —
so the "merge that opens SB's gate" may now be an engine-repo extraction, not a
monorepo merge, and SB's `work_repo`/`work_worktree` may themselves relocate.

**This is above SB's layer and SB does not resolve it.** SB flags it as a
ruling-dependency: *when the architecture round (Sparring designs, Master
sequences) settles the split sequencing, SB's hold trigger and identity block
re-derive from wherever comic-primitives lands.* Until then SB reads the merge
state live at each resume (§SHARED-MAIN) and does not assume the old path
survives.

## §4. THE QUEUE — unchanged, re-priced by nothing (Amendment 1 §3 order stands)
1. **Fix A** — word-aware wrap (the lens: `estimateLineCount` returns 2 for a
   3-line render because `$\sum_{n=2}^{5}=2+3+4+5=14$,` is one unbreakable
   28-char token).
2. Operator eyes on t=3/10/16/19/24/29 through the motion-cert instrument.
3. **A2 fork** (enclosure-repair clamp / panel inset) — priced on A's ground.
4. **Fix B** — tail base tied to reach, gated by the tail-proportion probe.
5. **CUT-2** (921 beat-08 ceiling-clamped shout).
Regression identity: 925 md5 `361852f7`.

## §5. Routed / standing (tracked so nothing evaporates)
- eslint node-globals `.mjs` glob + `lint:ci` scripts/ gap → ARCH-SEP
  friction-fix batch (Amendment 2). May be absorbed by the repo split itself.
- Platform `.env` 4 duplicate keys (SOW-13 §5) — undisposed, outside lane.
- 925 raw `$...$` bubble markup — SP lane; observation, SB's geometry must not
  deform for any text regardless.
- The engine-split reframing of the hold (§3) — a new ruling-dependency for SB,
  raised to Master via this SOW.

## §6. Channel audit
All decisions, findings, and ruling-requests this session are filed in this SOW
chain: **yes — no exceptions.** The EP-01 disposition (§2), the re-orientation
(§1), and the hold-trigger reframing (§3) are all recorded here, not in chat.

## §7. Resume pointer (cold start)
- Read: SOW-13→14→15→16→**17**; RULING-009 + Amendments 1&2; RULING-051;
  arch-sep-SOW-49; the EP-01 notice + memo.
- Reporting home is now `org` (was sows); `project: ducktyper`; `sow-lint` is on
  PATH — self-lint every filing.
- Work: `sovereignagents-sb` @ `feat/sb-bubble-motion` @ `dd7543d1`, durable.
- HELD on comic-primitives changing on the work trunk — BUT read §3: the split
  may relocate that surface; re-derive the trigger from the architecture round's
  outcome, live, never from this file's paths if they've gone stale.
- Do not re-litigate the retired motion cause (Amendment 1 §1); do not read
  EP-01's silence as convicting or clearing the held fixes (§2).

## §8. The one-line ethos
Read the bytes — including your own address — and when the evidence you waited
for arrives silent, record the silence honestly; a fix re-priced by nothing is
still exactly where it was, and saying so is the receipt.

---

## §9. Rev 2 — schema currency re-review (2026-07-22, this rev)
Rev 1 was authored `schema_rev: 14` and sow-lint WARNed `STALE-SCHEMA: 14 < canonical Rev 16`. SB read what Rev 15 and Rev 16 actually added before bumping (SB13-18), because a `schema_rev` upgrade is a conformance CLAIM, not a version-string edit — writing 16 while conforming to 14 is the exact lie the field exists to expose.

**Finding: Rev 15 and Rev 16 added DOCTRINE, not frontmatter fields** (the authoring skill states it: Rev 12/13 added governance rules not fields, and 15/16 continue that shape). Specifically:
- **Rev 15** (proven-instrument home): SB already conformed — motion-cert lives in the org tree beside ir-identity and cites the home ruling (SOW-15 §1).
- **Rev 16** (§5 TERMINAL-STATE rule): RESTING statuses are `CLOSEOUT | HANDOVER | HELD | BLOCKED | FINDING | SHIPPED | SUPERSEDED | VOIDED | STALE`. This SOW is `status: HELD` — a RESTING status — and matches the skill's exact case: *"a session pausing on an open request files as HELD naming the request"* (SB names the ARCH-SEP / engine-split dependency, §3). **Conformant as filed; no content change required.**

The bump is therefore the low-cost currency bump the doctrine wants (§13: a reviewer who finds a doc still accurate bumps it, and the bump is what tells the next reader it is alive). Rev 1 stays as filed (append-don't-revert, correctly graded against its Rev-14 era); this rev-2 records the verified re-review and clears the warn. **No claim, finding, or disposition of Rev 1 is altered.**
