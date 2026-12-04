sow: dt-animationstudio-operator-SOW-01 / dt-hud-SOW-01. Consumer check of HUD v7 thumbnail-first (ducktyper-ops, 2026-10-20).
Scope: decoded frames 0-3 and 40 of the 9x16 mp4 (602 frames, 1080x1920, 30fps, audio stream present, NOT heard); viewed frame 0 beside the story PNG and frame 0 beside frame 2 as 360px images. Motion and the rest of the sequence NOT viewed. Close-replay 116-frame finding NOT reclassified.
Hashes: story png 7d0d5b4f..2803 (matches manifest thumbnailSha256); cover proof 87792d27..; mp4 95072497..41e9.
Findings:
1. Relevance: retained image is the HUD title "Chiptune scores every scene now", QUICK TIP label, mascot, CTA; it matches the video's own title/category/CTA in props.
2. Pairing: frame 0 and 1 vs story PNG PSNR 34.11/34.12 dB (video-codec loss, same layout seen); frame 0 vs cover proof PSNR inf (identical decoded pixels). Frame 2 onward differs from the PNG (PSNR ~2.55 dB) = content timeline.
3. Poster length: 2 frames = 0.067 s at 30fps. Present as the very first frame (a platform thumbnail pick), but a viewer will not see it as a poster.
4. Visual jump: poster is dark theme; frame 2 is a light pastel theme with the mascot shrunk to a small circle. Abrupt cut by design of the existing two-frame poster chapter; an editorial call, not a defect I can rule on.
5. Separate upload availability: instagram-story.png exists at 1080x1920 (same size as video), plus instagram-post and youtube-thumbnail. I did not check that those two are relevant or paired.
Not verified: audio, motion, that postThumbnailPath is what the API uploads, source integration. No acceptance.
