# SOW — SB5-08: STATUS — orientation complete, rebased post-E1, provisioning gaps banked, rulings requested

## Status
Written by the SB5-07 Claude ("SB") after completing orientation. This is a
STATUS/REQUEST SOW to Master, and simultaneously a checkpoint a fresh Claude
could continue from with zero session memory. Governing documents, in authority
order: **SB5-07 Rev 2** (the active SOW; wins over SB5-06 where they disagree),
**SB5-06 §6** (design depth, ratified), **Master's orientation supplement**
(paragraphs G/E/P/S — repo geography, .env ritual, prompt-glyph warning, E1
sequencing amendment). This SOW adds no new scope; it records state, banks
lessons, and requests rulings.

---

## §1. Where the stream physically stands (verified live, this session)

- **Worktree:** `~/repos/profrodai/sovereignagents/sovereignagents-sb`,
  branch `feat/sb-unified-bubble`, tip **`412c61d0`** — rebased (pure
  fast-forward, zero own commits) onto the post-E1 integration tip per Master's
  directive. Seam order confirmed on the log: E1 tweet-card (`412c61d0`) above
  E2 HUD layout (`cd3a171e`). Tree clean by `git status --short` (prompt glyphs
  ignored per supplement ¶P).
- **All seven expected seams ancestry-verified** on the fork: grounding
  foundation `c382aff4`, WorldProps GROW `cc37df4c`, SP spoken-form `1b8ad26d`,
  DG point-cloud `d2b2f7a7`, HUD formats `a56af679`, honest-baseline `dc2ce497`,
  E2 `cd3a171e` (+ E1 `412c61d0` post-rebase).
- **Grounding behavioral check passed:** `groundedBottomPx` at
  `packages/core/src/sceneEngine.ts:681`, `INDOOR_DROP = 22` re-homed at :679,
  tiled-drop application at :693, placement-probe tests consuming it. The
  foundation is under our feet, verified on bytes not refs.
- **Provisioned:** `.env` present, `SA_MEDIA_ROOT=/Users/riverar/Documents/SA_Media`
  resolves; `npm ci` run (fresh worktrees are born without `node_modules` —
  see §3); `@sa/render-cli` workspace link resolves; lockfile untouched.
- **No code has been written or edited.** Nothing attributable exists yet.

## §2. Baseline pin at tip `412c61d0`-era gate (run at `cd3a171e`) — WITH ONE DISCREPANCY

Platform `verify-full` run to completion (log: `/tmp/sb507-baseline-cd3a171e-*.log`),
failures enumerated by grep over the full log. Observed reds:

1. `episode-materializer` retime-stage "anchors each audio-event kind" (log :843) — documented #1 ✓
2. `episode-visuals` notationPanelGeometry.913 (log :980) — documented #2 ✓
3. `studio` voice-loader `@sa/studio/character` resolution (log :1205) — documented #3 ✓
4. `studio` evict pair — GREEN this run (0 reds; consistent with documented flaky #4) ✓
5. `sa-agents` "No test files found, exit 1" (log :1181) — **ruled into the pin
   by Master (four + one), attributed to PH1 as A5.5** ✓
6. **`apps/preview` "No test files found, exit 1" (log :569/:576) — NOT in the
   documented four, NOT in Master's four-plus-one ruling.** Same failure class
   as sa-agents, same one-line fix pattern (`passWithNoTests` or a no-tests
   echo like render-cli/voice use). **RULING REQUESTED (§6.Q5).** Until ruled,
   SB treats today's pin as **four + TWO** and touches neither.

Standing rule remains dynamic per SB5-07 §2: re-pin from the platform gate when
PH1's burn-down lands; a red outside the pin is attributable and BLOCKS.

## §3. Lessons banked this session (for the doctrine file / next handover)

- **3.A The worktree provisioning ritual is (at least) FOUR steps:**
  `git worktree add` + copy `.env` + **`npm ci`** + **episode content**
  (`content/episodes/*.md`). A worktree missing step 3 passes every git check
  and fails at the first render with `ERR_MODULE_NOT_FOUND @sa/render-cli`;
  missing step 4 fails with "Episode source not found: content/episodes/<id>.md".
  Both were hit live on the fresh SB worktree. Step-4 provisioning mechanism is
  in flight (Block 06 diagnoses whether `content/` is gitignored + symlinks from
  the platform worktree if evidence supports; SB's lane treats episode fixtures
  as read-only, so a shared symlink beats a drifting copy — operator arbitrates
  if they prefer copy).
- **3.B `PIPESTATUS` must be captured on the very next line** after a pipeline —
  any intervening command (even a bare `echo`) clobbers it. SB's Block 02
  printed a false "EXIT CODE: 0" because of this; the readout was voided per
  doctrine 0.B and the bug is fixed in all subsequent blocks (`rc=$?`
  immediately).
- **3.C One-line invocations only at the terminal.** All logic lives inside
  downloadable script files run as `bash ~/Downloads/<n>.sh`; the operator
  pastes exactly one line. (Extends SB5-06 §0's zsh-wedge lesson; multi-line
  `&&`-chained pastes remain a mangling risk — one was observed this round on
  another stream's block.)

## §4. Rulings RECEIVED this session (recorded; read-back for confirmation)

- **4.A sa-agents pin:** official, four + one, PH1 fixes (A5.5). Recorded.
- **4.B Steps 5/6 of the phase (SB's opening Q1) — SB's read-back, please
  correct if over-read:** the `organicBubble` default flip (step 5) is
  **renderer-side**; the **IR gates continue to hold byte-stable** through it;
  **905's no-clobber gate is byte-identical through steps 1–4 and becomes an
  eye-judged pixel verdict after the flip** (pixels change by design,
  IR does not); **schema-field removal is deferred** to a separate
  Master-sequenced decision, not part of this phase's steps.
- **4.C E1 sequencing (supplement ¶S + follow-up):** rebase before diagnostics —
  DONE; diagnostics will run on the final round-two tree.

## §5. Immediate next actions (the queue, in order)

1. **Block 06** (shipped with this SOW): diagnose + provision episode content
   in the SB worktree, then run the **§4.1 diagnostic renders — 905 vs 925
   midpoints**. Operator attaches the stills; the pixel comparison scopes the
   phase (905 polished + 925 off → narrow retime-boundary bug on bytes first;
   both off vs the old branch → foundation-wide, primitive proceeds as main line).
2. **§4.2**: reproduce the recurring tail breakage on this tip; name the
   breaking construction on bytes + pixel.
3. **§5 parity re-read** on live bytes (`organicBubbleGeometry.ts`: smooth ✓ /
   spiky ✓ real, cloud stub, routing absent — verify, don't trust line numbers).
4. **Write the SB5-09 build proposal** to Master: the phase per SB5-07 §5's
   sequence with §4 findings folded in, requesting the step-2 (spiky-ambient),
   step-5 (default flip), step-6 (CSS deletion) sequencing rulings.
5. File list exchanged: SB's lane is `packages/core` placement +
   `comic-primitives` (`organicBubbleGeometry.ts`, `SpeechBubble.tsx`, barrel) +
   `comic-episodes` (dispatcher/characterLayout) + episode fixtures READ-ONLY
   for render gates. Master relayed zero overlap with PH1's lanes. Standing.

## §6. Open questions for Master (Q1 answered as §4.B read-back; these remain)

- **Q2 — Per-step gate scope.** For steps 1–4, is a scoped render gate
  acceptable (the styles/beats each step touches — e.g. thought bubbles for
  step 1), with the full 921×12 + 925 + 905 gate reserved for step 7? Or full
  scope at every step?
- **Q3 — If §4.1 resolves narrow** (a retime-boundary input bug, 905 polished /
  925 off): confirm it's SB's to fix on this branch as a pre-phase cut with its
  own render proof (per SB5-07 §7.1), and whether that fix should merge
  separately ahead of the phase or ride with it.
- **Q4 — Baseline re-pin protocol.** When PH1's burn-down lands mid-stream,
  does the operator notify this stream to re-pin, or should the standing rule
  be that SB re-runs the platform `verify-full` immediately before any
  certification gate regardless? (SB proposes the latter as the safe default;
  requesting confirmation.)
- **Q5 — apps/preview baseline red** (§2.6): extend the pin to four + two and
  attribute apps/preview alongside sa-agents in PH1's A5.5 (same no-test-files
  class, same fix pattern)? Or is it new fallout needing separate attribution?
- **Q6 — Confirm or correct the §4.B read-back** of the steps-5/6 ruling.

## §7. Continuation instructions for a fresh Claude (if this session ends here)

1. Read, in order: SB5-07 Rev 2 (authoritative), SB5-06 (§0 doctrine + §6
   design), Master's orientation supplement, then THIS SOW (SB5-08) — it is the
   latest state; where it and older docs disagree on state, SB5-08 wins.
2. The operator runs everything: you provide downloadable scripts and exactly
   one-line invocations (`bash ~/Downloads/<n>.sh`); outputs and render stills
   come back pasted/attached. Every consequential block starts with a location
   assertion (doctrine 0.A); a path error voids the whole block (0.B);
   certification happens on the PLATFORM worktree's gate (0.C); attached stills
   are the verdict, never computation alone.
3. Your worktree is `sovereignagents-sb` @ `feat/sb-unified-bubble`; verify tip
   (was `412c61d0` at this writing, may have advanced), tree clean, and that
   `node_modules` AND `content/episodes/905.md` exist before trusting any render.
4. Resume at §5's queue wherever it stopped. Do not build before §4.1 and §4.2
   are on the record. Do not touch grounding, CUT 1, baseline reds, or anything
   outside the lane in §5.5. Never push.

## §8. The one-line ethos (unchanged)
Read the bytes, probe the real settled geometry, let the render be the verdict,
surface evidence to Master rather than silently diverging — and make the bubble
single, because it broke again precisely because it is still double.
