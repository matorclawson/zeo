# DuckTyper: decision examples for the operator and the elders (org#730, 2026-09-28)

The operator asked for examples to decide on the open questions and to share with the
elders. Each sheet asks one question and shows the options side by side. The
recommendations are only recommendations; nothing here is approved.

**How the sheets were made:**
- Every figure comes from the repo's own composer, one cardboard material over the whole
  figure, working from a clean read-only worktree of ducktyper main `7d7b0b80`.
- They were rendered on macOS in headless Chromium: a local render, not the server
  pipeline.
- Nothing was generated (0 of the budget), and nothing in the repo was edited.

**Originals:** `$SA_MEDIA_ROOT/rigging/decision-examples-20260928/`. That folder holds the
PNGs, the README with the rebuild steps, and `report.json` with the digests and pixel
counts. The JPEGs here are display copies. Original PNG sha256:

```
87372781a18c7afc5da23caa214b743b9073b73c87bf07d4567cb94b12441d46  index.png
2fbe7cd0d8f28baf57663d58c8a03385dfc48e7e9417516b2ebe83cce9a5403b  sheet-1-default-resting-face.png
296924b66d22b9a3b2b0d6d48efa516c87fba229111d0e4c9674519be16e99ab  sheet-2-quackster-slightly-smiling.png
7226931ea578f9a51bd5fdafa606f25798c7983ee8597568e07ce6a6ec2245b2  sheet-3-costumes.png
fc78247d6ceb709e6512d927b700876799233a60fc2f0c5401a2783047bfeb7d  sheet-4-dotted-line-face.png
a28689c97bb0769710d0bd5c629809492924b57dbd8c2c3926427bf53810af0f  sheet-5-evidence-images.png (cropped to its card)
14ccfd7bc630c986a125185aa585ba08db86d681e96e04400ee798de0387ef24  quackster-emoji-heads-20260927-b1/before-after.png
```

## The questions

| # | Question | Options | Recommendation |
|---|---|---|---|
| 1 | Prof Rod's default resting face (the face he wears when a script names no expression) | A: the approved canonical grin (what the repo draws today). B: the closed-mouth 🙂 candidate | **A**. In real panels of comic 976, B's heavier lids read as sleepy or smug. |
| 2 | Quackster's 🙂 | A: her approved half-lid eyes. B: A plus one stroke that carries her smile further up. C: 🙂 is simply her resting face | **C**. A and B differ from her resting face by only 9 px at 22 px. |
| 3 | Costumes for the non-face emoji | Yes, as drawn (approve or reject each one). Yes, but redraw some. No, keep them out | See the notes below the table. |
| 4 | 🫥 dotted line face | A: today's dotted outline around his head. B: his own cardboard edge drawn as a perforated cut line | **B**. It is in-world: a cutout that could be popped out of the scene. |
| 5 | Where do the images in the #730 posts live? | Keep them in the org git branch, which is what lets GitHub show them inline. Or move them to the R-30e disk store, which GitHub can't display | **Keep them**, or keep git display copies and also file the originals in the store. |

**Notes on the costumes (sheet 3):**
- The five the operator named: 🤡 👻 👽 🤖 💩. They are drawn as described: a clown outfit,
  a blanket with holes and his hair popping out, a paper mask, a painted cardboard box,
  and a hat.
- The other five non-face emoji, drawn the same way so that all ten can be decided: 💀
  ☠️ 👹 👺 👾.
- Nine cat faces, proposed as a cat-ear headband with whisker paint on the matching
  expression.
- 🙈 🙉 🙊 are mocks only: they need the rig's hand poses.

## Findings that come with the examples

- **Costumes need a costume layer on the body.** The approved pose body clips the head
  asset at the neck notch and at the top of the frame. So the ruff, blanket, box, tall
  hats and festival masks sit on the body, with the headroom grown. The composer does not
  have that layer yet.
- **The 🫥 cut line needs an edge-overlay step.** It is drawn after the material, so it
  can't be a sign inside the head asset. The composer needs a small new step for it.
- **Cats and monkeys aren't in the vocabulary.** The pinned vocabulary (`faces-v1.json`)
  has no cat-face or monkey-face subgroup, so they would have to be added.
- **Cat faces share faces.** Each cat face reuses the face of its human emoji, and the
  costume tells them apart. Whether that meets "one face per emoji" is for the operator to
  decide.

## Also here: Quackster's 😮, before and after

`quackster-open-beak-before-after.jpg` shows the change after the operator's feedback that
ducks have beaks, not mouths.
- **Before:** batch 1's dot on the bill, then a first open beak that still had her calm
  eyes.
- **After:** a 9° hinged open beak with surprised eyes (her own eyes, widened).
- The last row shows her 😕 fix (the seam line).
- These are candidate heads, not yet approved.
