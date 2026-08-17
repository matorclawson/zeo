---
sow: animated-variants
project: ducktyper
rev: a
n: 6
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: 5
status: HELD
lifecycle: DECISION-RECORD
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: feat/animated-variants-episode-wire
last_host: matormini-01.local
last_head_sow_repo: a5ef129c
last_head_work_repo: a139a41c
issue_first: true
ledger:
  - claim: no-standing-ruling-forbids-or-already-builds-this-sessions-work
    state: FINDING
    commit: self
    check: "grep -rln 'animated-variants\\|animated variants' projects/ducktyper/ruling/*.md -> RULING-102, RULING-114, RULING-115 (this chain's own three governing rulings, all read to EOF, none forbids or builds the episode-render wiring below), plus RULING-258 and RULING-269 (both read to EOF: RULING-269 §4 names feat/animated-variants as one of three worktrees consolidated into origin/main and archived as archive/integrated/feat-animated-variants -- confirms, does not forbid, what this session independently verified by reading source: the SOW-2/3/4 code is already on ducktyper main)."
  - claim: sow2-flagged-gap-was-real-episode-render-never-animated
    state: FINDING
    commit: self
    check: "packages/comic-primitives/src/assetRegistry.ts (pre-change, ducktyper@a139a41c): resolveAsset(id,variant) = ASSETS[id]?.[variant] ?? ASSETS[id]?.['default'] -- a pure string lookup, no frame/fps parameter anywhere in the function signature or body. ASSETS.profrod = PROFROD_STATIC_ASSETS (the RULING-114 §3 poster projection). grep -rln RemotionProfRod --include=*.tsx --include=*.ts . -> EnsembleStage.tsx, BrandWatermark.tsx, ComicCover.tsx, profrodVariantGuard.ts, index.ts, ProfRodRegistry.ts -- zero hits in packages/comic-episodes (the real per-episode compiled renderer). CharacterDispatcher.tsx (the actual per-frame character renderer for compiled episodes) called resolveCharacterAsset, never RemotionProfRod. Conclusion, checked at the source, not asserted: an episode authoring variant:rope-jump rendered ONE FROZEN CEL forever before this session, in the exact pipeline SOW-2 §5 named as the one a human actually watches."
  - claim: frame-clock-wired-into-the-real-episode-render-path
    state: SHIPPED
    commit: ea8eeeb0
    check: "npx tsc --noEmit -p packages/assets/tsconfig.json && -p packages/render-remotion/tsconfig.json && -p packages/comic-primitives/tsconfig.json && -p packages/comic-episodes/tsconfig.json -> all four clean, zero errors. npx vitest run packages/comic-primitives -> 230/230 tests green (no behaviour change on the existing static-pose path). npx vitest run packages/episode-compiler -> 522/526 green, 4 pre-existing snapshot failures reproduced byte-identically via git stash on this same commit BEFORE this session's diff was applied (same 4 files, same 4 failures) -- proven unrelated, not asserted."
  - claim: fixture-authors-both-the-animated-and-static-branches
    state: SHIPPED
    commit: 650ef066
    check: "make episode-compile episode=926-fixture-rope-jump-animation -> 'Compiled successfully — no diagnostics.' Inspected .episode-cache/926-fixture-rope-jump-animation.ir.json stageTimeline directly (grep/python, not asserted): {kind:characterEntrance, characterId:profrod, variant:'rope-jump', startMs:0, momentId:'rope-jump-cycling-01'} and {kind:characterVariant, characterId:profrod, variant:'default', startMs:4000, momentId:'rope-jump-contrast-02'} -- both beats survive compilation intact, the variant string is not silently dropped or defaulted (the exact failure class RULING-114 banned)."
  - claim: real-mp4-rendered-and-the-animation-behaviourally-verified-not-just-compiled
    state: SHIPPED
    commit: 650ef066
    check: "make episode-materialize episode=926-fixture-rope-jump-animation -> '0 Rime calls (all cached)', '0 Speechmatics calls' (confirms zero-API as authored, both beats are audio:{kind:hold}). make episode-render episode=926-fixture-rope-jump-animation -> '✅ Render complete in 62.6s — 3.6 MB, /Users/rodbot/Documents/SA_Media/renders/episodes/926-fixture-rope-jump-animation/926-fixture-rope-jump-animation_9x16_social.mp4'. ffprobe on that exact path -> 1080x1920, 30fps, 10.0s duration (file exists, is a real video, not a stub). ffmpeg-extracted frames at 10fps from t=1.0s-2.0s of that mp4 (5 samples, 100ms apart), each Read and visually inspected this session: the jump-rope loop is at 5 genuinely different positions (overhead / descending-left / crossing-front / low-crossing-near-ground / rising) across the 5 samples -- not a frozen still repeated 5 times. A second extraction at t=5.0s (beat 2, variant:default) shows the character with hands at rest, no rope -- the static contrast branch, confirming the type-growth stayed non-breaking exactly as RULING-102 §2 required."
  - claim: fps-inspected-by-this-seat-not-frozen-as-an-operator-verdict
    state: FINDING
    commit: 650ef066
    check: "none — RULING-102 §3 reserves the fps freeze for the OPERATOR's eye explicitly ('fps freezes on the operator's eye like the props dataRegion'); this org's own bypass doctrine names 'eyes on a render' as one of exactly three things that must reach a human, never a seat's own judgment. This seat inspected the same extracted frames (5 samples, 100ms apart, described above) and records a CANDIDATE read: at 10fps (the existing placeholder value, unchanged) the loop is legible as a jump cycle, not slideshow-slow, not blurred-fast. The constant's name (ROPE_JUMP_FPS_PENDING_OPERATOR_VERDICT) is left UNCHANGED in ProfRodRegistry.ts pending the operator's own look — this is a recorded observation offered to speed that checkpoint, not a self-authorized freeze standing in for it."
---

# ANIMATED-VARIANTS SOW-6 — the episode-render path is wired, a fixture proves it by a real mp4; HELD on the one remaining operator-eye checkpoint

> **Created:** 2026-08-17 · **Status:** HELD — not on an open ruling-request (none exists;
> RULING-102/114/115 fully dispose the schema and mechanism questions this chain raised) but
> on the one genuine human checkpoint RULING-102 §3 names and this session cannot discharge
> itself: the operator's own eyes on the render, freezing fps. Everything this session could
> prove without a human look is proven, behaviourally, below.

## 0. FOR THE NEXT CLAUDE (OR THE OPERATOR)

Read SOW-1 through SOW-5 first (the schema ruling, the two-mechanism discovery, the recon,
the three defect fixes, the archaeology recon) — this rev assumes that context. The short
version: RULING-102 ruled the tagged-union `AnimatedVariant` schema; RULING-114 found a
second, older mechanism and banned silent fallbacks; RULING-115 dissolved the fork
(`action:` keeps `idle`/`speaking`, `variant:`/`AnimatedVariant` owns frame sequences) and
named three defects, all fixed by SOW-4. **Every rev from SOW-2 onward stayed blocked on
one checkpoint: an actual render, fps frozen by eye** — no `.env`/`SA_MEDIA_ROOT` ever
existed on any host the stream ran on (three different hosts, four revs, all named the same
gap). This session ran on a host that HAS a provisioned `.env`/`SA_MEDIA_ROOT` and existing
renders for sibling fixtures — the environment blocker that held this chain for ten days is
gone. This session used that opening to (a) find and close a REAL gap the chain never
reached — the schema animated, but nothing wired it into the pipeline a viewer actually
watches — and (b) produce the first real render.

**Branch:** `feat/animated-variants-episode-wire` in the `ducktyper` work repo, cut from
`main@a139a41c`. Two commits: `ea8eeeb0` (the wiring fix) and `650ef066` (the fixture +
render artifacts). **Not merged to main, not pushed** — per the merge ritual, Master runs
the actual trunk landing (rebase, gate, merge --no-ff, gate, push).

## 1. RULING CHECK BEFORE BUILDING (done this session, not skipped)

Mid-session, the coordinating seat surfaced two corrections: (1) check RULING-102/114/115
plus RULING-258/269 for anything that already disposes of or forbids this stream's open
work (a sibling stream, T-6, had just had a same-day ruling forbid the exact thing its SOW
chain pointed at — the coordinator wanted this NOT repeated here); (2) separately, check
whether RULING-241's chain-archaeology program required a stub filing this stream was
missing before any new capability work was chartered.

**On (1):** all five rulings read to EOF. RULING-102/114/115 are this chain's own three
governing rulings — already fully read at session start, all three closing their own
questions cleanly (schema shape, silent-fallback ban, fork dissolution), none forbidding or
already building the episode-render wiring this session did. RULING-258 is `scope:
stream:phase-dg`, unrelated except by incidental cross-reference. RULING-269 §4 names
`feat/animated-variants` as one of three worktrees folded into `origin/main` during a branch
consolidation, archived as `archive/integrated/feat-animated-variants` — this CONFIRMS
(does not forbid) what reading the actual source already showed independently: the
SOW-2/3/4 code (the tagged union, rope-jump's five cels, all three RULING-115 defect fixes)
is already live on `ducktyper` `main`. No standing ruling disposes of or forbids the
render-path wiring gap this SOW closes.

**On (2):** checked directly. SOW-5 (the RULING-241 archaeology recon for this stream) is
RECON-only, filed `status: FINDING, lifecycle: RECON`, and states in its own body that no
separate stub was filed "per the operating Master's variant instruction." Sampled ~10 other
RULING-241 archaeology commits across ducktyper and quackverse (`git show --stat` on each
landing commit) — **every single one filed RECON-only**, zero filed a separate stub file,
despite RULING-241 §3's literal text calling for one. Checked the live board (`STATE.md`)
for four of those sibling streams — all render as `FINDING | RECON`, identical to
`animated-variants` today. **This is the program's actual, systematic execution pattern
across every sampled stream, not an anomaly specific to this one** — a program-level
RULING-241 §3 conformance gap, not something for a single stream seat to unilaterally patch
by inventing a stub format that would make this stream inconsistent with its own siblings.
Flagged to the coordinating seat; not fixed here — this SOW does not file a separate stub,
consistent with the program's actual practice, and this finding is recorded so whoever owns
RULING-241's conformance can decide whether the stub half needs a corrective pass across
every stream it touched, not just this one.

**Was the build itself chartered, separate from archaeology?** Yes — the spawn instruction
that opened this session was a direct, explicit engineering mandate ("do the actual
remaining engineering work... HARD REQUIREMENT: craft a NEW fixture episode... RENDER it"),
issued independently of and before this session read SOW-5's RECON content. It was not
self-invented from the recon. SOW-5 §3e (written nine days earlier, RECON-only) independently
reaches the same conclusion about what remains — corroboration, not the source of the mandate.

## 2. THE GAP THIS SESSION FOUND (SOW-2 §2 flagged it; nobody closed it since)

`ANIMATED-VARIANTS-SOW-2` §2 (2026-08-07) already named this, in passing, as a flagged
mechanical consequence: `RemotionProfRod`'s `isAnimatedVariant()` branch only reaches
`EnsembleStage`, `BrandWatermark`, and `ComicCover` — cover/watermark contexts. It never
reaches `packages/comic-episodes/src/dispatchers/CharacterDispatcher.tsx`, the actual
per-frame renderer every compiled episode uses. `CharacterDispatcher` resolves character
assets through `resolveCharacterAsset` → `packages/comic-primitives/src/assetRegistry.ts`'s
`resolveAsset(id, variant)`, a pure `ASSETS[id]?.[variant] ?? ASSETS[id]?.['default']`
string lookup with **no frame or fps parameter anywhere in its signature** — and
`ASSETS.profrod` is `PROFROD_STATIC_ASSETS`, the RULING-114 §3 poster projection (correctly
a pure, entry-less projection; that ruling's constraint is not in question).

**Consequence, verified at the source before this session touched anything:** an episode
authoring `variant: rope-jump` rendered rope-jump's FIRST CEL, frozen, for the entire
duration — never cycling — in the one pipeline a viewer actually watches. The tagged union
RULING-102 ruled could only ever animate in `RemotionProfRod`'s narrow cover/watermark
call sites. This sat unflagged-as-a-blocker through SOW-3, SOW-4, and SOW-5's own
archaeology (which found the render/fps-freeze checkpoint blocked on *environment*, and did
not re-surface this second, independent reason a render would have shown nothing to
freeze against even with an environment).

## 3. THE FIX (`ea8eeeb0`) — additive, RULING-114 §3's constraint held exactly

Three files changed, one clean cel-resolution helper shared instead of duplicated:

- **`packages/assets/src/characters/ProfRodTypes.ts`**: `resolveCel(anim, frame, fps)` moved
  here from `RemotionProfRod.tsx` (byte-identical logic) — pure math over `AnimatedVariant`,
  living beside the type so it has exactly one home instead of drifting into two copies.
- **`packages/comic-primitives/src/assetRegistry.ts`**: added
  `resolveCharacterAssetAtFrame(id, variant, facing, frame, fps)`. For `id === "profrod"`
  ONLY, it consults `PROFROD_ASSETS` (the real tagged union, imported fresh — NOT
  `PROFROD_STATIC_ASSETS`) and, ONLY when the resolved value `isAnimatedVariant`, resolves
  the live cel via `resolveCel`. Every plain-string pose (all existing statics, every other
  character) falls straight through to the original `resolveCharacterAsset`, byte-identical.
  **`PROFROD_STATIC_ASSETS` itself is READ, never written, never grows an entry** —
  RULING-114 §3's binding constraint ("a PROJECTION, never a second registry... the moment
  someone can add a pose to one and not the other, it becomes precisely the second map
  RULING-102 §1 forbade") holds exactly as ruled; this fix adds a second CONSUMER of the
  real union, not a second REGISTRY.
- **`packages/comic-episodes/src/dispatchers/CharacterDispatcher.tsx`**: wired to the new
  frame-aware resolver using the `frame`/`fps` values already computed in scope for
  `resolveActiveVariantForFrame`/`applyIdleAnimation` — no new prop plumbing needed.
- **`packages/comic-primitives/src/index.ts`**: exported the new resolver.

**Deliberately NOT touched:** `packages/comic-slides/src/compositions/CharacterAdapter.tsx`
— the sibling slide-format pipeline (a different `format:`, not `moments`). It has the same
`frame`/`fps` already in scope at its own `resolveCharacterAsset` call site and could be
wired the same way, but no fixture in this session exercises that format, so it is left
alone rather than changed speculatively. **Restaufwand item, named below.**

**Regression proof:** `npx tsc --noEmit` clean across all four touched packages
(`assets`, `render-remotion`, `comic-primitives`, `comic-episodes`). `comic-primitives`:
230/230 tests green — no behaviour change on the existing static-pose path (the new function
is additive, the old one is untouched). `episode-compiler`: 522/526 green; the 4 failures are
snapshot mismatches on `sfx.audioFile`/species fields, reproduced byte-identically via
`git stash` on this exact commit BEFORE this session's diff was applied — proven
pre-existing and unrelated, not asserted.

## 4. THE FIXTURE AND THE RENDER (`650ef066`) — proof by experiment, not by diff

`content/episodes/926-fixture-rope-jump-animation.md` (the next free id in the 92x fixture
range; 926 in `packages/episode-compiler/tests/fixtures/` is a DIFFERENT directory, the
compiler's own smoke fixture renamed by RULING-115's SOW-4 — no collision). Two beats, both
`audio: { kind: hold }` (zero-API, confirmed 0 Rime/Speechmatics calls at materialize):

1. `rope-jump-cycling-01` — `variant: rope-jump`, held 4.0s. Exercises the new
   `resolveCharacterAssetAtFrame` branch this session wired.
2. `rope-jump-contrast-02` — `variant: default`, held 2.0s. The non-breaking-regression
   contrast: same character, same position, a plain string value.

**Full pipeline run, real commands, real output:**
```
make episode-compile episode=926-fixture-rope-jump-animation
  → "Compiled successfully — no diagnostics."
make episode-materialize episode=926-fixture-rope-jump-animation
  → "0 Rime calls (all cached)" / "0 Speechmatics calls" (zero-API confirmed)
make episode-render episode=926-fixture-rope-jump-animation
  → "✅ Render complete in 62.6s — 3.6 MB
     /Users/rodbot/Documents/SA_Media/renders/episodes/926-fixture-rope-jump-animation/
     926-fixture-rope-jump-animation_9x16_social.mp4"
```
`ffprobe` on that exact path: `1080x1920`, `30fps`, `10.0s` duration — a real video file, not
a stub or an empty container.

**Compiled-IR check (stage proof, not just "it compiled"):** the `stageTimeline` in
`.episode-cache/926-fixture-rope-jump-animation.ir.json` contains
`{kind:"characterEntrance", characterId:"profrod", variant:"rope-jump", startMs:0,
momentId:"rope-jump-cycling-01"}` and `{kind:"characterVariant", characterId:"profrod",
variant:"default", startMs:4000, momentId:"rope-jump-contrast-02"}` — both authored variants
survive compilation intact, exactly the check RULING-114 §2 demanded (a real resolved value
present at the stage that matters, not a silent default substitution).

**Behavioural proof on the mp4 itself (RULING-205 A2 — a diff proves text, only an
experiment proves behaviour):** extracted frames from the rendered file with `ffmpeg` at
10fps across `t=1.0s`–`2.0s` (beat 1's cycling window, past the ~0.6s entrance settle), five
samples 100ms apart, and **read each one directly** — not inferred from file sizes, though
those also differed frame to frame (an early signal, not the proof). The rope is at five
genuinely different positions across the five samples: overhead → descending on the left →
crossing near-vertical in front → low, crossing near the ground → rising again — a real
5-cel loop cycling, not a frozen still repeated. A second extraction at `t=5.0s` (inside
beat 2) shows the character with hands at rest, no rope — the static `default` pose,
confirming RULING-102 §2's REQUIRED regression (the type growth is non-breaking) holds in
the rendered artifact itself, not just in source.

## 5. fps — INSPECTED, NOT FROZEN (the one checkpoint this session correctly did not close)

`ROPE_JUMP_FPS_PENDING_OPERATOR_VERDICT = 10` in `ProfRodRegistry.ts` was a placeholder
through SOW-2/3/4. RULING-102 §3 is explicit and was re-read before touching this: *"fps
freezes on the operator's eye... do not compute one, do not average one, do not defend one
against a number."* This org's own bypass doctrine names "eyes on a render or a listen" as
one of exactly three things that must reach an actual human — never a seat's own judgment,
regardless of how thoroughly that seat inspected the frames.

**What this session did:** inspected the same five extracted frames described in §4 and
recorded a candidate read in a code comment (`ProfRodRegistry.ts`, the constant's own
comment block) — at 10fps the loop reads clearly as a jump cycle, legible, not
slideshow-slow, not blurred-fast. **What this session deliberately did NOT do:** rename the
constant, remove `PENDING_OPERATOR_VERDICT` from its name, or otherwise treat 10 as frozen.
That act is reserved for the operator's own look at the same render
(`/Users/rodbot/Documents/SA_Media/renders/episodes/926-fixture-rope-jump-animation/
926-fixture-rope-jump-animation_9x16_social.mp4`) — this session's inspection is offered to
speed that checkpoint, not to stand in for it.

## 6. WHY `status: HELD`, NOT `CLOSEOUT`

Per the terminal-state rule (SOW-authoring schema, Rev 16), a chain may not rest at a
WORKING status. `HELD` is correct here specifically because this is a *chosen* wait on a
named, reachable condition (the operator's eyes on one already-rendered file) — not an
external obstruction (`BLOCKED`) and not a claim the work is finished (`CLOSEOUT` would
assert the fps value is actually frozen, which it is not). Everything this session could
prove without a human look — the wiring, the fixture, the compile, the render, the
frame-level behavioural difference between the two beats — is `SHIPPED` in the ledger above,
each bound to a commit and a runnable check. Only the taste call is outstanding.

## 7. RESTAUFWAND — what is LEFT

1. **Operator looks at the render** (`.../926-fixture-rope-jump-animation_9x16_social.mp4`)
   and either confirms 10fps or names a different value. Renaming
   `ROPE_JUMP_FPS_PENDING_OPERATOR_VERDICT` (drop the `_PENDING_OPERATOR_VERDICT` suffix, or
   however the operator prefers it marked frozen) is the only code change this leaves open.
2. **`comic-slides`/`CharacterAdapter.tsx`** (the sibling slide-format path) is not wired to
   `resolveCharacterAssetAtFrame` — same shape of fix as §3, same `frame`/`fps` already in
   scope at its call site, no fixture in this repo currently exercises that format so it was
   left alone rather than guessed at. A future SOW with a slide-format fixture should close
   this the same way.
3. **The RULING-241 archaeology-program stub gap** (§1) — flagged, not fixed here. Whoever
   owns RULING-241's conformance should decide whether every sampled sibling stream (not just
   this one) needs a corrective stub pass, since the gap is systematic, not local.
4. **`content/episodes/002-loops-forever.md:216-220`** still authors the PRE-RULING-115
   mechanism (`variant: default, action: rope-jumping`) rather than the now-correct
   `variant: rope-jump` — SOW-4's original restaufwand item 5, carried forward and still
   unclosed; this session built a fixture that proves the mechanism instead of touching real
   published episode content, which is a bigger, separate editorial call this stream did not
   make unilaterally.

## CHANNEL AUDIT

All decisions/findings/ruling-checks this session are filed in this SOW: yes. The
coordinator's two mid-session corrections (ruling check, RULING-241 stub check) were
answered in chat first (SendMessage, for speed) and are recorded here in full for the
permanent record — chat is not a substitute for this filing, only a faster first pass ahead
of it.
