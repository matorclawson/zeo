---
sow: rasa-hud
project: ducktyper
n: 13
rev: 2
schema_rev: 17
incarnation: dc0fc67e
created: 2026-08-23
updated: 2026-08-23
supersedes: 12
requested_by: "operator authorization of SOW12 q1 on 2026-08-23"
status: HELD
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-rasa-hud-sow10-20260823
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-rasa-hud-narration-pilot-20260823
branch: stream/rasa-hud-narration-pilot-20260823
last_host: rodbot
last_head_sow_repo: 9871fc3b03b5666204820f9f8382399a7bf89f44
last_head_work_repo: 3f9d0b997a3338aee17ec3510e50b32c295b901f
issue_first: true
done_when: "A separately-authorized full 2026-08-22 ProfRod pilot has complete operator-accepted narration, dynamic retiring demo screens, no verbatim captions/mouth animation/speech bubbles, passing code/audio/layout gates, and operator eyes and ears acceptance."
restaufwand: 5
ledger:
  - claim: corrected-chunked-narration-materialized
    state: DONE
    commit: "ducktyper@3f9d0b997a3338aee17ec3510e50b32c295b901f"
    check: "Exactly two Rime cache-miss calls totaling 920 characters and one Speechmatics cache-miss alignment call completed without retry. VALID manifest, final MP3, words JSON, two paid chunk MP3s, and atomic current pointer exist under corrected materialization 6f0b7f23."
    gate: "provider-call ledger, artifact hashes, and current-pointer validation"
  - claim: exact-text-and-sample-concat
    state: DONE
    commit: "ducktyper@3f9d0b997a3338aee17ec3510e50b32c295b901f"
    check: "Chunks are 483 and 437 characters, ordered reconstruction equals the 920-character spoken source hash, and concatenated 24 kHz mono PCM contains 1,412,352 samples exactly equal to the two chunk sample counts."
    gate: "deterministic chunk test and PCM sample-count equality"
  - claim: alignment-and-cost-within-authorized-bounds
    state: DONE
    commit: "ducktyper@3f9d0b997a3338aee17ec3510e50b32c295b901f"
    check: "58.848s MP3; alignment 153 vs 154 normalized tokens, edit distance 3, coverage 0.980519, final six tokens match, zero invalid lexical timings. Estimated total USD 0.0525386667 below USD 0.06; provider charge and response IDs were not exposed and remain explicitly uncertain/null."
    gate: "ffprobe, lexical coverage, timing validator, and cost ledger"
open_questions:
  - id: q1-operator-narration-ears
    question: "Does the complete ProfRod narration sound correct throughout, especially the 29.04-second chunk seam preserved in the four-second WAV probe, with no click, doubled pause, clipped word, voice change, or missing authored meaning?"
    status: OPEN
next_three_acts:
  - "Operator listens to the full 58.848-second MP3 and the 27.04-31.04-second seam WAV; do not infer perceptual acceptance from sample-count or alignment gates."
  - "Wire the current-pointer manifest into HUD extraction, remove verbatim WordCaptions from the pilot, and complete the ruled dynamic retiring demo screens with fixed visually silent ProfRod."
  - "Only after those code/perceptual gates pass, request separate production-render authorization; neither provider authorization included render."
---

# SOW — Valid chunked narration held for operator ears

## Outcome first

The corrected provider run produced a complete, mechanically valid narration bundle under
the additional USD 0.06 authorization. It made exactly two Rime calls and one Speechmatics
call, did not retry, and wrote the current pointer only after text, concat, audio, alignment,
hash, duration, and cost validation passed. No render occurred.

Mechanical validity is not audible acceptance. The operator must listen to the full audio
and the isolated concat seam before this narration can be accepted perceptually.

## Durable artifacts

Root:

`/Users/rodbot/Documents/SA_Media/store/hud-vo/2026-08-22/6f0b7f23edb2c2eb845bb126d73fe4a54002e57b39a932d2a9e8527c6679c50e/`

- `voiceover.mp3` — SHA-256
  `7a475af8be2608d61b9ea7d56b4ab47a6ea31834d0e3ca16bde8978c51fd8c16`
- `words.json` — SHA-256
  `ddae5bbfc683b6f019337cb62003082d6bfc7a838101ad2d2a46b1e058ba8ada`
- `manifest.json` — SHA-256
  `9d03b403d3900ed5a95f69a80ae6ca8062c3fa4d7826e4a1081d3f9200344957`
- `chunks/0.mp3` and `chunks/1.mp3` — paid source outputs retained with hashes and
  request provenance in the manifest.

Atomic pointer:

`/Users/rodbot/Documents/SA_Media/store/hud-vo/2026-08-22/current.json`

Temporary evidence:

- Full authorized log:
  `SA_Media/tmp/rasa-hud-narration-pilot-20260823/materialize-authorized-v4-chunked.log`
- Concat seam WAV:
  `SA_Media/tmp/rasa-hud-narration-pilot-20260823/6f0b7f23edb2c2eb845bb126d73fe4a54002e57b39a932d2a9e8527c6679c50e/concat-seam-27.04-31.04.wav`
- Final ffprobe JSON beside the seam WAV.

## Exact call and cost ledger

Chunk 0 is 483 characters, text SHA-256 `260ebd05...`, client request ID
`e227b80b-fe82-40e4-ae9b-377ea1509544`. Chunk 1 is 437 characters, text SHA-256
`b4e1dbe...`, client request ID `2ebb7491-8646-4b53-8be8-f751cd0006ed`.
Both were cache misses and each made one Rime call. The alignment client request ID is
`ed24bc65-9d7d-4ab1-bd46-358c9d218cfc`; it was a cache miss and made one Speechmatics
call. Existing ports expose no provider response IDs, so all are explicitly null rather
than inferred.

Public-rate estimate is USD 0.046 synthesis plus USD 0.0065386667 alignment, total
USD 0.0525386667. Provider-side charge confirmation was not returned, so billing remains
estimated/uncertain in the durable manifest.

## Concat and coverage proof

The sentence chunks preserve exact source bytes: 483 + 437 = 920, ordered join hashes to
the authorized spoken hash `6ff60c77...`, and neither exceeds 500 characters. Each MP3 was
decoded to 24 kHz mono signed 16-bit PCM. Ordered byte concatenation yielded 1,412,352
samples, exactly the sum of 696,960 and 715,392; no sample was inserted, dropped,
overlapped, or reordered. The combined PCM was encoded once to the final MP3.

Speechmatics returned 153 normalized lexical tokens against 154 expected. Token edit
distance is 3, coverage 0.980519, the final six tokens match, and every persisted lexical
timing has positive monotonic duration. Punctuation markers were excluded from
`words.json`; they are not spoken-word timing entries.

## Remaining integration and render fence

The paid bundle is complete but does not by itself complete the integrated pilot. The
current HUD extractor still reads legacy date-flat audio paths and the current renderer
still owns a verbatim `WordCaptions` layer. The dynamic local/global tool-movement and
memory demo screens also remain to be wired. Those are provider-free code tasks and must
land before a render request.

A separate render authorization is required. Both provider rulings explicitly said no
render, and no valid render can be attempted until current-pointer ingestion, selective
cue scheduling, visually silent ProfRod invariants, dynamic-demo screens, BGM ducking, and
audio loudness gates are green.
