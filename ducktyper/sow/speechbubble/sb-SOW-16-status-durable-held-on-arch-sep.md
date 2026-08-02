---
sow: sb
project: ducktyper
n: 16
rev: 1
schema_rev: 13
created: 2026-07-16
updated: 2026-07-16
supersedes: 15
status: HELD
lifecycle: HANDOVER
issue_first: true
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sb
branch: feat/sb-bubble-motion
last_host: ENG-UK-0006
last_head_sow_repo: 34b59aa
last_head_work_repo: dd7543d1
ledger:
  - claim: motion-cert-instrument-shipped
    state: SHIPPED
    commit: sovereignagents-platform@dd7543d1
    check: "motion-sheet.mjs --mp4 <925> --md5 deadbeef -> exit 2 (gate REFUSES a wrong artifact); --md5 361852f7 --windows 10:9 --crop 980:500:100:1300 --grid 3x4 -> exit 0, sheet BYTE-IDENTICAL (2640546) to the ad-hoc recon's across a prettier reformat and two invocation paths"
    gate: "npm run lint:ci -w @sa/render-diagnostics; npm run typecheck -w @sa/render-diagnostics; npx prettier --check"
  - claim: bubble-fixes-A-and-B-held-on-arch-sep
    state: HELD
    commit: sovereignagents-platform@1d99e83c
    check: "none — a CHOSEN wait on sequencing, not an obstruction. Trigger is external: ARCH-SEP's batched swap merging to origin/main (RULING-009 Sequencing Gate; Amendment 2 confirms). Nothing to run until it lands."
---

**Created:** 2026-07-16 · **Last-updated:** 2026-07-16 · **Status:** HELD

# SB-SOW-16: status — durable, HELD on ARCH-SEP, queue ratified

## §0. Why this exists
SOW-15 was written before RULING-009 Amendment 2 landed and before the
durability audit ran. This records the state **as adjudicated**, so a fresh
Claude — or Master at the merge round — resumes from a fact, not a narration.
No new work; no new claims beyond the two carried above.

## §1. DURABLE — proven content-addressed, not asserted
Audit (SB13-12): both repos fetched, then **origin asked directly by content**
(`merge-base --is-ancestor` + `ls-tree` against the *remote ref* — never
ahead/behind counts, which the sows rewrite hook makes lie).

| | state |
|---|---|
| sows tree | clean — nothing of SB's in flight |
| sows HEAD | contained by `origin/main` |
| SOW-13 | ON ORIGIN — `1395954` |
| SOW-14 | ON ORIGIN — `ece652f` |
| SOW-15 | ON ORIGIN — `ac80803` |
| work tree | clean |
| branch HEAD | `dd7543d1`, contained by `origin/feat/sb-bubble-motion` |
| instrument | ON ORIGIN — both files, `dd7543d1` |
| main | **NOT** an ancestor of SB's branch — nothing merged without Master |

The sows `main` has moved under this stream repeatedly (other streams' trunk);
SB's commits are **contained**, which is the only durable claim worth making.

Correction on the record: SB earlier flagged 2 untracked files in the sows
worktree from the shell prompt's `?2`. `git status --short` came back **empty**.
The prompt was stale cache; SB read the instrument instead of the ground and
said so as if it were a finding. Small, but it is the same class of error this
stream exists to catch — corrected here rather than left standing.

## §2. SHIPPED — the motion-cert instrument (`dd7543d1`, ratified Amendment 2)
`packages/render-diagnostics/scripts/motion-cert/` — `motion-sheet.mjs` +
`README.md`, beside the ir-identity tools. Identity gate proven by deliberately
feeding it a wrong md5; sheets byte-identical to the ad-hoc evidence that
convicted the bug. Master ratified the 94-line README as the bar's
documentation riding with the tool, and the workspace-scoped gate as correctly
**stated as scoped** rather than dressed as full certification.

## §3. HELD — the trigger, stated exactly
**ARCH-SEP's batched swap merging to `origin/main`.** Bubbles live in
`@sa/comic-primitives` — ARCH-SEP's open surface — so no bubble code lands
before it. The first build SOW cites that merge commit. `origin/main` is
already past this branch's base (`1d99e83c` → `f23cf754` and moving); the
**rebase target is read live at that moment, never from memory** (§SHARED-MAIN).

HELD, not BLOCKED: a chosen wait on sequencing is healthy. Nothing is
obstructed; nothing needs attention.

## §4. THE QUEUE, when it opens (Amendment 1 §3 order, Amendment 2 confirmed)
1. **Fix A** — word-aware wrap via the existing `GLYPH_ADVANCES` table so the
   estimators model the browser's break-at-spaces behavior. Root of the lens:
   `estimateLineCount` returns 2 for a text that renders 3 lines, because
   `$\sum_{n=2}^{5}=2+3+4+5=14$,` is one unbreakable 28-char token.
2. **Operator eyes** on t=3/10/16/19/24/29 of the 925 fixture — through this
   instrument, on frames from the mp4, per the bar. Plus fresh off-midpoint
   samples of 905 and 921.
3. **A2 fork** — enclosure-repair clamp / panel-aware inset. Master deferred it
   until A's ground exists; SB does not pre-decide it.
4. **Fix B** — tail base tied to reach (comic band ≈ 2.2–2.5), values are the
   operator's render verdict, **gated by the new tail-proportion probe**.
5. **CUT-2** — 921 beat-08's ceiling-clamped shout overlapping quackster
   (SB5-12 §4 carry-forward, placement class).

Regression identity: **925 md5 `361852f7`**. A mismatching artifact is not the
one the verdict was given on; the instrument gates on it.

## §5. Routed elsewhere — NOT SB's, tracked so they are not lost
- **eslint node-globals glob** (`**/*.{ts,tsx}` vs `.mjs`) + `lint:ci` not
  reaching `scripts/` → **folded into ARCH-SEP's friction-fix batch**
  (Amendment 2). Sequencing ratified: (a) lands with or before (b), else the
  certified siblings turn red on the gate.
- **`sow-lint` absent on host ENG-UK-0006** → DOCS-SORT (Amendment 1 §4). §5's
  self-lint gate could not run on SOW-13/14/15/16; stated, never waived.
- **Platform worktree `.env` carries 4 duplicate keys** (SOW-13 §5) — reported,
  outside SB's lane, undisposed.
- **925 bubbles display raw `$...$` markup** while the floating notation
  renders — SP lane, an observation SB relays and does not touch. SB's geometry
  must not deform for ANY text regardless.

## §6. Channel audit
All decisions, findings, and ruling-requests this session are filed in the SOW
chain: **yes — no exceptions outstanding.** SOW-15's one exception (the
README-length judgement) was closed at its filing and Master ruled on it in
Amendment 2.

## §7. Resume pointer (cold start, in order)
1. Read: SOW-13 → SOW-14 → SOW-15 → **this** → RULING-009 + Amendments 1 & 2.
2. Verify: branch `feat/sb-bubble-motion` @ `dd7543d1` contained by
   `origin/feat/sb-bubble-motion`; both trees clean.
3. Check the trigger: has ARCH-SEP merged to `origin/main`? If **no** → SB
   holds; there is nothing to build, and building anyway is the substrate
   reflex. If **yes** → rebase onto main **read live**, cite that commit, run
   the full §10 ritual from step 4 (fonts + type-producers — deferred until
   now, declared in SOW-13 §4), then Fix A.
4. **Do not re-litigate the retired motion cause** (Amendment 1 §1). It is
   settled: the contour is time-invariant; both defects are static.
5. Two banked rules from this arc, binding on SB: never record an eye-verdict
   without attached frames and words; A/A-diagnose a RED instrument against
   ground before believing it.

## §8. The one-line ethos
Instruments gate; the render decides — and a stream that knows exactly what it
is waiting for, and can prove nothing is in flight, is worth more to the org
than one that finds something to build.
