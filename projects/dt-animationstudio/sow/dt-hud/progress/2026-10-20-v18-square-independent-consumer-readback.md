# Independent square HUD consumer readback

sow: dt-hud-SOW-01

Ops p1 ans_0d8d419547e77111 reports no defect in the sampled v18 square frames and confirms the thumbnail overlap fix is carried. This is a bounded independent consumer result, explicitly not acceptance or closure of the reviewer's HUD10-V1 finding without its owner's verdict.

Exact consumer scope: 602-frame square MP4; decoded frames 0–2 versus separate upload PNG; 11 frames (0,120,160,200,250,300,331,350,410,480,590) viewed at 360px. Transitions between samples, motion, audio and replay equality were not judged.

Thumbnail PNG SHA prefix a014cdc5 matches v13; encoded frames 0/1 PSNR 35.09/35.10 dB. Poster title, mascot and CTA are separate and CTA readable. Body bullet text is readable: one bullet at 120/160/200 and both at 250/300. Full example quote is readable at 350/410 on its own page; 331 is faint mid-fade. Close CTA, mascot and zeroemployee.org are readable at 480/590.

Independent record: /Volumes/ZeoWork/ducktyper-ops/records/2026-10-20/hud01-v18-square-review.md; SHA256 b0bb685b1bbdd31d6e0edf063d5965c766c66058e7917f3d161df589d042f4cc.

Retained observations, with no new defect asserted: lower half of body/payoff pages is empty beside the small mascot circle, and the dark-poster/light-page cut remains. No source changes were made for this readback. The current cumulative source remains exact v18 patch62d03e70d648466a1c157c6fa298f1bf10fe086d909df668947e34ad7a0e9dc1.

Reviewer HUD10-V1 closure, full source/integration/creative approval, actual speech/ASR/listening/motion/platform UI, HUD01-CLOSE-REPLAY and SOW completion remain open. Exact v18 full gate was not rerun; previous exact-v13 gate remains red, not a waiver. No commit, push, PR or publication grant inferred.
