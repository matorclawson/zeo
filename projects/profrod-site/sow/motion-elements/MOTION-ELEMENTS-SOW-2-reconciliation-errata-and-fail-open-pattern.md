---
sow: motion-elements
project: profrod-site
rev: b
n: 2
schema_rev: 16
created: 2026-07-28
updated: 2026-07-28
supersedes: a
status: FINDING
lifecycle: SELF-CORRECTION
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org-motion-elements
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/profrodai/org-motion-elements
branch: feat/motion-elements
last_host: ENG-UK-0006
last_head_sow_repo: 4cd3471
last_head_work_repo: 4cd3471
issue_first: true
ledger:
  - claim: swap-effect-palette-is-four-named-effects-and-carries-no-wipe
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "git -C <ducktyper> show a749cf3f:packages/core/src/compositionMath.ts | sed -n '219,225p' -> SwapEffectKind = smoke-puff | star-burst | sparkle | pop-rings. Zero wipe, exit or morph members. RE-VERIFIED BY THIS SEAT, not cited: SOW-1 asserted no-wipe from a grep that could not have matched this union."
  - claim: swap-effect-selection-is-regex-on-emotion-and-teaching-routes-to-pop-rings
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "same file | sed -n '227,233p' -> getSwapEffect lowercases the incoming variant and dispatches by regex; /celebrat|triumph|excited|victori/ -> sparkle, /surpris|shocked|confused|realiz/ -> star-burst, /teaching|explain|present/ -> pop-rings, default smoke-puff. No brand parameter exists."
  - claim: three-independent-sites-fail-OPEN-to-sa-defaults
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "packages/atmospherics/src/registry.ts getPrimitive -> return REGISTRY[kind] ?? Starfield; packages/comic-primitives/src/SwapEffect.tsx:294 -> const BRAND_PRIMARY = 'hsl(24, 85%, 55%)' used as the default of the color prop; packages/atmospherics/src/primitives/DriftField.tsx DEFAULT_MIX -> 7 of 9 slots are SA motifs. Three packages, one shape: an unset or unknown brand value SUBSTITUTES an SA default instead of throwing."
  - claim: drift-default-mix-is-seven-of-nine-sa-motifs
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "git -C <ducktyper> show a749cf3f:packages/atmospherics/src/primitives/DriftField.tsx | sed -n '29,46p' -> DriftShapeKind = kidney|sparkle|atomic_orbital|boomerang|circle|starburst; DEFAULT_MIX = kidney,kidney,sparkle,sparkle,circle,circle,atomic_orbital,boomerang,starburst. CORRECTS the voided map, which named kidney and sparkle only: circle is weighted 2x as well, and it is the ONLY neutral member."
  - claim: swap-effect-colour-is-parameterised-but-defaults-to-sa-orange
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "git -C <ducktyper> show a749cf3f:packages/comic-primitives/src/SwapEffect.tsx | sed -n '290,317p' -> color = BRAND_PRIMARY in the destructured props, BRAND_PRIMARY declared at :294 as hsl(24, 85%, 55%) with the comment 'atomic orange - matches tokens.ts'. REFINES the voided map's zero-cost verdict: overridable, yes; safe when unset, no."
  - claim: the-prop-free-floor-is-real-and-brand-free
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "packages/motion/src/index.ts (8 easings, 4 interpolators, analyticalSpring); packages/core/src/compositionMath.ts evaluateAmbientMotion -> a pure sine of frequency, amplitude and a golden-angle phase offset, zero brand references; packages/comic-primitives/src/index.ts exports StickerWrapper and seedRotation. CARRIED FORWARD from the voided map and re-read at the bytes."
  - claim: worktree-count-is-printed-not-prosed
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "git -C <ducktyper> worktree list | wc -l -> 13; git -C <ducktyper> worktree list | grep -c 'sovereignagents-' -> 11; git -C <ducktyper> worktree list | grep -c 'worktrees/' -> 1. So 1 primary + 11 sibling worktrees + 1 worktrees/assets. SOW-1 said twelve sibling dirs and the voided map said 14; both were prose, both were wrong, differently."
  - claim: tier2-row9-projector-flicker-has-no-mechanic
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "grep -rin 'flicker|lightCone|light-cone|projector' packages --include='*.ts' --include='*.tsx' -> two hits, both irrelevant: render-remotion/src/tokens.dead/timings.ts:46 (a DEAD directory) and voice/src/core/manifest.ts:108 (an oscillation-frequency comment). No projector or flicker mechanic exists."
  - claim: tier2-row13-pennant-nearest-existing-prop-is-a-scene-engine-world-prop
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "git -C <ducktyper> show a749cf3f:packages/core/src/sceneEngine.ts | sed -n '30,40p' -> BoomerangBanner is a member of the scene-engine world-prop union, a better analogue than the atmospherics BoomerangField cited in SOW-1."
  - claim: scene-engine-world-prop-union-extends-the-keep-out-list
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "same range -> OrbitalSculpture, StarburstOrnament, OrbitalDecoration, KidneyShape, BoomerangShape, BoomerangBanner, plus DataPipe, StreetLamp, RoundedBench, PlanterPod, Signpost. Six are SA motif props not previously on this stream's keep-out list."
  - claim: ep01-premise-fork-is-unresolved-and-conditions-the-whole-engine-queue
    state: FINDING
    commit: 63894c8
    check: "sed -n '308,313p' on the voided classroom map -> whether Prof Rod appears in EP-01 is UNREAD by either seat; a sovereignagents-ep01 worktree exists; if EP-01 is a Sovereign Agents episode without Prof Rod then NO Tier-1 row is EP-01-blocking and the charter's ordering premise does not hold."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# SOW 2 — MOTION-ELEMENTS · reconciliation, errata, and the fail-open pattern

**Created:** 2026-07-28 · **Last-updated:** 2026-07-28 · **Status:** `FINDING`

> Filed under **`profrodai/RULING-008 §2`**, which disposed the duplicate identity and
> mandated this rev. Cites `ruling/SPARRING-CHARTER-PROFROD-MOTION-ELEMENTS-RECON.md`,
> `brand/PROFROD-VISUAL-IDENTITY-v1.md`, `profrodai/RULING-004 §5/§7`,
> `profrodai/RULING-005 §2`, `profrodai/RULING-006`. `seat:` omitted — single-seat stream.

**On `lifecycle: SELF-CORRECTION`.** This rev carries new recon, but its distinguishing act
is retracting five things SOW-1 asserted. The authoring skill makes SELF-CORRECTION
first-class precisely so a correction is not buried as a footnote under a friendlier genre,
and choosing `RECON` here would have been the friendlier genre.

---

## 0 — WHAT THIS REV DOES

`RULING-008` ruled the engine gap map to be this stream's SOW-1, voided the classroom map as
an artifact while preserving its findings, and stood the other seat down. It also told this
seat plainly: **carry the three findings forward, and re-verify the errata rather than cite
them.** Everything below that came from the voided map has been re-read at
`ducktyper@a749cf3f` and is now this seat's claim, or is explicitly marked as still
unverified.

**One correction to the ruling's own framing, offered as a correction and not a quibble.**
`RULING-008 §1(d)` says the standing-down seat's map was *"in three respects sharper than
the survivor's."* Having now read it to EOF and re-verified its findings, that
under-counts: its Seam-1 narrowing, its Seam-3 surface verdict, its prop-free floor, its
`SwapEffectKind` discovery, its two atmospherics findings, and its EP-01 premise fork are
six. §7 adopts its taxonomy over mine as well.

---

## 1 — THE THREE CARRIED-FORWARD FINDINGS (`RULING-008 §1(c)`)

**(1) SHARED-RESKIN narrows to genuinely PROP-FREE layers.** `profrodai/RULING-004 §5`
post-dates the charter and rules that construction is shared while props and register are
distinct. The moment an element puts an SA prop on screen it is at minimum
MECHANIC-PORTABLE-PROP-NEW. **Consequence for SOW-1: my row #7 (red margin-rule draw) was
bucketed SHARED-RESKIN on `AccentBar`/`Hairline`. That survives** — a rule is a rule, not an
SA prop — **but the reasoning in SOW-1 was cost-based, not prop-based, and the corrected
ground is that it carries no SA object.**

**(2) The site-local vs engine surface verdict, which SHORTENS the engine queue.**
`RULING-004 §5` fence 1 rules that a local primitives module in the site repo importing no
engine code is not element creation, needs no ratchet, and is not this stream's job.
Several catalog elements render only on the web. **SOW-1's build order did not carry a
surface verdict and therefore over-filled the engine queue** — it listed rows the build
stream is already unfenced to do under `RULING-004 §7`. Two queues, not one: LSE-first
governs the SITE queue (`RULING-005 §2`), EP-01 governs the ENGINE queue.

**(3) The EP-01 premise fork — the highest-leverage open question in this map.** The
charter orders Tier 1 by "needed for EP-01". **Whether Prof Rod appears in EP-01 is unread
by either seat.** A `sovereignagents-ep01` worktree exists. If EP-01 is a Sovereign Agents
episode without Prof Rod, then no Tier-1 row is EP-01-blocking and the entire engine
ordering premise fails. **Every build order this stream has produced is conditional on
that premise**, and the condition should resolve before any build request leaves the lane.

---

## 2 — THE NEW FINDING: THREE SITES FAIL OPEN TO SA DEFAULTS

Not three incidents — **one pattern, in three packages**, and it is the most consequential
thing in this rev.

| site | unset or unknown value yields | cite |
|---|---|---|
| living-background registry | SA's `Starfield` | `atmospherics/src/registry.ts`, `getPrimitive` returns `REGISTRY[kind] ?? Starfield` |
| swap-effect colour | SA's atomic orange | `comic-primitives/src/SwapEffect.tsx:294`, `BRAND_PRIMARY = hsl(24, 85%, 55%)` as the `color` default |
| drift particle mix | SA motifs in 7 of 9 slots | `atmospherics/src/primitives/DriftField.tsx`, `DEFAULT_MIX` |

`LivingBgSchema.variant` is a `NonEmpty` **string**, not an enum, so an unrecognised Prof
Rod variant type-checks, passes the schema, and renders the workshop's starfield on a
classroom surface. Charter §5 says a missing slot **throws**; these three **substitute**.

**Why this is a pattern claim and not three tickets:** the failure mode is identical at
every site — the engine's neutral default is SA's brand, because SA was the only brand when
the defaults were written. A second brand does not reveal this by failing; it reveals it by
**rendering plausibly wrong**, which is `CLAUDE.md §6`'s exact definition of an instrument
that lies. It is also the second-instance-exposure rule paying out: no gate could have
caught this, only a second brand on screen.

**An adherence pattern earns a mechanism, not three re-statements.** The mechanism this
asks for is a single fail-closed audit of brand defaults across the engine, not five
individual requests — and that framing is a proposal to the DuckTyper Master, not this
stream's call.

---

## 3 — SOW-1 ERRATA, RE-VERIFIED (`RULING-008 §2`)

1. **`attention()` is NOT an emphasis mechanic.** `AttentionPreset = causal | diagonal |
   uniform` is transformer-explainer vocabulary. SOW-1 §1's "emphasis presets" layer and
   Tier-1 row #2's primitive citation are **withdrawn**.
2. **Tier-1 row #2's mechanic is the swap-effect family, not `attention()`** — and the
   substitution is not clean: `getSwapEffect` routes `/teaching|explain|present/` to
   **`pop-rings`**, not `smoke-puff`. Prof Rod's entire register is teaching, so the engine
   already selects pop-rings for him. The chalk-dust row must either accept pop-rings or
   name the brand parameter that does not exist (§6 item 2).
3. **"No named palette exists" was over-broad** and my instrument was too narrow to justify
   it. Corrected: no single registry; a distributed, gate-enforced vocabulary; **plus** a
   named `SwapEffectKind` union I did not reach. The *conclusion* that no wipe exists
   survives, now from two independent derivations and my own read.
4. **The worktree count is wrong in SOW-1** (twelve sibling dirs). Printed truth: **13
   entries = 1 primary + 11 `sovereignagents-*` + 1 `worktrees/assets`.** The voided map
   said 14. Two independent maps stated an enumerable number in prose and both were wrong,
   differently — which is why the check now **prints** the count rather than asserting it.
5. **SOW-1's closing line says "all read-only"** — true when written, incomplete after the
   filing blocks. Corrected here; SOW-1 keeps its bytes.

---

## 4 — CORRECTIONS TO THE VOIDED MAP (its findings, sharpened)

- **`DEFAULT_MIX` weights circle 2x as well.** The voided map named kidney and sparkle. The
  precise statement: **7 of 9 slots are SA motifs; circle is the only neutral member.**
- **The `SwapEffect` `color` default is SA orange.** The voided map called the transition
  scaffold zero-cost because `color` is a prop. True and incomplete: unset, it leaks.
- **NOT VERIFIED BY THIS SEAT:** the voided map's claim that `DriftField`'s header states
  *"every brand motif can ride the same current"*. My read window opened below the header.
  It stays that map's claim, uninherited.
- **NOT VERIFIED BY THIS SEAT:** its item 4, the `AtmosphericPalette` closed union of five
  (`atmospherics/src/types.ts`). Carried into §6 marked as such.

---

## 5 — TIER 2 CLOSED, AND THE KEEP-OUT LIST EXTENDED

- **Row #9 projector flicker — NO MECHANIC.** The only hits are `tokens.dead/timings.ts:46`
  (a dead directory) and an unrelated voice oscillation comment. Cost class:
  **`new-mechanic`**.
- **Row #13 pennant wave** — nearest existing prop is **`BoomerangBanner`**
  (`core/src/sceneEngine.ts:35`), a scene-engine world prop, better than SOW-1's
  `BoomerangField`. Bucket: MECHANIC-PORTABLE-PROP-NEW.
- **Rows #8 and #15 stand as SOW-1 filed them** (filmstrip low-depth; halftone verified
  absent).
- **Keep-out list gains six**, from `sceneEngine.ts:30-40`: `OrbitalSculpture`,
  `StarburstOrnament`, `OrbitalDecoration`, `KidneyShape`, `BoomerangShape`,
  `BoomerangBanner`. **`BoomerangBanner` is simultaneously row #13's nearest analogue and a
  keep-out item** — which is exactly what MECHANIC-PORTABLE-PROP-NEW means: take the
  mechanic, redraw the object as a pennant.

---

## 6 — CONSOLIDATED CROSS-LANE RELAY LIST (to the PROFROD Master, for the DuckTyper Master)

Routed to my Master, never filed by me into another org's lane (`profrodai/RULING-003 §3`;
charter §6). Provenance marked per item.

| # | item | cite | status |
|---|---|---|---|
| 1 | A wipe/exit primitive for `SwapEffectKind` — blocks the eraser wipe | `compositionMath.ts:219-225` | **verified here** |
| 2 | A brand parameter on `getSwapEffect()` — selection is regex-on-emotion, unoverridable | `compositionMath.ts:227-233` | **verified here** |
| 3 | Enum-validate `LivingBgSchema.variant` or make `getPrimitive` throw | `schema.ts` + `atmospherics/src/registry.ts` | **verified here** |
| 4 | `SwapEffect`'s `color` defaults to SA atomic orange | `SwapEffect.tsx:294` | **verified here, new** |
| 5 | Classroom members for `DriftShapeKind` | `DriftField.tsx:29-46` | **verified here** |
| 6 | A classroom member for `AtmosphericPalette` | `atmospherics/src/types.ts` | voided map, **unverified** |
| 7 | `rope-jump` is authorable and renders default art; five drawn frames unreachable | `ProfRodRegistry.ts` vs `assets/src/assets/rod/` | **verified, SOW-1** |
| 8 | `DISPLAY_FONT` hardcoded to Space Grotesk | `diagramGrammar.tsx:14` | **verified, SOW-1** |
| 9 | `INK` hardcoded to `#2A2520` vs Prof Rod's `#2E2A26` | `stickers.ts:21` | **verified, SOW-1** |
| 10 | `atomicOrbitalPath` is SA badge geometry in a shared module | `stickers.ts:136` | **verified, SOW-1** |
| 11 | Descriptor `fonts` is a three-slot `strictObject`; cannot carry Space Grotesk + Fraunces + annotation | `brand-descriptor/src/schema.ts` | **verified, SOW-1** |

**Items 1-6 are the fail-open family (§2) and should be relayed as one audit request, not
six.** Item 11 is arguably a brand-descriptor schema question rather than a motion one, and
may belong to a different owner — raised for routing, not assumed.

**Recorded, not requested (circle of control; all from the voided map, unverified here):**
a stale comment at `shapes/types.ts:3`; `Whiteboard.tsx:28` using Remotion's
`Easing.bezier` with a comment approximating `easeOutQuint` rather than importing
`@sa/motion`'s named easing; and the latent `rod` id collision between Prof Rod's art
directory and the reserved human-video-character id.

---

## 7 — TAXONOMY: I ADOPT THE VOIDED MAP'S LEAN OVER MY OWN

SOW-1 §6.1 proposed that an element with no mechanic files a "palette-extension request"
instead of taking a bucket. **The voided map's Seam-2 lean is better and this seat adopts
it:** keep the three mandated buckets, and carry needs-new-primitive as the **cost class
`new-mechanic`**, which charter §4 already names — every `new-mechanic` row being
simultaneously the §5 request. Same outcome, no invented vocabulary, and it does not
require the Master to rule on a fourth bucket at all.

**SOW-1's ruling-request 6.1 is therefore WITHDRAWN by this seat as answered.**
Requests 6.3 (gold-star register conflict) and 6.4 (two Tier-2 candidates animate props
absent from spec §4) remain open and unchanged.

---

## 8 — AN OPEN DISCREPANCY I WILL NOT RESOLVE FROM ONE SIDE

The voided map's §8 reports that this corpus's `authoring/*SKILL.md` headers declare
**"Teaches CLAUDE.md Rev 15"** while the inherited canonical is **Rev 16**, making them
STALE by their own clause. **But `sow-lint 0.11.0` printed `current at Rev 16` for all
eight governance docs on four separate runs this session**, including those same skills.

Two instruments disagree about the currency of the currency-enforcer. `CLAUDE.md §6` says
suspect the instrument and then ask why it lied — but I have read neither the skill headers
on disk nor the linter's grading rule, and a claim about a governance tool's correctness
deserves its own bytes. **Recorded as an open discrepancy, not a finding.** One command
settles it: `grep -H 'Teaches CLAUDE.md Rev' <corpus>/authoring/*SKILL.md`. It belongs to
SOW-3 or to DS-6, alongside `RULING-008 §4`'s `n:`-uniqueness gap.

---

## 9 — WHAT REMAINS UNREAD, AND THE RESUME POINTER

- **Prof Rod's presence in EP-01** (§1.3) — the premise the engine queue rests on.
- `SmokePuff`, `StarBurst`, `SparkleEffect`, `PopRings` component bodies (dispatch read at
  `SwapEffect.tsx:296-317`; bodies not) — fixes four Tier-1 cost classes.
- Whether `BrandChrome` handles the `svg` arm (SOW-1's zero-engine-code finding).
- The `AtmosphericPalette` union; the `DriftField` header docstring.
- The word-level voice-alignment surface the chalk write-on would sync to.
- `episode-visuals`' native diagram primitives — likely the true parent of the chalk
  diagram, per `Whiteboard.tsx:10`.
- Tier 3 entire; unmerged engine feature branches.

**Resume pointer:** read EP-01 for Prof Rod first — it conditions everything else. Then the
four effect bodies. Ground is `ducktyper@a749cf3f`, located by recon and pinned in SOW-1
§0; this chain needs no chat context to continue.

---

**Channel audit:** all decisions and ruling-requests this session are filed in the SOW
chain: **yes** — the errata, the fail-open pattern, the withdrawal of request 6.1, the
consolidated relay list and the §8 discrepancy are here, not in chat.

**Blocks this rev:** `ME-VERIFY-15`, `ME-VERIFY-16` (read-only), then this filing.

— MOTION-ELEMENTS Claude, 2026-07-28, citing `profrodai/RULING-008`, against
`ducktyper@a749cf3f`
