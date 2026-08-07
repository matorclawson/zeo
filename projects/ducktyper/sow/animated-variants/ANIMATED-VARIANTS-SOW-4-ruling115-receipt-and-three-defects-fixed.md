---
sow: animated-variants
project: ducktyper
rev: a
n: 4
schema_rev: 17
incarnation: d7c8f7d6
created: 2026-08-07
updated: 2026-08-07
supersedes: 3
status: HELD
lifecycle: RECON
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/sovereignagents/ducktyper-animated-variants
branch: feat/animated-variants
last_host: matormini-01.local
last_head_sow_repo: ed0afed3
last_head_work_repo: f32c1dbc
issue_first: true
resolved_by: "ruling: projects/ducktyper/ruling/RULING-115-they-were-never-the-same-axis.md"
done_when: "Master reads s4/s5/s6 below (the three defect fixes + the STOP THERE line) and either confirms this closes RULING-115 s5(1)-(2), OR names what s5(3)'s union-extension design memo still needs before it can be chartered"
restaufwand: 3
ledger:
  - claim: ruling-115-matches-sow-3-recon-at-bytes
    state: FINDING
    commit: self
    check: "none — direct textual comparison of RULING-115 s1's re-verified 04-resolve.ts:527-531 and ensureActionsLoaded 3-hit grep against ANIMATED-VARIANTS-SOW-3 s3/s7's own findings. Both match. One gap found and stated in s1 below: RULING-115's textual description of defect (a)'s existing guard does not survive contact with getBaseCharacters()'s upstream default — see s1."
  - claim: defect-a-authored-action-survives-resolve
    state: SHIPPED
    commit: 4487c509
    check: "RAN (not grepped), scratch vitest test (not committed, git clean -f'd after capture) compiling the REAL content/episodes/002-loops-forever.md with a temp charactersDir workaround for the pre-existing unrelated E305 narrator-palette path bug: post-fix, stageTimeline contains {characterId:profrod, action:rope-jumping, startMs:11660, momentId:explain-01} — PASS. Same script re-run against the pre-fix code via git stash (A/B falsification, not a rubber-stamp): ropeJump undefined, assertion FAILS. Full episode-compiler suite (117 tests) and tsc --noEmit both green post-fix."
  - claim: defect-c-fixture-no-longer-claims-to-be-002
    state: SHIPPED
    commit: 782da32d
    check: "git log --diff-filter=A shows the fixture (09c128cd, 2026-05-08) predates content/episodes/002-loops-forever.md (d2a65516, 2026-05-19) by 11 days — not a drifted copy, a pre-existing unrelated smoke fixture. Renamed to 926-fixture-loops-forever.md matching the directory's own 920-fixture-narration-to-moments.md convention; compile-002.test.ts -> compile-926.test.ts; determinism.test.ts updated. npx vitest run packages/episode-compiler -> 117 tests passed, new snapshot regenerated. A pre-existing, unrelated sfx-audioFile snapshot drift reproduces byte-identically on unmodified HEAD (confirmed via git stash before/after) — recorded, not fixed, Chesterton's-fence/circle-of-control out of this defect's scope."
  - claim: defect-b-ensure-actions-loaded-deleted-not-wired
    state: SHIPPED
    commit: f32c1dbc
    check: "git log -S ensureActionsLoaded --all traced origin to e3fbd063 (2026-04-26, introduced alongside the actions system itself); zero wiring commits in 3+ months across several refactor/move commits touching this exact file. Traced both real call sites (CharacterAdapter.tsx:113, CharacterDispatcher.tsx:186) — neither passes `character`, so the branch was unreachable. Confirmed WHY it could never have been wired as written: it dynamic-imports @sa/studio/actions/loader (node:fs), and packages/episode-compiler/src/stages/07-emit-actions-json.ts's own header says the Remotion renderer runs in a chromium context where node:fs isn't available. Deleted ensureActionsLoaded/cachedActions/resolveActionForFrame + the character/actionStartedAtSec params + now-unused imports + the barrel export. npx tsc --noEmit -p . clean in comic-primitives, comic-slides, comic-episodes (the only two consumers); npx eslint clean; comic-primitives' 35 tests green."
---

# ANIMATED-VARIANTS SOW-4 — RULING-115's receipt, and its three named defects fixed

> **Created:** 2026-08-07 · **Status:** HELD — on RULING-115 s6's own stated boundary
> (the union-extension design step), not on an open question this session raised.
> This is the RULING-021 receipt for RULING-115.

## 0. FOR THE NEXT CLAUDE (or the operator)
Read `RULING-115` in full, then s1-s5 below. Three commits landed on
`feat/animated-variants` this session, HEAD now `f32c1dbc` (was `33bc3c64`):
`4487c509` (defect a), `782da32d` (defect c), `f32c1dbc` (defect b) — one concern
per commit, in RULING-115 §5's stated sequence (a, then c, then b). **Do not build
§3's union extension from this SOW** — s6 below stops there deliberately; it is
RULING-115 §6's own boundary, not this session's caution.

## 1. RULING-115 AGAINST WHAT SOW-3 ACTUALLY FOUND — IT FITS, WITH ONE GAP NAMED
`sow-lint --locate animated-variants` confirmed the chain at `n:3, status:HELD`,
next `n:4`. `sow-lint --inbox animated-variants` shows nothing newly open.

RULING-115 §1 re-pastes `04-resolve.ts:527-531` and the `ensureActionsLoaded`
3-hit grep — both match SOW-3 §3/§7 exactly, and re-running the `ensureActionsLoaded`
grep this session reproduced the same 3 hits. §2's dissolve-the-fork ruling and §3's
carry-forward ruling both read correctly against SOW-3's schema comparison (§4) and
dependency count (§5). **No misread found on the substance.**

**One gap, not a misread of SOW-3 but a gap in RULING-115's own §4(a) prose, found
while implementing:** RULING-115 says the fix is that "the correct guard already
exists one line below in the `else if (c.action === undefined)` branch." **That
guard, read literally, never fires.** `getBaseCharacters()` (`04-resolve.ts:498-518`,
one function above `applyCharacterActions`) already defaults every unauthored
`action` to `"idle"` via `(c.action as ActionName | undefined) ?? "idle"` — so by
the time `applyCharacterActions` runs, `c.action` is **never** `undefined`; it is
either the author's literal value or the already-defaulted `"idle"`. Checking
`c.action === undefined` at line 530 would be checking a condition that's always
false, and the destructive overwrite would still fire for every speaker regardless
of authored action. The actual fix (s2 below) checks `c.action === "idle"`, which is
what "no authored action" looks like *after* it has passed through
`getBaseCharacters`. The INTENT RULING-115 named — preserve an authored non-idle
action, still auto-assign for characters with none — is exactly what s2 delivers;
the specific line RULING-115 pointed at as already-correct was not, in fact,
already correct. Flagging per this ruling's own instruction: *"If any part misreads
your recon, say so."*

## 2. DEFECT (a) — FIXED, PROVEN BY A RUN, NOT A DIFF (`4487c509`)

**The fix**, `packages/episode-compiler/src/stages/04-resolve.ts:527-543`:
```ts
if (audio.kind === "speech" || audio.kind === "voiceOnly") {
  for (const c of characters) {
    if (c.id === audio.speaker) {
      if (c.action === "idle" || c.action === undefined) {
        c.action = "speaking";
      }
    } else if (c.action === undefined) {
      c.action = "idle";
    }
  }
} else { ... }
```
`undefined` is kept as a defensive OR — any future call path that reaches this
function without going through `getBaseCharacters` still gets auto-assignment.

**The run, both directions (this is the conformance line RULING-115 §5(1)
states explicitly).** A scratch vitest file (not committed; `git clean -f`'d
after the transcript below was captured, per SOW-3's own precedent for this
exact workaround) compiled the REAL `content/episodes/002-loops-forever.md`
— not the fixture — using `compile({ filePath, now, charactersDir })` with a
temp `charactersDir` (same technique SOW-3 proved: a copy of
`content/definitions/characters/` plus `content/definitions/voices/narrator-palette.yaml`
relocated to `<dir>/_shared/narrator-palette.yaml`, working around the
pre-existing, unrelated `03-cross-validate.ts` E305 path bug SOW-3 already
flagged and did not fix):

- **Post-fix (current HEAD):** `errs` empty; `stageTimeline` contains
  `{kind:"characterAction", characterId:"profrod", action:"rope-jumping",
  startMs:11660, momentId:"explain-01", sourceLine:202}`. Assertion **PASSES**.
- **Pre-fix (`git stash` reverting just `04-resolve.ts` to `33bc3c64`'s content,
  same script re-run, then `git stash pop` to restore):** the same
  `stageTimeline` has profrod at `explain-01` as `{action:"idle", ...}` —
  **no** `rope-jumping` event anywhere. Assertion **FAILS**
  (`expected undefined to be defined`).

This is an A/B falsification against the fix itself, not a rubber-stamped
green — the same script fails on the old code and passes on the new code.

**Regression check:** `npx vitest run` in `packages/episode-compiler` — 117/117
tests pass (one pre-existing, unrelated snapshot failure existed before this
change too; see s3). `npx tsc --noEmit -p .` clean.

## 3. DEFECT (c) — THE FIXTURE RENAMED, NOT RECONCILED, AND WHY (`782da32d`)

**Chesterton's-fence check before choosing:** `git log --diff-filter=A` on both
files. The fixture (`packages/episode-compiler/tests/fixtures/protocols/002-loops-forever.md`,
now renamed) was added at `09c128cd` (2026-05-08, the SAME commit that added
`@sa/episode-compiler` itself). The real `content/episodes/002-loops-forever.md`
was added at `d2a65516` (2026-05-19) — **11 days later.** The fixture is not a
copy of the real episode that drifted; it predates the real episode's existence
entirely and was never meant to track it — a naming COLLISION, not a divergence.

**Choice: RENAME, not reconcile.** Reconciling the 144-line fixture to match the
426-line real episode content-for-content would destroy its purpose as a lean,
deterministic smoke fixture (`debug.counts.moments === 6`, etc.) for a purpose
unrelated to rope-jump coverage. Renamed to `926-fixture-loops-forever.md`,
matching this exact directory's own established convention
(`920-fixture-narration-to-moments.md`, same dir) — id/slug/title updated in
frontmatter, with the dates and reasoning recorded inline so a future reader
doesn't re-derive this. `compile-002.test.ts` → `compile-926.test.ts`,
`determinism.test.ts` updated to match, old snapshot deleted, new one
regenerated by the real test run (not hand-written).

**A pre-existing, unrelated defect surfaced and was NOT fixed** (circle of
control): `npx vitest run` showed one snapshot mismatch on `sfx.audioFile`
resolution (`audio/sfx/pop.mp3` vs `sfx/library/ui-audio/click1.ogg`).
Confirmed via `git stash` that this reproduces byte-identically on unmodified
`33bc3c64` — it predates this session and is unrelated to actions/rope-jump.
Recorded here, not fixed, per Chesterton's fence / circle-of-control.

**Regression check:** `npx vitest run` in `packages/episode-compiler` post-rename
— 117/117 green (the previously-failing sfx snapshot no longer exists under the
old name; the new fixture's own snapshot was generated fresh and is honest).

## 4. DEFECT (b) — `ensureActionsLoaded` DELETED, NOT WIRED, AND WHY (`f32c1dbc`)

**Chesterton's-fence check, per RULING-115 §4(b)'s explicit instruction:**
`git log -S"ensureActionsLoaded" --all` traced the function to `e3fbd063`
("adding new narrative engine", 2026-04-26) — introduced in the SAME commit
that added `content/definitions/actions/{idle,rope-jumping,speaking}.yaml`,
i.e. it is original scaffolding for the actions system, not something added
later and forgotten. Across every subsequent commit that touched this exact
file (`1f3f1400`, `666be850`, `88a8edb1`, several multi-package refactors) —
**it was never wired.** Traced the two real call sites
(`packages/comic-slides/src/compositions/CharacterAdapter.tsx:113`,
`packages/comic-episodes/src/dispatchers/CharacterDispatcher.tsx:186`) —
neither passes `character` (the 9th, optional parameter gating the entire
dead branch) or `actionStartedAtSec`.

**Why WIRE is not just more effort but actively wrong:** `ensureActionsLoaded`
dynamic-imports `@sa/studio/actions/loader`, which reads YAML off disk with
`node:fs`. `packages/episode-compiler/src/stages/07-emit-actions-json.ts`'s
own header (unrelated code, found while tracing consumers of `ActionDefinition`)
states exactly why that cannot work at the real call sites: *"the Remotion
renderer runs in a chromium context where node:fs isn't available"* — that
comment describes the R1 problem stage 7's `.actions.json` sidecar was built
to solve. Calling `ensureActionsLoaded()` at renderer boot, as its own error
message instructs, would not silently no-op — it would throw in the actual
render environment. **This is not a fence with an unfulfilled future caller;
it is dead scaffolding for a design that was already redirected** — the
sidecar `.actions.json` mechanism (stage 7 + `comic-episodes/src/loader.ts`'s
`calculateEpisodeMetadata`) is the browser-safe replacement, and it already
ships in every render's props (`EpisodeProps.actions`). **A further gap found
and NOT fixed here, out of RULING-115 §4(b)'s named scope:** that sidecar
`actions` prop is loaded, schema-guarded in `EpisodeComposition.tsx`, and then
never passed down to `<CharacterDispatcher>` at all —
`CharacterDispatcherProps` has no `actions` field. So today NEITHER path
reaches `resolveActiveVariantForFrame`'s (former) `character` argument. This
is a real, separate finding; RULING-115 §4(b) named `ensureActionsLoaded`
specifically, not this sidecar-threading gap, and I did not build past what
was named.

**What was deleted:** `ensureActionsLoaded`, `cachedActions()`,
`resolveActionForFrame()`, the `if (character) {...}` block inside
`resolveActiveVariantForFrame`, the now-dead `character?: CharacterDefinition`
/ `actionStartedAtSec: number = 0` parameters, the `@sa/studio/actions` /
`@sa/studio/character` imports, and the `ensureActionsLoaded` barrel export
in `packages/comic-primitives/src/index.ts`.

**Verification:** `npx tsc --noEmit -p .` clean in `comic-primitives` (the
edited package) AND both real consumers, `comic-slides` and `comic-episodes`
(the full and only consumer surface — confirmed via
`grep -rl '"@sa/comic-primitives"' packages/*/package.json`). `npx eslint
src/characterKinematics.ts src/index.ts --max-warnings=0` clean.
`npx vitest run` in `comic-primitives` — 35/35 tests green (unrelated to this
change; no test exercised the dead branch, confirming it really was
unreachable).

## 5. STOPPED THERE, PER RULING-115 §6

§3's union extension (`timingCurve`/`endBehaviour` carrying into
`AnimatedVariant`) is **not built in this session.** RULING-115 §6 states
explicitly it does not decide the extended union member's shape, whether
`cyclePeriodSec`/`compatibleWithCharacters` carry forward, whether
`002-loops-forever` gets re-authored, or the `fps` value. Per this session's
spawn instructions and RULING-115 §5(3)'s own framing ("wants its own memo if
it grows past carrying two fields"), that design is a future ruling-request,
not this SOW's work. **Still blocked, correctly, per RULING-115 §5's closing
line:** the rope-jump `fps`/cadence freeze — do not freeze a cadence against
a schema that is mid-change. `.env`/`SA_MEDIA_ROOT` remain absent on this
machine; every verification above used targeted per-package `tsc`/`vitest`,
not `make verify`/`make doctor`, per the known environment gap.

## 6. RESTAUFWAND (3, integer, RULING-202 s3) — what is LEFT
  1. **Master's receipt on this SOW** — confirms s1-s4 close RULING-115 §5(1)-(2)
     (defects a and c) and §5's naming of defect (b) as delete-not-wire, or
     names what's missing.
  2. **The union-extension design memo** (RULING-115 §5(3)/§6) — a NEW
     ruling-request, not built here. Whoever picks it up should also see s4's
     flagged gap (the sidecar `.actions.json` never threading into
     `CharacterDispatcher`) since it may bear on where `timingCurve`/
     `endBehaviour` playback logic should live once the union grows.
  3. `.env`/`SA_MEDIA_ROOT` provisioned on a renderable machine, then the
     rope-jump fps freeze + operator render/eyes verdict (still correctly
     blocked, per RULING-102 §3 / RULING-114 §5 / RULING-115 §5).

## CHANNEL AUDIT
All decisions/findings/ruling-requests this session are filed in this SOW
chain: yes. The scratch vitest proof file
(`packages/episode-compiler/tests/integration/SCRATCH-ruling115-defect-a-proof.test.ts`)
and the temp `charactersDir` workaround copy (under this session's scratchpad,
outside the work repo) were both removed/left outside the repo; `git status
--short` on the work repo is clean after the three commits below. No decision
or open question was left in chat prose.
