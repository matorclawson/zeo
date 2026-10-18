---
sow: motion-elements
project: profrod-site
rev: c
n: 3
schema_rev: 16
created: 2026-07-28
updated: 2026-07-28
supersedes: b
status: FINDING
lifecycle: RECON
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org-motion-elements
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/profrodai/org-motion-elements
branch: feat/motion-elements
last_host: ENG-UK-0006
last_head_sow_repo: dcdcc03
last_head_work_repo: dcdcc03
issue_first: true
ledger:
  - claim: ep01-is-the-why-meetings-golden-episode
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "git -C <ducktyper> log --all --name-only --diff-filter=A | grep -i 'ep01' -> three independent commit messages: 'ep01 golden episode why-meetings first clean compile five beats conforms to ratified directive'; 'question-lane episode template harvested from ep01 golden episode'; and a ruling-082 note that 'ep01 golden episode ir is copied in from the ep01 worktree with provenance'. EP-01 is content/episodes/why-meetings.md, NOT 001-memory-architecture."
  - claim: episode-source-lives-at-the-repo-root-not-under-packages
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "ls -1 <ducktyper>/content -> articles briefs config courses daily-posts definitions episodes jobs notes protocols; ls -1 <ducktyper>/content/episodes | wc -l -> 35. Corroborated by the IR's own provenance: grep -o '\"sourcePath\": \"[^\"]*' on 001-memory-architecture.ir.json -> <worktree>/content/episodes/001-memory-architecture.md"
  - claim: the-engine-ships-three-real-episodes-and-about-thirty-two-fixtures
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "ls -1 <ducktyper>/content/episodes | wc -l -> 35; the non-fixture members are 001-memory-architecture.md, 002-loops-forever.md and why-meetings.md, everything else carrying a 9xx-fixture- or fixture- prefix (git log --all --diff-filter=A on that path enumerates them)."
  - claim: profrod-is-cast-in-001-memory-architecture
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "head -c 600 <ducktyper>/packages/assets/public/episodes/001-memory-architecture.ir.json -> meta.characters is the array [mator, profrod, quackster] and meta.description reads 'Prof Rod walks the three-layer memory pattern that keeps agents grounded'; scene-entity counts grep -o '\"id\": \"<name>\"' | wc -l -> mator 10, profrod 7, quackster 2. A trio episode, Mator-led."
  - claim: smokepuff-is-pure-svg-and-fully-colour-parameterised
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "git -C <ducktyper> show a749cf3f:packages/comic-primitives/src/SwapEffect.tsx | sed -n '1,80p' -> header states pure SVG, no Remotion, no external libraries, body byte-identical to the pre-consolidation version so render diagnostics report zero pixel deltas; function SmokePuff at :28; the color parameter flows into every fill and stroke; geometry is six puff angles [0,52,127,198,261,317], a feGaussianBlur stdDeviation 3, and expand/opacity curves crossing at progress 0.5; randomness is the deterministic dsin helper, not Math.random."
  - claim: thirty-one-tracked-ir-files-carry-an-absolute-local-path
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "grep -rl '\"sourcePath\": \"/Users/' <ducktyper>/packages/assets/public/episodes | wc -l -> 31. Sample: 001-memory-architecture.ir.json carries /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-editorial-design/content/episodes/001-memory-architecture.md - the operator's home path, naming a WORKTREE rather than the primary checkout."
  - claim: the-three-content-trees-are-near-identical-at-this-pin
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "ls -1 content/episodes | wc -l -> 35 on ducktyper main, 35 in the sovereignagents-ep01 worktree, 34 in sovereignagents-editorial-design. Counted, not listed: a head -25 truncation hid the tail of all three listings, and the counts are what made the near-identity visible."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# SOW 3 — MOTION-ELEMENTS · EP-01 identified, row 2 re-priced, and this seat's own bad greps

**Created:** 2026-07-28 · **Last-updated:** 2026-07-28 · **Status:** `FINDING`

> Continues the chain under `profrodai/RULING-008 §1(d)`. Cites
> `ruling/SPARRING-CHARTER-PROFROD-MOTION-ELEMENTS-RECON.md` and
> `brand/PROFROD-VISUAL-IDENTITY-v1.md`. Ground unchanged: `ducktyper@a749cf3f`,
> read-only, no worktree taken in that lane.

---

## 0 — WHAT THIS REV ANSWERS

`SOW-2 §1.3` carried the EP-01 premise fork forward as the highest-leverage open question in
the map: the charter orders Tier 1 by "needed for EP-01," and neither seat had read what
EP-01 is. **It is answered.** This rev also re-prices the cheapest Tier-1 element from the
mechanic's actual body, counts a hygiene defect rather than asserting it, and records three
of this seat's own instrument failures.

**Two operator corrections govern this rev and are recorded as received:** `profrod` always
denotes the CARTOON CHARACTER; the narrator is a separate, voice-only role with no
character. And EP-01 lives in a branch or worktree — which is what sent me looking in the
right place.

---

## 1 — EP-01 IS `why-meetings`, AND THE CHARTER'S PREMISE HOLDS

**EP-01 = `content/episodes/why-meetings.md`**, named in the engine's history as *the ep01
golden episode*. Three independent commit messages establish it: its first clean compile
conforming to the ratified directive; a question-lane episode template harvested from it as
the five-beat mold; and a `ruling 082` note recording that its compiled IR was copied into
main from the ep01 worktree with provenance.

**Prof Rod appears in it.** `why-meetings.actions.json` is among the 51 episode artifacts
matching `profrod` (block `ME-RECON-21 [7]`), and per the operator's correction `profrod`
always denotes the cartoon character. **[INFERRED — one step:** the match is on the actions
artifact and I did not read `why-meetings.ir.json`'s own `meta.characters` array. One
command makes it a direct read: `head -c 600
<ducktyper>/packages/assets/public/episodes/why-meetings.ir.json`. **]**

**Consequence for both maps: the charter's Tier-1 ordering premise HOLDS.** "Needed for
EP-01" is a real constraint against a real episode with Prof Rod in it, so the
needed-by-EP-01-first ordering stands and does not collapse to cheapest-first. `SOW-2 §1.3`
is resolved to that extent; the residual is the one-command read above.

**The engine's shipped corpus is smaller than its file count suggests:** 35 episode source
files, of which **three are real** (`001-memory-architecture`, `002-loops-forever`,
`why-meetings`) and the rest are `9xx-fixture-` / `fixture-` coverage artifacts. An element
build order aimed at "what ships" is aimed at a corpus of three.

**`001-memory-architecture` is a trio episode**, Mator-led: `meta.characters` is
`[mator, profrod, quackster]`, scene-entity counts mator 10 / profrod 7 / quackster 2, and
the description reads *"Prof Rod walks the three-layer memory pattern that keeps agents
grounded."* Prof Rod is established cast in the engine's other real episode too.

---

## 2 — TIER-1 ROW 2 RE-PRICED FROM THE MECHANIC'S BODY

`SOW-1` cited `attention()` for chalk-dust puff and retracted it in `SOW-2 §3.1`. The
mechanic is `SmokePuff`, and having now read its body it is **cheaper than either map
priced it**:

- **Pure SVG.** Its header states no Remotion and no external libraries, and that the body is
  byte-identical to the pre-consolidation version *so render diagnostics report zero pixel
  deltas* — a component built to be verifiable.
- **Fully colour-parameterised.** `color` flows into every `fill` and `stroke`. Supplying
  Chalk White is a prop pass, not a fork.
- **Deterministic.** Randomness comes from a `dsin` helper, not `Math.random` — so a chalk
  variant stays reproducible under the render-diagnostics regime.
- **Geometry:** six puff angles `[0, 52, 127, 198, 261, 317]`, a `feGaussianBlur
  stdDeviation 3`, expand and opacity curves crossing at `progress 0.5`.

**Revised verdict:** MECHANIC-PORTABLE-PROP-NEW, cost class **reskin-to-redraw boundary** —
the mechanic and its colour path are ready; only the particle silhouette is Prof Rod work.
**It is the cheapest Tier-1 element in either map**, and `SOW-1`'s row 7 (red margin rule)
no longer stands alone at the bottom of the ladder.

**Unchanged and still blocking:** `getSwapEffect` routes `/teaching|explain|present/` to
`pop-rings`, and Prof Rod's whole register is teaching. The mechanic is ready; the
*selector* still needs the brand parameter (`SOW-2 §6` item 2).

---

## 3 — THE PATH LEAK, COUNTED

**31 tracked IR files carry an absolute `/Users/riverar/...` `sourcePath`**, naming a
worktree rather than the primary checkout.

This is not accidental tracking. The same `ruling 082` note found in `[6]` records that the
compiled IR is **deliberately durable** — it carries paid, non-reproducible API results,
voice durations and ASR word timings, and is *the only record of what a render consumed*.
So the leak sits inside artifacts the engine intends to keep forever, and the machine-local
path is neither reproducible nor meaningful to any other machine.

**Recorded for the relay list, not acted on** — another Master's lane, and the fix (relative
paths, or a repo-root-relative provenance field) is a decision for whoever owns the compiler.

---

## 4 — THIS SEAT'S INSTRUMENT ERRATA (recorded because a recon that hides its bad greps grades itself)

Four probe failures across `ME-RECON-22` to `ME-RECON-24`, none of which reached a filed
claim, all of which cost a section:

1. **`grep -o '^.\{0,400\}'` failed** — BSD `grep` caps interval repetition at 255.
   `head -c` is the right tool for a byte window.
2. **`grep -n 'const SmokePuff'` missed the declarations** — they are `function SmokePuff`,
   not `const`. Searching the NAME alone, without a guessed declaration form, found all four
   immediately.
3. **`grep` under `packages/` for EP-01 returned zero and I nearly concluded from it** —
   episode source lives at the REPO ROOT (`content/episodes/`). An absence measured in the
   wrong subtree is not an absence. This produced a chat-stated claim that "EP-01 has no
   engine referent," **withdrawn here**; it never entered a SOW.
4. **`ls | head -25` truncated all three content listings** — `why-meetings` sorts last and
   was invisible in every one of them. **The printed counts are what caught it**, which is
   the diary entry filed at `dcdcc03` catching the exact error it was written about, one
   block after landing.

**The pattern in 1-3 is one shape:** a probe built on an assumed form (a regex limit, a
declaration keyword, a directory layout) rather than on the minimum distinguishing feature.
Item 4 is the counter-example — it was caught, and it was caught by a mechanism rather than
by care.

---

## 5 — SESSION HEALTH (CLAUDE.md §9, stated rather than pushed through)

Four instrument failures in three blocks is the degradation tell, not variance. This seat is
still producing verified rows, but its probe design is measurably sloppier than at
`ME-RECON-05`. **This SOW is the checkpoint**; a fresh session should take the next block.
Everything needed to resume is in §6 — no chat context is required, which is the standard
`§9` sets for a handoff.

---

## 6 — WHAT REMAINS UNREAD, AND THE RESUME POINTER

**Start here, one command:** `head -c 600
<ducktyper>/packages/assets/public/episodes/why-meetings.ir.json` — turns §1's single
inference into a direct read of EP-01's `meta.characters`.

Then, in value order:
- `StarBurst` `:104`, `SparkleEffect` `:182`, `PopRings` `:244` bodies — `PopRings` matters
  most: it is what the engine ALREADY selects for teaching.
- Whether `BrandChrome` handles the descriptor's `svg` arm (`SOW-1`'s zero-engine-code
  finding) — still the one result that could move elements off the engine queue.
- `why-meetings.md` itself: the five-beat mold the charter's episode structure refers to.
- The `AtmosphericPalette` union and the `DriftField` header docstring (`SOW-2 §4`,
  uninherited from the voided map).
- Tier 3 entire.

**Ground:** `ducktyper@a749cf3f`, located by recon, pinned in `SOW-1 §0`, confirmed to
contain `feat/ep01` (`merge-base --is-ancestor b64cbac0 a749cf3f` returns 0). Episode source
is at the repo ROOT, not under `packages/` — the single fact that cost this seat the most.

---

**Channel audit:** all decisions and findings this session are filed in the SOW chain:
**yes** — the EP-01 identification, the row-2 re-pricing, the path-leak count, the four
instrument errata and the withdrawn chat claim are here, not in chat.

**Blocks this rev:** `ME-RECON-21` through `ME-RECON-24`, all read-only, then this filing.

— MOTION-ELEMENTS Claude, 2026-07-28, at `dcdcc03`, against `ducktyper@a749cf3f`
