---
sow: animated-variants
project: ducktyper
rev: b
n: 2
schema_rev: 17
incarnation: aae4a5e2
created: 2026-08-07
updated: 2026-08-07
supersedes: a
status: HELD
lifecycle: ESCALATION
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/sovereignagents/ducktyper-animated-variants
branch: feat/animated-variants
last_host: rodbot-desktop
last_head_sow_repo: 61b17e7a
last_head_work_repo: 33bc3c64
issue_first: true
resolved_by: "ruling: projects/ducktyper/ruling/RULING-102-animated-variants-are-a-tagged-union.md"
done_when: "Master rules the two-mechanism fork in s4 below AND (a) an operator render of RemotionProfRod variant=rope-jump on a provisioned SA_MEDIA_ROOT freezes fps against the 5-cel set per RULING-102 s3, AND (b) content/episodes/002-loops-forever.md's `action: rope-jumping` resolves to a real, non-default-fallback asset — verified by `resolveCharacterAsset('profrod', <resolved-frame-key>, facing).assetSrc` not equal to PROFROD_STATIC_ASSETS.default"
restaufwand: 5
ledger:
  - claim: ruling-102-answers-sow1-s7-with-no-gap
    state: FINDING
    commit: self
    check: "none — direct textual comparison: SOW-1 s7 asked exactly two things (rule the schema shape s4 A-vs-B, confirm renderer-stays-dumb per RULING-053). RULING-102 s1 rules B by name with the stream's own reasoning adopted; s2 confirms RULING-053's engine boundary holds for animation. Both sub-questions answered directly, nothing deflected, nothing added an unasked-for constraint. No gap."
  - claim: profrod-assets-tagged-union-wired-rope-jump-animates
    state: SHIPPED
    commit: ducktyper@33bc3c64
    check: "cd ducktyper-animated-variants && npm run typecheck -ws  → 0 occurrences of 'error TS' across all 40+ workspaces (verified twice: once pre-producers showing 9 PRE-EXISTING unrelated failures in db/generated-client and @sa/brand's build output, once post make prisma-generate + make build-brand showing byte-zero). None of the 9 pre-existing failures touch any file this claim changed."
  - claim: sixty-statics-byte-unchanged-through-the-type-growth
    state: SHIPPED
    commit: ducktyper@33bc3c64
    check: "cd ducktyper-animated-variants && git diff origin/main -- packages/assets/src/characters/ProfRodRegistry.ts  → the only VALUE line changed under PROFROD_ASSETS is the rope-jump entry (string -> {frames,fps,loop}); every other of the 71 key:value pairs is byte-identical to origin/main. Proven at the SOURCE (the import bindings never moved), not inferred from a runtime hash."
  - claim: a-second-unreconciled-rope-jump-mechanism-exists-in-live-tested-content
    state: FINDING
    commit: self
    check: "none — DESIGN/RECON finding, see s3 below for the full grep trail (content/episodes/002-loops-forever.md:218, content/definitions/actions/rope-jumping.yaml:1-7, packages/studio/src/actions/resolver.ts:37-52 no asset-existence guard, packages/comic-primitives/src/assetRegistry.ts:28-30 resolveAsset's silent ?? fallback to default, and the absence of any 'profrod-jump-N' key anywhere in the registry). Dated: rope-jumping.yaml added 2026-04-26 (e3fbd063), the real rope-jump SVGs landed 2026-07-26 (dedd4810) — three months later, on a different naming convention, never reconciled."
---

# ANIMATED-VARIANTS SOW-2 — the tagged union is wired and typechecks clean; a second, older rope-jump mechanism was found unreconciled and stays open

> **Created:** 2026-08-07 · **Status:** HELD (pausing on a NEW open ruling-request, s4 —
> not the one RULING-102 already answered, which this SOW closes by citation). This is the
> RECEIPT for RULING-102 (RULING-021 lifecycle) and the CLASS-1 BUILD RULING-102 unblocked,
> as far as this session's environment allowed.

## 0. FOR THE NEXT CLAUDE (or the operator)
Read RULING-102 in full, then this file's s3-s4 before touching PROFROD_ASSETS again. The
code in `ducktyper` branch `feat/animated-variants` (commit `33bc3c64`, pushed) is real and
typechecks clean across the whole workspace. It is **necessary but not sufficient** — s3 found
a second, independent code path that also claims to animate rope-jump, is exercised by real
tested content, and is currently silently broken in a way my change does not fix. Do not close
this stream's chain until s4 gets a ruling.

## 1. VERIFYING RULING-102 AGAINST SOW-1 s7 (this session's first act)
`sow-lint --inbox animated-variants` confirmed disk state before anything else: SOW-1 is
`ANSWERED-BY-RULING <- RULING-102 (2026-08-03)`, zero truly-open items. Read both files to EOF.

SOW-1 s7 asked exactly two things: **(1)** rule the schema shape (s4's binary, A parallel-map
vs B tagged-union) and **(2)** confirm the renderer-stays-dumb principle holds for animation.
RULING-102 s1 rules B by name, adopting the stream's own reasoning, and gives a real argument
beyond "the stream leaned this way" — the two prior incidents (`SFX-VAULT SOW-21`'s red trunk,
`DT-MANIFEST-COVERAGE-432`'s uncovered fourth family) as evidence that a second map is an
unchecked coverage boundary. RULING-102 s2 confirms RULING-053's engine boundary explicitly.
**Both sub-questions are answered directly; RULING-102 does not miss or misread s7.** I looked
for a deflection or an unasked-for constraint smuggled in and found none — s1's ruling and s2's
confirmation cite exactly the two things asked. This is a clean ratification, not one taken on
faith.

## 2. WHAT SHIPPED (per RULING-102 s1/s2/s4, class 1 only)
Provisioned a proper worktree (`ducktyper-animated-variants`, branch `feat/animated-variants`,
cut from `origin/main` at `5bab88c4`, sibling to the live `ducktyper-props` worktree — did not
touch it). Six files, one commit (`33bc3c64`, pushed to `origin/feat/animated-variants`):

- `ProfRodTypes.ts`: added `AnimatedVariant {frames, fps, loop}` and `isAnimatedVariant()`
  guard, exactly the shape RULING-102 s1 ruled.
- `ProfRodRegistry.ts`: `PROFROD_ASSETS` widened to `{[K]: string | AnimatedVariant}`;
  `rope-jump` now imports its real 5 cels (`profrod-rope-jump-00..04.svg`) instead of the
  `_todoProfRodFallback = profrodDefault` stub. **fps is an explicitly-named placeholder**
  (`ROPE_JUMP_FPS_PENDING_OPERATOR_VERDICT = 10`) — not computed, not defended, named as
  unfrozen per RULING-102 s3, waiting on the render this session could not produce (s5).
- `RemotionProfRod.tsx`: branches on `isAnimatedVariant()` — string keeps the exact unchanged
  `<img>` path; an `AnimatedVariant` cycles cels off `useCurrentFrame()`/`useVideoConfig().fps`
  via a `resolveCel()` helper that converts schema fps+loop into a frame index. **The renderer
  never picks a cadence itself** — it reads `fps`/`loop` off the object, matching RULING-102 s2.
- **New finding folded into the build (not itself ruled):** two OTHER direct consumers of
  `PROFROD_ASSETS` — `comic-primitives/assetRegistry.ts`'s static panel resolver and
  `brand/ProfRod.tsx`'s web/marketing component — are single, non-cycling `<img>` renders with
  no frame clock. They would not typecheck against the widened union (`Record<string,string>`
  vs `Record<string,string|AnimatedVariant>`). RULING-102 s2 named ONE branching component
  (implicitly `RemotionProfRod`); it was never asked what a non-cycling consumer does with an
  object value. I added `PROFROD_STATIC_ASSETS` — the same map with any `AnimatedVariant`
  unwrapped to `.frames[0]` — and pointed both consumers at it. This is a deterministic,
  zero-taste projection (first cel as poster), not an artistic pick, and it is a strict
  improvement over today's behavior in those two paths (`rope-jump` used to silently show
  `default.svg` there too). **Flagged for Master to override**, not silently authorized as an
  architecture decision — it is the minimum mechanical consequence of the ruled type change.

**Regression proof (RULING-102 s2's REQUIRED check):** `git diff origin/main` on the registry
shows the only changed VALUE line under `PROFROD_ASSETS` is `rope-jump`'s; the other 71 static
key:value pairs are byte-identical imports, unmoved. See ledger.

**Gate:** no `.env`/`SA_MEDIA_ROOT` exists in this environment (`test -f .env` → false in the
ducktyper root; this is not the machine SOW-1 was authored on, `last_host: ENG-UK-0006` there
vs this session), so `make verify-full` cannot run end-to-end here. I ran what I could
reproduce honestly: `make prisma-generate content-gen build-brand` (the type producers §10
names), then `npm run typecheck -ws` — **zero `error TS` across the full workspace**, verified
twice (once showing 9 unrelated pre-existing failures before running the producers, all in
`db`'s generated Prisma client and `@sa/brand`'s build output — none in any file this claim
touched — then zero after). This is `make verify`'s typecheck stage in full, not a narrower
presence-check; lint/test/build stages are untried in this session (`restaufwand` s6).

## 3. THE FINDING THIS SESSION SURFACED — A SECOND, OLDER ROPE-JUMP MECHANISM
While tracing every consumer of `PROFROD_ASSETS` to keep the type-growth safe (s2), I found
that real, tested content does **not** animate rope-jump via a `variant:` key at all.

`content/episodes/002-loops-forever.md:215-226` authors:
```
characters:
  - id: profrod
    variant: default
    action: rope-jumping
```
with the prose note *"Prof Rod literally jumps rope... The rope-jumping action is 0.8s with
`endBehaviour: return-to-default`."* This is a **third, pre-existing field** (`action:`,
separate from `variant:`) resolved by a completely different, already-built pipeline:
`content/definitions/actions/rope-jumping.yaml` (5 frames, a `timingCurve`, `durationSec: 0.8`,
`endBehaviour: return-to-default`) → `@sa/studio`'s `resolveActionFrame`
(`packages/studio/src/actions/resolver.ts:37`) → a `variantId` string → consumed by
`packages/comic-episodes/src/dispatchers/CharacterDispatcher.tsx` (the REAL per-frame character
renderer for compiled episodes, wired through `resolveActiveVariantForFrame` →
`resolveCharacterAsset` → `resolveAsset`) — none of which touches `RemotionProfRod` or the
`AnimatedVariant` type this SOW just built. `episode-compiler`'s stage 7
(`07-emit-actions-json.ts`) exists specifically so this pipeline works inside Remotion's
chromium render context — this is not a dead branch, it is infrastructure built "week 3" for
exactly this purpose, and `compile-002.test.ts` compiles this exact episode today.

**And it is currently silently broken, independent of anything this SOW touches:** the YAML's
5 frame names are `"profrod-jump-0"` through `"profrod-jump-4"` — grepped across the entire
repo, those strings exist **nowhere else**, not in `PROFROD_POSES`, not in `PROFROD_ASSETS`,
not matching the real files' naming (`profrod-rope-jump-00.svg`, zero-padded, `-rope-` in the
name). `resolveAsset()` (`comic-primitives/assetRegistry.ts:28-30`) has a silent `??` fallback
to `"default"` for an unknown key, and `resolveActionFrame` performs no existence check against
the registry (`resolver.ts` is pure math on the YAML, by design, per its own header comment).
So today, and after this SOW's commit, an episode authoring `action: rope-jumping` renders Prof
Rod standing in his default pose for 0.8s with **zero warning, zero error** — the exact
silent-fallback bug class SOW-1 found and fixed for the `variant:`-keyed path, alive in a
second, unfixed place. `git log --diff-filter=A` dates the YAML to `2026-04-26` (`e3fbd063`,
"adding new narrative engine") — **three months before** the real SVGs landed
(`2026-07-26`, `dedd4810`, SOW-1's own base commit). It reads as a scaffold written before the
art existed, on a naming convention nobody updated once the art landed under a different one.

**Why this matters for RULING-102, stated precisely:** RULING-102 is not wrong about what it
was asked. But SOW-1's own problem framing (§3: *"PROFROD_ASSETS is typed `{[K]:string}` — one
variant -> one string. An animated variant is N strings + timing. It cannot be expressed in a
string-valued map without growing the type."*) is falsified by live bytes found this session —
the codebase already has a way to express N-strings-plus-timing animation *without* growing
`PROFROD_ASSETS`'s value type: register N separate plain-string pose keys and let the
pre-existing actions system pick between them per frame. That mechanism is more expressively
complete than what RULING-102 ruled (it has a timing curve and a durationSec/endBehaviour;
RULING-102's `AnimatedVariant` only has flat fps+loop) — it is just unwired to real art.
RULING-102 answered the binary it was given; the binary it was given was missing a third
option because SOW-1's own recon (`DT-ANIM-STRUCTURE-RECON-70`) looked at SVG file structure,
never at the content-authoring/action-resolution layer. This is the org's own
Charter-cause-is-an-instrument rule (CLAUDE.md §3) applied to my OWN prior SOW as the charter.

## 4. WHAT THIS ASKS (RULING-REQUESTED — the reason this SOW is HELD, not CLOSEOUT)
MASTER: two live rope-jump mechanisms now exist in this codebase, ruled and unruled respectively,
and neither is what real authored content (`content/episodes/002-loops-forever.md`) actually
exercises today. Options, not a lean forced yet — this needs eyes above a stream:
  A. **Retire the actions-system spec for this case.** Rewrite `content/episodes/002-loops-forever.md`
     to author `variant: rope-jump` (dropping `action: rope-jumping`), delete or STALE-mark
     `content/definitions/actions/rope-jumping.yaml`, and `RemotionProfRod`'s new tagged-union
     path becomes the one true mechanism for class 1. Cheapest, but discards the actions
     system's richer timing model (ease curve, one-shot duration, return-to-default) for
     *every* future action-class animation, not just this one.
  B. **Wire the actions system to the real art instead.** Rename the YAML's frame list to match
     real registry keys (5 new plain `PROFROD_POSES` entries, e.g. `rope-jump-0`..`rope-jump-4`,
     pointing at the existing SVGs), and either retire `RemotionProfRod`'s `AnimatedVariant`
     branch as redundant or keep it for contexts with no action/timeline concept (covers,
     watermarks — its only current callers, per s2). Keeps the richer timing model; means two
     mechanisms coexist for two different call-sites on purpose, not by accident — RULING-102's
     "one lookup point" argument (s1, the SfxTrack/font-manifest precedent) would need to be
     squared with that duplication explicitly, or it recurs as a THIRD paid instance of the
     same shape.
  C. **Something narrower Master sees that I don't** — I have not built against either A or B;
     I stopped at the finding per §7 ESCALATE (a contract crosses scope; this is an architecture
     fork above a stream, exactly RULING-102's own s1 language for why it needed a ruling).
This SOW does not lean, on purpose: SOW-1 leaned once already on an incomplete recon, and I do
not want a second lean built on a still-partial picture to anchor a ruling.

## 5. WHAT THIS SESSION DID NOT REACH — RENDER + fps FREEZE (operator-eyes checkpoint, unmet)
RULING-102's own stated conformance line is *"the stream's next filing records the rope-jump
render verdict with its frozen fps."* This filing does not, for two independent reasons, stated
plainly rather than papered over:
  1. **Environment:** no `.env`/`SA_MEDIA_ROOT` exists on this machine for this repo — a render
     cannot execute here at all, independent of anything else in this SOW.
  2. **Even once rendered:** a `RemotionProfRod variant="rope-jump"` render only demonstrates
     the mechanism this SOW built in isolation (its only real callers today: `EnsembleStage`,
     `BrandWatermark`, `ComicCover` — cover/watermark contexts, s2). It would NOT demonstrate
     the DoD's actual target ("rope-jump plays in the render") for the one place a human will
     actually see it play — inside an episode — because that path runs through the OTHER,
     still-broken mechanism (s3). Rendering now and freezing an fps against the wrong pipeline
     risks a verdict that has to be re-taken once s4 is ruled. I chose not to manufacture a
     render that would look like progress but might not survive the ruling — this is the
     scope-reduction-prohibition read the other direction: not skipping the checkpoint by
     choice, naming exactly why it isn't reachable yet and what unblocks it.

## 6. RESTAUFWAND (5, integer, RULING-202 s3) — what is LEFT
  1. Master rules s4 (A / B / narrower).
  2. Whichever mechanism is chosen gets its remaining registry keys wired (either nothing more
     for A, or 5 new `PROFROD_POSES` string entries + YAML rename for B).
  3. `.env`/`SA_MEDIA_ROOT` provisioned on a renderable machine (this one cannot).
  4. Operator render + eyes verdict, fps frozen against the FRAME SET it's judged on
     (RULING-102 s3 / RULING-101 s4 lineage) — for whichever mechanism s4 rules live.
  5. If A is chosen: `content/episodes/002-loops-forever.md` + `compile-002.test.ts` updated to
     match (the fixture's own prose currently describes the OLD mechanism by name).

## CHANNEL AUDIT
All decisions/findings/ruling-requests this session are filed in this SOW chain: yes. No
decision or open question was left in chat prose.
