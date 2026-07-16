# phase-sp HANDOVER -- Spoken-Form Notation (for the next Claude)

You are picking up **phase-sp**: making the math in arXiv-explainer episodes both
*sound* right (verbalized for TTS) and *look* right (rendered, voice-synced
highlight). **Stage 1 and Stage 2 are built and MERGED into `feat/54-arxiv`.** New
work starts in a **fresh worktree forked from `feat/54-arxiv`**; the old
`feat/sp-spoken-form` branch is **retired** -- not a base for anything. Read this top
to bottom before touching anything.

---

## 0. TL;DR -- current state

- **Stage 1 (verbalizer)** and **Stage 2 (emit-notation)** are built and **merged
  into `feat/54-arxiv`** (the integration tip). The data/sync layer is proven.
- **New worktrees branch from `feat/54-arxiv`.** `feat/sp-spoken-form` and its
  pre-merge SHAs are history -- do not base work on them.
- The **notation card** (visual presentation) is the main open thread, and it has
  been **redirected**: extract the HUD's existing KaTeX component, do **not** reinvent
  it (§4 / §5 below). Rev G's "build a card from `CodeBlock`" is superseded.

---

## 1. How we work (the operating protocol -- read this first)

**Relay model.** You (Claude) have **no direct repo access**. The human operator
(riverar) runs everything and pastes results back. You produce scripts and documents;
the operator executes.

**Recon (reading the repo).** Write **read-only, branch-guarded, ASCII-only `.sh`**
scripts. The operator sha-verifies and runs them, pastes output. Rules:
- Guard the branch (whatever your new worktree is on) and bail if wrong.
- Read-only: no writes, no git mutations.
- ASCII only. macOS BSD `grep` has **no `-P`**; use `perl`/`grep -P` only in your own
  sandbox container, never in operator-run scripts.
- New worktrees are **git worktrees** -- `.git` is a *file*, not a directory. Detect
  rebase/merge state with `git rev-parse --git-path rebase-merge`, **never**
  `[ -d .git/rebase-merge ]` (it silently fails in a worktree -- this bit us once).

**Deliverables (scripts / tarballs).** Everything runnable goes to
`/mnt/user-data/outputs/` via `present_files`, with a sha256 verify-and-run
incantation the operator pastes:
```bash
WANT=<sha>; GOT=$(shasum -a 256 ~/Downloads/<file> | awk '{print $1}')
[ "$GOT" = "$WANT" ] && echo "verified" && bash ~/Downloads/<file> || echo "sha mismatch"
```
You compute the sha; the operator verifies before running. Non-negotiable -- it's how
integrity holds across the relay.

**Edits (apply scripts).**
- **Idempotent** (re-run = no-op).
- **`.sa-bak`-once** before the first edit (`*-bak` / `*.sa-bak` are gitignored --
  never commit them).
- **Count-checked anchored edits**: match an exact old snippet appearing **exactly
  once**; if the count isn't 1, FAIL loudly (an anchor mismatch is a STOP, not a guess
  -- a half-applied all-or-nothing script that writes nothing is the correct
  fail-closed behavior).
- **Never `git add -A`** -- explicit paths only.
- **Never auto-push.** Commit only when the operator asks; never push.
- **Prove before you ship.** Sandbox-prove pure logic by *running* it (red->green)
  before any tarball; prove apply scripts against a mock tree first.

**Build-to-`.strict()`**; respect the repo's **STRICT eslint**
(`no-unnecessary-type-assertion`, no-duplicate-string).

**Master + SOWs.** Scope/design forks go to **Master** as markdown revs in
`sow/spokenform/`; the operator relays rulings. Keep the SOWs clean -- record rulings
and state, don't pile speculative proposals in.

**Verdicts use the real render**, and we now prefer the **harness + `fixture-diff`**
over eyeballing near-identical midpoint stills.

---

## 2. What the feature is

Math notation flows into Rime TTS as raw characters today, so the voice says "dollar
sign x caret two" wherever there's math. phase-sp fixes this in two stages:

- **Stage 1 -- verbalizer.** Before synth, inline `$...$` in narration is rewritten to
  speakable English (`$x^2$` -> "x squared"). Display keeps the rendered math; only
  the spoken form diverges. Fail-closed guard `05.55-no-raw-notation-in-rime`
  hard-fails any `$` reaching TTS.
- **Stage 2 -- emit-notation.** The *same* `$...$` also auto-emits a voice-synced
  `notationVisual` (rendered formula + per-term `\term{}` highlight that tracks the
  spoken word).

The rule-based-vs-LLM fork was ruled **hybrid**: deterministic rules for the
mechanical cases, an optional injected LLM fallback port for novel display math
(shape-only today; no live LLM wired).

---

## 3. Where we stand

- **Stage 1 + Stage 2 are merged into `feat/54-arxiv`** (completed in a separate
  session with another Claude). `feat/54-arxiv` is the tip; **new worktrees fork from
  it.**
- **Data/sync layer proven** (before the merge, and re-confirmed on the rebased tree):
  - `dead-highlight (925)`: 4 auto-emitted anchors, **0 dead** -- the highlight tracks
    the spoken word, and it survived the foundation (grounding + WorldProps GROW)
    landing underneath.
  - `905-noclobber`: **0 synthetic** -- the canonical 905 reference stays untouched.
- The full materializer suite is **green beyond the documented baseline**. (During the
  merge, stale pre-stage-2 test assertions in `verbalize-process-event` and
  `compose-materialize` -- which still pinned the old return shapes / stage chain --
  were brought up to the shipped shape. That work is done; it is not yours to redo.)
- The old branch and its pre-merge SHAs, the safety branch, and the rebase mechanics
  are **history** -- ignore them.

---

## 4. Open threads -- SOW relevance check (Rev F, Rev G)

**Rev F (stage-2 pure core) -- HISTORICAL / RESOLVED.** Its open fork -- the power
anchor (base symbol `x` vs operation word) -- was **ruled by Master: the OPERATION
WORD** (`squared`/`cubed`/`power`), and that's implemented and shipped. Rev F's own
recommendation (`x`) was overridden. No open action; keep for history.

**Rev G (stage-2 verdict + presentation fork) -- PARTIALLY SUPERSEDED.**
- Sync findings (§1-3) still hold (dead-highlight green even post-foundation). The
  presentation gap -- the auto-emitted formula renders as **bare KaTeX with no
  container** -- is real and OPEN.
- Emit omission bugs (§4): `displayMode: true` was FIXED and shipped (the sum now
  stacks its limits). The `speakerId` positioning is **moot** -- the panel engine
  already places the formula in a top band (not the dead-center fallback), and the
  green dead-highlight confirms placement is fine.
- **The card fork (§5) is SUPERSEDED by §31 below.** Do not build a `NotationCard`
  from `CodeBlock`. The ownership / re-skin-905 / breadth questions are dissolved by
  the extract-engine-inject-brand split: a per-consumer injected box lets 905 / HUD /
  SP each style their own, so nothing shared gets re-skinned.
- **Bubble shows raw `$...$` (§6) -- STILL OPEN**, a separate sub-issue. The verbalizer
  rewrote the *voice* but not the bubble's *display* text, so the bubble prints raw
  `$Q$`. Recon the bubble dispatcher to decide: render `$...$` inline as KaTeX, or show
  the verbalized form. Don't fold it into the card work.
- **Deferred (still valid, low priority):** stage-1.5 code-narrated fold (the guard
  hard-fails it; 925 has none); FallbackPort anchor-growth (lands with the live LLM
  port).

> These are the threads as SP stood at handover. Now that everything is integrated in
> `feat/54-arxiv`, **confirm current priority with the operator/Master before
> starting** -- the order below may have shifted.

---

## 5. THE §31 REDIRECT -- the card is an EXTRACTION, not a reinvention

Master's note §31 (and the §28 "engine vs brand" seam doctrine) governs the card:

> A KaTeX-box-with-highlighting component **already exists in the HUD**. SP was about
> to reinvent it. Single-source doctrine forbids that. **Extract the *engine* (math
> typesetting -- universal) out of the HUD into a shared primitive**, leaving the
> *brand/context* (the box, highlight styling, HUD context) as **injected config**. SP
> then consumes the extracted primitive with SP's own styling injected.

Concretely, **before writing a line of card code**:
1. **Grep all KaTeX usage.** At least two surfaces exist already:
   `episode-visuals/notation/Equation.tsx` (a *bare div* that already does KaTeX +
   `\term` highlighting) and the **HUD's KaTeX box** (styled box + highlighting).
   Reconcile under single-source -- don't add a third.
2. **Read how the HUD consumes its box.** Decide the boundary: shared typesetting
   *engine* vs HUD-injected *box/brand*.
3. **Extract the engine** to a shared primitive; SP consumes it injecting SP's box
   styling (the "card" the operator wants).
4. **Verify via the notation harness + `fixture-diff`, not eyeballing.**
   `make studio-harness HARNESS_PKG=notation` to tune live; `make fixture-capture` /
   `make fixture-diff` to prove the change with a pixel diff; add a harness case.

This supersedes Rev G §5 entirely: the bare-KaTeX gap is still the problem; the
*solution* is "extract + inject," not "build a new card."

---

## 6. Reference card (locations, commands, byte-facts)

*Paths are as-of the SP work in the materializer package; package paths normally
survive a merge, but verify against `feat/54-arxiv` on first recon.*

**Repos.** Code lives under `packages/` in the `sovereignagents` repo; SOWs in the
sibling SOWs repo, revs in `sow/spokenform/`. New worktrees fork from `feat/54-arxiv`.

**SP code:** `packages/episode-materializer/src/` --
`verbalize/{to-spoken-form,process-event,stage}.ts` + `verbalize/guard/`,
`emit-notation/{types,synth,stage,index}.ts` (+ tests), `retime/stage.ts` (exports the
shared `stableTimeSort`), `materialize.ts`, `index.ts`.

**Render path (read it; NOT SP's package):**
`episode-visuals/notation/Equation.tsx` (bare div; KaTeX + `\term` highlight; forwards
only `style`), `comic-episodes/dispatchers/NotationDispatcher.tsx` (renders
`<Equation>`, positions via `speakerId` -> settled rect, else `speakerPosition`, else
centered), `codeblocks/CodeBlock.tsx` (the card pattern), and the **HUD's KaTeX box**
(to be located -- §5).

**Gates (gitignored scratch):**
`.sp2-gates/{gate-dead-highlight,gate-905-noclobber}.mjs`.

**Fixtures:** `925-fixture-spoken-form-notation` (SP's; Q-phrase, sum-chain, x^2 power,
\cdot token), `905-fixture-notation-text-coverage` (the **canonical reference -- keep
byte-identical**, proven by the no-clobber gate).

**Commands:** materialize = `make episode-materialize episode=<slug>`; stills/verdict =
`make episode-midpoints episode=<slug>`; typecheck = `npm run typecheck -w
@sa/episode-materializer`; full gate = `make verify-full`; notation harness =
`make studio-harness HARNESS_PKG=notation`; visual diff = `make fixture-capture` /
`make fixture-diff`.

**Byte-facts (banked):**
- The **bubble** event carries `speaker` (id) + timing + `sourceLine` -- **not** grid
  position. The **voice** event has **no** `sourceLine`.
- Highlight requires `\term{}` *in the latex*; `termBindings` alone bind to nothing.
- The dispatcher positions notation via `speakerId` -> settled rect (primary),
  `speakerPosition` hint (fallback), else centered.
- `*.ir.json` under `packages/assets/public/episodes/` is gitignored; `*.actions.json`
  there is **tracked** (so materialize dirties it -- restore after gating).

---

## 7. First actions for the next Claude (in order)

1. **Fork a fresh worktree from `feat/54-arxiv`** (never the retired
   `feat/sp-spoken-form`). Confirm the branch/tip with the operator before recon.
2. **Confirm current priority** with the operator/Master -- the open threads in §4 are
   where SP stood at handover; integration may have reshuffled them.
3. **The card, per §5 (§31):** grep KaTeX usage, read the HUD box, decide the
   engine/brand boundary, extract the shared primitive, SP injects its styling. Verify
   in the harness with `fixture-diff`. **Do NOT build from `CodeBlock`.**
4. **The bubble-`$` sub-issue** (Rev G §6): recon the bubble dispatcher; decide
   inline-KaTeX vs verbalized-text.

Work the way §1 describes: read real bytes before authoring, sandbox-prove pure logic,
ship sha-verified idempotent scripts, file forks to Master, never push.
