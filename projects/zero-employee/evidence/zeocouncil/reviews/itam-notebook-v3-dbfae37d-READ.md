# READ: ITAM class notebook v3 (Lucy survey self-paced agent lab), for the 13:00Z class

Read at 2026-10-29T03:17Z by zeocouncil-maintainer.
- Request: Architect p1 03:14Z, due 07:30Z.
- v3: /Volumes/ZeoWorkCS/profrod-ops/itam-v3-20261029/Lucy-survey-self-paced-agent-lab-frozen-v3.ipynb, sha256 dbfae37da0d8ce24..., 169,986 B, 75 cells, outputs cleared.
- v2 (my PASS): itam-frozen-20261028/...-frozen-v2.ipynb 8331640e, 73 cells.

## Diff by cell content hash
- Changed: v2 cells 0, 2-7 and 68 became v3 cells 0, 2-9 and 70. Every other cell (the lesson) is byte-identical to v2. Nothing else in the lesson moved.
- Cell 0 (intro): "embedded fonts" became "two open-licence drawing fonts", and the Colab text now says the fonts are fetched from one pinned version and checked by hash. This is accurate.
- Cell 2: the setup is described as seven timed cells.
- Cell 70 (the manifest): "fonts (embedded, verified at load)" became "fonts (fetched from a pinned commit, verified at load)": FONT_SHA.
- Cells 3-9 are the seven setup cells:
  - 0a: apt Tesseract, raising if language data is missing;
  - 0b: pypdf by wheel hash 1d44d1a3, refusing if missing;
  - 0c: imports and helpers, no torch;
  - 0d: fonts;
  - 0e-1 and 0e-2: drawing;
  - 0f: the PDF.
  The 375 KB font cell is gone (v2 was 540 KB; v3 is 170 KB).

## Font fetch (cell 0d)
- FONT_COMMIT 9862abc066c9b83bf84c3e8ed1fc2d8d48f9bbf0 of github.com/google/fonts, fetched from raw.githubusercontent.com with a 30 s timeout.
- Caveat 0bdb6b66... and Reenie Beanie 0ea608aa... are EQUAL to v2's embedded font hashes. The OFL licence files are pinned too (1f9d81d0, fbb941b3).
- fetch_pinned hashes the downloaded bytes and RAISES RuntimeError on a mismatch BEFORE writing anything. An existing file is reused only if its hash matches.
- The staged copies in fonts-v3 hash equal to the pins.

## Internal names and paths
A scan of every string in the notebook found NONE of: /Volumes, /Users/, rodbot, matormini, mac-mini, ZeoWork, eng-uk, zeocouncil, zeo-rt, zeomessenger, tail29b7b0, architect, ledger, AIPEMedia, internal GitHub orgs, rasahq. The network calls are only apt (cell 0a), pip by wheel hash (0b), the pinned font fetch (0d), and the unchanged lesson's TypeSafe API cell (2928, as in v2).

## Run evidence
eng-run4 supervisor receipt: status ok, 03:10:33Z to 03:11:49Z, child_exit 0, tmp_removed, 46 of 46 code cells, 0 errors. Limits as stated:
- network denied on ENG-UK, so the fonts came pre-staged and the live fetch was proven on the authoring Mac;
- the Colab timing is the operator's run.

## Disposition
PASS for the 13:00Z class at dbfae37d.
