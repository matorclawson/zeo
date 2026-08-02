---
project: ducktyper
sow: ep01
rev: e
n: 5
schema_rev: 16
created: 2026-07-23
updated: 2026-07-23
supersedes: d
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
sow_repo: org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-ep01
branch: feat/ep01
last_host: ENG-UK-0006
last_head_sow_repo: 2de0c12
last_head_work_repo: b64cbac0
issue_first: true
ledger:
  - claim: why-meetings-renders-end-to-end
    state: SHIPPED
    commit: 0f2a571b
    check: "make episode-render episode=why-meetings ratio=9x16 → 7529/7529 frames encoded, 64.2 MB mp4 at SA_MEDIA_ROOT/renders/episodes/why-meetings/; render completes start to finish, no mid-render 404"
  - claim: rechoreographed-spatial-layer-accepted
    state: SHIPPED
    commit: 0f2a571b
    check: "none — operator eye verdict on render 4: 'much better, massive improvement'. Grounding is mechanically checkable (grep -c 'position: top-' → 0, zero characters in the title zone) but motion QUALITY is perceptual and was judged by the operator"
  - claim: template-question-lane-filed
    state: SHIPPED
    commit: 20b0d447
    check: "docs/TEMPLATE-question-lane-episode.md, 103 lines, aboard origin/main at b64cbac0 (arrived in the fast-forward diff) — the reusable mold, deliverable 2 of RULING-033"
  - claim: freshen-directive-executed
    state: SHIPPED
    commit: b64cbac0
    check: "make verify-full ×2 on the freshened tree → '✓ verify-full complete: System is healthy' BOTH runs, zero variance (the certification bar the merge commit itself set)"
---

# SOW — EP 01 · Rev e — CLOSEOUT: the golden episode renders and is accepted; FRESHEN executed

> **Created:** 2026-07-23 · **Last-updated:** 2026-07-23 · **Status:** CLOSEOUT
> Supersedes rev-d. Cites **RULING-039** (the render path cleared, SFX-less ship ratified,
> LLMaLS routed to Sparring) and **RULING-058 Amendment A3** (the FRESHEN directive), executed
> in full below. This is the chain's last word at a committed pause, so it files RESTING
> (§5 terminal-state rule, Rev 16) — not PROGRESS.

## 1. FRESHEN (RULING-058-A3) — executed in order, at a committed pause, not mid-act
1. **Fetched.** Read the live trunk: `origin/main` = `b64cbac0`, not the remembered `5cfe8ea4`.
2. **Brought current by MERGE, not rebase** — the default, and correct for this stream: this
   chain's ledgers cite branch SHAs by hash (`bebbe598`, `0f2a571b`), and a rebase would rewrite
   them. Result: a clean **fast-forward** `0f2a571b..b64cbac0`, **zero conflicts** — my branch
   carried nothing main lacked (`git rev-list --count origin/main..HEAD` = 0), because
   `b64cbac0` IS the merge that landed this stream's episode. Both cited SHAs are preserved in
   main's history, so no ledger reference was broken.
3. **Re-proved at full depth on the freshened base:** `make verify-full` → green. Run TWICE per
   the merge commit's own certification bar → identical green, zero variance. **No integration
   finding**: no red appeared that was absent before freshening, and none of the fresh-worktree
   `no-unsafe-*` bulk-eslint condition (§10, the D1 Rev 4→5 scar) fired.
4. **Recorded** — this SOW. Freshened base `b64cbac0` in the identity block; gate verdict in the
   ledger. Branch pushed (`origin/feat/ep01` at `b64cbac0`, standing clearance, own branch only).

## 2. WHAT SHIPPED
The golden episode **why-meetings** — five beats conforming to the ratified Sparring directive
(old problem → hidden assumption, Coase 1937 + Thompson 1967 → disruption, "coordination changed
address" → new frontier, the receipts + the honest un-won cost → what remains human, unresolved,
with the managers hook). Compiles clean (0 warnings, 1 non-blocking lint the operator deferred),
renders end to end, and the spatial layer was re-authored and accepted.

**Deliverable 2 — the TEMPLATE** (`docs/TEMPLATE-question-lane-episode.md`) is the mold the next
question-lane episode inherits: the five-beat structure, the register gates, and — the part that
cost the most — the SPATIAL GRAMMAR, the TIMING calibration, the NARRATOR rule, and the
production loop. It exists so the next episode does not re-pay this one's four renders.

## 3. THE EXPENSIVE LESSON, NAMED PLAINLY
**The writing landed early; the spatial layer cost four renders because it was authored BLIND.**
This stream learned the moment SYNTAX and never studied the COMPOSITION and PHYSICS systems
before authoring — so it placed characters like stickers on a flat page: `top-center` for a
character (which the engine defines as *pinned to the title zone, no floor* — that is exactly
why Mator floated), zero position-changes across beats (so the engine's auto-walk never fired
and the episode was a static slideshow), and characters sharing frames with full-frame diagrams
(Quackster rendered inside the meeting-cost matrix). The operator's question — *"why is he
floating?"* — had a precise answer in the bytes the whole time.

The fix was a full spatial re-author against `yAnchorStyle` (grounding), the character-lifeline
schema (motion via position change), and the collision-aware TALL/WIDE panel layout. Verified
mechanically (`grep -c 'position: top-'` → 0) and accepted perceptually.

**Second lesson, nearly as expensive:** a single still frame is a SAMPLE, not the render verdict.
This stream over-diagnosed THREE artifacts as bugs from frozen frames — mid-typewriter text read
as truncation, a persistent header title read as caption-bleed, a worldprops sprite read as a
stray element — and would have "fixed" all three had the operator not corrected each. Judge
motion from motion.

**Third:** an escalation was drafted claiming "the placement engine is not wired into episodes,"
built on a half-read grep. Reading `codePanelLayout.ts` falsified it — a collision-aware engine
exists and the stream simply never invoked it correctly. The wrong escalation was caught BEFORE
filing. Recon-before-escalate is the same discipline as recon-before-build.

## 4. HONEST GAPS AND DISPOSITIONS
- **The minutes measurement (RULING-033 §1.8) was DROPPED by operator direction**, as ceremony:
  *automation is itself the time-saver; a stopwatch count provides nothing.* Recorded here rather
  than silently omitted — a chartered deliverable that was deliberately cut, with its reason.
- **SFX**: shipped SFX-less per RULING-039 §1; `data_blip` deliberately deferred, sfx-vault owns
  the library and the skip-optional render fix (§2 rider).
- **The LLMaLS comparison is FENCED, not forgotten** (RULING-039 §5): ep01 does not begin the
  brief-only twice-render comparison until Sparring's round closes. This is the crown-jewel work
  — the hand-authored episode is the reference example LLMaLS lacks.
- **Not this stream's lane, flagged not fixed:** worldprops sprite placement, motion-quality
  tuning, the unfilled `narrator-v1` voiceIds (voice-cast, RULING-036). Note: `motion-cert/
  motion-sheet.mjs` arrived on the trunk in this freshen — motion certification tooling now
  exists and would have shortened this stream's render loop.
- **The `.ir.json` tracking question** (operator-raised) remains an unfiled ruling-request:
  `.episode-cache/` caches API results LOCALLY, so a fresh worktree or the second desktop
  re-spends. That is the real argument for committing derived audio/IR artifacts; the counter is
  source-artifact drift. Deferred by operator; noted so it is not lost.

## 5. PAID LESSONS OWED TO learnings/ (diary, at close)
1. Clean working tree ≠ committed — confirm by `git log -- <path>`, never tree state.
2. Case-insensitive FS masks a case-mismatched path; `git add` no-ops rc=0.
3. Escalate at diagnostic block 3, not block 8 (the §3 analysis-paralysis guard should fire).
4. `npm ci` rc=0 ≠ complete install.
5. **`present_files` is the relay — "I wrote it" ≠ "you have it."** Claimed a delivered episode
   that was never presented; the operator caught it.
6. **Verify what a make target COSTS and SKIPS before running it.** `episode-render-fast` was
   claimed no-spend; it ran 21 Rime calls AND skipped the 05.4 stage a code-narrated episode needs.
7. **The enum is not the asset** — a schema-valid sfx name compiles and 404s at render.
8. **A still frame is a sample, not the render verdict** (three artifacts misdiagnosed).
9. **Study the composition/physics system BEFORE authoring the spatial layer** — the four-render
   lesson, and the one worth the most to the fleet.
10. Long multi-line `&&` blocks mangle on paste (§2, paid again: a chained place+compile+render
    block parked the terminal at a `quote>` prompt). Short single-purpose pastes.

## Channel audit
All decisions, findings, and ruling-requests this session are filed in the SOW chain: **yes**,
with one stated exception — the `.ir.json` ruling-request is described in §4 here but has not yet
been filed as its own RULING-REQUESTED SOW (operator deferred it). It is named so it is findable.

## Resume pointer
The episode is durable at `b64cbac0` on `origin/main` and `origin/feat/ep01`; the template is
aboard the trunk in `docs/`. Gate green twice on the freshened base. A resuming Claude's first
check: does `origin/main` contain `b64cbac0`. The live work waiting on this stream is the LLMaLS
comparison, fenced until Sparring's round closes — read RULING-039 §5 and the round beside it
before starting. The diary entries in §5 are owed to `learnings/ep01/`.
