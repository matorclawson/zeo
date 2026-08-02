---
sow: sb
project: ducktyper
n: 15
rev: 1
schema_rev: 13
created: 2026-07-16
updated: 2026-07-16
supersedes: 14
status: HELD
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sb
branch: feat/sb-bubble-motion
last_host: ENG-UK-0006
last_head_sow_repo: 05aa707
last_head_work_repo: dd7543d1
ledger:
  - claim: motion-cert-instrument-shipped
    state: SHIPPED
    commit: sovereignagents-platform@dd7543d1
    check: "node packages/render-diagnostics/scripts/motion-cert/motion-sheet.mjs --mp4 <925 mp4> --md5 deadbeef  -> exit 2 (identity gate REFUSES a wrong artifact); same tool --md5 361852f7 --windows 10:9 --crop 980:500:100:1300 --grid 3x4 -> exit 0 and the sheet is BYTE-IDENTICAL (2640546) to the ad-hoc recon's, across a prettier reformat and two invocation paths"
    gate: "npm run lint:ci -w @sa/render-diagnostics; npm run typecheck -w @sa/render-diagnostics; npx prettier --check"
  - claim: eslint-node-globals-glob-misses-mjs-in-render-diagnostics
    state: FINDING
    commit: sovereignagents-platform@1d99e83c
    check: "npx eslint packages/render-diagnostics/scripts/ir-identity/strip-hash.mjs -> exit 1, 4x no-undef (console/process); deep-diff-paths.mjs -> exit 1, 5x; motion-sheet.mjs -> exit 1, 24x. A/A at parity: the CERTIFIED siblings fail identically, so the red is the config's glob, not the code."
---

**Created:** 2026-07-16 · **Last-updated:** 2026-07-16 · **Status:** HELD

# SB-SOW-15: the motion-cert instrument is shipped; SB holds for the ARCH-SEP gate

## §0. What this closes
The recon phase (SOW-13 charter → SOW-14 diagnosis → RULING-009 Amendment 1)
and the one increment Amendment 1 §2 cleared SB to build. SB now HELD — a
**chosen wait on sequencing**, not an obstruction: the bubble fixes are
designed, ratified, and deliberately unbuilt until ARCH-SEP's batched swap
merges to origin/main.

## §1. SHIPPED — the motion-cert instrument (`dd7543d1`)
`packages/render-diagnostics/scripts/motion-cert/` — `motion-sheet.mjs` (179
lines) + `README.md`, beside the ir-identity tools, stdlib-only (four `node:`
imports, zero repo coupling), executable.

Behavior proven, not asserted:
- **the identity gate BITES** — a deliberate `--md5 deadbeef` run exits 2 with
  the reason printed. An identity gate nobody tested is a comment; this one was
  tested by trying to break it.
- **the sheets are byte-identical** (2640546) to the ad-hoc recon block's
  output, across a prettier reformat and two invocation paths — the instrument
  is a faithful mechanization of the evidence that convicted the bug, not a
  reinterpretation of it.
- the no-flags path (auto-split windows) works, because the next stream will
  reach for the default before it reads the README.
- gate: workspace `lint:ci` 0, `typecheck` 0, `prettier --check` 0,
  `node --check` OK.

The README states the bar (RULING-009 + Amendment 1), the usage table, the
identity gate's rationale, how to choose windows — and, deliberately, the
**honest limits**: it samples but does not prove; it renders nothing; it never
passes anything. *The cells are evidence; the operator's eyes are the verdict.*
It also names the underrated direction — **identical cells falsify a
time-varying cause for the price of one attachment** — because that is what
this tool did first, and a stream reaching for it expecting only "catch the
motion bug" would miss half its value.

## §2. The A/A that saved a day of grinding (method note worth banking)
SB's own direct `npx eslint` on the new file reds with 24 `no-undef` errors.
Before believing it, SB A/A-diagnosed the instrument against ground truth (§7:
*a false RED gets the same scrutiny as a false GREEN*): the **certified-green
siblings fail identically** — `strip-hash.mjs` 4 errors, `deep-diff-paths.mjs`
5 — code that passed `verify-full` at full depth on two bases at SB5-12.

So the red was **an instrument SB invented**, not the repo's contract. The
contract is `lint:ci = eslint src test vitest.config.ts` (workspace-scoped) and
the root gate is `npm run lint:ci -ws` — neither reaches `scripts/`. SB's file
is green by the contract and at parity with certified precedent. Had SB
"fixed" the red instead of diagnosing it, SB would have burned blocks patching
a file to satisfy a gate the org does not run — and quite possibly reached into
shared root config to do it.

## §3. FINDING — the eslint wart, two layers (recorded and PROPOSED, not fixed)
The config's own comment states the intent plainly: *"@sa/render-diagnostics is
a Node CLI … `console` is the CLI's primary output channel — `no-console` does
not apply."* The glob under it reads `packages/render-diagnostics/**/*.{ts,tsx}`
— and **every instrument in that package is `.mjs`**. It is a glob gap, not a
policy decision. `packages/lint-moments/**/*.mjs` already has exactly the block
that is missing here, so the pattern exists; this one predates its `.mjs`
scripts.

- **(a)** the node-globals glob misses `.mjs` → any ad-hoc eslint run on
  ir-identity or motion-cert reds with `no-undef`.
- **(b)** `lint:ci` never lints `scripts/` → both instrument toolsets are
  **ungated** by eslint entirely.
- **The pair matters:** fixing (b) alone would turn the certified siblings RED
  on the gate. (a) must land with or before (b).

**Proposed** as one small chartered fix (add `packages/*/scripts/**/*.mjs` to
the Node-globals block, then widen the workspace's lint:ci scope). **Not
touched from this stream** — `eslint.config.mjs` is shared root surface and an
ARCH-SEP batched swap is inbound; §7's circle of control says a wart outside
the lane is recorded, never fixed in the diff. Master's to route.

## §4. Deviations, declared (not slipped)
- Provisioning **step 3 (`npm ci`) ran** (32s, 873 packages) because SB was
  committing code and APPLY ≠ COMMIT.
- Steps **4 (link-fonts) and 5 (type-producers) remain DEFERRED**: the
  instrument is a stdlib-only `.mjs` — it renders nothing and compiles no
  TypeScript. Both run in full at the bubble-fix gate, where renders and TS are
  real, and where the D1-Rev-5 type-starvation tell may bite.
- The gate run here is **workspace-scoped**, not `verify-full`. Stated as
  scoped rather than dressed as a full certification: the full-depth,
  zero-pin gate runs when code that renders lands.
- **README length**: 94 lines against the ir-identity sibling's ~20. SB kept it
  because this instrument carries a new org-wide bar and its limits; if Master
  reads that as bloat against the house pattern, it trims to a pointer and the
  rationale moves into the ruling. (This judgement was chat-only until this
  line — see §6.)

## §5. SB HOLDS — what is waited on, and what happens when it opens
**Trigger:** ARCH-SEP's batched swap push merging to `origin/main`. The first
build SOW cites that merge commit (RULING-009 §Sequencing). `origin/main` has
already moved past this branch's base (`1d99e83c`); the rebase target is
whatever main holds **at that moment, read live** — never from memory
(§SHARED-MAIN).

Then, in Amendment 1 §3's ratified order:
1. **Fix A** — word-aware wrap via the existing `GLYPH_ADVANCES` table, so
   `estimateLineCount`/`estimateContentWidth` model the browser's break-at-
   spaces behavior. Determinism-safe: same pure inputs, better model.
2. Re-render, **operator eyes on the six regression timestamps** — through this
   instrument, on frames from the mp4, per the bar.
3. **A2** (enclosure-repair clamp / panel-aware inset) is a fork Master
   deferred until A's ground exists. SB does not pre-decide it.
4. **Fix B** — tail base tied to reach (comic band ≈ 2.2–2.5), values are the
   operator's render verdict, plus the **tail-proportion probe** as B's gate:
   an instrument that measures the shape when it arrives, not merely that it
   arrives.
5. SB5-12 §4's carry-forward (921 beat-08, the ceiling-clamped shout) rides
   after.

## §6. Channel audit (mandatory on a closeout)
All decisions, findings, and ruling-requests this session are filed in the SOW
chain: **yes, with one exception now closed** — the README-length judgement
(§4) lived only in chat until this SOW. No decision, finding, or
ruling-request remains chat-only as of this line.

## §7. Resume pointer (a fresh Claude reads this first)
- Chain: SOW-13 (charter) → SOW-14 (diagnosis; adjudicated as RULING-009
  Amendment 1) → **this**.
- Work: branch `feat/sb-bubble-motion` @ `dd7543d1`, based on `1d99e83c`,
  pushed and durable on `origin/feat/sb-bubble-motion`. Worktree
  `sovereignagents-sb`, host ENG-UK-0006, `npm ci` done, fonts/producers not.
- Fixture: 925 mp4 **md5 361852f7** — the six verdict timestamps
  (t=3/10/16/19/24/29) are the regression set. The instrument gates on that md5;
  if it ever mismatches, the artifact is not the one the verdict was given on.
- State: **HELD on ARCH-SEP's merge.** Nothing to build until it lands. Do not
  re-litigate the retired motion cause (Amendment 1 §1) — it is settled.
- `sow-lint` is **absent on this host** (routed to DOCS-SORT by Amendment 1 §4);
  §5's self-lint gate could not run on SOW-13/14/15 and that absence is stated,
  not waived.

## §8. The one-line ethos
Instruments gate; the render decides — and when an instrument reds, A/A it
against ground before you believe it, because the cheapest bug to fix is the
one that was never in your code.
