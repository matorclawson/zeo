---
sow: LS-00
n: unknown - pre-schema prose
schema_rev: 16
project: ducktyper
status: STALE
lifecycle: DESIGN-MEMO
created: 2026-06-16
updated: 2026-06-16
sow_repo: sovereignagents/org
work_repo: unknown - pre-schema prose
requested_by: unknown - pre-schema prose
migrated_by: gemma4:latest · 2026-08-02 · sow-lint 0.26.0
---
# Phase LS — LS-00: Census, Idiom Map & v0 Staging Presets

**Status:** 🟡 DRAFT v0 — seeded from the live corpus available today (`001`,
`002`, fixture `902`, the voice configs + narrator palette). The *structure* and
the 001/002-derived presets are real human staging data and will not be
invalidated by a larger corpus — only extended. **Do not freeze** the beat or
register enums, or the staging table, until §10's corpus + bibles + register
dump land.

**Scope / firewall.** This memo is the machine-producible half of LS-00: the
census, the idiom map, and the v0 staging presets (shipping input for
`@sa/narrative-author/src/staging-defaults.ts`). It is **not** the gold set. Per
SOW §8, the hand-labeled gold set and the inter-annotator agreement number are a
**human** deliverable (a narrative designer labels ~10 scripts; a second labels a
subset). An LLM-produced gold set is a firewall violation. The LLM probe, when
run, is scored against the human gold set and reported separately — never merged.

---

## 1. Corpus (what this draft is grounded in)

- **Production moment protocols:** `001-memory-architecture`, `002-loops-forever`
  (read in full; per-beat staging extracted programmatically).
- **Fixture (narration shape, not staging):** `902-attention-video-overlay`
  (the Rod/ProfRod/Mator/Quackster "why attention" dialogue — the worked
  before/after exhibit SOW §8 calls for).
- **Definition files (read in full, not grepped):** the four character
  `voice.yaml`s + `narrator-palette.yaml` (registers).

**Still needed to be representative** (see §10): the `format: legacy` protocols,
any other moment protocols, and the character **bibles** (roles, pose/variant
vocabulary).

---

## 2. Tier-1 vocabulary — census (candidate enums)

### 2.1 `beat` (the moment-id prefix, already load-bearing)

The id prefix is already a semantic beat label, and `backgroundPlan` already
globs on it (`explain-*`, etc.) — so this formalizes an existing convention
rather than inventing one. Union observed across production + fixture 902:

`hook` · `intro` · `explain` · `aside` · `realise` · `cta`
(+ fixture-902 narration-shape variants `teach` · `try` · `quip` · `observe`)

**Recommendation (per SOW §16):** `beat` *formalizes* the prefix — the id keeps
its prefix, `intent.beat` makes it typed, and a lint asserts they agree
(ships with LS-03). Fixture-only mechanism prefixes (`tl`, `nt`, `mx`, `cb`,
`sb`, `ct`, etc.) are **not** beats — they're coverage-fixture ids, excluded.

### 2.2 `register` (the affect axis — promote, don't add `emotion`)

Decision H1: promote `register` from free-form `NonEmptyString` to a typed
Tier-1 enum. **Lower bound = 13** (the strict superset must never rename a live
value — Rime audition keying depends on it):

`default` · `explainer` · `confused` · `realising` · `excited` · `reveal` ·
`warm-cta` · `challenge` · `deadpan` · `whisper` · `urgent` · `intro` · `closing`

`excited` (mator), `whisper` (quackster/palette), and `challenge` (profrod) never
appear in any `.md` body — they live only in the definition files, which is
exactly why §10's full read gates the freeze. **Pending:** rod's `voice.yaml`
registers + any past the earlier truncation (`/tmp/ls_register_freeze.txt`).

---

## 3. Tier-2 vocabulary + the semantic/staging split

- **`mood`** (protocol-level tone, already typed `MusicMoodEnum`):
  `calm-explainer` seen in 001; the enum is live. Tier-2, authorable.
- **`bubbleStyle`** (per-beat delivery): `whisper` (asides, both protocols),
  `shout` (emphasis), `thought` (internal monologue / voiceOnly). Idiomatic,
  beat-correlated (see §5).

**The load-bearing split (Option A+).** Two kinds of per-character field live in
a moment today, and LS draws the line between them:

| Field | Owner | Why |
|---|---|---|
| `variant` / pose (`confused`, `studying`, `pointing`, `typing`, `thumbs-up`, `scaling`, `celebrating`, `working`, `default`) | **LLM (semantic)** | emotional/narrative state — what the character *is doing*, inferable from the line |
| `position`, `size`, `camera`, `scene`, `panelSlot`, `splitScreen` | **rules (v0 staging)** | mechanical staging — the cinematographer's job, not the author's |

`register` and `bubbleStyle` are also LLM-side (affect/delivery). Background is
neither — it's already beat-lowered (§6).

---

## 4. The role model (how v0 assigns slots)

Every observed beat resolves to a small set of **roles**, and the speaker drives
the assignment:

- **focus** — the lone character on a 1-cast beat (hook/cta/realise-solo).
- **teacher** — the explaining speaker on a 2-cast teach beat.
- **student** — the listener, tracking the teacher.
- **aside-speaker** — the character delivering a quip; takes the prominent slot,
  prior speakers **recede**.
- **panel-a / panel-b** — the two halves of a `splitScreen` realise beat.

Role is derived from `speaker` + who else is present (and, later, the character
registry). v0 maps `(beat, cast-size, who-speaks)` → a slot preset below.

---

## 5. Idiom map → v0 staging presets

The centerpiece: the shipping input for `staging-defaults.ts`. Presets are in
live `MomentSchema` vocabulary (`POSITIONS`, `SIZES`, `CAMERA_MOVES`). Background
is omitted here — it comes from `backgroundPlan` (§6).

| beat | cast | camera (default) | slot preset (role: position/size) | delivery hints |
|---|---|---|---|---|
| `hook` | 1 | `push-in` | focus: `bottom-center`/`lg` (or `center`/`md` on a `void`/`office` stage) | `frameCaption` opener |
| `hook` | 2 | `pan-right` / `push-in` | speaker: `right`/`sm`, other: `left`/`sm` | `shout` for the spike beat |
| `intro` | 2 | `pull-back` | teacher: `left` or `bottom-right`/`sm`–`md`, student: opposite/`sm` | `locationCaption`; `thought` for an internal line |
| `explain` | 1 | `hold` (→ `push-in` to emphasize) | speaker: `center`/`md` (`lg` on the gag/headline beat) | `overlayText` per labeled point |
| `explain` | 2 | `hold` (→ `pan` on lateral move) | teacher: mid-row **sweep** `mid-left`→`mid-center`→`mid-right` across beats /`md`; student: top-row **same column** /`sm` | `overlayText` on the label beat |
| `aside` | 1 | `push-in` | aside-speaker: `center`/`sm` | `whisper` |
| `aside` | 3 | `hold` | aside-speaker: `bottom-center`/`md`; prior speakers recede: `mid-*`/`md`, `top-*`/`sm` | `whisper` |
| `realise` | 2 | `push-in` → `hold` | `splitScreen: true`; panel-a: `left`/`md` (+`panelSlot: left`), panel-b: `right`/`md` (+`panelSlot: right`) | — |
| `cta` | 1 | `pull-back` | focus: `center` or `bottom-center`/`lg` | closing `overlayText` (URL) on the hold beat |

**Notes for the v0 implementer.**
- The `explain`/2 **sweep** is the richest idiom (001's "three layers as three
  places on screen"): teacher walks `mid-left → mid-center → mid-right` across
  the three explain beats, student shadows one row up in the same column. v0 may
  ship the simple form (`mid-center`/`top-center`) and add the index→column
  sweep as a first enhancement; both are in-vocabulary.
- **Anchoring convention:** "in a place" beats use bottom-anchored positions
  (`bottom-left/center`); "on a stage" beats (`scene: void`) use centered
  (`center`, `mid-*`). The `scene`/`camera` pairing tracks this.
- Authored staging **always wins** — v0 only fills fields the author left unset.

---

## 6. Background is already beat-lowered (do not duplicate in v0)

`001`'s frontmatter `backgroundPlan` is a deterministic `beat-glob → background`
map, already in production:

| beat glob | variant | palette | opacity |
|---|---|---|---|
| `hook-*` | `drift-field` | `atomic` | 0.30 |
| `intro-*`, `explain-*` | `diamond-wave-lattice` | `blueprint` | 0.40 |
| `aside-*` | `marble-atmosphere` | `lounge` | 0.45 |
| `cta-*` | `gradient-atmosphere` | `solar_radiance` | 0.50 |

v0 staging should **defer** background to `backgroundPlan` (or emit the same
beat-keyed defaults for protocols that lack one), not re-decide it per moment.

---

## 7. Coverage & go/no-go

- **Idiom count so far:** 9 distinct `(beat, cast)` idioms from 2 production
  scripts — already near the SOW's 12–15 target, suggesting the idiom space is
  small and tractable (a good early signal for Option A+).
- **Go/no-go (SOW §8) — still pending the human half:** idiom coverage ≥ ~80%
  of beats, and inter-annotator agreement as the Decision-D ceiling. Neither is
  decided by this memo.

---

## 8. What this memo is NOT

It is not the gold set, not the inter-annotator number, and not a Decision-D
verdict. Those are human. It is also not frozen: §2/§5 are candidates pending §10.

---

## 9. Fixture spec (LS-owned, ids 905+, `fixture-` prefix)

To exercise the suggester + v0 staging once they exist (LS-06+), three fixtures:

- **`fixture-narration-to-moments-905`** — a `## Story` narration input with the
  hand-accepted moments-with-`intent:` output frozen alongside; the round-trip
  canary.
- **`fixture-staging-defaults-906`** — one beat per idiom row in §5, narration +
  intent only, asserting v0 fills the table's staging verbatim (the determinism
  gate for `staging-defaults.ts`).
- **`fixture-register-enum-907`** — one beat per frozen register, asserting the
  promoted enum validates every live value (the superset guard).

These are specs; the `.md` fixtures are written when LS-06/LS-07 land (they need
the suggester + the frozen vocabulary), and shipped via their own uniquely-named
tarballs.

---

## 10. To freeze (recon needed)

A single read-in-full dump lets §2/§5 graduate from draft to frozen:

```sh
{
  echo "===== full protocol corpus ====="
  /usr/bin/find content/protocols content/episodes -name '*.md' -not -name '*.bak' | sort
  echo "===== legacy + any other moment protocols (full) ====="
  for f in $(/usr/bin/find content -name '*.md' -not -name 'fixture-*' -not -name '*.bak'); do
    echo "----- $f -----"; sed -n '1,40p' "$f"   # frontmatter + first beats per file
  done
  echo "===== character bibles (roles, pose/variant vocabulary) ====="
  for f in content/definitions/characters/*/bible.md; do echo "----- $f -----"; cat "$f"; done
  echo "===== where pose/variant/action vocab is defined (enum or free-form?) ====="
  grep -rn 'variant\|VARIANT\|pose\|POSE\|action' packages/episode-ir/src/constants.ts | grep -v '\.bak'
} > /tmp/ls00-corpus.txt 2>&1
```

Plus the already-requested `/tmp/ls_register_freeze.txt` (rod's registers + the
narrator palette in full) to close the register superset.

Human, in parallel: the narrative designer hand-labels the corpus; a second
labels a subset; report the inter-annotator number. That, not this memo, sets
the Decision-D bar.
