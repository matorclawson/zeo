# ZBS production inventory for zeonewsroom (read-only)

Engine: rodriveracom/zeobroadcastingstudio main be210daf. Paths are relative to the engine root. Content lives in rodriveracom/zeobroadcastingstudio-assets (shows/<show>/...), linked into the engine by scripts/content/link.mjs. Asked for in msg-architect-zbs-classes-recordings-under-zeonewsroom-operator-20261011. Nothing was changed to produce this.

## 1. What ZBS produces

| Artifact | Format | Producer | Lands |
|---|---|---|---|
| Live recording | .mov written by Ecamm Live; ZBS only drives Record (server/ecamm.ts:34-41) | Ecamm | ~/Movies/Ecamm Live Recordings on the camera Mac (docs/post/POST.md:57,112); uploaded to data/post/incoming/<name> (server/post-files.ts:3,71-72) |
| Cue log (what was on screen, when) | SQLite: sessions, events (cue/clear/step/break/resume, at, cue_id, label, text) | server/store.ts:24-32, server/live.ts:52-61 | data/studio.db |
| Transcript | words with times from Apple SpeechAnalyzer (scripts/post/asr/Transcribe.swift), corrected card by card against the script (scripts/post/align.mjs:31) | scripts/post/words.mjs:1-48 | inside data/post/out/<stem>.report.json; no standalone transcript file. scripts/post/asr.py (faster-whisper) is not called by anything |
| Captions | SRT and WebVTT, at most 2 lines x 42 chars, 1-6 s per block | scripts/post/captions.mjs:3,48-49; post.mjs:256-260 | data/post/out/<stem>.<lang>.srt / .vtt; SRT also uploaded to YouTube |
| Chapters | "M:SS Title" from section cards, remapped through cuts (post); YouTube description chapters >= 10 s apart (make publish, live time) | words.mjs:71,93, post.mjs:263; scripts/yt.mjs:132-151 | data/post/out/<stem>.chapters.txt; the YouTube description |
| Finished video | MP4, H.264 (videotoolbox, High, 16M; 45M at width >= 3000), AAC 320k 48 kHz, +faststart; -14 LUFS by measured gain, limiter -2 dBFS | scripts/post/post.mjs:42,238-251 | data/post/out/<recording>-post.mp4 |
| Post side files | .report.json, .voice.wav, .pops.wav, .filtergraph.txt, .youtube.txt (paste-ready text) | post.mjs:106,124-125,248,265,274 | data/post/out/ |
| End card | MP4 15 s | scripts/post/outro.mjs | data/post/out/outro-<id>.mp4 |
| Music (score) | chiptune WAV 16-bit 48 kHz, generated in code per episode, mixed 13.5 LU under the voice | scripts/post/score.mjs:296-307; post.mjs:44-45 | data/post/out/<stem>.score.wav and in the MP4 |
| Clips | one file per section card, stream copy, break removed | scripts/cuts.mjs:1-11,48-54 (make cuts) | <input>-part-N.<ext> beside the input; titles in data/cuts-<id>.json |
| Episodes and slides | YAML episode (zod: show, title, date, cues, youtube.*) + MD slides | src/content.config.ts:8-31,58-72 | content repo shows/<show>/episodes, /slides |
| Lessons (classes) | .py, .ipynb, .json receipts, .md | scripts/authoring/* via destination.mjs (docs/content/SPLIT.md:91-101) | content repo shows/profrod/lessons |
| Class sheets | CLASS-ITAM-*.md | by hand | content repo |
| Rendered pages | Astro build: dist/episodes/<id>.json, preview, overlay, Director, prompter | src/pages/* | dist/, served by the studio on :4397 |
| Thumbnails | master PNG 3840x2160, upload JPG <= 2 MB, 320 px feed copy, run manifest.json | scripts/thumbnails/run.mjs:4-10,78,126 | THUMB_HOME (zeo-evidence) else data/thumbnails/<id>/runs/<ts>/; picked.jpg; also public/episodes/<id>/thumbnail.png (content repo) |
| Terminal / web captures | asciinema .cast from captures/<topic>/*.raw.json; PNG + manifest | docs/capture/README.md:28-37,85,101-102 | content repo captures/ and public/episodes/... |
| YouTube | scheduled broadcast, description, playlist, thumbnail (make schedule/publish); resumable upload with captions (Post) | scripts/yt.mjs:4,222-236,313-335 | YouTube; video id written back to the episode YAML (yt.mjs:95-104) |
| Publish queue | job.json, authorization.json, events/*.json, receipt.json, youtube.json | docs/post/PUBLISH.md:96-106 | data/publish/jobs/<ytj_...>/ (no real upload through zeocore yet, PUBLISH.md:154) |
| Screensavers | .saver, HTML, 3024x1964 PNG stills, zip | scripts/screensaver/pack.mjs | data/screensaver/ |

data/ is gitignored, so recordings, transcripts, captions, chapters and finished videos live only on the studio host, not in any repo.

## 2. Checks ZBS runs today

Automatic in make verify (Makefile:40-45: make check, then npm run build, then test:built):
- scripts/content/guard.mjs:13-29: no content tracked in the engine; content paths must be links.
- scripts/content/pin-status.mjs:1-12: CONTENT.lock must be on the content repo's main.
- src/editorial/schema.ts:18-35,42,71-80 (Zod): version, audience, promise, misconception, takeaway; >= 1 scopeExclusion, objective, evidence, beat; evidence kind in {measured, primary-source, worked-example, hypothesis} with source, locator, claim, limitation; lesson cues reference a beat, objectives and evidence, cross-checked.
- content:market (scripts/editorial/market.mjs:12; rules src/editorial/market.ts:7-8,29-33): en-US, USD in cents; us.currency, us.spelling, us.date, us.number, us.vocabulary; any finding exits 1; exceptions bound to a text hash, stale ones fail (:55).
- src/lib/presses.test.ts:10: every press of every episode brings a new thing to say.
- ~50 unit test files (package.json:14) test the modules on fixtures, not real episodes.

On demand:
- content:lint (scripts/editorial/review.mjs; policy src/editorial/lint.ts:10-14): screenWords 65, captionWords 28, nodeWords 12, maxSpeechWpm 165, longSentenceWords 20, repeatedTextScenes 3, openingWords 70, hookWords 40, targetScore 80. Rubric gates 0/1/2 with >= 20-char reasons and delivered-content evidence; overall = min dimension; any 0 or < 80 => revise (lint.ts:273-309). The heuristic coverage score (lint.ts:262) is not a quality score. docs/editorial/LINTING.md:40 still says 175 wpm / 35 words (stale).
- scripts/review-content.mjs:10,35,60: every cue and reveal at 844x475; overflow when scrollHeight > clientHeight + 8; any error, overflow or fit finding exits 1. Run after each class deploy (r17).
- scripts/deploy/class-ready.mjs (run by scripts/deploy/studio.sh:43 when CLASS_EPISODE is set): the class episode is in the pinned content and the build, with >= 1 cue.
- scripts/deploy/pages-check.mjs: /, /director, /prompter, /overlay return 200 with no page errors or failed requests.
- Captions: 2 x 42 chars, 1-6 s, break at a > 0.8 s gap or sentence end (captions.mjs:3,30,38). No characters-per-second limit. ASR word probability is stored (asr.py:44) but gates nothing.
- Audio: -14 LUFS, TP -1.5, LRA 11 (post.mjs:42); speech threshold p95 - 30 dB, floor -50 dBFS (voice.mjs:33); pauses min 0.9 / keep 0.45 / question 1.2 / settle 2.5 s (pauses.mjs:12), conservative mode keeps pauses as recorded.
- Cut boundaries (docs/post/BOUNDARY-VALIDATION.md:25-43, PROPOSED, not in force): a word within 0.15 s or speech-band level within 100 ms is a risk; openings and endings always heard; 10% of clear joins (>= 5 per video) sampled by ear.
- Thumbnails (src/lib/thumbnail-checks.ts:4-11,61-69; docs/thumbnails/CHECKS.md): <= 3 words on 2 lines, cap height >= 12%, contrast >= 4.5:1, subject >= 25% with dL* >= 20, legible at 320x180 and 168x94, safe zones; honesty and stray text checked by a person.
- Publish holds (src/lib/publish.ts:127-151): ten hold reasons; refused_in_zeoconnect, provider_refused and youtube_rejected can't be released; scheduled videos stay private until their time (:24).
- make phonecheck (scripts/phonecheck.mjs:13): renders a cue at 844x475 and 1080p for a person to judge; no pass/fail.

Not checked anywhere: transcript against the recording (no WER or similar), caption reading speed, chapter correctness against the video, slide/code correctness beyond the editorial schema, music and asset rights, consent.

## 3. Consent today

- The only written rule: thumbnails show only the operator; "No other real person, Rasa staff included, unless that person has consented in writing to the operator" (docs/thumbnails/CHECKS.md:85). A person checks it; nothing records the consent.
- Booth pose photos stay out of git with a sha256 manifest and go only to image vendors the operator cleared (docs/thumbnails/POSES.md:7-11; scripts/thumbnails/vendors.mjs:1).
- Screenshots: image cues have a blur: field for keys, emails and account IDs (src/content.config.ts:145-147); captures are scanned for secrets (docs/capture/README.md:20-26).
- Guests: the guest cue has name, role and handle only (src/content.config.ts:91), with no consent or release field.

There is no consent or release record for anyone seen or heard in a recording (guests, students, attendees, minors, bystanders): no schema field, document, check or publish gate. docs/classes.md has no recording-consent step. No face detection or blur of people in video, and no PII scan of transcripts or captions.

Rights: the score is generated in code per episode (no outside source); the live bed is described as "one licensed loop" (docs/reference.md:274) with no licence record kept; fonts have their EULA and the operator's sign-off (public/assets/fonts/stk-bureau/README.md:5-8); no license/source/rights field for assets in the content schema.

## 4. Where zeonewsroom could plug in (ZBS's view, not a decision)

- Intake: the post output folder (data/post/out/<stem>.*) on job completion, and content-repo PRs for episodes, slides and lessons.
- Gates with a ZBS baseline today: captions format, loudness, editorial schema, U.S. market, lint rubric, thumbnails, presses.
- Gates with no baseline: transcript vs recording, caption reading speed, chapters vs video, code correctness in lessons, consent, music/asset rights.
