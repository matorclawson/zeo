---
id: "916"
slug: fixture-directional-facing
format: moments
series: "Sovereign Agents"
title: "Fixture — Directional Facing (shirt print stays correct when facing right)"
description: |
  Acceptance + regression fixture for Phase DF (directional facing & character
  asset resolution). The renderer auto-flips a character so they face the action
  when standing on the right (shouldFlip = isRightSide !== flip). Mirroring an
  <img> mirrors EVERYTHING — including ProfRod's "Rod" shirt print, which read
  "boЯ" in production stills for weeks. DF-01 fixed that with dedicated -right
  artwork selected by a single resolver seam (resolveFacing in @sa/assets):
  facing right + dedicated art → swap the asset, no CSS mirror, print correct;
  facing right + no dedicated art → keep base + CSS mirror (the documented
  fallback until that pose's art lands); facing base → base, no mirror.

  This fixture is the human eyeball on that resolver, and the standing
  regression instrument for every future art drop (DF-04 intakes): as each
  remaining -right pose lands, its fallback beat below flips from
  "expected-MIRRORED" to "expected-correct" in the checklist.

  Beats sweep the matrix on purpose:
    - profrod speaking at LEFT (base art, print "Rod")
    - profrod speaking at RIGHT (default-right + the three mouth-*-right assets,
      print "Rod", NOT mirrored) — the money shot
    - profrod CENTER (base art)
    - a flip:true authored-override beat (author forces the mirror the other way;
      direction is still renderer-derived from position XOR flip)
    - a FALLBACK beat: profrod "pointing" on the RIGHT — pointing-right art does
      NOT exist yet, so the print is expected-MIRRORED ("boЯ") and labelled as
      such until DF-04 lands profrod-pointing-right.svg
    - mator LEFT and RIGHT proving the plain-mirror path is unchanged for
      characters with no garment print (empty DIRECTIONAL_VARIANTS map)
    - one hold

  NOT zero-API: every speech beat invokes Rime TTS at materialize time (paid
  once per beat, cached forever after). Text is kept short to minimise that
  one-time cost. No termBindings → no ASR alignment pass.

  SHIP GATE: make episode-midpoints episode=916-fixture-directional-facing —
  the contact sheet must show the shirt reading "Rod" (correct) in EVERY mapped
  beat (02–05, 07), and the labelled fallback beat (06) is the only place a
  mirrored print is acceptable, until its art lands.

  Render:   make episode-render    episode=916-fixture-directional-facing ratio=9x16 quality=social
  Midpoints: make episode-midpoints episode=916-fixture-directional-facing
  Baseline: make fixture-capture   episode=916-fixture-directional-facing
pillar: architecture
characters:
  - profrod
  - mator
tags: [fixture, directional, facing, profrod, asset-resolution, showcase]
publishedAt: "2026-06-13"
cta:
  text: "End of directional-facing fixture."
compilerOptions:
  disable:
    - W002
---

# Fixture: Directional Facing

Canonical reference for the directional asset resolver (Phase DF). Each beat
puts ProfRod (or Mator) at a known position with a known pose; the resolver
either swaps in dedicated `-right` art (print stays correct) or falls back to
the base asset + CSS mirror (print flips). The shirt print is the oracle.

Eyeball checklist — read each beat at its MIDPOINT frame; the **Print** column
is the verdict:

| Beat | Character · pose            | Position      | Resolver path                          | Print expect            |
|------|-----------------------------|---------------|----------------------------------------|-------------------------|
| 01   | profrod · default           | left          | base, no mirror                        | "Rod" (correct)         |
| 02   | profrod · speaking          | right         | `default-right` + `mouth-*-right`, NO mirror | **"Rod" (correct)** ← money shot |
| 03   | profrod · default           | center        | base, no mirror                        | "Rod" (correct)         |
| 04   | profrod · default + flip\:true | left + flip | base art, MIRRORED (author override)   | mirrored — author asked for it |
| 05   | profrod · speaking          | right         | `mouth-*-right`, NO mirror             | **"Rod" (correct)**     |
| 06   | profrod · pointing          | right         | FALLBACK (no pointing-right art yet) → base + mirror | **mirrored ("boЯ") — EXPECTED until DF-04 lands profrod-pointing-right.svg** |
| 07   | mator · default             | left          | base, no mirror (no print)             | n/a (no garment print)  |
| 08   | mator · default             | right         | base + mirror (empty map) — unchanged  | n/a (no garment print)  |
| 09   | — (hold)                     | —             | —                                      | —                       |

Beat 06 is the ONE place a mirrored print is acceptable; it documents the
fallback and is the slot that flips to "correct" when DF-04 delivers the
pointing-right art. Beats 02 and 05 are the regression money shots — if either
reads "boЯ", DF-01 has regressed.

```yaml moments
# ── 01: profrod default at LEFT — base art, print "Rod" (baseline correct) ──
- id: facing-left-base-01
  audio: { kind: speech, speaker: profrod, register: explainer, text: "Here on the left, my shirt reads Rod." }
  visual: { scene: lab, camera: hold }
  characters:
    - { id: profrod, position: left, size: md }

# ── 02: profrod speaking at RIGHT — default-right + mouth-*-right, NOT mirrored ──
# THE money shot: a right-side speaking ProfRod cycles the -right mouth assets,
# print stays "Rod". Before DF-01 this read "boЯ".
- id: facing-right-speaking-02
  audio: { kind: speech, speaker: profrod, register: explainer, text: "On the right, it still reads Rod, not backwards." }
  visual: { scene: lab, camera: hold }
  characters:
    - { id: profrod, position: right, size: md }

# ── 03: profrod default at CENTER — base art, no mirror ──
- id: facing-center-base-03
  audio: { kind: speech, speaker: profrod, register: explainer, text: "Centered, facing front, print correct." }
  visual: { scene: lab, camera: hold }
  characters:
    - { id: profrod, position: center, size: md }

# ── 04: flip:true authored override at LEFT — base art, MIRRORED on purpose ──
# Direction is renderer-derived from position XOR flip. position=left, flip=true
# → shouldFlip true → no -right mapping for the *left* facing → base + CSS mirror.
# The author explicitly asked for the mirror; this proves the override still works
# and that direction never enters the authored vocabulary as a -right key.
- id: facing-flip-override-04
  audio: { kind: speech, speaker: profrod, register: explainer, text: "Author flipped me; the mirror is intentional here." }
  visual: { scene: lab, camera: hold }
  characters:
    - { id: profrod, position: left, flip: true, size: md }

# ── 05: profrod speaking at RIGHT again — second money shot, mouth cycle ──
- id: facing-right-speaking-05
  audio: { kind: speech, speaker: profrod, register: explainer, text: "Speaking on the right, every mouth shape reads Rod." }
  visual: { scene: lab, camera: hold }
  characters:
    - { id: profrod, position: right, size: md }

# ── 06: FALLBACK — profrod "pointing" at RIGHT, no pointing-right art yet ──
# pointing-right.svg does not exist → resolver returns base "pointing" + cssMirror.
# Print is EXPECTED to read mirrored ("boЯ") here, and is LABELLED so in the
# checklist, until DF-04 lands profrod-pointing-right.svg and this flips to correct.
- id: facing-fallback-pointing-right-06
  audio: { kind: speech, speaker: profrod, register: explainer, text: "Pointing right has no dedicated art yet, so this one mirrors." }
  visual: { scene: lab, camera: hold }
  characters:
    - { id: profrod, variant: pointing, position: right, size: md }

# ── 07: mator at LEFT — plain path, no garment print, base art ──
- id: facing-mator-left-07
  audio: { kind: speech, speaker: mator, register: default, text: "I'm Mator, no shirt print to worry about." }
  visual: { scene: lab, camera: hold }
  characters:
    - { id: mator, position: left, size: md }

# ── 08: mator at RIGHT — plain CSS mirror (empty directional map), unchanged ──
- id: facing-mator-right-08
  audio: { kind: speech, speaker: mator, register: default, text: "On the right I just mirror, exactly like before." }
  visual: { scene: lab, camera: hold }
  characters:
    - { id: mator, position: right, size: md }

# ── 09: hold — settle frame, no speaker ──
- id: facing-hold-09
  audio: { kind: hold, duration: "1.2s" }
  visual: { scene: lab, camera: hold }
  characters:
    - { id: profrod, position: center, size: md }
```
