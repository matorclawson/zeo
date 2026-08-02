---
sow: LS-00
n: unknown - pre-schema prose
schema_rev: 16
project: ducktyper
status: CLOSEOUT
lifecycle: DECISION-RECORD
created: 2026-06-16
updated: 2026-06-16
sow_repo: sovereignagents/org
work_repo: unknown - pre-schema prose
requested_by: unknown - pre-schema prose
migrated_by: gemma4:latest · 2026-08-02 · sow-lint 0.26.0
---
# Phase LS — LS-00: Census, Idiom Map & v0 Staging Presets (v2)

**Status:** 🟡 v3 — `register` AND `beat` now FROZEN (§2). Incorporates the §10
corpus-dump review: corpus reality (no legacy episode protocols, §1/§7), the
`pan-left`/`pan-right` enum fix (§5), the corrected fixture registry (§9), and the
bibles' role bank (§4). `variant` is confirmed un-freezable (per-speaker, §3). The
staging table (§5) stays extensible but has no corpus to extend *from* until new
episodes ship — its n=2 ceiling is a corpus property, not a census gap (§7).

**Supersedes** `…-v2.md`. **`beat` and `register` are frozen; LS-01 is cut from
this.**

**Scope / firewall (unchanged).** This is the machine half: census, idiom map, v0
staging presets. It is **not** the gold set or the inter-annotator number — those
are the narrative designer's (SOW §8). An LLM-drafted gold set is a firewall
violation; the LLM probe is scored against the human set and reported separately.

---

## 1. Corpus

- **Production moment protocols:** `001-memory-architecture`, `002-loops-forever`
  (read in full; per-beat staging extracted programmatically).
- **Narration-shape exhibit:** fixture `902` (the "why attention" dialogue).
- **Definition files (read in full):** the four character `voice.yaml`s +
  `narrator-palette.yaml`.

**Corpus reality (§10 finding).** There are **no legacy episode protocols** — the
"legacy-format" files are articles, courses, and workflows; the episode corpus is
exactly `001`, `002`, and fixtures. This splits the gold-set plan into **two
corpora, two purposes**: the **gold set** draws raw `## Story`-shaped narration
from the course lessons / articles (hand-labeled with intent, no staging — they
were never staged), while the **idiom map** (§5) extends only from *staged*
protocols, of which `001`/`002` are the totality. Relay to riverar + the
designer: this is what "10 representative scripts" now means.

**Still needed (§10):** the character **bibles** are in (§4); the staged corpus is
complete at n=2 until new episodes ship.

---

## 2. Tier-1 vocabulary

### 2.1 `beat` — FROZEN (6)

`aside` · `cta` · `explain` · `hook` · `intro` · `realise` (alphabetical). The
§10 dump confirmed the complete 001+002 id census; these six are the totality of
production beats. Formalizes the existing id-prefix convention (`backgroundPlan`
already globs it); LS-03's lint asserts `intent.beat` equals the **first hyphen
segment** of the id (the convention is `beat[-speaker]-NN`, §11). Fixture
mechanism prefixes (`tl`/`nt`/`mx`/…) are not beats.

The fixture-902 four — `observe` · `quip` · `teach` · `try` — are **reserved
candidates, NOT frozen**: 902 is a mechanism fixture, not production vocabulary.
The human gold-set labeling decides whether they are real beats or aliases of
`explain`/`aside` before they enter the enum; `@sa/intent` lists them as
`RESERVED_BEAT_CANDIDATES` so a later addition is deliberate.

### 2.2 `register` — FROZEN (13)

Promote `register` to a typed Tier-1 enum (Decision H1; no parallel `emotion`).
The full definition dump closes the superset. **Frozen set, alphabetical order**
(see §11 for why ordering is fixed):

```
challenge, closing, confused, deadpan, default, excited, explainer,
intro, realising, reveal, urgent, warm-cta, whisper
```

Provenance, computed from the dump (never rename any of these — Rime audition
keying depends on the literals):

- **Defined (voice.yaml + palette), 11:** `challenge, confused, deadpan,
  default, excited, explainer, realising, reveal, urgent, warm-cta, whisper`.
- **Content-used adds 2 → 13:** `intro, closing`.
- **Orphans (used in content, defined nowhere):** `intro`, `closing` — they ride
  the voice router's fallback today. Frozen anyway (superset rule); flagged for
  riverar (finding 4).
- **Dormants (defined, in no `.md` body yet):** `challenge`, `excited`,
  `whisper`. Frozen anyway; they're live voice tunings awaiting use.

**Two annotations the `@sa/intent` registry must carry (encode in LS-01):**
1. **`intro` is a homonym** — also a `beat` (§2.1), different axis. The register
   TagDef's `whenToApply` must disambiguate explicitly (affect/delivery, not
   structural position), and the gold-set work should ask the designer whether
   register `intro`/`closing` are real *deliveries* or beat-names that drifted
   into the register field. The freeze does **not** wait on that answer; if it's
   the latter, the cleanup is a later deliberate migration.
2. **Video-human registers are advisory** — rod's `voice.yaml` is an inert
   placeholder (`audioSource: "video"`, synth skipped, audio from footage). The
   suggester still labels `register` on rod's lines (uniform extraction), but the
   TagDef notes it's advisory for video-human speakers, and LS-10 must exclude
   rod's lines from register-accuracy scoring (no audible ground truth).

---

## 3. Tier-2 vocabulary + the semantic/staging split

- **`mood`** (`MusicMoodEnum`, protocol-level): `calm-explainer` in 001. Tier-2.
- **`bubbleStyle`** (per-beat): `whisper` (asides), `shout` (emphasis), `thought`
  (internal monologue). Beat-correlated (§5).

**The Option-A+ split:**

| Field | Owner | Why |
|---|---|---|
| `variant`/pose, `register`, `bubbleStyle` | **LLM (semantic)** | affect/state, inferable from the line |
| `position`, `size`, `camera`, `scene`, `panelSlot`, `splitScreen` | **rules (v0 staging)** | mechanical staging |

Background is neither — already beat-lowered (§6).

**`variant` is validated per speaker, not frozen globally (§10 finding).** The §10
dump confirms `episode-ir` has `ACTIONS` but **no character-variant enum** —
variant vocabulary (`confused`, `studying`, `pointing`, …) is per-character,
asset-registry-driven (`@sa/assets`, e.g. `MatorVariant`). So variant stays
LLM-suggestable (above) but is validated per speaker against that speaker's asset
variants, like `role` against the character registry — it **never** enters
`@sa/intent`'s frozen enums. The suggester's per-beat constraint set is therefore
`(global intent enums) + (this speaker's variants from @sa/assets)`.

---

## 4. The stage-slot model (renamed from "roles")

> **Naming:** these are **stage-slots**, deliberately *not* "roles" — `role` is a
> character-registry property (`CHARACTER_ROLE_VALUES`, incl. a value literally
> named `teacher`) that we dropped from the per-beat vocabulary. Reusing "role"
> for beat-local placement would reintroduce the collision we just removed.

Each beat resolves to stage-slots, driven by `speaker`:

- **focus** — the lone character (hook/cta/realise-solo).
- **lead** — the explaining speaker on a 2-cast teach beat (was "teacher").
- **shadow** — the tracking listener (was "student").
- **quip** — the aside speaker; takes the prominent slot, prior speakers
  **recede**.
- **panel-a / panel-b** — the two halves of a `splitScreen` realise beat.

**Character roles banked from the bibles (§10):** `mator` = agent-protagonist ·
`profrod` = teacher · `quackster` = foil · `rod` = narrator (status: draft).
Per-beat `role` stays **dropped** (it's a character-registry property, not a
beat field); `guest` is currently unoccupied in the cast.

---

## 5. Idiom map → v0 staging presets

Shipping input for `staging-defaults.ts`. Presets in live `MomentSchema`
vocabulary (`POSITIONS`/`SIZES`/`CAMERA_MOVES`/`SCENE_FIELD_VALUES` — §10 proves
every cell against the constants). Background omitted (from `backgroundPlan`, §6).

| beat | cast | camera | scene | stage-slots (slot: position/size) | delivery |
|---|---|---|---|---|---|
| `hook` | 1 | `push-in` | `inherit` (or `office`/`void` if staged) | focus: `bottom-center`/`lg`; if `scene` is `void`/`office` → `center`/`md` | `frameCaption` |
| `hook` | 2 | `pan-right`/`push-in` | `inherit` | speaker: `right`/`sm`, other: `left`/`sm` | `shout` on spike |
| `intro` | 2 | `pull-back` | `lab` or `inherit` | lead: `left`\|`bottom-right`/`sm`–`md`, shadow: opposite/`sm` | `locationCaption`; `thought` for inner line |
| `explain` | 1 | `hold` (→`push-in`) | `void` or `inherit` | speaker: `center`/`md` (`lg` on headline/gag) | `overlayText` per point |
| `explain` | 2 | `hold` (→`pan-left`/`pan-right` by sweep direction) | `inherit` | lead: mid-row **sweep** `mid-left`→`mid-center`→`mid-right` /`md`; shadow: top-row **same column** /`sm` | `overlayText` on label beat |
| `aside` | 1 | `push-in` | `inherit` | quip: `center`/`sm` | `whisper` |
| `aside` | 3 | `hold` | `inherit` | quip: `bottom-center`/`md`; recede: `mid-*`/`md`, `top-*`/`sm` | `whisper` |
| `realise` | 2 | `push-in`→`hold` | `office`/`inherit` | `splitScreen:true`; panel-a: `left`/`md`+`panelSlot:left`, panel-b: `right`/`md`+`panelSlot:right` | — |
| `cta` | 1 | `pull-back` | `void` | focus: `center`\|`bottom-center`/`lg` | closing `overlayText` (URL) on hold |

**Signature (spec `staging-defaults.ts` for this from day one):**

```
stagingDefault(beat, castSize, speakerSlot, runIndex?) -> Preset
```

The `runIndex?` is load-bearing: the `explain`/2 **sweep** is *stateful* — it
column-walks across successive explain beats, so `beat × castSize` alone is
insufficient. Ship the simple form first (`mid-center`/`top-center`, ignore
`runIndex`); the sweep is then an enhancement, not a signature break. `scene`
is emitted explicitly (or `inherit`) so v0 has no dangling input.

**Anchoring convention:** "in a place" beats use bottom-anchored positions; "on a
stage" (`scene: void`) use centered. Authored staging **always wins** — v0 fills
only unset fields.

---

## 6. Background is already beat-lowered (don't duplicate in v0)

`001`'s `backgroundPlan` is a deterministic `beat-glob → background` map in
production: `hook-*`→`drift-field`/`atomic`/0.30; `intro-*`,`explain-*`→
`diamond-wave-lattice`/`blueprint`/0.40; `aside-*`→`marble-atmosphere`/`lounge`/
0.45; `cta-*`→`gradient-atmosphere`/`solar_radiance`/0.50. v0 **defers** to it.

---

## 7. Coverage & go/no-go

9 `(beat, cast)` idioms from 2 scripts — near the 12–15 target, an encouraging
Option-A+ signal **but n=2, and n=2 is the whole staged corpus** (§1): there are
no legacy episode protocols to pad it, so the idiom map's ceiling is a **corpus
property, not a census failure**, and it can only extend when new episodes ship.
The bar remains coverage across the *representative ten* — which now means the
narration-rich course lessons (§1), not staged protocols. The human gold set +
inter-annotator number remain the gate (§8); the count does not soften that.

---

## 8. What this is NOT

Not the gold set, not the inter-annotator number, not a Decision-D verdict — all
human. Frozen: `beat` (§2.1) and `register` (§2.2). The staging table (§5) is
not frozen — it's extensible, with no corpus to extend from until new episodes.

---

## 9. Fixture spec (LS-owned, ids **920–929 reserved**, `fixture-` prefix)

> **ID range (§10-confirmed):** live ids are **900–913 plus an un-numbered
> `fixture-anchor-group.md`** — the 905–919 block is multiple programs (FX at
> 905/906/913, others at 907–912), not FX alone. **920–929 is confirmed clean and
> LS-reserved.** Canonical registry line: `900–919: coverage fixtures (multiple
> programs) · 920–929: LS`. The un-numbered `fixture-anchor-group.md` is an
> existing convention-breaker — worth a one-line note so it isn't copied. §10's
> `find` lists every live id; the 920 block was verified empty before naming.

- **`fixture-narration-to-moments-920`** — `## Story` in, hand-accepted
  moments-with-`intent:` frozen alongside; the round-trip canary.
- **`fixture-staging-defaults-921`** — one beat per §5 idiom row, narration +
  intent only, asserting v0 fills staging verbatim (the determinism gate for
  `staging-defaults.ts`).
- **`fixture-register-enum-922`** — one beat per frozen register, asserting the
  enum validates every live value (superset guard).

Specs only; the `.md` fixtures are written when LS-06/07 land (they need the
suggester + frozen vocabulary), each via its own uniquely-named tarball.

---

## 10. Freeze recon — COMPLETE (dump landed, 8,089 lines)

The dump below was run and reviewed in full. It closed the `beat` freeze (§2.1),
proved `variant` has no global enum (§3), confirmed every §5 preset cell against
live vocabulary (`POSITIONS` 14, `SIZES`, `CAMERA_MOVES` — which caught the bare
`pan` → `pan-left`/`pan-right` fix now in §5; `inherit` is real in
`SCENE_FIELD_VALUES`), established the corpus reality (§1/§7), and banked the
bibles' roles (§4). Retained for reproducibility:

```sh
{
  echo "===== full protocol inventory (verify the 920-929 block is clean) ====="
  /usr/bin/find content/protocols content/episodes content -name '*.md' -not -name '*.bak' | sort

  echo "===== moment-format protocols: FULL bytes (needed to extend the idiom map) ====="
  # cat in full any protocol whose frontmatter is `format: moments` (there are few)
  for f in $(/usr/bin/find content -name '*.md' -not -name 'fixture-*' -not -name '*.bak'); do
    if grep -q '^format: moments' "$f"; then echo "----- FULL $f -----"; cat "$f"; fi
  done

  echo "===== legacy-format protocols: frontmatter + opening beats ====="
  for f in $(/usr/bin/find content -name '*.md' -not -name 'fixture-*' -not -name '*.bak'); do
    if ! grep -q '^format: moments' "$f"; then echo "----- HEAD $f -----"; sed -n '1,40p' "$f"; fi
  done

  echo "===== character bibles (roles, pose/variant vocabulary) ====="
  for f in content/definitions/characters/*/bible.md; do echo "----- $f -----"; cat "$f"; done

  echo "===== ENUM PROOF — validate every §5 preset cell against live vocabulary ====="
  grep -n 'POSITIONS\|SIZES\|CAMERA_MOVES\|SCENE_FIELD_VALUES\|SCENE_VARIANTS\|LIVING_BACKGROUND' \
    packages/episode-ir/src/constants.ts | grep -v '\.bak'
  echo "--- full const bodies (POSITIONS / SIZES / CAMERA_MOVES / SCENE_FIELD_VALUES) ---"
  sed -n '/export const POSITIONS/,/as const;/p;/export const SIZES/,/as const;/p;/export const CAMERA_MOVES/,/as const;/p;/export const SCENE_FIELD_VALUES/,/as const;/p' \
    packages/episode-ir/src/constants.ts

  echo "===== pose/variant/action: enum or free-form? ====="
  grep -n 'variant\|VARIANT\|pose\|POSE\|ACTIONS' packages/episode-ir/src/constants.ts | grep -v '\.bak'
} > /tmp/ls00-corpus.txt 2>&1
```

Human, in parallel: hand-label the corpus; second labeler on a subset; report the
inter-annotator number — that sets the Decision-D bar.

---

## 11. LS-01 freeze conventions

- **Enum ordering = alphabetical**, for both `register` (§2.2) and `beat` once
  frozen. Rationale: LS-02's round-trip determinism gate (`parse∘serialize ===
  id`) needs a fixed order; alphabetical is stable, review-friendly, and lets a
  future superset addition land deterministically. Document this in the
  `@sa/intent` registry source so it's not re-litigated.
- **`register` TagDef** carries the homonym disambiguation (§2.2 note 1) and the
  video-human advisory (§2.2 note 2).
