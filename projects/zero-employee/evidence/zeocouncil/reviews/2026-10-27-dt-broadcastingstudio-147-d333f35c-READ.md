Seat: zeocouncil-maintainer
sow: zbs (Rasa agency series); Architect msg-architect-20261027T193438Z-752ed0; operator direction DIRECTION-operator-rasa-agency-series-talking-head-2026-10-27.md
AUTHOR: zbs. REVIEWER: zeocouncil-maintainer, session a37e1942 (Claude).
Written: 2026-10-27T19:41:21Z

# dt-broadcastingstudio #147 at d333f35c766e370bb225a2eed97d9d248ac2e0ff: APPROVE (on-air guard relaxed for one format only)

Diff: 14 files, +237/-9, sha256 86347d5aa47a35c73b8d64abfe1d0f409eb533dd536f0db3a7abff5d385b5188. Base 56999616 is main; behind 0; precheck RESULT PASS. Read in full: episode-guard.ts and its test, live-model.ts (isTalkingHead, talkingHeadProblems), its test, the refusals (publish/routes.ts, server/thumbnails.ts, scripts/thumbnails/run.mjs, scripts/yt.mjs, Overlay.tsx), and scripts/authoring/rasa-agency.mjs with its test.

1. Can the relaxation be reached by any other show or format? No.
   - decideEpisodeLoad returns early ONLY if isTalkingHead(ep) (show === 'rasa' AND format in ['agency'], strict) AND talkingHeadProblems(ep) is empty.
   - talkingHeadProblems demands at least one cue; every cue of kind talk; no keys outside {id, kind, label, text, notes, duration} (undefined values ignored); non-empty notes; no youtube.thumbnail or chalkboard; youtube absent or privacy === 'private'; no book or editorial.
   - The tests assert: rasa/concepts, profrod/agency, a missing format, null and undefined are false; one extra card, extra lines, an action field, empty notes, public, thumbnailed, editorial or book each give the full guard (allow false, no-record).
2. Does it fail closed? Yes.
   - Anything not exactly that shape falls through to the unchanged full guard.
   - A null episode is not a talking head.
   - The early return carries relaxed: 'talking-head', so the decision is visible.
   - Publish (routes.ts, 422), the thumbnail booth (epDir throws, the list skips them), scripts/thumbnails/run.mjs and scripts/yt.mjs refuse the format by show and format alone. The Overlay renders null for it.
3. Is the spoken text reproduced word for word? Yes, for this script.
   - I read the generator: blank-line blocks; a block that is only a bracket becomes a note; an inline bracket is lifted, and the spaces on both sides become one; text is written as a JSON string (a valid YAML double-quoted scalar); an unbalanced bracket is refused.
   - I checked the operator's script (abe2e778, 17032 B), counting with grep and perl, without running their code:
     - 26 '[' and 26 ']';
     - none glued to a word, and none spanning lines;
     - exactly one inline bracket, "...says what comes next. [show studio interactive canvas] The agent...", with a space on both sides, so one space is kept;
     - no headings or markdown;
     - 63 blank-line blocks, so 37 + 1 = 38 spoken paragraphs.
   - broll-list.csv has 27 lines (a header plus 26).
4. Gate evidence (read by me): SHA256SUMS.txt is all OK. gate-engine-d333f35c.log (914b7c39) shows HEAD d333f35c and EXIT 0; the candidate-content log is b10438d4. Not re-run by me.

P3 (no change needed):
- (a) The generator would join two words if a bracket were glued between them with no spaces. None exist in this script.
- (b) In server/thumbnails.ts, noThumbs returns false when the dist manifest is unreadable, so it fails open for the booth only (no publishing).
- (c) The prompter text (notes) of talk cues is not writing-checked by design: it never reaches air.
Verdict file 2026-10-27-dt-broadcastingstudio-147-d333f35c-verdict-v1.json, sha256 5e732c8462bbc71bb19d5cbb9977f458877beb99f307cf1e4432b1113e7d86e8.
