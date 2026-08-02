---
sow: arch-sep
project: ducktyper
rev: l
n: 36
schema_rev: 12
created: 2026-07-13
updated: 2026-07-13
supersedes: k                    # rev-k requested the boundary ruling; Master ruled ONE commit. This banks the landed+rebased adapter and hands the import-swap phase to a fresh Claude at a clean boundary (§9 context health).
status: HANDOVER
lifecycle: HANDOVER
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-seam-2
branch: feat/seam-2-brand-token-data
last_host: riverar
last_head_sow_repo: d16ce3f                                   # sows HEAD at authoring (verify at file-time from a clean cd)
last_head_work_repo: sovereignagents-platform@79b67568        # the ADAPTER COMMIT, rebased onto the font-inclusive base (was 4acfc8bb pre-rebase) — DURABILITY TRIPWIRE (local; awaits Master force-with-lease clearance to push)
issue_first: true
ledger:
  - claim: adapter-commit-landed-one-atomic-per-master-ruling
    state: SHIPPED
    commit: sovereignagents-platform@79b67568
    check: "git show --stat 79b67568 → exactly 3 files (descriptor.ts +96, descriptor.proof.ts +51/-4, resolve-matrix.proof.ts +153); scratch scripts excluded (AS5-COMMIT-VERIFY-53). Master ruled ONE atomic commit — proofs are the adapter's inseparable gates."
  - claim: rebased-onto-font-inclusive-base-no-conflict
    state: SHIPPED
    commit: sovereignagents-platform@79b67568
    check: "git rebase origin/main → rc0 'Successfully rebased'; ahead-9 preserved (9 before/after); font fix (865bfea6/0ea08294) touches ONLY hud-sm-shorts/TweetSpotlight.tsx, ZERO comic-package files (AS5-MAINFONT-VERIFY-55 [4]) — orthogonal, no conflict (AS5-REBASE-56)"
  - claim: four-gates-rebaselined-green-on-new-base
    state: SHIPPED
    commit: sovereignagents-platform@79b67568
    check: "on rebased HEAD 79b67568: tsc rc0 (empty) + PROOF GREEN (foregroundDim canon unperturbed) + RESOLVE-MATRIX GREEN + adapter eslint rc0 (AS5-REBASELINE-57). Font fix was inert to the adapter, verified not assumed."
---

# SEAM-2 — Conversion #2, rev l · adapter LANDED + rebased + green · handoff to the import-swap phase

> The general adapter is committed (ONE atomic commit per Master's ruling), rebased onto the now-font-
> inclusive origin/main, and all four gates re-baseline GREEN on the new base. This is a clean phase
> boundary. The NEXT phase — the import swaps — is handed to a fresh Claude (§9 context health; this
> session was long and incident-heavy, see rev-k §D). Read rev-k (the ruling + gates-green state) +
> rev-i (AIPE scope) + this. Your first move is BOOT + a content-address of the branch state, not a build.

## A. What LANDED (verified, byte-grounded)
- **Adapter commit `79b67568`** (rebased; was `4acfc8bb` pre-rebase) — ONE atomic commit per Master's
  ruling: the extended adapter (`buildBrandColors` roles+ground+foregroundDim-as-bare-palette-key,
  `buildBrandFonts`, `buildPillarAccents`/`buildSlideTypeAccents`, `buildComicColors` 9/9 incl
  `bubbleText`) + the extended behavioral proof + the Part-A2 resolve-matrix. The proofs are the
  adapter's INSEPARABLE gates (Master: landing the contract without them is the ungated seam the SEAM
  failure taught). Ledger render-claim: pixel + bundle-completes DEFERRED (no consumer swapped).
- **Rebased onto the font-inclusive base.** origin/main live tip was `e459fdb8` (content-addressed;
  advanced past Master's named `0ea08294` which IS its ancestor). The "MAIN_FONT" the earlier rebase-
  checks looked for is a MILESTONE LABEL in the merge commit's message, NOT a literal code symbol
  (verified: `git grep MAIN_FONT origin/main` finds nothing in the tree; `0ea08294` is a merge whose
  only diff is `hud-sm-shorts/TweetSpotlight.tsx`). The substantive gate — font fix merged to main — IS
  met. Bank this: the rebase gate is "font fix on main," not "grep MAIN_FONT."
- **Four gates green on the new base** (re-baselined, not assumed): tsc / behavioral proof / resolve-
  matrix / adapter lint all green post-rebase (AS5-REBASELINE-57).

## B. PUSH CLEARANCE — the branch is rebased, awaits Master
The rebase rewrote history, so the branch is `⇣7⇡25` vs its old tracking ref — a push now needs
`--force-with-lease`, which is a MASTER-CLEARED operation (never force without Master, §4). The adapter
commit `79b67568` is LOCAL. Do NOT push it unilaterally. rev-k + this rev-l ride the sows batch (my
reports); the adapter commit rides the platform batch on Master's force-with-lease clearance. First
resume check: has Master cleared the push / has the branch been force-pushed? Content-address
origin/feat/seam-2-brand-token-data — if it contains `79b67568` (or its equivalent), the push landed.

## C. THE NEXT PHASE (yours) — the import swaps
**14 files / 21 import lines** still import `@sa/brand` across the two packages (the "21" is import-
LINES; the file count is 14 — some files import both fonts and colors). Confirm live:
`grep -rlE "@sa/brand[\"'/]" packages/{comic-slides,comic-primitives}/src --include='*.ts' --include='*.tsx' | grep -v @sa/brand-descriptor | wc -l` → 14 pre-swap.
Order (Scoped-Verify-Gate-Rev2 §5, smallest-first): **comic-slides (8 import-lines) FIRST, then
comic-primitives (13).** Each swap:
1. Inject the descriptor path if the package needs it (the module-scope active-brand resolution +
   virtual-yaml alias via `resolveActiveBrand` from `@sa/brand-descriptor/select` + colocated
   `brand-yaml.d.ts`) — comic-episodes (conv#1) is the proven pattern; comic-primitives has NO
   remotion.config.ts of its own (the adapter is unit-proven bundler-free), so the swap wires consumers
   to the adapter, and the render packages carry the resolution.
2. Swap the imports: `SpeechBubble` body text `colors.foreground` → `buildComicColors(d).bubbleText`;
   `ComicCover` PILLAR_ACCENTS + `ComicFrame` SLIDE_TYPE_ACCENTS → `buildPillarAccents`/
   `buildSlideTypeAccents`; general `colors.<role>` → `buildBrandColors(d).<role>`; `fonts.display` →
   `buildBrandFonts(d).display`; `colors.foregroundDim` → `buildBrandColors(d).foregroundDim` (the
   65→55 pinned-delta value).
3. Gate each atomic commit: Parts A (tsc) / A2 (resolve-matrix) / B (eslint FILE-SCOPED — never bulk
   `eslint .`, it HANGS, §10 + rev-k §D.3) / C (per-package source-grep `@sa/brand["'/]` → 0, excluding
   `@sa/brand-descriptor`; DON'T echo the literal in comments — it trips the grep) + bundle-completes
   D-proxy (100%, no `@sa/brand/* not found`). Alias KEPT. APPLY→verify→commit; never push without Master.
4. Ledger render-claim per swap: `bundle-completes 100%, no @sa/brand/* not-found — PIXEL VERDICT
   DEFERRED to comic-cluster render-verify`.

## D. Operator + cross-stream checkpoints ahead (not blockers to the swaps)
- **AIPE comic-cluster fills (charter step 3)** need the **Quackster palette PNG** — NOT on disk
  (AS5-RECON-06 [3]). When you reach AIPE fills, request it from the operator. Until then AIPE correctly
  fail-closes comic/general/maps (resolve-matrix green on that basis). The SA swaps do NOT need it.
- **E.1 fonts → AIPE re-palette charter** (Master rev-k ruling): AIPE renders COLOR-distinct now, FONT-
  distinct when that separate charter lands Press Start 2P. `buildBrandFonts` reads AIPE's dummy font
  meanwhile. Not yours to fill; not a blocker.
- **Comic-cluster pixel D-verdict** deferred behind the E.7 comic-episodes retrofit (must also resolve
  AIPE now that AIPE renders comics). Confirm E.7 landed before the D-verdict.

## E. Delivery lessons banked (rev-k §D, Master canonized to §2) — HEED THESE, they cost this session hours
1. **Stale downloads recur** — re-presenting a corrected file under the SAME filename downloads STALE
   (browser cache). MITIGATION: fingerprint gate (author prints sha, operator checks on-disk before
   running; mismatch STOPS) OR a fresh filename OR cache-proof heredoc-paste for small fixes.
2. **`git checkout -- <file>` is a FULL DISCARD** of uncommitted work on that file — it destroyed the
   extended proof (recovered only because the edit lived in a re-runnable patch, §5). To undo PART of a
   file's changes: FORWARD-EDIT, never checkout-to-HEAD.
3. **`$WT` does not persist across shell sessions** — re-`export WT` every session; READ the
   `git rev-parse --show-toplevel` location guard output before trusting a block (a wrong-repo eslint
   HUNG this session). macOS has no `timeout`/`gtimeout` — keep eslint FILE-SCOPED (bulk `eslint .`
   triggers the §10 projectService hang with no timeout escape).

## F. Resume pointer
Work worktree `sovereignagents-seam-2`, branch `feat/seam-2-brand-token-data` @ `79b67568` (adapter
LANDED + rebased + 4 gates green, LOCAL — awaits Master force-with-lease push clearance, §B). Base:
font-inclusive origin/main (was `e459fdb8` at rebase; content-address live — it moves). BOOT first
(§0/§1), then content-address the branch state (did the push land? is the base still current or has
main moved again — a further move = another rebase at the next pause). THEN the import swaps (§C),
comic-slides-8 first. Gate: `SEAM-2-Scoped-Verify-Gate-Rev2.md`. Design: rev-d (M.1–M.8) + rev-f
(schema) + rev-i (AIPE scope) + rev-k (boundary ruling + gates-green). Blocks this session:
AS5-BOOT-01 … AS5-CHECKPOINT-STATE-58.

## G. Changelog
- **rev l — 2026-07-13:** HANDOVER at a clean phase boundary. Adapter LANDED as ONE atomic commit
  (`79b67568`, Master-ruled) + rebased onto the font-inclusive base (no conflict — font fix orthogonal
  to comic packages) + all four gates re-baselined GREEN. Push awaits Master force-with-lease clearance
  (§B). Hands the import-swap phase (14 files / 21 lines, comic-slides-8 first, each gated A/A2/B/C +
  bundle-completes, alias kept) to a fresh Claude. Clarified: "MAIN_FONT" is a milestone label not a
  code symbol; the rebase gate is "font fix on main." Operator checkpoint (Quackster PNG) + cross-stream
  (E.1 re-palette charter) named ahead. Delivery lessons carried (§E). Supersedes rev-k.
