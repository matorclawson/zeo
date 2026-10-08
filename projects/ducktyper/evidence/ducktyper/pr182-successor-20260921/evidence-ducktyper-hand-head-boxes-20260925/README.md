# Hand-authored head boxes, first practice run (org#730 Amendment 10 P2)

Branch `codex/comic-hand-head-boxes` at `f4c218aa`, from main `3407ea21` (after #204, #205 and #206). `dt verify` exits 0.
- **Decks:** 973, 975, 999 and 973 under `profrod`.
- **Base:** main, where the #206 guard keeps the camera off every speaker.

## What lands

- **The 33 head boxes and mouth points** from the approved drafts (operator, 2026-09-25, "looks good at first glance … test first"), marked `"source": "hand"`.
  - 20 drafts were trimmed to their art's tight box. The loader requires head ⊂ body ⊂ tight, and my hair-top and edge readings ran 10–35 art px past where the art itself ends.
  - The operator notes that these sticker variants are temporary: rigged variants replace them later.
- **content-lint `Z036`:** a character who speaks in a legacy-protocol panel must use a base pose whose head box is hand-authored.

## What changes in the renders (`handbox-r5.json`, `contact-sheet.jpg`)

**The camera frames again, now on real faces:**

| Slide | Camera |
|---|---|
| 975-S3 P1 | s 3.00, medium-long |
| 975-S3 P2 | s 2.48, full |
| 975-S4 | s 2.77, medium |
| 975-S7 | s 2.01, medium-close |

`975-S7-S4.jpg`: Mator celebrating, **the #203 defect**, is now framed with his face and shoulders in shot. Rod's medium shot crops at the chest.

**Every speaking slide changes**, solver-path panels included, because the C1 solver's `head_hard` is the head box. Balloons and tails now keep clear of the actual faces:

| Check | 973 | 975 | 999 | 973 @profrod |
|---|---|---|---|---|
| D2 overlap | 0.98 → 0.67 | 0.56 → 0.09 | 0.14 → 0.01 | 0.99 → 0.67 |
| D3 inversions | 0 | 0 | 0 | 0 |
| Side / neck / ankle band | 0 / 0 / 0 | 0 / 0 / 0 | 0 / 0 / 0 | 0 / 0 / 0 |
| Non-character D1 | 0 | 0 | 0 | 0 |
| Smallest speaker head box (px) | 93.5 | 104.7 | 143.5 | 93.5 |

## The practice finding: real faces leave less room for the camera

`n4-camera.json` (Amendment 9 N4) runs the bridge on every authored dialogue panel, at today's type size and at the R1 floor. The outcomes are identical at both sizes, because the camera already sizes the region at R1.

| Outcome | Panels (of 26) |
|---|---|
| Camera | **5** |
| `camera:region` (C3) | **10** |
| `camera:face-floor` (C3) | 4 |
| Out of scope (shout/thought 3, effect text 3, CTA band 1) | 7 |

With the old, too-short derived boxes the camera zoomed further. A box that runs hair top to chin puts the shoulder line lower, so the camera must stay wider, and the dialogue region no longer fits above the heads. Those 10 region refusals are what the C3 panel split (held on `codex/comic-c3-ladder`) is built to repair. It is the next item.
