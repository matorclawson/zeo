The operator's direction (2026-09-29): *"our app somehow takes a photo with the camera and uses that as a seed to generate the thumbnail … using nano banana and recraft … in-world and onbrand for both profrod and for rasa, and both looking youtube native, and not powerpoint slides"*. This is phase 2 of brief org-zeroemployeeorg#735 comment 5849527827, Part B.

## How it works
1. **Booth (`/thumbnails`).** Pick an episode and start the camera. The preview shows where the words will go, the face guide, and YouTube's timestamp and progress-bar zones. Take photos with a 3 s shutter. Photos stay under `THUMB_HOME`, never in git.
2. **Generate (`make thumbnails` or the booth button).** For each photo, up to three variants:
   - **scene:** Nano Banana (`gemini-3.1-flash-image`, 16:9, 4K) places Rod in the show's world with the brief's prop.
   - **pop:** the same scene, softened, with Rod cut out by Recraft and pushed larger, with a white edge.
   - **photo:** a Recraft background in the brand palette, with Rod's real photo cut out on top.
3. **Template.** It sets the words and the mark in each brand's face:
   - Rasa: STK Bureau, ink/cream/pink, and the Rasa × Prof Rod mark.
   - Prof Rod: Fraunces, chalkboard green, sweater red, and the Prof Rod head.

   **Nothing generated carries text or logos:** every prompt forbids them.
4. **Checks.** `src/lib/thumbnail-checks.ts` is CHECKS.md as code; failing variants are set aside with their reasons. It checks:
   - size 3840×2160, and an upload JPG of at most 2 MB;
   - at most 3 words on 2 lines, with a cap height of at least 12%;
   - text against its backing at 4.5:1 or better;
   - subject share of at least 25%, and ΔL\* of at least 20;
   - the timestamp and progress-bar zones;
   - *new:* the words and the mark stay clear of the face.
5. **Pick.** Variants are shown at full size and in a feed mock-up at both sizes. A pick needs the four person checks ticked. It writes `picked.jpg` and `picked.json` (provenance: photo sha256, prompts, models, seeds, costs, template version). `make schedule` and `make thumbnail` upload it.

## Rules kept from the brief
- **No SDK:** plain HTTPS to both vendors.
- **Spending cap:** default $10, checked before every call, and the run stops at it. The cost is about **$0.21 per photo**, from the vendors' pricing pages read today.
- **Keys:** read only from the studio `.env` and never printed. A test asserts the key never reaches a result or an error.
- **No generated images or photos in git.**
- **Names and prices** are from the vendors' docs, read 2026-09-29 and cited in `docs/thumbnails/PIPELINE.md`.

## Tested
- **Unit tests** (7 + 4): every check rule, WCAG and L\*, word layout, and the vendor request shapes (auth header, 16:9 and 4K, controls, data URLs, b64). They also cover the cap stopping a run, and errors never containing the key.
- **Dry run, all six Agent Concepts briefs:** 4 of 6 passed first time. "WHO WROTE / THIS?" (11.2%) and "NO / QUESTIONS?" (11.6%) failed cap height and were reworded to "WHO / WROTE IT?" and "IT STILL / ASKED", both 13.5% and both true to their videos.
- **The full path, against mocked vendors returning synthetic images** (a drawn silhouette, not a person):
  - all three variants were composed and measured (share 26–30%, ΔL\* 31–42);
  - the scene variant was correctly set aside when the figure sat under the words;
  - it ran for both worlds.
- **Booth, in real Chromium with a fake camera:** camera, shutter, photo saved, dry run, gallery.
- **The pick API:** it refuses without the control header, without the four person checks, for a set-aside variant, and for path tricks; it serves files only from inside `THUMB_HOME`.

## Not tested: live vendor calls
There is no `GEMINI_API_KEY` or `RECRAFT_API_TOKEN` in any `.env` ZBS can use. The first real run needs the operator to add them. The response parsing follows the docs; the Gemini docs say the Interactions schema may still change, so the parser reads both `steps` and the older `outputs`.

## R-41
`make verify` in a clean worktree at the exact head `b27b712`: **exit 0, 17 s**, 117 passing and 0 failing, 956 pages; the U.S. market check passed 31/31. The last lines:
```
15:04:23 [build] 956 page(s) built in 4.78s
15:04:23 [build] Complete!
Built dist-server/live.mjs
```
The branch is up to date with main at `afb5910`.

Record: ZBS-SOW-46 (records/zbs).

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01HN7wmuLNyWdZxUnQWymr35
