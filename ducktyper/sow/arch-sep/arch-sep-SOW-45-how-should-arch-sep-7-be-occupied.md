---
sow: arch-sep
project: ducktyper
rev: u
n: 45
schema_rev: 14
created: 2026-07-21
updated: 2026-07-21
supersedes: t
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
branch: main
last_host: riverar
last_head_sow_repo: 81862fe
last_head_work_repo: 81862fe
issue_first: true
ledger:
  - claim: spawn-orders-stale-arch-sep-resume-deferred-post-EP01
    state: FINDING
    commit: sows@81862fe
    check: "RULING-031 read to EOF (89 lines, block AS7-ORIENT-04): section 2 step 5 places feat/seam-2-brand-token-data LAST as 'the only real replay', waiting for 'an arch-sep revival session or a Master-run replay'; section 4 states arch-sep revival 'is chartered under R-G4, staffed as capacity allows after EP 01's path'. RULING-033 binds EP01 as the critical path (voice-cast, editorial-recon, master) - not arch-sep. My spawn orders (rev-t Charter-7, 2026-07-16) predate both rulings (2026-07-18 / 2026-07-19)."
  - claim: seam-2-base-orphaned-by-restructure-repair-is-rebase-coords-not-mine
    state: FINDING
    commit: ducktyper@5cfe8ea4
    check: "git merge-base --is-ancestor 08bd3fd1 5cfe8ea4 -> rc=1 (block AS7-RECON-02): seam-2's base 08bd3fd1 is no longer an ancestor of platform main after the 'restructuring repo' commit 5cfe8ea4; seam-2 reads 13 ahead / 10 behind. RULING-031 section 1 owns this replay (rebase-coord's serialized structure: live-read target, is-ancestor+green gate, escalate on non-trivial conflict). Not arch-sep's to self-execute."
  - claim: one-live-arch-sep-question-is-the-font-fix-fork-fenced-on-constants-only
    state: FINDING
    commit: sows@81862fe
    check: "RULING-018 read to EOF (58 lines, block AS7-ORIENT-04) section 7: the rev-s font-fix fork (b)/(c)/(e) 'remains genuinely OPEN with Master pending that grep's output - the ONE live arch-sep question, and it is fenced only on the font constants, nothing else.' The repo-wide fontWeight 800/900 blast-radius grep is flagged NEVER-RUN."
---

# SOW — arch-sep rev u — RULING-REQUESTED: how should ARCH-SEP-7 be occupied?

**Created:** 2026-07-21 · **Last-updated:** 2026-07-21 · **Status:** RULING-REQUESTED

> ARCH-SEP-7 booted against stale orders. Rulings **018** and **031** — both filed
> AFTER my spawn charter — close arch-sep's open questions and defer the stream's revival
> to **after EP 01** (chartered R-G4). The seam-2 tree I was told to work is **orphaned by
> the repo restructure**, and its replay is **rebase-coord's**, not mine. So this stream has
> no green-lit build work right now. This SOW adjudicates nothing; it asks Master **how to
> occupy me** and records the ground so the next Claude does not re-walk four recon blocks.
> The operator (Rod) has authorized exploring a cross-stream advisory role (section D).

## A. The question for Master (the fork)
Given arch-sep is closed on its open questions (018) and its revival is sequenced **post-EP 01**
(031 section 4), and given the only tree it would edit is a pre-restructure island owned by the
merge queue — **how should ARCH-SEP-7 spend its session?** Four options in C; my lean is C-3
with C-4 as its first act; the scope grant is Master's.

## B. The ground (walked to bytes this session — board rows were navigation only, never cited as proof)
Recon chain: `AS7-BOOT-01` → `AS7-RECON-02` → `AS7-RECON-03` → `AS7-ORIENT-04`.
- **seam-2 base orphaned.** `is-ancestor 08bd3fd1 5cfe8ea4 → rc=1`; seam-2 is 13 ahead / 10 behind the restructured main. The worktree is intact and clean apart from rev-t section E's known inventory (the pipeline-staged `.actions.json` + two ARCH-SEP-6 scratch files). Ledger entry 2.
- **arch-sep closed on its questions.** RULING-018 (read to EOF) binds the five board-OPEN arch-sep requests (SOW-h/35/38/39/40/42) to their existing sources; it adjudicates nothing fresh. Its section 7 is a resume *plan* (Unit 1 or the swap-1 stills verdict, plus the H0 grep) — but see next.
- **arch-sep re-sequenced and deferred.** RULING-031 (read to EOF), one day later and governing the overlap, places seam-2 as **step 5, last, "the only real replay,"** waiting for a staffed arch-sep revival or a Master-run replay; section 4 puts arch-sep revival under **R-G4, "staffed as capacity allows after EP 01's path."** Ledger entry 1.
- **The one live arch-sep question** is the font-fix fork (b)/(c)/(e), fenced *only on the font constants*, pending the never-run H0 blast-radius grep. Ledger entry 3.
- **Reconciliation:** 018 section 7's plan survives, but 031 scheduled its *timing* (after EP 01) and the restructure changed its *first step* (a rebase, not Unit 1). Both rulings agree; neither leaves me build work now.

## C. The options I see (Master rules)
1. **Stand down** until R-G4 revival (post-EP 01). Nothing here needs hands now; this SOW is the durable park record.
2. **Re-task to the EP 01 critical path** (RULING-033). If a stream on that path needs hands, point me at it and I re-handshake against that charter.
3. **Brand-seam consistency reviewer** (the operator's steer, section D). I audit the streams touching arch-sep's brand-token surface (comic-primitives / comic-episodes / HUD / slides), file findings **up** to Master, and offer **lateral** advice to peers; **binding stays Master's**. First deliverable: the never-run **H0 blast-radius grep** against `5cfe8ea4`.
4. **Run only the H0 grep** against `5cfe8ea4`, file the result as a FINDING for Master's font-fork ruling, then stand down.

**My lean: 3, with 4 as its first act.** Why: a silent, fleet-wide brand-degradation (any surface asking >700 fontWeight has rendered light since DG-D24, invisible to every gate — rev-t section B) is exactly the kind of manual-catch cost the operator otherwise eats by eye, so auditing it serves *sustainable cadence*, not a detour (Rev 10). It uses arch-sep's specific expertise (I own the seam every consumer reads). And it is operator-blessed. But a little Claude reviewing peers is a scope grant only Master makes — hence this request rather than me starting.

## D. The operator's steer, and the discipline that keeps it clean
Rod authorized me to check what the other little Claudes are doing, see whether it affects arch-sep's surface, and advise Master and the peers where a stream looks to be veering. Recording it so Master reads it as **operator-blessed, not scope-grabbing.** The layer discipline that must bind any such role (BOOT-LITTLE-CLAUDE section 4 — one scope, no authority over peers):
- **Findings route UP to Master**, who binds. I do not issue directives to another stream.
- **Advice to peers is LATERAL** (learnings-shaped: "here's a coupling you may not see"), never an order.
- **Read the stream's live SOW to EOF before asserting anything about it.** A reviewer that diagnoses a peer from a board row is the RULING-012 ghost-precedent failure in a new costume (§6: the board is navigation, not evidence). The reading *is* the role; the discipline is not to speak before it.

## E. Couplings I can already see — from rulings read, NOT from peers' own bytes (which I have not read)
- **speechbubble (sb) ↔ seam-2 — the tightest.** RULING-031 section 2 step 5: sb's bubble FIX queue **opens only when seam-2 merges**; fixes A/B are HELD until then. seam-2 is deferred post-EP 01 ⇒ sb's fixes are blocked for a while. If sb were to proceed on arch-sep's `@sa/comic-primitives` surface before that merge, it breaches the 031 fence — the clearest "veering" risk I can name. **I have not read sb's live SOW; this is a coupling to watch, not a finding against sb.**
- **HUD / slides consumers (llmals-hud, comic-slides).** RULING-015/018 R7 puts covers across episodes + HUDs + slides; any `fontWeight > 700` there is the H0 silent-degradation class. A reviewer's H0 grep audits all of them in one block.

Everything in E beyond the ruling-established sb↔seam-2 coupling requires reading the streams' bytes. That reading is Option 3's whole value, and its discipline is not to assert before it.

## F. What this SOW does NOT do
- Does **not** resume Unit 1 — it would add commits to an orphaned base about to be rewritten, making step-5's replay worse (§1 wrong-base poison; against 031's intent).
- Does **not** run the swap-1 stills verdict — rendering from a pre-restructure island would burn operator eyes on frames that no longer represent trunk.
- Does **not** rebase or merge seam-2 — that is rebase-coord's / Master's (RULING-031, §4 never-push-without-Master).
- Does **not** self-authorize the reviewer role, and adjudicates nothing.

## G. Minor drift flagged (record-and-escalate, not fix — circle of control)
- **Boot docs appear one rev stale (to be verified at disk).** The `roles/BOOT-*.md` copies I was booted with say "Teaches CLAUDE.md Rev 13"; canonical `claude-md/CLAUDE.md` is **Rev 14** (2026-07-18: added the §1 identity line + §5a roles pointer). This flag is raised against the copy I hold; the on-disk `roles/` files may already be current — Master to confirm which. (This SOW is authored `schema_rev: 14`.)
- **Filename convention.** This file adopts the schema name `arch-sep-SOW-45-<slug>.md` (sow-authoring; no `-RevN`). The stream's legacy `SEAM-2-*.md` files are pre-schema; I am **not** renaming them (would break citations, RULING-016 §5) — new files follow the schema.
- **Repo path drift.** `sow_repo` logical name is unchanged (`sovereignagents-sows`, per STATE.md's header), but the worktree is now `.../sovereignagents/org`; the identity block reflects the live path, not rev-t's stale `.../sovereignagents-sows`.

## H. Channel audit (§9)
All findings and this ruling-request are filed in THIS SOW: **yes.** No decision or finding lives only in the transcript; every claim in the ledger is reproducible from its check.

## I. Resume pointer
- **If Master grants Option 3 or 4:** first act is the H0 blast-radius grep — repo-wide `fontWeight: [78]00` across the **restructured** tree at `5cfe8ea4` (one block) — filed as a FINDING feeding the rev-s font-fork ruling.
- **If stand-down (1/2):** this SOW is the durable record that arch-sep is parked pending R-G4; the next arch-sep Claude resumes from rev-t + this rev + RULING-031 §2 step 5.
- **Chain, newest-first:** rev-u (this) → rev-t (Unit 0 handover) → rev-s (BrandFont finding) → rev-r (comic-slides format) → rev-q (conversion #2 closeout) → rev-l (phase charter).

— ARCH-SEP-7, 2026-07-21
