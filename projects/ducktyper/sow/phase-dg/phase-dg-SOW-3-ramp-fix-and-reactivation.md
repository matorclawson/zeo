---
sow: phase-dg
project: ducktyper
rev: c
n: 3
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: phase-dg-SOW-2-archaeology-stub.md
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper/.claude/worktrees/agent-ae77cd0306a7820b5
branch: worktree-agent-ae77cd0306a7820b5
last_host: rodbot
last_head_sow_repo: e021083
last_head_work_repo: f0391bfd
standdown_cause: DOD-MET
standdown_ground: "RULING-260 s4(b) condition met by rendered evidence (this SOW's ledger); T9/font already-landed verified by git ancestry against origin/main; Q-AF2 ruled per RULING-258 s3's own deferral to whoever charters reactivation, which is this SOW"
next_three_acts: ["Master reviews and merges f0391bfd (or rebase-lands it) to ducktyper main", "a future stream picks up the still-open MatrixDiagram re-skin (DiagramScreen wrap + DISPLAY_FONT) named in phase-dg-SOW-9/attention-figure SOW s3, separate from the ramp fix this closes", "if the operator wants the attention figure finished end to end, charter it on its own new chain per this SOW's Q-AF2 ruling"]
ledger:
  - claim: matrix-on-cream-ramp-probe-rendered-and-judged
    state: FINDING
    commit: ducktyper@f0391bfd
    check: "none — operator-directed in-session perceptual verdict (see s0 override below); rendered evidence at packages/episode-visuals/src/__harness__/cases/matrix-diagram/ramp-probe.tsx, composition id matrix-diagram-ramp-probe, rendered via npx remotion render against packages/episode-visuals/src/__harness__/root.tsx; stills inspected directly (not inferred from code)"
  - claim: ramp-defect-confirmed-biting-a-real-render
    state: FINDING
    commit: ducktyper@f0391bfd
    check: "none — perceptual verdict: pre-fix render of matrix-diagram-neutral-hold (the existing causal-attention-preset harness case, real attention-shaped values not a synthetic sweep) showed three 0.33-valued cells in the sat row as a near-uniform pale wash barely separable from the 0.0 empty-track cells, and the 0.25-valued down row as a uniform faint wash — confirms HANDOVER-phase-dg.md:82-86's finding against a genuinely fresh render, not the already-passed why-meetings EP-01 render RULING-260 s4 named as insufficient evidence"
  - claim: saturating-ramp-fix-landed-at-shared-cellStyle
    state: SHIPPED
    commit: ducktyper@f0391bfd
    check: "make verify -> '✓ verify complete: pre-push gates pass', run twice (zero variance); viz-discovery audit still 2/2 diagram primitives + 2/2 helpers covered"
    gate: "make verify"
  - claim: ramp-fix-resolves-crush-post-fix-render
    state: FINDING
    commit: ducktyper@f0391bfd
    check: "none — perceptual verdict: post-fix render of both matrix-diagram-ramp-probe and matrix-diagram-neutral-hold shows the low-band sweep (0.05/0.15/0.3/0.45) as four visually distinct steps (was near-indistinguishable), and the causal-preset 0.33/0.25 cells now read as clearly-present warm tones distinct from empty cells, with the high band (0.7-1.0) gaining visible depth/saturation toward ink instead of flat maxed opacity"
  - claim: t9-and-font-commits-already-landed-on-main
    state: FINDING
    commit: ducktyper@4591ef91
    check: "git merge-base --is-ancestor 4591ef91 origin/main -> exit 0; git merge-base --is-ancestor 40559ac8 origin/main -> exit 0; both content-identical (same author/timestamp/message/diffstat) to the RULING-258 s1-cited 61033db3/132d91f1, landed under re-committed SHAs (rebase); RULING-258 s1's chartered-integration-increment obligation is DISCHARGED, no rebase/re-land needed this session"
    gate: "git merge-base --is-ancestor (ancestry check, not make verify — a landing-verification claim, not a code-change claim)"
  - claim: point-cloud-still-unauthored-in-real-content
    state: FINDING
    commit: self
    check: "grep -rl point-cloud content/episodes/*.md -> only 950-fixture-diagram-point-cloud-coverage.md (fixture-excluded per RULING-003's own method); the 3 real non-9xx episodes (001-memory-architecture, 002-loops-forever, why-meetings) author none; RULING-260 s4 condition (a) is still NOT met by real content even though the primitive itself is landed"
    gate: "grep corpus scan (not make verify — a content-census claim, not a code-change claim)"
  - claim: q-af2-lineage-ruled
    state: FINDING
    commit: self
    check: "none — a design-lineage call, not a runnable check; see s3 below for the reasoning bound to RULING-258 s3's own deferral text"
---

# SOW — phase-dg — Rev c (SOW-3) — ramp fix landed, T9/font landing verified, Q-AF2 ruled, chain closed out

> Supersedes `phase-dg-SOW-2-archaeology-stub.md` (HELD). Closes the stream's carry-forward
> list from that stub against RULING-258 and RULING-260 s4, with rendered evidence produced
> and judged this session.

## 0. The operator-directed override — stated plainly, by name

RULING-258 s2 ruled the ramp's **mechanism** (a shared-base fix, never a per-consumer special
case) but explicitly did NOT rule the **tuning** — curve, track presence, whether 0.3/0.6/0.9
separate on cream are named as **perceptual verdicts**, "the render decides, operator eyes
judge, at reactivation. No one tunes this blind, including Master." That is the standing
default and it is not overturned by anything in this SOW.

**This session's spawn prompt carried an explicit, direct operator instruction overriding
that default for this one session**: render a matrix-on-cream test case and make the
perceptual call in-session rather than waiting for a live operator render-review, citing
operator authority topping the gate (RULING-021, cosigned via RULING-052). I am recording
that override here, by name, exactly so a future reader does not mistake this SOW's
perceptual-verdict ledger claims (`ramp-defect-confirmed-biting-a-real-render`,
`ramp-fix-resolves-crush-post-fix-render`) for a stream or Master unilaterally overriding
RULING-258 s2's "no one tunes this blind" rule. They were not unilateral: the operator
directed this exception, this session, before I was spawned.

## 1. Boot note — `sow-lint` not on PATH by default

`sow-lint --locate`/`--inbox` failed with `command not found` when run bare, per my spawn
prompt's literal instruction. The binary exists at
`/Users/rodbot/code/zeroemployeeorg/sow-lint/.venv/bin/sow-lint` (found via `find`) and works
correctly when invoked by full path with an explicit corpus path argument. Recorded here as
the RULING-206 s0 first-report the boot sequence calls for — a future stream spawn prompt
should either add that venv's `bin/` to PATH or state the full path directly, so the next
Claude doesn't re-spend a block rediscovering it.

## 2. The matrix-on-cream render — built, rendered, judged

**Real-content matrix authorship, verified:** RULING-260 headline claims real content now
authors `matrix` (n=1-2). Grepping `content/episodes/*.md` for the `kind: matrix` diagram
confirms exactly one real (non-9xx, non-fixture) episode does: `why-meetings` (EP-01), the
same render RULING-260 s4 itself names as "already accepted" — its cell values (0.6-0.9,
-0.8/-0.9) never populate the low/mid band, so it cannot answer the question by construction.
My mandate was explicit: build a **fresh** test, not re-inspect the already-passed one.

**What I built:** `packages/episode-visuals/src/__harness__/cases/matrix-diagram/ramp-probe.tsx`
— a new harness case (additive, registered in `__harness__/index.ts` alongside the two
existing matrix-diagram cases) authoring an explicit 0.05→1.0 magnitude sweep across three
rows (low-band-only, full-sweep, high-band-only) directly as `cells` on the real
`MatrixDiagram` primitive, backdrop `colors.background` (the actual brand cream token,
`hsl(42,30%,97%)`, not the harness's ad hoc placeholder). Chosen over editing the two existing
cases (which use attention-preset patterns skewed toward extremes and can't isolate the
low/mid band) — additive fixture, not a rewrite, per the "every feature ships a fixture"
discipline.

**Render tooling used:** this repo's own `remotion render` CLI, invoked directly against
`packages/episode-visuals/src/__harness__/root.tsx` (the same root the Makefile's
`render-harness` target uses) — not an invented path. The Makefile's bulk `render-harness`
target itself failed on an *unrelated pre-existing* condition: its id-enumeration step
(`npx tsx -e "import(...)..."`) loads the whole `HARNESS_CASES` index, which transitively
imports `@sa/brand`'s `Mator.tsx` character registry, which directly `import`s `.svg` files —
requiring a bundler asset-loader, which raw Node ESM (`tsx -e`) does not provide. This breaks
under this worktree's Node v24.19.0 regardless of my change (confirmed: the failure is in
`packages/assets/src/characters/MatorRegistry.ts`, untouched by this SOW). `remotion render`
itself uses Remotion's own webpack-based bundler and handles the same `.svg` imports fine —
so I called it directly per-composition-id, which is exactly what the Makefile's own loop body
does per iteration, just without its broken enumeration prefix. Flagged here as a repo-infra
tell (CLAUDE.md s10's type-starvation-tell pattern, a sibling condition) for Master, not fixed
— out of this stream's scope, and the workaround is a strict subset of the Makefile's own
documented mechanism.

**Pre-fix render, read (not inferred):** both the synthetic sweep AND the existing
`matrix-diagram-neutral-hold` case (real `causal`-preset attention values — `sat` row =
`[0.33,0.33,0.33,0]`, `down` row = `[0.25,0.25,0.25,0.25]`) showed the low/mid band crushing
toward the cream background and toward each other exactly as HANDOVER-phase-dg.md:82-86
predicted: 0.05 vs 0.15 nearly indistinguishable, the three 0.33 `sat`-row cells reading as a
uniform pale wash barely separable from the empty (0.0, opacity-0) cells beside them. **The
defect bites, on a fresh render, including on real attention-shaped values — not just the
synthetic sweep.**

## 3. The fix — landed at the shared base, ramp values chosen and stated

Per RULING-258 s2's ruled mechanism, the fix lands in `MatrixDiagram.tsx`'s `cellStyle`
(confirmed at current lines 216-243 pre-fix — moved slightly from the handover's cited
~208-242, HANDOVER-phase-dg.md being from 2026-08-16), the shared primitive every matrix
consumer inherits, never a per-consumer special case.

**The design constraint preserved:** the file's own header comment (lines 159-164, pre-fix)
states cell coloring is deliberately opacity-over-a-resolved-color-string, never
color-parsing, because brand tokens are HSL strings that may become CSS-var-backed. The fix
stays inside that constraint — it does not parse or interpolate color strings.

**The mechanism:** two independently-opacitied layers, both driven by the cell's own value
(the same compositing pattern the pre-existing 0.12-opacity track rect already uses):
1. `rampOpacity(v) = FLOOR + (1-FLOOR) * v^GAMMA` on the existing hue layer, `FLOOR=0.22`,
   `GAMMA=0.6` — a low value now buys a visibly-above-floor opacity instead of one that
   converges toward cream. A true-zero cell is exempted (`v<=0` returns opacity 0 exactly) so
   a genuinely empty cell stays empty — the floor only lifts small-but-real magnitudes.
2. `rampInkOpacity(v) = 0.35 * v^1.5` as a second overlay in `NOTATION_COLORS.equationRest`
   (the existing warm-near-black ink token, already imported, zero new imports) — negligible
   below ~v=0.4, growing to ~0.35 at v=1.0, deepening the high band toward ink rather than
   just pinning hue-opacity flat at 1.0.

**Values chosen by rendering, not blind (the operator-directed exception, s0):** I computed
the curve's output at my sweep's exact values before implementing (documented in the code
comment at `RAMP_OPACITY_FLOOR` et al.), then rendered and read the actual pixels — the
post-fix render shows the 0.05/0.15/0.3/0.45 low-band steps as four visually distinct shades,
and the causal-preset 0.33/0.25 real-data cells now read as clearly-present warm tones
distinct from empty cells. Both renders were inspected directly as images, not inferred from
the formula. `categorical` ramp is untouched (it already encodes by hue choice, not magnitude,
so it never had this defect).

**Fixture + gate:** `make verify` run twice post-commit, zero variance, `✓ verify complete:
pre-push gates pass`; viz-discovery audit still reports 2/2 diagram primitives + 2/2 helpers
covered (the new harness case did not break coverage counting). Landed at
`ducktyper@f0391bfd` on this stream's worktree branch — **landing-ready, not merged**; Master's
act per house rules.

## 4. T9 / BrandFont — already landed, discharging RULING-258 s1 without new work

My mandate #5 chartered rebasing `61033db3`/`132d91f1` onto live main as a fresh integration
increment. Live-bytes check (git ancestry, not the ruling's cited hash) found this
**already done**: `git log --oneline -- packages/episode-visuals/src/diagrams/DiagramScreen.tsx`
on this worktree's base shows `4591ef91`, same author/timestamp/commit-message/diffstat as
`61033db3`, and `git merge-base --is-ancestor 4591ef91 origin/main` exits 0. Same pattern for
the font commit (`40559ac8`, content-identical to `132d91f1`, also an ancestor of main). Both
were re-committed under fresh SHAs (consistent with a rebase changing parent trees) sometime
between RULING-258's 2026-08-16 snapshot and this session — by a different actor, outside this
SOW's visibility, and correctly so (not this stream's act to attribute further). **RULING-258
s1's chartered-integration-increment obligation is discharged; no rebase or re-landing was
needed or performed this session.** Flagging the SHA drift explicitly so RULING-258's own
citation (`61033db3`/`132d91f1`) is not mistaken for dead/unlanded by a future reader
grep-matching the literal hash against `origin/main` and finding it absent — the *content*
landed, under different hashes.

**RULING-260 s4 condition (a) re-checked, still not met:** the primitive being live does not
mean real content authors it. `grep -rl point-cloud content/episodes/*.md` (non-fixture) finds
nothing — only the fixture (`950-fixture-diagram-point-cloud-coverage.md`) authors
`point-cloud`. Condition (a) stays open; this session closes on condition (b) instead (the
ramp defect report, s2-s3 above).

## 5. Q-AF2 — lineage ruled

RULING-258 s3 deferred Q-AF2 (does the attention-figure work become its own SOW chain, or
stay a phase-dg sub-thread) explicitly: "decided at reactivation by whoever charters the
integration increment, and not before." This session is that reactivation — I built and
landed the ramp fix the attention-figure sub-thread's own render surfaced as the blocking
finding (HANDOVER-phase-dg.md s3, s5).

**RULED: the attention-figure work becomes its own chain, `attention-figure-*`, independent
of `diagram-primitives-*`.** Reasoning: `SOW-phase-dg-attention-figure-rev-a.md`'s own header
(lines 3-8) already argues this — different deliverable (a real NeurIPS paper figure, not the
embedding primitive), and the `diagram-primitives` chain is explicitly CLOSED at rev-g
(shipped point-cloud + brand language). Mechanically, the attention-figure work only
*consumes* the shared base (`DiagramScreen`/`diagramGrammar`) as DG-D16's second consumer —
it does not build the base — so folding it into `diagram-primitives` would conflate
"building a primitive" with "authoring a figure using existing primitives," two different
concerns with different rates of change and different audiences (paper-infographics editorial
vs. primitive engineering). This SOW's own filename and `sow:` stream id keep it under
`phase-dg` for this closeout (it is reporting on the phase-dg stream's own reactivation
condition), but the attention-figure BUILD work itself, when next picked up, should file under
its own `attention-figure` stream id, not append to `diagram-primitives` or to this stub
chain.

## 6. `attention-figure-rev-a` status — NOT flipped to RULED this session (see why)

Mandate #7 asked me to flip `attention-figure-rev-a`'s status from PROPOSED to RULED "if
warranted by what you build." Checked against live bytes: RULING-258 s3 already rules Q-AF1
(the greenlight + 4 conditions) and Q-AF3 (caption-line-only scope) as "the ruling of record."
This SOW rules Q-AF2 (s5 above). **All three of rev-a's own named open questions are now
answered somewhere in the ruling record or this SOW.** That is grounds to flip the status.

**But I did not perform the flip, for an honest reason stated plainly:** rev-a's own s3 (the
work section) specs a re-skin — wrap `MatrixDiagram` in `DiagramScreen`, swap
`fontFamily="ui-sans-serif, system-ui"` for `DISPLAY_FONT` — as part of *this figure's* spec,
not a separate concern. Verified against current bytes: `grep -n "DiagramScreen\|DISPLAY_FONT"
packages/episode-visuals/src/diagrams/MatrixDiagram.tsx` returns nothing; the file still hard-
codes `ui-sans-serif, system-ui` at two label sites. **The re-skin is not built.** My mandate
this session was specifically the ramp/magnitude-encoding defect (RULING-258 s2 / RULING-260
s4(b)) — a real, separately-chartered, and now-closed piece of the attention-figure sub-thread
— not the visual re-skin, which is a distinct, still-fully-open build task. Flipping rev-a's
status to RULED while its own s3 work is unbuilt would overclaim "done" for a SOW whose
central deliverable (the NeurIPS figure, on-brand) is not yet built — exactly the
presence-vs-behavior conflation CLAUDE.md s6 warns against applied to a status field instead
of a ledger check. **Recorded here as the correct next action for whoever next reactivates the
`attention-figure` chain** (now its own chain per s5): the OPEN QUESTIONS are answered
(cite RULING-258 s3 + this SOW's s5); the BUILD (DiagramScreen wrap, font swap, fixture
authored in the re-skinned form) is still open restaufwand. That successor SOW is the correct
place to flip PROPOSED to RULED, once the build closes the loop the status change would
otherwise assert falsely.

## 7. Channel audit

All decisions and findings this session are filed in this SOW (s0-s6 above) and its ledger —
none live only in chat. The one design-lineage call I made unilaterally (s5, Q-AF2) sits
squarely inside RULING-258 s3's own explicit delegation ("decided at reactivation by whoever
charters the integration increment") — not a new fork requiring `RULING-REQUESTED`, an
already-delegated call I was the correct actor to make. No genuinely new design fork was hit
this session; nothing escalated.

## 8. Restaufwand (what is left, stated honestly)

1. `MatrixDiagram.tsx` re-skin (DiagramScreen wrap + DISPLAY_FONT) — attention-figure-rev-a s3,
   unbuilt, now belongs to its own `attention-figure` chain per s5.
2. `point-cloud` still unauthored in real (non-fixture) content — RULING-260 s4 condition (a)
   remains open; nothing in this session was chartered to author real point-cloud content
   (an editorial call, not an engineering one, per RULING-260 s5's own exclusion).
3. Commit `f0391bfd` is landing-ready on this worktree's branch, not yet merged to
   `ducktyper` main — Master's act.
4. The Makefile `render-harness` bulk target's `.svg`-under-bare-Node-ESM enumeration failure
   (s2 above) is a repo-infra tell outside this stream's circle of control — flagged, not
   fixed.
