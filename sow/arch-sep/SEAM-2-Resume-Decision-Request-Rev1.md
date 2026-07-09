# SEAM-2 — Resume Decision Request, Rev1  (SOW / two rulings needed before conversion)
**Created:** 2026-07-09 · **Last-updated:** 2026-07-09 · **Status:** `BLOCKED` (pending Master ruling §3)
**Stream:** SEAM-2 · **Worktree:** `sovereignagents-seam-2` · branch
`feat/seam-2-brand-token-data` · **HEAD `b9209cf0`** (declare-first, intact).
**Trigger:** resume boot (DISPATCH 2) surfaced base/board drift since the
checkpoint. Per §0/§4/§9 a base-move and a cross-stream collision are Master's
call, not mine — filing the decision rather than proceeding on a self-granted
judgment.

---

## 1. Boot findings (verified, not assumed)
- **Worktree identity CONFIRMED mine:** `git rev-parse --show-toplevel` =
  `…/sovereignagents-seam-2`; branch `feat/seam-2-brand-token-data`; HEAD
  `b9209cf0` (my declare-first commit); parent still `86ceb474`. Remote `origin`
  = `sovereignagents-platform` (canonical org). Tree clean but for the expected
  `?? docs/BRAND-ENGINE-BOUNDARY.md`. My base is **intact — not silently moved**.
- **The board moved around me while parked** (`git worktree list`):
  - `sovereignagents-platform` is now at **`a7f1cb4d`** — `main` advanced locally.
  - `origin/main` in my log still shows **`86ceb474`** → the advance is **local,
    not yet pushed to origin.**
  - `sovereignagents-d1` at `901a78f8` and `sovereignagents-d2` at `35f5b71b`
    now exist with their own commits — not in my world at checkpoint.
- My branch is still *based on* `86ceb474` (my checkpointed base). All my
  conversion planning + the leak inventory's `file:line` numbers are valid
  against `86ceb474`, NOT against `a7f1cb4d`.

## 2. Why this gates conversion (not the recon)
The injection **recon** is read-only and reads chiefly
`image/src/renderer/build-bundle.ts` + the comic/office-hours render entries —
**not** `hud-sm-shorts/src/brand/*`. It is safe on the current base regardless of
the rulings below; I can run it now and bring the design memo.
The **conversion** (the mutating phase) is what needs the base settled, because:
- Converting on `86ceb474` then rebasing onto an advanced main later is a
  different diff than converting on the advanced main now.
- **DISPATCH 2 flagged a live collision:** D1's F-b probe (this session) found the
  repo's bulk-`eslint .` projectService red firing on `packages/hud-sm-shorts/
  src/brand/*` (`descriptor.ts`, `VideoShell.tsx`, `BrandChrome.tsx`,
  `formatTokens.ts`) — 66 `no-unsafe-*` signatures (D1's ledger). `hud-sm-shorts`
  is my descriptor **reference model** (`buildHudBrand`), not a conversion target,
  but if my schema extension ripples into HUD's colocated contract and D1's
  chartered F-a fix touches that same dir, the bytes I'd read/verify there are
  moving under me.

## 3. RULINGS REQUESTED (both Master's; conversion blocked until ruled)
- **R-base:** convert on **`86ceb474`** (my checkpointed base) and rebase at merge
  time on your clearance — OR rebase onto the current main **first** so the
  recon/conversion reads the same bytes D1's F-b probe found?
  **My recommendation: stay on `86ceb474`, do not rebase.** DISPATCH/board state
  says D1's merge is the keystone you have not cleared; main's advance is
  unpushed and mid-choreography; the one-active-location + merges-are-Master's
  rules say I should not chase a moving base. Converge later on your merge
  sequence. But it's a base-adjacent call — I hold it for you.
- **R-fa:** is D1's **F-a** lint-infra fix **landed, in-flight, or
  chartered-pending**? This determines whether `hud-sm-shorts/brand/*` bytes are
  stable or moving. If in-flight, I treat any red there as the foreign F-a
  condition (diagnose against the 66-signature baseline before attributing to my
  work), and I do not touch that directory without your word.

## 4. What I proceed with WITHOUT a ruling (stated so nothing stalls needlessly)
Per §3 (progressive disclosure) and §2 above, the read-only **injection recon**
does not depend on either ruling. On your acknowledgment I run it now on
`86ceb474`, produce the injection design memo (design-first STOP-gate), and file
it — and I hold *all* conversion (the first mutating block) until both R-base and
R-fa are ruled. Atmospherics remains a separate downstream STOP-gate regardless.

## 5. Changelog
- **Rev1 — 2026-07-09:** filed on resume-boot drift. Worktree confirmed mine at
  `b9209cf0`; main advanced to `a7f1cb4d` (unpushed) + D1/D2 live since
  checkpoint. Two rulings requested (base/rebase, F-a status). Recon may proceed
  read-only on current base; conversion blocked pending ruling.
