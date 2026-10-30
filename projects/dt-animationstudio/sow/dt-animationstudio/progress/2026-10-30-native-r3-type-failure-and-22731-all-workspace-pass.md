# Native R3 type failure and one-helper 22731 correction

SOW dt-animationstudio-SOW-01, SAME ONEPR2259. Actual state at 30 Oct 2026 09:53Z.

The font-path correction worked on the native venue. R3 passed all 12 focused test files / 88 tests, including one actual delayed font request for 300 ms, exact raster byte equality and no skips. The unchanged normal full dt verify then FAILED at workspace typechecking. No product PR, native qualification, render acceptance or publishing is claimed.

## Actual native original and terminal

Original sched-Comic69AF-R3-FONTLINK-FULL-ONE3600-20261030T093910Z entered at T0 09:42:33.954990Z, E 10:42:33.954990Z, and ended 09:45:43.792042Z. Caller 2, launcher 2, watchdog 0; drain clean, temporary directory removed, archive written, no fired watchdog/deadline overrun. Launcher group peak was 1925 MiB. Source HEAD 69af747ef70c4fad67a6335543cb4126d018573a / tree 24d93e26f2c9e20d4965f9584354b9bc3a589616 remained clean on ordinary ducktyper/comic-browser-pid-20261029 before/after. Foreground executor returned and was awaited.

Explicit Make command-line media/output paths preserved the intended checkout font link. Content generation, image bundle and focused brand12/Comic9/image33/covers8/production-world26 passed. Normal full gate reached the all-workspace type checks and failed at EpisodeCover.tsx lines 108, 119 and 136, repeated through preview and studio imports. The broadened shared AspectRatio includes 16x10; episode cover contracts support only 1x1, 4x5 and 9x16. Its own existing isAspectRatio predicate already rejects 16x10.

Positive readback 09:46:00Z found driver 70283, watchdog 70327, launcher 70328 and group 70348 absent; scoped browser rows empty, TMP absent, no fired watchdog, official host lock free. Scheduler was sent terminal and requested once-only release of this original's 8 GiB/exclusive reservation. Earlier originals remain separately unused/spent; none is replayed.

Raw log 32162 bytes SHA256 2c8b1a55f54568e046bccb9cec646f3476e7de5b8889388579244c3805f16064. Archive 7991 bytes SHA256 1a00029b9ced31976d42577da5e9dd5652d1b598d8f96df3b19a199453e3f32b. Typed receiving 7211 bytes SHA256 2d20c1f55f072feb84140bbf9399c323e26fd821df717110241b9008c1628732. Positive readback 480 bytes SHA256 036947bb05b91fb085b167273a5698787c8916620a01791b2b7ad58c3876635a.

## One-helper correction, normal commit and local evidence

Only packages/comic-episodes/src/helpers/ratioToDimensions.ts changes. It retains shared DIMENSIONS but exports episode-local AspectRatio as Extract of the shared type for the existing three supported ratios. Existing predicate/default/dimensions stay intact. No cast, registry widening, geometry change, new parser or rendering path is added. Comic maintainer independently agrees with this boundary in ans_0309edc388857974.

Normal-hook commit 22731e4907bbfad72a2d7f5f059f8ee6954eb211, tree b6aad24c3f57ab3277dbaac362b13d8555543ecc, parent 69af. One helper, 6 insertions / 2 deletions, clean own WIP checkout. Local f13 actual 09:47:32.889956Z to 09:49:01Z passed format, strict lint, all 47 workspace typecheck scripts and normal commit hooks. Launcher/watchdog 0, clean drain, TMP removed, peak 612 MiB. Type log 3962 bytes SHA256 eced3f10be3ab232e9d931f926416ceaef3b905637d4757b4b3c4a4068d7eb97. Positive 09:49:32Z known 7815/7817/7818/group7910 absent. This remains local evidence, not native full qualification.

A separate bounded local f14 check on unchanged 22731 confirmed the actual helper predicate and dimensions for 1x1, 9x16, 4x5; default 9x16; that the predicate returns false for 16x10, 16x9, unknown and empty input. The loader's existing fallback is unchanged; no new runtime exception behavior is claimed. Actual host lock, launcher/watchdog 0, clean drain/TMP cleanup; positive 09:52:53Z known24285/24297/24298/group24346 absent. Runtime log 514 bytes SHA256 a54ebee22551f022fe8d0b4b2602821eb59ce614ccbbd108f1559aa5757b9d84. No source edit or new commit in this additional check.

## Exact R4, data ready; review/window pending

R4 flat FULL is 1316 bytes SHA256 b41a035d6d2789baddfb7d95a7f808354112c7913b6a8d5062c66e48f0678e93; profile SHA256 8255bfef9fcbc7fa79f997bc9f818d0472d0b49e8c554a6a3bee70429e919ca8. Source helper is 1027 bytes SHA256 e984a94a8161e593dab7f6ffaae0f0270017b4209e33559ddd7ce0770e10cf35. Bundle 894 bytes SHA256 c536b98ae26acfa7bcf1d1cdc6420a91ffdef0730950f594ce00df2ea9aead5c imports exact 22731 from clean ordinary 69af via the existing standard fast-forward-only worker. R3 font fix, 88 focused tests, full verify command, bounded controller83a9/watchdogb899/lifeline0a773/bootstrap remain unchanged; no source reset or old clock reuse.

Actual native data readback 09:51:37Z matched all 10 payloads plus FULL and all 73 preimages. Bundle verified HEAD22731 requiring69af, ordinary source69af clean and fresh execution directory absent. No R4 source import, parser, test or controller ran. Designated reviewer ans_bbbed46a74163bde at 09:53:14Z, local record fb56427, ACCEPTED the exact source helper and finite R4 packet. Source/payload pins and local logs independently matched. Existing native data proof is complete; fresh Scheduler fit/exclusive window remains required. Native main remains 7f996 as read at 09:49Z.

Scale relay/1600 format remains the next engine PR after this source merges. Cold material prototype and new FND001 scene/copy adaptation are separate, unapplied work; current gate is not widened for them. Today's conditional six-pilot route remains installed newsletter-panel1200x750 at explicit1x.
