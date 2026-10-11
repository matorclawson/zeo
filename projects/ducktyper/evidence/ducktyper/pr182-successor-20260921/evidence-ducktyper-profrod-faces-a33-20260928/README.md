# DuckTyper: Prof Rod after Advice 33 (org#730, 2026-09-28)

These are candidate revisions and examples for Advice 33. **All candidates; nothing is approved.**

**How they were made:**
- **Generation:** none (0 Nano Banana, 0 Recraft calls).
- **Composer:** the repo's own, one cardboard material, from a clean read-only worktree of main `fe1b4fc0`.
- **Panels:** rendered through the unmodified comic-slides path, as in-memory what-ifs (the repo and 976 are unchanged).
- **Where:** macOS, a local render, not the server pipeline.
- **Originals:** `$SA_MEDIA_ROOT/rigging/profrod-faces-a33-20260928/`. The sha256 of the original PNGs and data are in `SHA256SUMS.txt`.

## Revisions (Advice 33 §1–4)

![revisions 1](revisions-sheet-1.jpg)
![revisions 2](revisions-sheet-2.jpg)
![revisions 3](revisions-sheet-3.jpg)

- **New face drawings:**
  - 😅: a relieved open grin.
  - 🥲: his own glossy eyes.
  - 😥: a "phew".
  - 😓: dejected, with a closed downturned mouth and lowered lids.
  - 🤩: a thrilled grin.
  - 😏: lids lifted.
  - 👿: a wider scowl.
  - 🥶: the head is rebuilt so the repo's recolour reaches every part.
- **Signs moved to their source feature:**
  - 🤤: drool at the mouth corner.
  - 😘: the heart leaves the pucker.
  - 🥶: short icicles on the jaw only.
  - 😶‍🌫️: fog across the lenses and around the head, not a beard.
  - 🤥: the nose grows from his nose.
  - 😮‍💨: the puff leaves the pucker.
  - 😪: the bubble at the nostril.
  - 🤕: the bandage wraps round the head, with a knot.
  - 🤯: the burst is sunk into the curls.
  - 🤠 and 🥳: the hats are seated.
  - 🥵: the heat lines are clear of the curls.
  - 🤒: the lips grip the thermometer.
  - 🤬: bigger symbols.
  - 🫨: the shake lines are clear of the hair.
- **Checks:**
  - 0 px changed outside the face, on every face.
  - No near-duplicates: the closest complete face at 44 px is 66, and the flag is at ≤ 59.
- **The □ face** is 🫫 U+1FAEB "cracking face" (Emoji 18.0). Its cracks are not yet revised.

## §6.1: the default resting face, 🙂 and 😀 together

![default 6.1](default-6-1.jpg)

- **A:** the canonical grin (today).
- **B:** the old slightly-smiling candidate (heavy lids).
- **C (new):** `gentle-smile`, his canonical open eyes plus a closed smile, from existing parts.
- **The mapping shown:** default = 🙂 = C; 😀 = the approved canonical grin; 😃 = big grin.
- **Costs:**
  - C must be approved before it can be the default.
  - Under this mapping 😃 draws a candidate, and the approved `excited` head is left with no emoji.

## §6.2: 976 S5 and S7 with 😤

![976 steam](976-steam.jpg)

The worker's read, which is not a ruling: **not "determined"**.
- At panel size the steam puffs read first as a white handlebar moustache, and then as fuming.
- By §6.2's own test, that points to option (c): hold 976. The operator decides.

## §6.3: the layout cost of head signs

![layout cost](head-sign-layout-cost.jpg)

- **In panels, the head box doesn't change (0.00 %).** The layout sizes the figure by the pose's baked box, which head signs don't enter.
- **Finding, on main today:** the pose bodies clip the head asset above head y −144, so tall signs lose their tops in real panels:

| Sign | Share clipped |
|---|---|
| heat-waves | 30 % |
| zzz | 16 % |
| party-hat | 10 % |
| head-burst | 4 % |

The revised hats, burst and heat lines here stay below that line. The clip itself needs a composer fix.
