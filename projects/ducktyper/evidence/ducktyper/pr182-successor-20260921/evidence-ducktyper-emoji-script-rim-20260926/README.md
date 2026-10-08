# H3 (the script speaks emoji) and J2 (rim parity): org#730 Amendments 25 and 26

Code: ducktyper `codex/emoji-script-rim`, stacked on #230, with #226's registry merged in.

## H3
- **`expression: "😅"`** on a rig-pose character, strict: it is only allowed with `pose:` and must be an emoji.
- **Resolution:** the character's registry resolves it, sized by the page's final framing so display-size aliases apply. The result is recorded in `carousel.manifest.json` under `rigHeads`.
- **Planning errors, before render:** an unknown emoji, a missing head, a glasses conflict, or no registry.
- **Comic Chat text cues** are defaults the author can override: emoji in the text, LOL/haha, all caps or "!!!", "I…"/"You…", greetings. Gesture cues are only recorded.
- **Publish gate:** candidate heads and signs are held with `candidate-art-never-publishes`.
- **Composition at render:** pose body + resolved head + its signs + one cardboard material. It is byte-identical to the baked pose for all 7 poses, and reproduces all 38 vault-composed heads digest for digest.

## J2
The material is compiled in panel pixels outside the figure's scale, so Rod's rim equals the set's. That is 5 px × the camera scale at the 1080 output, measured on Chromium's raster at camera 1, 1.75 and 3 (5 / 9 / 15 px). The baked figure had 0–6 px.

## Renders (macOS)
- **`977-emoji-demo.jpg`**, fixture 977, not for publishing:

| Slide | Emoji or cue | What it shows |
|---|---|---|
| S1 | 😀 | approved head |
| S2 | 🙂 | candidate head |
| S3 | 😅 | grin with plewds |
| S4 | "LOL" | cue picks laughing 😄 |
| S5 | 🤯 | head-burst sign |
| S6 | 😊 | far shot; alias threshold unset, so drawn direct |
| S7 | 😎 | his own lenses tinted |

  Mator on S6 is still the legacy sticker: his rig (Am. 24 G4.4) is still to come.
- **`976-before-after-rim.jpg`:** S0–S8 differ only inside Rod's figure (rim, sidewall and shadow). The outro is byte-identical. 973@profrod is byte-identical.

**Qualification: UNKNOWN until the operator reviews.**
