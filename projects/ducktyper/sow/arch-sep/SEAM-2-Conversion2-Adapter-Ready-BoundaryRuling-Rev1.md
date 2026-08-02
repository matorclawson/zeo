---
sow: arch-sep
project: ducktyper
rev: k
n: 35                            # legacy-named chain (grandfathered under per-project arming, Master ruled rev-j §F); positional increment.
schema_rev: 12
created: 2026-07-13
updated: 2026-07-13
supersedes: j                    # rev-j banked recon + the two opens; Master ruled both. This banks the adapter built on that decided state, all gates green, and escalates the ONE remaining fork: the commit boundary.
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-seam-2
branch: feat/seam-2-brand-token-data
last_host: riverar
last_head_sow_repo: 6abfa4e                                   # sows HEAD at authoring (re-verify at file-time from a clean cd — read in a wrong-repo session, flagged)
last_head_work_repo: sovereignagents-platform@e860e2d7        # base the uncommitted adapter work sits on (verified AS5-RELOCATE-VERIFY-47)
issue_first: true
ledger:
  - claim: adapter-extended-general-surface-plus-9th-comic-ref
    state: FINDING
    commit: sovereignagents-platform@e860e2d7
    check: "tsc --noEmit -p comic-primitives → rc0, 0 errors (AS5-TSC-19, re-confirmed whole-package AS5-CHECKPOINT-45 [4]); adapter has buildBrandColors/buildBrandFonts/buildPillarAccents/buildSlideTypeAccents + buildComicColors 9/9 (bubbleText); foregroundDim resolves via colorOf (bare palette key), 0 dimOf (AS5-RELOCATE-VERIFY-47)"
  - claim: behavioral-proof-green-SA-9of9-plus-general-plus-foregroundDim-canon
    state: FINDING
    commit: sovereignagents-platform@e860e2d7
    check: "npx tsx descriptor.proof.ts → PROOF GREEN: SA 9/9 comic refs (incl bubbleText), captionBg cardCream pinned, foregroundDim = hsl(30 8% 55%) (canon, 65→55 pinned delta), SA fonts + maps resolve, AIPE fail-closes 'no comic surface' (AS5-PROOF-RUN-29, re-confirmed post-recovery AS5-DUPFIX-V2-44)"
  - claim: resolve-matrix-A2-green-sole-static-comic-guard
    state: FINDING
    commit: sovereignagents-platform@e860e2d7
    check: "npx tsx resolve-matrix.proof.ts → RESOLVE-MATRIX GREEN: SA all-RESOLVE; AIPE fonts RESOLVE + comic/general/maps fail-close(correct); an undeclared-gap throw (slice present, ref unresolvable — the conv#1 latent class) would FAIL (AS5-A2-RUN-32)"
  - claim: part-B-lint-clean-all-three-files-scoped
    state: FINDING
    commit: sovereignagents-platform@e860e2d7
    check: "npx eslint <each file> --max-warnings=0 --no-cache → rc0 for adapter (AS5-ESLINT-ADAPTER-37), proof (AS5-DUPFIX-V2-44 [5], after sonarjs/no-duplicate-string fix), matrix (AS5-CHECKPOINT-45 [1]). File-scoped, NOT bulk 'eslint .' (which hangs — §10 projectService condition, see §D)"
---

# SEAM-2 — Conversion #2, rev k · adapter built + all gates green · ONE fork escalated: commit boundary

> Master ruled rev-j's two opens (E.1 fonts → re-palette charter; E.2 foregroundDim → mine to ground).
> Both absorbed. The general adapter + resolve-matrix + extended proof are BUILT on the decided state
> and ALL PRE-COMMIT GATES ARE GREEN (Part A tsc, A2 resolve-matrix, B lint, behavioral proof). The
> work is uncommitted, staged-ready. ONE fork remains before the first code landing, and it is
> structure (Master's lane): the commit boundary. This SOW escalates it and banks the green state so a
> resuming Claude commits the moment Master rules.

## A. RULING-REQUESTED — the adapter commit boundary
Three files are gate-green and staged-ready: the extended adapter (`src/brand/descriptor.ts`), the
extended behavioral proof (`descriptor.proof.ts`), and the new Part-A2 resolve-matrix
(`resolve-matrix.proof.ts`). **How should they land?**
- **Option 1 (my lean): ONE atomic commit** — adapter + both proof harnesses together. Reasoning: the
  proofs are the adapter's GATES, not separable artifacts. The resolve-matrix IS Part A2 of the
  commit's own gate (rev-j Finding D: the sole static comic guard); the behavioral proof IS the Part-A
  behavioral verdict. A `src/` adapter landing WITHOUT its proof+matrix is an ungated landing — the
  exact "green compile, no behavioral check" gap the SEAM failure taught. Binding the contract to its
  guards in one commit keeps the gate inseparable from the code.
- **Option 2: split** — adapter as one commit, test harnesses as a second. If Master prefers `src/`
  and test artifacts in distinct commits for a cleaner blame/revert boundary.
**Neither Part C nor D-proxy applies to this commit** regardless of option: no consumer imports are
swapped here (the 21 import swaps are the SUBSEQUENT per-package commits, comic-slides 8 →
comic-primitives 13, each gated Parts A/A2/B/C + bundle-completes). This commit is "the contract + its
guards, proven, no consumer touched." The ledger render-claim form for it:
`check: "tsc + resolve-matrix GREEN + proof GREEN (SA 9/9 + general + foregroundDim canon); PIXEL VERDICT + bundle-completes DEFERRED — no consumer swapped this commit"`.
Alias untouched (no config change this commit). Flat commit message. **Held for Master's boundary ruling.**

## B. Master's two rev-j rulings — absorbed
- **E.1 fonts → AIPE re-palette charter (Option b).** `buildBrandFonts` ships in the adapter (the route
  is mine; resolves `d.fonts` for both brands) and reads AIPE's EXISTING (dummy) font value. Press Start
  2P is brand-global (~25+ sites), = re-palette scope, deferred to that charter. Honest consequence
  banked: AIPE comics render COLOR-distinct now, FONT-distinct when the re-palette charter lands. Not
  silent, not grabbed. (Proof confirms SA fonts.display resolves; AIPE fonts RESOLVE in the matrix.)
- **E.2 foregroundDim → grounded (mine, done).** See §C — grounding overturned my assumption and caught
  a byte-wrong value the proof then verified.

## C. FINDING — the proof caught a byte-wrong derivation (presence vs behavior, in action)
E.2 grounding (AS5-DIM-RECON-16) overturned my working assumption. I had drafted `foregroundDim` as a
DERIVATION of `foreground` (`dimOf`, foreground @ 55% alpha → `hsl(30 10% 15% / 0.55)`). The bytes say
otherwise: `foregroundDim` is a BARE PALETTE KEY in the SA descriptor (`foregroundDim: "30 8% 55%"`),
resolving to `hsl(30 8% 55%)`. The barrel `colors.ts` carried a 65% DRIFT value; the descriptor pins
canon 55% with an explicit `"drift was 65% - NOT carried"` comment. So:
- The adapter resolves `foregroundDim` via `colorOf` (no derivation); `dimOf` removed.
- Post-conversion is a PINNED 65→55 expected-delta (like captionBg golden→cream), recorded for the
  comic-cluster D-verdict so the render diff EXPECTS it, not flags it as regression.
- **The mechanism worth banking:** tsc PASSED the `dimOf` version (type-valid); the BEHAVIORAL proof
  caught the wrong value (`hsl(30 10% 15% / 0.55)` ≠ expected `hsl(30 8% 55%)`). Presence (tsc green)
  ≠ behavior (proof green). This is exactly why the gate carries both — and why grounding a derivation
  before writing it (vs guessing a formula the D-proxy would catch a cycle later) is the discipline.

## D. FINDING (§2 delivery-lessons candidates — possibly governance-worthy) — a rough session, banked
This adapter took an incident-heavy path. Three delivery-mechanic failures, each with a mitigation now
proven, offered up for the §2 delivery-lessons canon:
1. **Stale downloads recur.** A corrected patch file, re-presented under the SAME filename, kept
   downloading STALE (browser cache serving the old file). Cost several cycles. MITIGATIONS PROVEN: (a)
   a **fingerprint gate** — the deliverable's sha printed by the author, checked on-disk BEFORE running
   (`shasum -a256 $DL; expected <sha>`); a mismatch STOPS. (b) A **cache-proof heredoc-paste** for small
   fixes — the file content created from the operator's shell (quoted `<< 'EOF'`), no download. New
   FILENAMES download fresh; re-used filenames go stale — prefer a fresh name or the fingerprint gate.
2. **`git checkout -- <file>` is destructive to uncommitted work.** Reverting a file to undo PART of its
   changes destroyed ALL my uncommitted edits on it (the extended proof), not just the bad edit. RECOVERY
   was clean ONLY because the edits lived in a re-runnable patch (append-only-patch discipline, §5, paying
   off through my own error). LESSON: to undo part of a file's changes, FORWARD-EDIT; never checkout-to-
   HEAD a file carrying unstaged work you need.
3. **Wrong-repo blocks + `$WT` non-persistence.** `$WT` does NOT survive across shell sessions; a block
   ran eslint in the wrong repo (`sow-lint`) and HUNG. The `git rev-parse --show-toplevel` location guard
   PRINTED the wrong repo — but only works if READ. LESSON: re-`export WT` every session; READ the
   location-assertion output before trusting downstream. (Also: macOS has no `timeout`/`gtimeout` by
   default — long commands can't be guarded that way; keep eslint FILE-SCOPED, never bulk `eslint .`
   which triggers the §10 projectService hang.)

## E. Confirmed state (all verified this session, from the CORRECT worktree)
- Adapter: 177 lines, extended + correct (0 dimOf, foregroundDim via colorOf), tsc-clean.
- Proof: 95 lines, PROOF GREEN (restored after the §D.2 revert, behaviorally re-confirmed).
- Matrix: 153 lines, RESOLVE-MATRIX GREEN.
- All uncommitted on `e860e2d7` (base verified); rebase still HELD (MAIN_FONT not on origin/main, rev-j §A).
- Nothing foreign staged; the three files are the only comic-primitives changes.

## F. Resume pointer
Work worktree `sovereignagents-seam-2` @ `e860e2d7` (uncommitted: adapter + proof + matrix, all green).
IMMEDIATE next action on Master's boundary ruling: stage per the ruling (one commit or split), flat
message, gated by A/A2/B/proof, ledger render-claim states bundle/pixel DEFERRED. THEN the 21 import
swaps (comic-slides 8 → comic-primitives 13), each atomic + Parts A/A2/B/C + bundle-completes D-proxy,
alias KEPT. AIPE comic-cluster fills (charter step 3) need the Quackster palette PNG — NOT on disk
(AS5-RECON-06 [3]); operator checkpoint when that step is reached. Comic-cluster pixel D-verdict behind
the E.7 comic-episodes retrofit.
Gate: `SEAM-2-Scoped-Verify-Gate-Rev2.md`. Design: rev-d (M.1–M.8) + rev-f (schema) + rev-i (AIPE scope).
Blocks this session: AS5-BOOT-01 … AS5-RELOCATE-VERIFY-47 (incident-heavy; see §D).

## G. Changelog
- **rev k — 2026-07-13:** Adapter (general surface + fonts accessor + accent maps + 9th comic ref)
  BUILT on the rev-i decided state; resolve-matrix (Part A2, sole static comic guard) + extended proof
  authored. ALL pre-commit gates GREEN (A tsc / A2 matrix / B lint / behavioral proof). Master's rev-j
  rulings absorbed (E.1 fonts → re-palette charter; E.2 foregroundDim grounded — proof caught a
  byte-wrong derivation, §C). RULING-REQUESTED: the adapter commit boundary (one commit vs split; my
  lean one commit — proofs are the adapter's gates). Delivery-lessons banked (§D): stale-download
  fingerprint gate + heredoc-paste, git-checkout destructive-revert, wrong-repo/$WT non-persistence —
  offered for the §2 canon. Supersedes rev-j.
