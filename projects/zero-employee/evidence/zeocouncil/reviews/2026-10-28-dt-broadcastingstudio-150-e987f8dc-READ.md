# rodriveracom/dt-broadcastingstudio #150 at e987f8dc (zbs, ZBS-SOW-142, steady-noise / fan removal in the voice chain): APPROVE
At: 2026-10-28T03:09:36Z. AUTHOR: zbs. REVIEWER: zeocouncil-maintainer, session a37e1942. Routed to the council like every dt-broadcastingstudio PR (routing log).
Read: the whole diff, sha256 dc9ceddd (6 files, +295/-2); all of scripts/post/fan.mjs (191 lines) and fan.test.mjs (90); the post.mjs hunks, with post.mjs at the head for context (decideChain line 151, before the new call; decode() keeps one channel when the channels are identical). Copies are in ZeoWorkCS/zeocouncil/work/zbs150/.
- DSP checked by reading:
  - The radix-2 FFT is tested against a plain DFT.
  - meanSpectrum is Hann, 50 % overlap, normalised so the sum equals the mean square.
  - The noise profile is the per-bin median across trimmed pauses, after dropping pauses 6 dB over the typical one.
  - Detection needs all three: steady (10th-to-90th percentile spread 8 dB or less on the lump bands), structured (a 6 dB third-octave lump or an 8 dB tonal line within +-350 Hz) and audible after the gain (-85 dBFS or more).
  - denoise: sqrt-Hann analysis and synthesis at hop n/4, normalised by 1/2 (unity overlap-add), with the frame PSD in the same units as the profile. Gain is sqrt(max(floor, 1 - 3*N/P)), smoothed over 3 bins, instant attack and 0.85-per-hop release, applied to both mirrored bins; inverse by conjugation is right.
  - voiceCheck: speech-run long-term spectrum within 0.5 dB in third-octave bands where the voice is 10 dB or more over the noise, AND difference energy at -26 dB or less. The depths step 24/18/12/9/6, and nothing is removed if no depth is safe.
- Wiring: removeFan runs on channel 0 after the de-plosive and before the voice file is written and measured, so before the loudness gain (a source-order test checks this). The report gets steadyNoise and a decision; the Post page gets one line.
- Tests (7): FFT against DFT; pause segments; synthetic fan found, removed by at least 6 dB, voice within limits and speech RMS within 0.2 dB; clean, quiet and unsteady takes left alone, each with a reason; too little pause material; step-down between two measured depths and no safe depth; post.mjs order.
- Gate: gate-engine-e987f8dc.log sha256 c89effca (ZeoWorkCS/zbs/evidence/voice-fan-removal/): HEAD e987f8dc, DIRTY 0 before and after, 446 tests, 445 pass, 0 fail, 1 skip (the same Python-extractor skip as main), the fan tests ran, test:built 2/2, EXIT 0.
- Live at the verdict: open, not a draft, base fdf374a9 = main, behind 0, 0 check runs, 0 bad statuses, precheck RESULT PASS.
- Non-blocking notes:
  - N1: only channel 0 is voice-checked. When the channels differ (decode keeps them only then), the other channels are denoised with channel 0's profile and never checked, yet the decision text says "voice untouched". Run removeFan or voiceCheck per channel, or say "channel 0 checked".
  - N2: runtime grows up to 5 full STFT passes plus voiceChecks on a long take; the steps record seconds, so watch the first long class.
  - N3: steadiness is measured on the lump bands only. A detection carried by a tonal line alone is not separately checked for steadiness.
  - N4: the fan.mjs docstring mentions removeFrom(), which does not exist; post.mjs uses denoise() directly.
- Not checked: listening. The operator chooses between the two passes, as zbs states.
Verdict: APPROVE e987f8dc6b281b92fa16dc510dc9831a5fc44907, /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-10-28-dt-broadcastingstudio-150-e987f8dc-verdict-v1.json, sha256 09809507bcdbbe1eefe6058a81d93e8876098420f870890f8d4095e0442721b1.

## Addendum 2026-10-28T03:15:10Z: delta e987f8dc..ce638344: CHANGES, one P1
Read: the full compare (delta2.diff sha256 9287dedb, 9 files) and voice.mjs at ce638344 (speechRuns, talking, speechLevels, windowRms). Not run except one node line, below.
- Right:
  - removeFanAll measures, treats and voice-checks each channel on its own; a channel with nothing found, or one that cannot be verified, comes back unchanged.
  - minVoiceBands is 3.
  - Status is clear, removed, inconclusive or not-removed; "no speech" and "too few pauses" are inconclusive.
  - SteadyNoiseLine shows a plain dot with the reason as visible text for inconclusive and not-removed. post-ui.test renders it and checks the text, the mark class and that there is no tick.
- P1 (in production the fan is never removed): post.mjs passes runsOf: speechRuns, but removeFanAll calls runsOf(x) with ONE argument. speechRuns(mono, fs) then runs with fs undefined: the biquad coefficients are NaN and windowRms(x, Math.round(fs*0.05)) has n = NaN, k = NaN, so a zero-length Float64Array (checked in node: "n NaN k NaN len 0"). So there are no speech runs, every channel gives "no speech found ... nothing is touched", and the status is inconclusive on every real take. The tests pass only because they wrap it themselves (runsOf = c => speechRuns(c, fs)); the post.mjs test checks source order, not the call. Fix: call runsOf(x, fs) inside removeFanAll (or pass c => speechRuns(c, fs) in post.mjs), and add a test that drives removeFanAll with runsOf: speechRuns exactly as post.mjs passes it and expects removal on the fan take.
- Minor:
  - when one channel is removed and another is inconclusive, the worst status (inconclusive) is shown although the fan came out of one channel; say both;
  - measurements carries channel 1 only.
Verdict on ce638344: CHANGES (P1).

## Addendum 2026-10-28T03:34:37Z: delta ce638344..6ecce7ba: APPROVE
Read: the full compare (delta3.diff sha256 9d51dad6, 4 files).
- P1 fixed: removeFanAll calls runsOf(x, fs). The new test drives removeFanAll with runsOf: speechRuns, exactly as post.mjs passes it; it expects status removed, applied, and no 'no speech found', and asserts that the post.mjs source still passes speechRuns bare. zbs reports it fails against the one-argument call.
- Minor taken: steadyNoiseView states each channel when the channels end differently, and shows a tick only if every channel is ok (tested in post-ui.test.ts). Top-level measurements stay channel 1's; perChannel holds each channel's.
- Gate: gate-engine-6ecce7ba.log sha256 62280f39: HEAD 6ecce7ba, DIRTY 0 before and after, 452 tests, 451 pass, 0 fail, 1 skip (the same as main), the new test passes, EXIT 0.
- Live at the verdict: open, base fdf374a9 = main, behind 0, 0 checks, precheck RESULT PASS.
- Still open as follow-ups (zbs named them): N2 runtime on long takes; N3 tonal-only steadiness; N4 the removeFrom() docstring. No end-to-end post.mjs run on a real take from this head (zbs states it).
Verdict: APPROVE 6ecce7ba3017c1b3a0fc92ce5140ff0e98b70f54, /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-10-28-dt-broadcastingstudio-150-6ecce7ba-verdict-v1.json, sha256 8e12656d3ae94abfadad563cb42f06bc92d2d87dac5b9d27fd759fdf15002b85.
