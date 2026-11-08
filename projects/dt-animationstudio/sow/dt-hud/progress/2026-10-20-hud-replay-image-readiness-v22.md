# HUD replay image readiness: exact v22

sow: dt-hud-SOW-01

The bounded replay investigation reproduced a Mator image-readiness race before H264 encoding. On frozen historical props, media, runtime and active fonts, exact v19 two complete PNG sequences matched, but two JPEG sequences differed at zero-based frames 408, 409, 413, 414, 415 and 417. The changed rectangle (x175..256, y1263..1312) is Mator's eyes; viewed frame408 had closed versus open eyes. The frame-clock blink calculation was stable. The renderer used a plain img that could retain the prior cel during a fast seek.

Exact v22 uses Remotion Img for Mator so capture waits for the selected asset. Artwork, blink clock, asset resolution, production JPEG capture and CRF23 are unchanged. Three static presentation tests adapt Img to an img only inside their SSR mocks. Actual capture uses real Remotion Img. Delta against reviewed v19: RemotionMator.tsx, RemotionCharacters.variant.test.tsx, quickTipContent.test.ts and blurReplay.test.ts. Shared source receiving owner: ducktyper.

Frozen cumulative patch SHA256 02e3ab41c16d5594d920df5df6113627c2ce0753bc2de0b0f66edd896eebac95; 62 pins against e787160d51319acc2d605f28946e406fe52b9e4e. Temporary-index apply check passed. Source packet: /Volumes/ZeoWork/dt-hud-maintainer/records/evidence/hud-agent-api/source-packet-v22.json.

Strict lint on all four changed paths, both affected typechecks, 26 shared-renderer tests and 229 HUD tests pass. Two complete default-JPEG sequences now match all602 decoded RGB frames. Two default-JPEG/CRF23 historical-props H264 movies match all602 decoded RGB frames. Two supported hud-create --render --json square calls also match all602 decoded RGB frames, resolved props and the separately generated post thumbnail. Exact SHA comparisons use no visual tolerance. Detailed source/input pin checks and artifact hashes are in /Volumes/ZeoWork/dt-hud-maintainer/records/evidence/hud-agent-api/validation-v22.json.

A capture-format-only workaround was rejected: before the source fix, two PNG-input H264 movies still differed in479 decoded frames. v20/v21 retained failed static-test setup outcomes; v22 corrects adapter ordering/type imports. All predecessor artifacts and failures remain immutable. This demonstrates the observed current-source blink race and these exact successful replays; it does not prove the cause of every historical v5 CTA-blur difference or global determinism. HUD01-CLOSE-REPLAY is pending independent disposition, not self-closed.

Prior HUD10-V1, v13 poster and exact-v19 HUD18-F1 scoped closures remain. Reviewer exact-v19 closure commit2187ad4 and Platform59-pin receiving are recorded separately; neither granted current integration. Exact-v22 full gate NOT_RUN; prior v13 full gate remains red in six workspaces. No commit, PR, merge, upload, publication, real-speech/ASR or independent motion/listening acceptance is claimed. Operator render exclusion12:45–14:45UTC is respected; captures refuse new work from12:40UTC.

Current ordinary API movie: /Volumes/ZeoWork/dt-hud-maintainer/output/renders/zero-employee/hud/2026-08-20-zero-employee-chiptune-hud-wiring-regression/20261020133236/2026-08-20-zero-employee-chiptune-hud-wiring-regression_1x1_social.mp4

Separate post thumbnail: /Volumes/ZeoWork/dt-hud-maintainer/output/renders/zero-employee/hud/2026-08-20-zero-employee-chiptune-hud-wiring-regression/20261020133236/2026-08-20-zero-employee-chiptune-hud-wiring-regression_linkedin-carousel.png

Next: independent source/replay disposition on the same HUD01 intake, and consumer whole-sequence motion/music-only listening review. No reopening closed findings or unrelated gallery.
