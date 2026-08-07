---
sow: animated-variants
project: ducktyper
rev: a
n: 3
schema_rev: 17
incarnation: aae4a5e2
created: 2026-08-07
updated: 2026-08-07
supersedes: 2
status: HELD
lifecycle: RECON
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/sovereignagents/ducktyper-animated-variants
branch: feat/animated-variants
last_host: matormini-01.local
last_head_sow_repo: 1252640d
last_head_work_repo: 33bc3c64
issue_first: true
resolved_by: "ruling: 115"
# resolved_by BACKFILLED BY MASTER, not by the stream - RULING-214 s2 names this Master's standing
# duty, and the commit gate refused RULING-115's amendment until the line existed. This SOW is
# answered by TWO rulings: RULING-114 (which this SOW is the receipt for - see its title and body)
# and RULING-115 (which answered its s4 recon; the receipt for that is SOW n:4).
# MEASURED DEFECT, reported not worked around: resolved_by structurally holds EXACTLY ONE ruling.
# sow_lint/core.py _resolved_by_cites partitions on the FIRST colon and int()s the whole remainder,
# so a second "; ruling: N" entry is swallowed into the first target and a PATH-form target cannot
# parse at all. The prior value here was a path form and therefore never satisfied the check either.
# The bare integer is the only form the matcher accepts. RULING-114's disposition is recorded in
# this file's title and body rather than lost.
done_when: "Master rules the s4 merge fork (A / B / narrower) using this SOW's four recon items as its evidence base, OR names what further recon it still needs"
restaufwand: 6
ledger:
  - claim: ruling-114-matches-sow-2-s3-finding-at-bytes
    state: FINDING
    commit: self
    check: "none — direct textual comparison of RULING-114 s1's table (lines 34-45) against ANIMATED-VARIANTS-SOW-2 s3 (lines 117-169). Every fact RULING-114 s1 cites (rope-jumping.yaml location, the five profrod-jump-N ids, the single-hit grep, 002-loops-forever.md:218's authoring, 03-cross-validate.ts's existence, ProfRodRegistry.ts:105's fallback comment) matches what SOW-2 reported, and RULING-114 states it re-ran the decisive grep independently rather than trusting the report. No misread found."
  - claim: every-action-consumer-enumerated-and-resolution-checked
    state: FINDING
    commit: self
    check: "cd ducktyper-animated-variants && find content/definitions/actions -maxdepth 1 -name '*.yaml' → exactly 3 files (idle, rope-jumping, speaking). For each: grep -n '\"default\"' or equivalent key across MatorRegistry.ts/QuacksterRegistry.ts/ProfRodRegistry.ts confirms idle.yaml and speaking.yaml (frames: [\"default\"]) resolve for all three compatibleWithCharacters; grep -rn 'profrod-jump-0' over the whole repo (re-run, same as RULING-114 s1) confirms rope-jumping.yaml's 5 ids resolve for none. See s2 below."
  - claim: behavioural-run-of-002-loops-forever-shows-a-deeper-failure-than-frame-id-mismatch
    state: FINDING
    commit: self
    check: "RAN (not grepped): compiled the REAL content/episodes/002-loops-forever.md with @sa/episode-compiler's compile(), inspected the emitted stageTimeline, called the EXACT resolveActiveVariantForFrame() call shape CharacterDispatcher.tsx uses, and resolveCharacterAsset(). Full transcript in s3 below. Root finding: the compiled stageTimeline contains ZERO characterAction events with action:'rope-jumping' anywhere — 04-resolve.ts's applyCharacterActions() unconditionally overwrites the authored action to 'speaking' for profrod because profrod is also the moment's audio.speaker, discarding 'rope-jumping' before stage 5/emit ever sees it. This is upstream of and independent from the frame-id mismatch RULING-114 s1 found."
  - claim: schema-comparison-animatedvariant-vs-actiondefinition
    state: FINDING
    commit: self
    check: "none — direct field-by-field read of packages/assets/src/characters/ProfRodTypes.ts:146-153 (AnimatedVariant) against packages/studio/src/actions/definition.ts:22-53 (ActionDefinitionSchema) and content/definitions/actions/rope-jumping.yaml. See s4 below."
  - claim: real-content-dependency-count
    state: FINDING
    commit: self
    check: "grep -rn 'variant:\\s*rope-jump' content/episodes/ → 0 hits (RULING-102's new tagged-union mechanism has ZERO real-content dependents). grep -rn 'action:\\s*idle|action:\\s*speaking|action:\\s*rope-jumping' content/episodes/ → 15 hits total across 3 files (002, 915, 931); only 1 of those (002-loops-forever.md:218, action: rope-jumping) exercises anything beyond the single 'default' pose both mechanisms already share. See s5 below."
---

# ANIMATED-VARIANTS SOW-3 — RULING-114's receipt, and the s4 recon it named, delivered in full

> **Created:** 2026-08-07 · **Status:** HELD — not on the same open question SOW-2 left
> (that one is answered, see s1). Held on Master's s4 ruling itself, now that all four
> recon items it asked for are delivered. This is the RULING-021 receipt for RULING-114.

## 0. FOR THE NEXT CLAUDE (or the operator)
Read `RULING-114` in full, then this file's s1-s5. Nothing in the work repo changed this
session — no commit landed on `feat/animated-variants` (still at `33bc3c64`, the same HEAD
SOW-2 shipped). This session is pure recon: it ran a real compile of the real episode content
and traced what actually happens, so Master's s4 ruling doesn't have to guess. **Do not close
this chain until s4 is ruled**, and when it is, the mechanism NOT chosen still needs its own
disposition stated (dead-code removal vs kept-for-other-callers), because s3 below found a
second real bug in the discarded path that a ruling on schema shape alone won't fix.

## 1. RULING-114 AGAINST WHAT THIS STREAM ACTUALLY FOUND — IT FITS
`sow-lint --locate animated-variants` confirmed the chain is at `n:2, status:HELD`, next `n:3`.
`sow-lint --inbox animated-variants` shows `SOW-1` closed by `RULING-102`; `SOW-2`'s open
ruling-request is what `RULING-114` answers.

Read RULING-114 s1's table side by side with SOW-2 s3: every cited fact (rope-jumping.yaml's
location, the five `profrod-jump-N` ids, the one-hit grep, `002-loops-forever.md:218`'s
authoring, `03-cross-validate.ts`'s existence, `ProfRodRegistry.ts:105`'s fallback comment)
matches what this stream reported, and s1 states Master re-ran the decisive grep independently
rather than taking the report on faith — exactly CLAUDE.md's adversarial-self-review stance
applied from the ruling side. **I found no misread.** s2 (silent fallback banned at
cross-validate), s3 (landed union stands, `PROFROD_STATIC_ASSETS` accepted as a projection),
and s5 (fps freeze stays blocked) all read correctly against what SOW-2 filed. **One thing to
flag, not a misread but a gap RULING-114 could not have known**: s2's remedy (fail loudly at
`03-cross-validate`) targets frame-id resolution. This session found a SECOND, independent bug
one stage later that s2's remedy does not reach — see s3.

## 2. RECON (a) — EVERY CONSUMER OF `action:`, AND WHETHER IT RESOLVES
`content/definitions/actions/` holds exactly three files. For each, `compatibleWithCharacters`
and whether `frames` resolves against the named characters' registries:

| actionId | frames | compatibleWithCharacters | resolves? |
|---|---|---|---|
| `idle` | `["default"]` | mator, profrod, quackster | **YES** — all three registries (`MatorRegistry.ts:53`, `QuacksterRegistry.ts:25`, `ProfRodRegistry.ts:105`) carry a `default:` key |
| `speaking` | `["default"]` | mator, profrod, quackster | **YES** — same key, same three registries |
| `rope-jumping` | `["profrod-jump-0".."4"]` | profrod | **NO** — `grep -rn "profrod-jump-0"` over the whole repo (re-run this session, same result RULING-114 s1 reports) → one hit, the declaring YAML line |

**Nobody had checked `idle`/`speaking` before RULING-114 asked; now checked: both resolve.**
The only broken consumer is `rope-jumping`, and it's broken precisely because it's the only one
that names N *distinct* frames instead of the single shared `"default"` pose both other actions
reuse — `idle` and `speaking` never actually exercise multi-frame resolution at all, so their
passing tells us nothing about whether the *action mechanism's animation path* works; it only
tells us the single-frame path (already trivially true, `"default"` exists everywhere) works.

## 3. RECON (b) — THE BEHAVIOURAL RUN, AND A DEEPER FAILURE THAN THE FRAME-ID MISMATCH

**Method, stated for reproducibility (script was scratch-only, not committed — see s6):**
compiled the REAL `content/episodes/002-loops-forever.md` (not the compiler's own smaller test
fixture — see the correction below) with `@sa/episode-compiler`'s `compile()`, inspected
`episode.stageTimeline` for `characterAction`/`actionChange` events, then called
`resolveActiveVariantForFrame()` with the **exact positional-argument shape**
`CharacterDispatcher.tsx:186-194` uses, and `resolveCharacterAsset()` from
`comic-primitives/assetRegistry.ts` — the real functions, not reimplementations. Two blockers
worked around, neither touching real repo content: (1) `.svg` imports need a bundler
(`@svgr/webpack`); a throwaway vitest transform-plugin stubbed `.svg → its own path string`,
mirroring the exact technique `packages/hud-sm-shorts/vitest.config.ts` already uses for
`.brand.yaml` — not novel infrastructure, a copy of a proven repo pattern. (2) the real episode
fails to compile with the default `charactersDir` on an unrelated `E305 narrator-unavailable`
— `03-cross-validate.ts:896` checks for `narrator-palette.yaml` at
`${charactersDir}/_shared/narrator-palette.yaml`, but the real file lives at
`content/definitions/voices/narrator-palette.yaml`. **This is a separate, pre-existing,
out-of-scope bug** (recorded per Chesterton's-fence/circle-of-control, not fixed); worked
around with a temp copy of `content/definitions/characters/` plus the palette file at the path
the checker expects, entirely outside the real repo.

**CORRECTION TO SOW-2 s3:** SOW-2 claimed *"`compile-002.test.ts` compiles this exact episode
today."* **That is wrong.** `packages/episode-compiler/tests/fixtures/protocols/002-loops-forever.md`
(144 lines, the file `compile-002.test.ts` actually loads) is a smaller, materially different
draft that shares a slug and filename with the real 426-line
`content/episodes/002-loops-forever.md` but **contains no `rope-jumping` reference at all** —
`grep -n rope-jumping` on the fixture returns nothing. The existing automated test suite has
**zero coverage** of the rope-jump case. I misread "same filename" as "same content" last
session; stated plainly per CLAUDE.md's self-correction norm.

**What the run actually showed, three layers deep:**

1. **TODAY, live: the authored `action: rope-jumping` never survives compilation.** The
   compiled `stageTimeline` has no `rope-jumping` event anywhere. `content/episodes/002-loops-forever.md:218`
   authors `action: rope-jumping` for `profrod` in moment `explain-01` — and `profrod` is
   *also* that moment's `audio.speaker`. `04-resolve.ts`'s `applyCharacterActions()`
   (`04-resolve.ts:522-539`) runs an "auto-speaking" rule with **no check for a pre-existing
   non-idle authored action**: `if (c.id === audio.speaker) { c.action = "speaking"; }`,
   unconditionally. The emitted event for that exact moment is
   `{characterId:"profrod", action:"speaking", momentId:"explain-01", sourceLine:202}` — not
   `rope-jumping`. Calling `resolveActiveVariantForFrame()` exactly as `CharacterDispatcher.tsx`
   does (no `character` arg) at `tMs` inside that window returns
   `activeVariant:"default"`, and `resolveCharacterAsset("profrod","default","base")` resolves
   to `.../profrod/default.svg`. **Prof Rod stands still. Not because a frame id fails to
   resolve — the action never reaches frame-id resolution at all.** This is upstream of and
   independent from RULING-114 s1's finding, and it means: even a schema that fixes the
   frame-id/registry-key mismatch does **not**, by itself, make `002-loops-forever.md` render
   the rope-jump gag — `04-resolve.ts` needs its own fix (or the source needs restructuring
   so a speaking+acting character doesn't collide) regardless of which side of s4 wins.
2. **Even with `character` passed (enabling the branch `resolveActiveVariantForFrame` has for
   exactly this), it throws.** `characterKinematics.ts`'s `cachedActions()` requires
   `ensureActionsLoaded()` to have run first — and **`ensureActionsLoaded` is exported but
   never called anywhere else in the codebase** (`grep -rn ensureActionsLoaded packages/` →
   only its own definition and its listing in `index.ts`). Calling the real function with
   `character` supplied, unloaded, threw exactly the error it's coded to throw: *"Action
   definitions not loaded. Call ensureActionsLoaded() at renderer boot before any frame
   renders."* Neither real call site (`CharacterDispatcher.tsx`, `comic-slides`'s
   `CharacterAdapter.tsx`) passes `character` OR calls the loader — the entire action-resolution
   branch is dead code on BOTH paths that exist today, not just unreached by this one episode.
3. **Only at this third, hypothetical layer does RULING-114 s1's exact finding reproduce.**
   With `ensureActionsLoaded()` called (nothing in the codebase does this) and `character`
   passed (nothing does this either): `resolveActiveVariantForFrame` correctly computes
   `activeVariant:"profrod-jump-2"` at 300ms into the 0.8s window — the pure timing math in
   `resolveActionFrame`/`resolveCursorAtTime` is right. But `resolveCharacterAsset("profrod",
   "profrod-jump-2","base")` **still** resolves to `.../profrod/default.svg` — `resolveAsset`'s
   `ASSETS[id]?.[variant] ?? ASSETS[id]?.["default"]` silently takes the `??` branch because
   `"profrod-jump-2"` is not a key in `PROFROD_STATIC_ASSETS`. This is RULING-114 s1's finding,
   now independently reproduced with a real runtime value instead of a textual absence.

**So there are three independent, stacked reasons `action: rope-jumping` does nothing today**,
and RULING-114 s2's remedy (fail loudly at `03-cross-validate`) addresses only the third. It
would still correctly catch the CURRENT authored mismatch (cross-validate runs on
originally-authored data, before stage 4's override), so s2 is not wrong — but implementing it
alone, and then renaming the YAML's frame ids to match real registry keys, would **still**
produce a silent no-op render, because layer 1 and layer 2 sit between cross-validate and any
actual frame. Whichever way s4 resolves, at least layer 1 (04-resolve.ts) needs its own fix if
the actions system is kept at all (option B), and layer 2 (renderer never wires the action
branch) needs one too.

## 4. RECON (c) — SCHEMA COMPARISON, FIELD BY FIELD

`AnimatedVariant` (`ProfRodTypes.ts:146-153`): `{ frames: string[]; fps: number; loop:
"forward"|"pingpong" }`. `ActionDefinition` (`definition.ts:22-53`, shape of
`rope-jumping.yaml`): `{ actionId; frames: string[]; cyclePeriodSec: number|null; durationSec:
number|null; timingCurve: number[]; endBehaviour: "hold-last"|"return-to-default"|"go-to:X";
compatibleWithCharacters: string[] }`.

| what | `AnimatedVariant` | `ActionDefinition` |
|---|---|---|
| frame refs | `frames: string[]` — **resolved, imported asset values** (webpack-bundled at build time; a bad path is a build error) | `frames: string[]` — **plain lookup-key strings**, resolved through a *separate* registry at runtime; existence is unchecked by design (`resolver.ts`'s own header: "pure math ... no I/O") — this is the exact gap RULING-114 found |
| per-frame timing | `fps: number` — one flat rate, every frame gets `1/fps` sec, uniform | `timingCurve: number[]` — per-frame cumulative fraction, arbitrary easing. `rope-jumping.yaml`'s `[0.10, 0.25, 0.75, 0.90, 1.00]` gives frame 2 (the apex) 50% of total duration — **`fps` cannot express this at all**, not even approximately, without physically duplicating frames in the array |
| duration | **not authored** — cycle length is `frames.length / fps`, derived; changing frame count silently changes duration unless fps is hand-recomputed | `durationSec` (one-shots) / `cyclePeriodSec` (loops) — **authored directly**, independent of frame count |
| loop shape | `loop: "forward" \| "pingpong"` — pingpong is typed but RULING-114 s5 itself notes it's unproven/unused | **no equivalent.** Loop-vs-one-shot is the `cyclePeriodSec`/`durationSec` XOR; no bounce concept exists |
| what happens after | **nothing.** `AnimatedVariant` has no notion of "done" — `loop:"forward"` cycles forever, and there's no one-shot mode at all in the type | `endBehaviour`: `hold-last` \| `return-to-default` \| `go-to:<actionId>` — **chaining into a different action is expressible**; `AnimatedVariant` cannot represent "play once then become something else" |
| identity | none — the `PROFROD_ASSETS` key itself is the identity, coupled 1:1 to one character's registry | `actionId` — a stable name in its own namespace, referenced by `action:` independent of any `variant:` key |
| character scope | implicit — whichever character's registry the value lives in | `compatibleWithCharacters: string[]` — explicit, and checked (`03-cross-validate.ts:295-300`, E221, "rope-jumping is profrod-only for v1") |

**Net: `ActionDefinition` is strictly richer in every dimension except one** — frame-existence
is a compile-time guarantee for `AnimatedVariant` (real imports) and an unchecked runtime string
for `ActionDefinition` (the actual bug). Everything `AnimatedVariant` can express (an ordered
cel list, a playback rate, a cycle/no-cycle choice) is also expressible inside
`ActionDefinition`'s model; the reverse is not true for `timingCurve`, `durationSec`/
`cyclePeriodSec`, `endBehaviour`, or `compatibleWithCharacters`.

## 5. RECON (d) — WHICH MECHANISM REAL CONTENT ALREADY DEPENDS ON

Counted across all 33 files in `content/episodes/`:

- **`variant: rope-jump`** (this stream's new tagged-union mechanism, RULING-102): **ZERO**
  episodes author it. `grep -rn "variant:\s*rope-jump" content/episodes/` → no hits. Two
  non-episode files *mention* the string (`profrodVariantGuard.ts`'s comment admitting it as an
  authorable pose; `character-images.ts`'s comment listing available poses) — neither is
  authored content.
- **`action:` (idle/speaking/rope-jumping)**: **15** raw usages across exactly 3 files —
  `915-fixture-scene-stress.md` (10× `speaking`), `931-fixture-recipe-weather.md` (3×
  `speaking`), `002-loops-forever.md` (1× `speaking` context lines elsewhere, 1×
  `rope-jumping` at line 218). **Of those 15, only the one `rope-jumping` usage exercises
  anything beyond the shared single `"default"` pose** — every `speaking`/`idle` usage resolves
  to the exact same key both mechanisms could serve equally (a plain string works fine for a
  single static pose; neither mechanism's distinguishing feature is being tested by them).

**So the honest count is: real content depends on the actions-system's *multi-frame* feature
exactly ONCE, and that one dependent is currently inert (s3, layer 1) regardless of which way
s4 rules.** The new tagged-union mechanism this stream built has no dependents yet — its only
"user" is the type system and the two static-poster consumers SOW-2 flagged. Migration cost
either direction is therefore small in raw dependent-count, but option A (retire the actions
system) discards a richer timing model with a real, if currently-broken, author already using
it and prose in the episode's own `notes:` describing the timing intent (`endBehaviour:
return-to-default`, the 50%-apex-hold) that a flat-fps `AnimatedVariant` cannot reproduce
without visibly cruder motion.

## 6. WHAT THIS SESSION DID NOT DO (correctly, per RULING-114 s5)
No fps freeze, no render, no `.env`/`SA_MEDIA_ROOT` work — RULING-114 s5 explicitly keeps that
blocked, and this session's own finding (s3, layer 1: the action doesn't even reach the
renderer today) makes clear a render right now would still show nothing to freeze against for
the rope-jump case specifically. `.env` remains absent on this machine (unrelated to the above);
targeted per-package runs were used throughout instead of `make verify`/`make doctor`, per this
session's known environment gap.

## 7. RESTAUFWAND (6, integer, RULING-202 s3) — what is LEFT
  1. **Master rules s4** (A / B / narrower) using s2-s5 above as the evidence base it asked for.
  2. **Independent of which way s4 rules**: `04-resolve.ts`'s `applyCharacterActions()` needs a
     fix if the actions system survives at all in any form (option B or a hybrid) — a speaking
     character's authored action must not be silently discarded (s3 layer 1). This is a NEW
     finding this session, not itself ruled, flagged for Master.
  3. If the actions system survives: the renderer needs `ensureActionsLoaded()` wired at boot
     and `character` passed into `resolveActiveVariantForFrame()`'s call sites (s3 layer 2) —
     currently dead code on both real call sites.
  4. `compile-002.test.ts`'s fixture needs the real rope-jump scene added (or a fixture
     rename/split) — it currently provides zero coverage of this case despite SOW-2's prior
     (incorrect, corrected in s3) claim that it did.
  5. `.env`/`SA_MEDIA_ROOT` provisioned on a renderable machine (still true, still not this one).
  6. Operator render + eyes verdict, fps frozen against whichever mechanism s4 rules live, per
     RULING-102 s3 / RULING-114 s5 (still blocked, correctly).

## CHANNEL AUDIT
All decisions/findings/ruling-requests this session are filed in this SOW chain: yes. The
scratch demonstration script and its throwaway vitest config lived only in the work worktree
(`packages/comic-episodes/scratch-demo/`) and a `/tmp` charactersDir copy — both removed via
`git clean -fd` before this filing; `git status --short` on the work repo is clean and HEAD is
unchanged at `33bc3c64`. No decision or open question was left in chat prose.
