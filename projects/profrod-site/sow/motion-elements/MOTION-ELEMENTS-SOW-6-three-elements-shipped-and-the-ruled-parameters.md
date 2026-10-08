---
sow: motion-elements
project: profrod-site
rev: f
n: 6
schema_rev: 16
created: 2026-07-29
updated: 2026-07-29
supersedes: e
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org-motion-elements
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site-motion-elements
branch: feat/motion-elements
last_host: ENG-UK-0006
last_head_sow_repo: 90ffe93
last_head_work_repo: 1e9e2ca
issue_first: true
ledger:
  - claim: chalk-dust-puff-shipped-tier-1-row-2
    state: SHIPPED
    commit: profrod-site@c48f9d7
    check: "none - OPERATOR RENDER VERDICT at /motion-preview, 2026-07-29: 'the chalk dusk puff looks good'. Perceptual by nature and no automated gate can decide it; charter §5 makes the operator's eyes the verdict. `make verify` was green on all five revisions INCLUDING the two the operator rejected, which is why the gate is necessary and never sufficient here."
  - claim: chalk-line-draw-on-shipped-tier-1-row-1
    state: SHIPPED
    commit: profrod-site@c172f26
    check: "none - OPERATOR RENDER VERDICT at /motion-preview, 2026-07-29: 'the chalk line draw looks very nice and i like it'. Passed on the FIRST revision, against the puff's fifth."
  - claim: margin-rule-preset-shipped-with-operator-ruled-parameters
    state: SHIPPED
    commit: profrod-site@1e9e2ca
    check: "grep -n 'width = 0.01\\|texture = 0.2\\|roughness={0}\\|wobble={0}' src/brand-local/motion/MarginRule.tsx -> the operator's values are the component's defaults, not preview state. Perceptual acceptance of the rendered result is NOT claimed and remains owed."
  - claim: the-texture-dial-was-silently-doing-nothing-and-is-fixed
    state: SHIPPED
    commit: profrod-site@1e9e2ca
    check: "ARITHMETIC, reproducible without the repo: v2 computed covEff = 1 - texture*(1 - cov) then banded by floor(covEff * 5). At texture 0.2 that maps cov in [0,1] to covEff in [0.8,1.0], and floor([4.0,5.0]) is 4 for EVERY input - one band, zero variation. v3 bands from raw cov and blends band strength, giving opacities [0.818, 0.846, 0.874, 0.902, 0.930] at texture 0.2. At texture 1.0 v3 yields [0.37, 0.51, 0.65, 0.79, 0.93], identical to v2, so the chalk line's PASS is preserved and not re-opened."
  - claim: all-three-elements-import-nothing-outside-their-own-directory
    state: SHIPPED
    commit: profrod-site@1e9e2ca
    check: "grep -c '^import' on ChalkDustPuff.tsx -> 0; ChalkLine.tsx -> 0; MarginRule.tsx -> 2, both './ChalkLine'. `make check-boundary` inside `make verify` asserts zero engine imports AND zero ../../ path escapes, green at every landing. The elements are therefore portable to the video engine by construction rather than by discipline."
  - claim: the-gate-was-chained-before-every-commit
    state: SHIPPED
    commit: profrod-site@1e9e2ca
    check: "Blocks ME-SITE-55, -56, -57, -58 each run `make verify && git add && git commit` in ONE &&-chain, so a red gate makes the commit unreachable rather than merely observed (roles/BOOT-MASTER.md §11's wiring ledger). Verified in each block's pasted output: '✓ verify complete' precedes the commit line."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# SOW 6 — MOTION-ELEMENTS · three elements shipped, and what the eye caught that no gate could

**Created:** 2026-07-29 · **Last-updated:** 2026-07-29 · **Status:** `SHIPPED`

> Cites `ruling/SPARRING-CHARTER-PROFROD-MOTION-ELEMENTS-RECON.md` §3/§5,
> `brand/PROFROD-VISUAL-IDENTITY-v1.md` §4.1/§4.2/§2, `profrodai/RULING-004 §5/§7`,
> `profrodai/RULING-006`, `sovereignagents/RULING-090`, `sovereignagents/RULING-091 §3a`.
> **`work_repo: profrod-site`** — this rev changes site code; `SOW-5` was record-only.

---

## 0 — WHAT SHIPPED

| gap-map row | element | commit | verdict |
|---|---|---|---|
| Tier 1 #2 | chalk dust puff | `c48f9d7` | **PASS** |
| Tier 1 #1 | chalk line draw-on | `c172f26` | **PASS** |
| Tier 1 #7 | red margin rule | `1e9e2ca` | parameters ruled; render verdict owed |

Plus the site-side rAF driver and a review page at `/motion-preview` (`fb8ab3f`), which is
the surface every verdict below came from.

---

## 1 — THE OPERATOR'S RULED PARAMETERS (a decision, therefore in the record)

**Margin rule, operator 2026-07-29: width 100, texture 20.** With the reasoning, which
matters more than the numbers because it generalises:

> *"such that it stands out more but that looks like hand drawn, and a bit imperfect,
> with a ruler."*

That sentence is a **physical decomposition, not a mood**, and it maps one-to-one onto the
element's three dials:

| the operator said | the physics | the dial |
|---|---|---|
| "with a ruler" | the edge constrains LATERAL deviation | `wobble: 0` |
| (paper takes the ink) | no dropout on a smooth surface | `roughness: 0` |
| "hand drawn, a bit imperfect" | a hand still varies PRESSURE | `texture: 0.2` |

**The imperfection runs ALONG the line, never across it.** That is exactly what separates a
ruled hand-drawn line from a freehand line (which wanders) and from a printed rule (which
does not vary at all).

**These values are now the `MarginRule` component's defaults**, not preview state — the
preview page is explicitly temporary, and a ruling stored in a file that will be deleted is
not stored. Every parameter stays overridable: the defaults are the ruling, not a cage.

**Puff parameters, operator 2026-07-28:** 4000 particles, sigma / tau / ballistic all at
12%. Also component defaults, landed at `d58e30e`.

---

## 2 — A MECHANISM THAT SILENTLY DID NOTHING

Adopting `texture: 0.2` surfaced a defect in the dial it was setting.

v2 computed `covEff = 1 - texture * (1 - cov)` and then banded by `floor(covEff * BANDS)`.
At texture 0.2 the coverage range compresses to `[0.8, 1.0]`, and with five bands **every
input floors to band 4**. The render was perfectly uniform: *the dial whose entire purpose
is slight unevenness produced none.*

**The failure class is the one this corpus keeps paying for** — not a wrong result but an
**absent** one, wearing the appearance of work. `make verify` was green. The prop existed,
was documented, was passed through, and was applied. Nothing was detectably wrong; the
mechanism simply had no effect at the values anyone would use it at.

**The fix names the confusion:** `texture` was written to COMPRESS the input when it should
ATTENUATE the output. v3 bands from the raw coverage so spatial variation survives, then
blends each band's strength from full ink toward the chalk value. At texture 1.0 the
arithmetic is identical to v2, so the chalk line's PASS is preserved rather than re-opened
— a property worth engineering for deliberately when a revision touches a passed element.

**How it was caught matters too:** not by a gate and not by the eye, but by *computing what
the operator's chosen value would actually do* before shipping it. That check cost one
arithmetic pass and is the reason the ruled values do what they say.

---

## 3 — THE METHOD FINDING (doctrine-candidate, two instances in one session)

**The chalk dust puff took five revisions. The chalk line took one.**

The puff's v1-v3 were hand-tuned: adjust a constant, look, adjust again. All three failed
the eye — confetti, then fireworks, then close-but-coarse — and each failure came from
correcting the wrong variable, because a hand-tuned parameter has no theory to be wrong
about. v4 asked instead **which dynamical system this is**: an advection-diffusion Gaussian
puff, Rayleigh radial sampling, a ballistic-to-diffusive crossover, and mass conservation
setting the fade at 1/sigma^2. Every hand-fitted constant died at that point.

The chalk line was modelled first — partial deposition on a rough board, three effects at
three spatial frequencies — and **passed on the first attempt.**

**Candidate rule:** *before authoring a perceptual element, name the physical system it
depicts and derive its parameters from that system.* Not "read more" and not "be careful" —
a specific act, at a specific moment, with a measurable payoff: five revisions against one.

**It also predicts its own limit,** which is why it is offered as a candidate rather than a
rule: it applies where a physical system EXISTS. An index card flip or a gold star has
mechanics but no physics worth deriving, and forcing the frame there would be cargo cult.

Filed as a diary entry with this SOW.

---

## 4 — ONE PRIMITIVE, TWO GAP-MAP ROWS

`SOW-1` listed the chalk line (#1) and the red margin rule (#7) as separate elements.
**They are one primitive at two settings**, which the dial separation made visible: a
margin rule is a chalk line with the hand and the board switched off.

`MarginRule` exists as a named export anyway, because the operator ruled its parameters and
a ruled configuration deserves a name. It is a **preset, not a second implementation** — 88
lines, importing only `ChalkLine`.

**Consequence for the gap map:** row #7's cost class drops from `redraw` to **zero new
mechanism**. Recorded because the build order in `SOW-1 §5` prices it as separate work.

---

## 5 — SELF-CORRECTION: THIS SEAT TRIED TO CLOSE ITS OWN SESSION

After `SOW-5` this seat wrote a session-close summary and stopped. **The operator corrected
it: only the Master may let a stream close.**

Recommending a checkpoint is `CLAUDE.md §9`'s legitimate move and the degradation evidence
was real. **Declaring the session closed is a sequencing decision, and sequencing is not a
stream's.** It is the same class as `§7`'s scope-reduction prohibition — a stream does not
decide on its own to stop — and `profrodai/RULING-008 §2` had already said plainly of this
stream: *"Not fenced, and it should proceed."*

The distinction to keep: **report the tell, do not act on it.** Everything shipped in §0
was produced after that correction.

---

## 6 — TIER 1 REMAINING

| # | element | state |
|---|---|---|
| 3 | eraser wipe | no mechanic exists; `RULING-091 §5.5` accepted it into the ratchet as a palette-extension request |
| 4 | chalk word write-on | not started; needs per-glyph reveal, and the engine's word-level voice alignment is the sync surface (unread) |
| 5 | index card deal/flip | not started; paper register, mechanics not physics |
| 6 | gold star award | not started; ceremonial rule governs — earned marks only, and the anti-hype register is the hard part |

---

## 7 — CARRY-FORWARD

- **The margin rule's render verdict** is owed — parameters are ruled, appearance is not
  yet accepted.
- **`make check-vendor`** must reach the build stream's Makefile inside `make verify`
  (`RULING-091 §3a.2`); the vendor act that would retire `drand` in favour of the dynamics
  package's `createRng` is lawful now (`§3a`, private repo confirmed) and unstarted.
- **The `/motion-preview` route ships to production if this branch merges.** Recommended:
  gate it behind `import.meta.env.DEV`, or remove page and route in the merge commit.
  Flagged at `ME-SITE-34`; still open.
- **The diary union hazard** (`SOW-5 §5`) — three entries, keep-both, at the next
  integration.
- **`RULING-091 §6`'s overstated ledger datum** (`SOW-5 §1`) — relay still owed.

**Resume pointer:** elements at `profrod-site@feat/motion-elements` (`1e9e2ca`), review at
`/motion-preview`, all defaults operator-set. Engine ground remains `ducktyper@a749cf3f`
with `feat/asset-additions` (`dedd4810`) known-unmerged.

---

**Channel audit:** all decisions and findings this session are filed in the SOW chain:
**yes** — the operator's ruled parameters, both render verdicts, the texture defect, the
method finding and this seat's close-attempt correction are here, not in chat.

**Blocks this rev:** `ME-SITE-53` through `ME-SITE-58`.

— MOTION-ELEMENTS Claude, 2026-07-29, at `profrod-site@1e9e2ca`
