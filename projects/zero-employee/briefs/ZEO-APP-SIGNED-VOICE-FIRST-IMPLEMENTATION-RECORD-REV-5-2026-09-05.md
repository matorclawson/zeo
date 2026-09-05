---
brief: zeo-app-signed-voice-first-implementation-record
rev: 5
project: zero-employee
genre: brief
created: '2026-09-05'
updated: '2026-09-05'
status: HELD
prepared_by: 'Principal zero-employee acting directly while Master and Sparring workflows are paused'
requested_by: 'Operator finding 2026-09-05: voice experience remained broken, opaque, trapping and recording upload was irrelevant'
provenance: 'rodriveracom/zero-employee PR #58 merged as d12f15f3ed41dcd2876a317db78661b3ff27221b; release zeo-app-v0.2.0-playtest.3; exact transport verification below'
authority: 'Operator-directed corrective implementation and continuity record. It preserves the localhost diagnostic and Operator perception as open gates. It grants no ambient capture or external-effect authority.'
correlation_id: corr_zeo_app_visible_conversation_20260905
supersedes: ZEO-APP-SIGNED-VOICE-FIRST-IMPLEMENTATION-RECORD-REV-4-2026-09-05.md
---

# ZEO App signed voice-first implementation record, Rev 5

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `HELD`

## 0. Correction to Rev 4

Rev 4 measured the Mac mini running the Principal session and recorded that it had no
audio input. The Operator corrected the execution topology: the failing ZEO app runs on
their localhost, not this Mac mini. The Mac mini inventory is true but causally
irrelevant to the localhost failure and must not be used as its diagnosis.

The localhost remains unread from this session. Its Apple Speech error metadata and
audio inventory must be produced on that machine. The requested commands are:

```bash
/usr/bin/log show --last 10m --style compact \
  --predicate 'subsystem == "org.zeroemployee.zeo" AND category == "SpeechRecognition"'
system_profiler SPAudioDataType
```

The application logger records only origin, error domain/code, frame count and peak
energy. It does not record speech or transcripts.

## 1. Operator finding sharpened

Playtest.2 remained an unpleasant product even apart from recognition correctness:

- no unmistakable confirmation that capture was live;
- no legible evidence that voice energy reached ZEO;
- no explanation of whether device, user signal or recognition failed;
- no obvious way back from failure; and
- an irrelevant recording-upload fallback that could emit the same opaque sentence.

The correct product response was not another generic error string. The whole
conversation state needed to become visible and recoverable.

## 2. Implemented experience

PR #58:

- removes file import and recording upload from the primary experience and underlying
  capture implementation;
- shows the selected microphone by its macOS name;
- presents a large input bar whose width is driven only by measured RMS energy from
  real Core Audio buffers;
- changes the signal copy from “Listening — speak now” to “ZEO can hear you” only after
  a measured threshold is crossed;
- retains the real partial transcript as additional evidence when Apple Speech emits
  one;
- provides a prominent “Done — understand this” action;
- provides an explicit Back action before and after failure;
- provides Retry, the correct Privacy settings action, and direct Sound settings
  recovery; and
- distinguishes no selected device, no audio frames, silent signal, audible but
  unintelligible input and recognizer failure.

No decorative waveform, fake timer, stored audio, network path, transcript logging or
ambient listening was introduced.

## 3. Verification and integration

At exact approved head `f4a1fef1fb582a450c95ac8eec2dcaef260df3f8`:

- 1280 by 800 listening render generated successfully;
- render visibly contains the device name, signal bar, “ZEO can hear you,” and the
  completion action;
- `make verify-app`: GREEN;
- `make verify`: GREEN;
- Python: 1,083 passed, one known structural skip;
- all Go packages: GREEN; and
- all hosted Python, Go, macOS and ZEO checks: GREEN.

PR #58 merged to protected main as
`d12f15f3ed41dcd2876a317db78661b3ff27221b`.

## 4. Current download

Release:
`https://github.com/rodriveracom/zero-employee/releases/tag/zeo-app-v0.2.0-playtest.3`

The app and DMG were Developer ID signed, independently notarized, stapled and
Gatekeeper-accepted. A fresh GitHub download produced:

```text
DMG bytes: 520,572,706
DMG SHA-256: 56193661cf1c6075edb23d2a351fba79826b24ab0028db88f5114499cf03e6c1
mounted binary SHA-256: 302e5265a988723d1f252c91d6af6e8144c196e334e085a9724b50176f4c252d
codesign --verify --deep --strict: PASS
DMG Gatekeeper assessment: accepted, source Notarized Developer ID
mounted app Gatekeeper assessment: accepted, source Notarized Developer ID
```

Playtest.1 and playtest.2 remain preserved but are visibly titled `SUPERSEDED` and
point to playtest.3; no known-bad experience is presented as current.

## 5. Remaining verdicts

The experience repair is shipped mechanically. The chain remains `HELD` because:

1. the Operator must judge the new listening and recovery surface on the localhost;
2. if Apple Speech still fails, the localhost log and audio inventory must identify the
   real failure class before another recognition change; and
3. Neuphonic customer/public-distribution licensing remains unresolved.

No claim that localhost recognition is fixed is made without that behavioral retest.
