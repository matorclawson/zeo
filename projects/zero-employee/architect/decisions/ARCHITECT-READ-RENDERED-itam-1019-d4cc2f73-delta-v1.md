**Created:** 2026-10-19 · **Status:** FINDING · Architect visual delta read (helper), Mon 19 sheet d4cc2f73

# Visual delta read: ITAM Mon 19 Oct 2026, "Where an agent should keep a fact so it is not lost" (sheet v19)

- Sheet: https://mac-mini.tail29b7b0.ts.net:4397/review/class-1019-where-a-fact-lives-d4cc2f73/index.html. The page states episode sha256 d4cc2f73d7c3e1b14eb29d5a441387aa8df3d1bd2229355cce48c8199c97f439 and 80 cards. That hash matches /Volumes/ZeoWork/zbs/class-1019/build/deck/episode.json, and it matches both manifests.
- Text checked: /Volumes/ZeoWork/tmp/claude-zbs/writing-input-1019-v19.txt. Its sha256 is 58ed535c71e77246f62bebd46850eb85095db0783b21dd5fc4e117c960513805, which matches RELEASE-MANIFEST.md and RELEASE-MANIFEST.json.
- Local copy: the scratchpad folder mon-v19/dl/ (index.html, RELEASE-MANIFEST.md, RELEASE-MANIFEST.json, 124 PNGs). index.html sha256 a7077d129bf13bfcbdece81879f90c23a6bdc7fafbde52d061c8d0e2bb602e17. RELEASE-MANIFEST.md sha256 f1ed8f78d1aa63becb3c3ec248002f8af460fcf6f8198581f5714d5edcdcd322. RELEASE-MANIFEST.json sha256 b3d97d19568b0fda4bbe3dde74715287cbea348ebff7ade6ce00795de8cb912e.
- Downloads: ok=124, fail=0.
- Baseline: the v17 sheet (e8dabd56) at /Volumes/ZeoWork/tmp/claude-zbs/visual-mon-e8dabd56/ (123 PNGs) and its read, ARCHITECT-READ-RENDERED-itam-1019-e8dabd56-v1.md.
- Method: matched every v19 image to its v17 image by state name (number prefix removed). Compared file hashes, then decoded pixels with ffmpeg. Built a thresholded difference image (more than 6 of 255 levels) for each pair that changed. I viewed every changed card that the request names, every card whose window label changed, and every card whose difference was more than anti-aliasing noise. I read each code card against its source line by line, and I ran a contiguity check of every code body in deck/codejobs.json against its file. I also diffed the v17 and v19 text files. Stills only, no motion or timing. I sent no message and edited nothing.
- Source cross-checks in /Volumes/ZeoWork/zbs/class-1019/build: live_hosted_run.py, record_s04_receipts.py, screen/sections/s01 to s05 (the files the terminals run), deck/codejobs.json, deck/build_deck.py, recorded/receipts/04-peanut.response.json, and the hosted lab file itam_1020_hosted_lab.py (sha256 e9c188de..., under incoming/profrod/bound-zbs-SOW-138-90df570cc39d).
- **Images viewed: 31 of 124**, plus 8 difference images. Viewed: 01, 03, 12, 13, 20 s1/s2, 23 s1/s2, 26, 28 s1/s2, 31 s1/s2, 38 s1/s2, 42 s1/s2, 43, 51, 52, 54, 55 s1/s2/s3, 59 s1/s2/s3, 60-s1, 65 s1/s2, 71 s1/s2, 80. The v17 70-s2 and 42-s1 were also viewed for comparison. I did not view the other 93 images, because the hash and pixel comparison clears them (see Regression check).
- Not counted as new: soft-wrap continuation rows carry their own line numbers. This is the known post-class P2 that the Architect accepted, and it is on 12, 13 and 51.

## Card list and count

| Check | Result |
|---|---|
| Card count | 80 cards, numbered 01 to 80 with no gap. v17 had 79. |
| States | 124 PNGs. v17 had 123. The only new state is 13-00-ex-hosted-code1b-s1. |
| Renumbering | Cards 01 to 12 keep their numbers (15 states). The other 108 states are exactly +1, as zbs says. No state was dropped or renamed. |
| Text | The v17 to v19 text diff changes only card 12 (title, text and say lines) and adds card 13. Every other difference is a card number going up by one. |

## Status of the v17 (e8dabd56) findings

| ID | Finding | Status | Evidence on d4cc2f73 |
|---|---|---|---|
| U-M-P1-1 | Old 51, now 52: `cap.clear()` dropped, empty rows between lines | **FIXED** | 52-04-jev-call-s1, window `record_s04_receipts.py`, shows 7 rows: `for i, (fid, msg) in enumerate(FACTS["facts"].items(), 1):` / `cap.clear()` / `with TypeSafeClient(model="jev-latest", compression=False,` / `http_client=httpx2.Client(transport=Tap())) as c:` / `r = c.system_one(state=msg, questions=WRITE)` / `(q, a), = r.answers.items()` / `out[fid] = dict(a.probabilities)`. That is lines 30 to 35 of the file, as one slice. Row 4 is the wrap of line 32. There is no empty row, and `(q, a), =` is now written as in the file. In v17 it was reformatted as `((q, a),)`. |
| U-M-P1-2 | Old 70, now 71: `build()` shown without its return | **FIXED** | 71-05-build-s1 and s2, window `s05-map.py`, show 16 rows, which are lines 182 to 197 of screen/sections/s05-map.py. Row 16 is `return Layers(SYSTEM, pinned, head + lucy_day())`. |
| U-M-P2-1 | Old 12: joined slices, a line out of its `try:`, dropped comments | **FIXED, but the split creates a new defect** | 12 shows lines 31 and 32 of live_hosted_run.py as one slice: `from openai import OpenAI` with `# noqa: E402` kept, then `client = OpenAI(api_key=key, default_headers={"OpenAI-Beta":` wrapped onto row 3 as `"agents=v1"}, timeout=180.0)`. There is no empty row. 13 shows lines 45 and 46: `try:`, then `policy = lab.DemoPolicy(model=MODEL, limit_cents=CAP_CENTS)` at its real 4-space indent, with `# unverified_spend_control stays False` kept (wrapped onto row 3). Both are contiguous, and no comment is stripped. The `try:` on 13 is never closed, though. See U-M-P1-3. |
| U-M-P3-1 | Ten invented window labels | **FIXED** | The ten windows now read `s01-layers.py` (20, 23), `s02-compact.py` (28, 31), `s03-policies.py` (38, 42), `s04-jev-write-policy.py` (55, 59, 65) and `s05-map.py` (71). All of these exist in screen/sections/ and in sections/. Every label in codejobs.json names a file that exists: live_hosted_run.py, record_s04_receipts.py, itam_1020_hosted_lab.py and the five section files. Pixel diffs on 20 confirm that only the label changed. On 23, 28, 31, 38, 42, 55, 59 and 65, the label changed and the callout box moved to a new spot. I viewed each one: no callout now covers code text, and the code in each is the v17 code. |
| U-M-P3-2 | Old 50, now 51: unmarked skip of lines 7 to 11 | **FIXED** | 51 shows line 12 alone: `WRITE = {"write": Choice(instructions=FACTS["instructions"],` and its wrap `criteria=FACTS["criteria"])}`. |
| U-M-P3-3 | Old 53, now 54: confidence 0.8 next to `store_in_sqlite` 0.85 | **OPEN, unchanged (accepted P3)** | 54 is pixel-identical to v17 53 (maximum difference 1 level). Both values match recorded/receipts/04-peanut.response.json (`"confidence": 0.8`, `"store_in_sqlite": 0.85`). The sub-line "stored in the database at 0.85" is the probability. Nothing on screen is wrong. The manifest lists this as still open. |
| U-M-P3-11 | Manifest slips (a), (b), (c) | **(a) and (b) FIXED, (c) PARTLY** | (a) The manifest now says "the Jev response card (54 in v19, 53 in v17)", which is correct. (b) It says the caveat is "SPOKEN in the say line of the Thursday retrieval card (45-03-thu-retr in v17, card 46 in v19, step 2)" and that "the last Thursday card is 03-thu-decide". Both are correct. (c) The v19 line is right, but the stale v17 "CANDIDATE (the latest ...)" row is still in the hash reconciliation, directly above the v17 "SUPERSEDED" row. See U-M-P3-12. |
| Other v17 P3s | Ligatures, scrollback without a new prompt, red line repeating the title, connector through code, and the rest | Unchanged | Seen again on 42/43 (old scrollback), 59 and 71 (`==` drawn as one sign, `>=` as ≥), and 71-s2 (connector through rows 1 to 6). None of these was in scope for this round. |

## Regression check (every card outside the changed set)

| Group | States | Result |
|---|---|---|
| Byte-identical to v17 | 49 | Same PNG sha256. These include 14 (old 13), 15 (old 14), 16 (old 15), 17 (old 16, the hosted replay) and 53 (the Jev request). |
| Pixel noise only | 40 | The files differ, but no pixel moves more than 3 of 255 levels. This includes 54, 57, 63, 64, 67, 70, 73 and 76. |
| Same text, re-rasterized | 9 | 01, 03, 26, 36, 43, 60-s1, 69, 79 and 80. The difference images show only glyph-edge outlines (a sub-pixel shift) or a single glyph. I viewed 01, 03, 26, 43, 60-s1 and 80, plus the difference images of 03, 26, 36, 43, 60-s1, 69, 79 and 01. The words and numbers are the same as in v17. |
| Window label (plus callout position) | 20 | 20, 23, 28, 31, 38, 42, 55, 59 and 65, all states. All viewed. These are intended changes. |
| Intended code change | 5 | 12, 51, 52, 71 s1/s2. All viewed. 13 is new. |

There is no unexpected regression. The 74 changed states account for 49 + 40 + 9 + 20 + 5 + 1 new = 124.

Contiguity check of every code body in codejobs.json against its file (the screen/sections copies, which the terminals run): all 17 jobs map to adjacent file lines. Every blank row is a blank line in the file (01-layers line 27, 03-fix line 286, 04-choice line 30, 04-bars-code lines 148 and 151). The only unmatched rows are wraps inside a string literal on 14 (`facts.",`). They are unchanged from v17 and fall under the accepted wrap P2.

## New findings on d4cc2f73

### P1 (blocks airing under the complete-code rule)

| ID | Card | What I see |
|---|---|---|
| U-M-P1-3 | 13-00-ex-hosted-code1b-s1 (new) | The card opens a `try:` and never closes it. It shows `try:` (line 45) and one body line (line 46). In the file, this try block runs to line 56, and its `except Exception as e:` (line 57) and `finally:` (line 59) are not shown. Shown alone, the code is not valid Python ("expected 'except' or 'finally' block"). This is the same "opened and never closed" class the operator rejected on the v16 follow-up call, and the same "header shown without the end of its block" class as v17 `build()` (U-M-P1-2). The slice itself is honest: it is contiguous, nothing is joined, and the comment is kept. **Judgment call for the Architect:** the deck already shows an indented excerpt from inside a block with no header on 16 (`result = client...delete(session_id)`, lab lines 156 to 158), and no read flagged that. If the Architect counts 13 as the same kind of excerpt, this is a P2 and the sheet is READY. **Cheapest fix:** show line 46 alone at its real indent, with its comment, and let the callout say it runs inside the try block. That is one contiguous line, and the builder accepts it. Showing the whole try statement would mean lines 45 to about 72, which is too long. |

### P2 (should fix)

None new.

### P3 (nits)

| ID | Card | What I see |
|---|---|---|
| U-M-P3-12 | RELEASE-MANIFEST.md and .json, hash reconciliation | Two v17 rows contradict each other: "v17: text 6a23a079, episode e8dabd56: CANDIDATE (the latest; ...)" sits directly above "v17: ... branch head 784f3138: SUPERSEDED". The CANDIDATE row is stale and should be removed or marked superseded. |
| U-M-P3-13 | deck/build_deck.py | The refusal claim is present in the code: line 82 refuses a file-slice snapshot with several parts, and line 83 refuses stripped comments. I did not run the builder to test that it refuses (presence only, not behavior). The `dedent` option at line 68 is still allowed and is not refused. Dedent is how a line can be moved out of its block, as old 12 did. 13 does not use it. |
| U-M-P3-14 | 12, 13 | `key`, `MODEL` and `CAP_CENTS` are never shown being set. This is carried from U-M-P3-10 and now spans both cards. |
| U-M-P3-15 | 71-05-build-s2 | The two-digit row numbers 10 to 16 touch the red highlight bar (`\|10`). It was the same in v17 70-s2. Cosmetic. |

## Rule check (operator's rules on the changed cards)

| Rule | 12 | 13 | 51 | 52 | 54 | 71 |
|---|---|---|---|---|---|---|
| No incomplete code | Pass | **Fail: `try:` with no except or finally (U-M-P1-3)** | Pass | Pass (lines 30 to 35, the shape the v17 read asked for) | n/a (terminal) | Pass (return line present) |
| No inserted blank rows | Pass | Pass | Pass | Pass | Pass | Pass |
| No joined non-adjacent fragments | Pass (31 to 32) | Pass (45 to 46) | Pass (12) | Pass (30 to 35) | Pass | Pass (182 to 197) |
| No wrong values on screen | Pass | Pass | Pass | Pass | Pass (0.8 and 0.85 both match the receipt) | Pass |

## Manifest check (v19)

| Required item | Present | Note |
|---|---|---|
| CANDIDATE wording | Yes | "CANDIDATE (the writing gate passed v19; the read-aloud delta, the Architect re-read of the changed cards and the operator approval are pending)". Nothing calls it FINAL. |
| Text and episode sha | Yes | Both match the local files (see header). |
| Gates | Yes, two pending | Layout PASS, 248 states (246 plus the new card at 2 sizes), self-attested. Writing PASS v19 (ans_2b11e42b32df60cb). The **dt-proofreader v19 delta (cards 12 and 13) is PENDING**, and so is the controller guard dry-run. Both have to clear before FINAL. They do not block the operator's look. |
| Change list accurate | Yes | Every claim about 12, 13, 51, 52, 71 and the window names is true on screen. The refusal claim is present in build_deck.py (see U-M-P3-13). |
| Empty approval field | Yes | `words`, `time (UTC)` and `recorded by` are blank in both the .md and the .json. |
| No "recommend" and no approval claim | Yes | None found. |

## Verdict

**NOT READY with one P1, and that P1 is a judgment call the Architect can downgrade.**

1. U-M-P1-3, card 13: `try:` is shown with one body line and never closed. Fix: show line 46 alone at its indent, with its comment. No recording is needed.

Both v17 P1s are fixed: card 52 shows lines 30 to 35 with `cap.clear()` and no empty row, and card 71 shows `build()` through its return line. Card 12 is clean. All ten window names are real files. There is no regression. All 98 states outside the intended changes are byte-identical (49), pixel noise (40) or re-rasterized text with the same words (9). The 20 label states differ only in the window label and the callout position. If the Architect rules 13 an acceptable excerpt (as with 16), the sheet is **READY FOR THE OPERATOR'S LOOK**, with the dt-proofreader v19 delta still pending before FINAL.
