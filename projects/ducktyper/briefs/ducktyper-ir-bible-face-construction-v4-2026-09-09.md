# DuckTyper IR Bible — mechanical shutter and visible playback

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** FINDING

Continues v3 after two operator corrections. The videos produce audio but show grey,
and Mator is a1950s robot with a mechanical shutter, not an organic speaking mouth.
Operator semantics override the historical asset names and the illustrations they contain.
The prior native mouth family is rejected even though its source preservation tests passed.

## Mechanical construction

Mator now has a fixed aperture frame, a rigid cream metal shutter, and a dark speaker
grille. Closed, half-open and open states use downward shutter translations0,28,62 pixels
at the native1024 canvas. The fixed housing occludes the retracting panel. Its complete
outer frame is drawn last; it is not the old cropped upper contour. There are no teeth,
tongue, gums or lips in the new assembly. The rest-reference state is also closed.

The aperture outline comes from path104 of the812-path native mator-mouth-closed.svg,
whose source digest is pinned in the receipt. That historical filename does not determine
the concept's meaning. Only the panel outline is reused; its interior becomes a mechanical
grille and metal cover. The base is the canonical default with smile path338 removed.
The old organic wide/mid source parts are no longer part of the current candidate.

The existing IR now names the speech region `mechanical-shutter`, the part role
`mechanical-speaker`, and exposure states `shutter-closed`, `shutter-half`, `shutter-open`.
All exposure intervals and original audio bytes remain unchanged; state identifiers are
mapped explicitly. Asset references retain some historical naming, but they resolve to
the new pinned mechanical rasters. They do not import the rejected organic pictures.

The three internal mechanical pieces are authored into complete cels, as with Quackster's
complete-beak approach. They are described separately in the construction receipt; this
does not invent three independently animated runtime parts. Runtime swaps remain rigid
and held. A later request for continuous shutter travel would need its own authored
trajectory/occlusion contract, not an accidental stretch of one cel.

All75 native speech frames preserve pixels outside the facial allowance. All14,043
canonical eye/brow pixels remain identical, as do61 fully opaque fixed-rim pixels across
the prepared cels and every speech frame. The outer binary silhouettes match at alpha
thresholds32 and128. Antialiased edge alpha is not byte-identical: overlapping coverage
changes as the panel retracts, with observed differences up to13/255. No continuous
geometric or universal raster guarantee is inferred from the two threshold checks.

An initial audit incorrectly demanded more than100 fully opaque pixels in a thin rim;
there are61. Another incorrectly demanded identical fractional alpha under changing
layer compositing. The final audit declares its actual sample population and thresholds
instead. These are corrections to the instrument, not waived checks on a known crop.

## Grey video and delivery repair

The operator reports sound with a grey picture. Earlier tests checked metadata readiness
and an advancing playback clock. Those checks were insufficient to establish visible
decoded pictures. The original files use H264 High profile with two B-frames; that fact
does not prove the operator's decoder rejects them. The exact client failure has not been
reproduced, and no codec/root-cause diagnosis is claimed.

The new primary review is a self-contained HTML image/audio player. It embeds the exact
native PNG frames by digest, deduplicating the three held images per character, and the
original PCM WAV. The audio clock selects the supplied frame schedule at12fps. This
removes the video decoder and neighbouring-file lookup from the primary visual path.
Static initial images are present before JavaScript playback starts. Image decode finishes
before Play is enabled; play, pause and seeking update the visible image. Starting one
character pauses the others. It needs no network connection for playback.

The player is a review instrument over shared-IR native output; it is not relabelled as
EpisodeComposition. The actual EpisodeComposition Mator video is also rendered. Separate
compatible copies of all three actual episode clips use H264 Constrained Baseline,
level4.0, yuv420p, no B-frames, AAC-LC and an MP4 moov box before mdat. Those downloads
are a compatibility mitigation, not evidence that the original failure cause is known.

The browser audit now reads the displayed pixels into a canvas: each of all9 distinct
held character states matches its expected scheduled image and contains hundreds of
distinct colors. Fifteen state/seek cases also include the initial frames. Play/pause,
one-audio-at-a-time and the displayed frame versus audio clock are exercised. Each
compatible MP4 is separately decoded at0.5s and its actual pixels inspected. All pass
in installed Chromium, with no page errors or HTTP requests. No Safari/WebKit result
is claimed; that engine is not installed in the available Playwright cache.

## Qualification and review

Quackster's accepted source art/IR/video remain pinned and unchanged; the compatible
MP4 is a separately hashed derivative. ProfRod's latest artwork is unchanged pending a
visible review. Mator's mechanical shutter is a new candidate awaiting the operator's
visual verdict. Preservation and playback checks do not provide that aesthetic judgment.

Open `shutter-frame-review-v1/review.html` under the local DTP3 media root. The11.24MB
self-contained playback file is local only and is not an elder attachment. If it is moved,
embedded animation/audio remain available; the separate MP4 download links require their
neighbouring files. The elder forwarding file remains below1MB with compact pictures,
recipes, browser evidence and hashes. Never forward the large local player by default.

The new review should let the operator see ProfRod and the mechanical Mator without the
reported grey-video path. Actual behavior in that operator client still needs confirmation.
The wider canonical-host, semantic-reference and live Runtime trust/connection obligations
remain open; this correction neither certifies nor implements those separate effects.
