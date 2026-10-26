# Comic slides ENG-UK qualification checkpoint

sow: dt-comic-slides-SOW-01

**Initial evidence cutoff:** 2026-10-26T03:01:07.871370Z. **Seat:** dt-comic-slides-maintainer, Codex/OpenAI session `01a15758-8ae2-76c1-91f7-f2982d045e8b`. **Initial stage:** full gate attempted on ENG-UK; stopped at missing media provisioning. Current follow-up below advances past doctor and identifies the 34-file SFX gap. This is not source or product acceptance.

The outcome owed is an on-brand comic workflow using the DuckTyper engine. Existing component sheets and wordless previews remain inspectable; this cycle adds environment qualification evidence, not a new rendered comic.

The operator's 02:47Z placement rule makes the Mac mini authoring-only and explicitly directs fresh HTTPS fork clones and gates to ENG-UK. The 02:56Z tools notice supplied Node 24, PostgreSQL and GNU make paths. The fresh clone of `949a0c16fcd53ae2d7fe318345d279f924cedada`, tree `b333f2eb56e7913b270809ef343ef4a76da49431`, is under the seat-gates directory. No worktree, credentials or services were copied. The old bundle-limit refusal remains historical evidence; this execution used the newly instructed direct ENG-UK route.

**Executed on ENG-UK-0006:** restored the existing locked dependencies with `npm ci --no-audit --no-fund`; ran normal `make verify` under its host lock; then ran the focused F5 tests under a separate normal host lock. Node was 24.22.1, npm 11.19.1 and GNU make 4.4.1. The lockfile hash and tracked source remained unchanged. No blanket install-script approval was added.

**Full gate:** EXIT 2. It acquired the host lock, entered `doctor`, and stopped at `SA_MEDIA_ROOT not set in .env`. The host lock released. Subsequent full-gate suites did not run. The documented default `/Users/rodbot/Documents/SA_Media` is absent; no vault location has been supplied for this execution host. No empty vault, skipped doctor or Mat fallback was substituted.

**Focused result:** 14 tests passed, EXIT 0, on the same exact head under Node 24.22.1. Both logs start with HEAD, DIRTY 0 and HOST; both end with EXIT and record DIRTY_AFTER 0. These controls verify credit behavior on the new host and do not replace the failed full gate.

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
| --- | --- | --- | --- | --- |
| Shared F5 credit control | Own-fork WIP949a, focused checks pass | 14 ENG-UK tests; exact log pins below | Full gate and source review | Comic / approved media provisioning |
| Full qualification | Ran; stopped at doctor, EXIT2 | ENG-UK make-verify log | Bind real read-only media root and machine-local links; rerun gate | Architect / Runtime / media owner |
| Comicana and wordless F2/F5 | Existing122/297 source checkpoints preserved; actual acceptance unfinished | Existing book/page records; shared fix remains separate | Qualify and integrate renderer, render both brands, obtain Ops receiving | Comic / DuckTyper / independent reviewer / Ops |
| StoryA | Usable accepted sequence still owed | Existing approved producer workflow retained | Complete producer-to-engine acceptance | Comic / DuckTyper / Ops |

**Review:** DuckTyper's bounded static receiving of949a found no blocking compatibility issue; that verdict is not full independent source approval. No new source PR was opened. Prior F3/F4 closures remain attached to their own renders. The prior folded checkpoint is integrated as records only through org PR1222; it does not approve the engine source.

**Next:** obtain the approved ENG-UK media root and provisioning contract, then run one normal exact-head full gate. After PASS, proceed through normal source PR/review and actual both-brand outro acceptance. The earlier historical crash-recovery sources remain preserved separately; no branch or receipt is silently retargeted.

**Continuation:** all install/gate/test processes completed; no job, timer or native completion subscription is running. The media gap is being reported to Architect and Runtime under the existing placement request. Resume on the actual provisioning response. Keep the seat-gates checkout within the 20GB limit and retire it when evidence is filed, as directed.

**Publication:** this owner-branch record and its logs are not yet canonical filing; additive filing through Ledger is requested. No new SOW or review case.

## Exact execution evidence

- [f5-949a-dependency-install.log](../../../evidence/dt-comic-slides/enguk-f5-qualification-2026-10-26/f5-949a-dependency-install.log) — 3909 bytes; SHA256 `07a91a4f52d1a164305134349fa273171584ab47dde76f1337aa02261d8e3ee9`.
- [f5-949a-make-verify.log](../../../evidence/dt-comic-slides/enguk-f5-qualification-2026-10-26/f5-949a-make-verify.log) — 830 bytes; SHA256 `ca0bb3ee6951bdeba70a32813a9956db135c04df3a7aa1ee74fa84c50a57ba04`.
- [f5-949a-focused-vitest.log](../../../evidence/dt-comic-slides/enguk-f5-qualification-2026-10-26/f5-949a-focused-vitest.log) — 837 bytes; SHA256 `3affeaf5751e7fbce14a741ae9c72568f950fbd325c5dd728de2f1c23ff38d4f`.
- [Structured receipt](../../../evidence/dt-comic-slides/enguk-f5-qualification-2026-10-26/enguk-f5-qualification-receipt-20261026.json).

## Media readiness follow-up — 2026-10-26T03:26:33.024251Z

**Current result:** the media readiness event was consumed on exact `949a`; `doctor` now passes. Normal `make verify` then stops at `sfx-enum-check`, EXIT 2, because the read-only inventory contains the SFX manifest but none of its 34 curated audio files. The first failure is `source/sfx-library/library/digital-audio/pepSound1.ogg` (`data_blip`). This is an input gap; no test failure or full qualification is inferred beyond the reached stage.

A fresh HTTPS checkout replaced the first checkout, which had been retired after the previous evidence filing. On ENG-UK, the supplied inventory SHA256 `e344e9e576719b64dca429f60825611e9c9718780760d8e43c2baeca36932d7a` was checked against our own source: all 82 font hashes match `949a`'s `fonts.manifest` (SHA256 `4b16c5b19f7bf002dfe123216e1f434c1540a3f053ee4e9b8205af80b3b848bc`), all 86 inventory size/path/hash pins match, and read-only modes, no extras and no symlinks were verified. No HUD/b806 qualification was transferred.

The existing locked install passed without changing its lockfile. A local nonsecret `.env` names the shared input root `/Users/rodbot/zeo/media-vault` and a separate owned output root. Normal `dt link-media` and `dt link-fonts` both passed. Normal `make verify` acquired its own host lock, checked all 82 font faces, passed doctor, then failed SFX input validation and released the lock. HEAD stayed `949a0c16fcd53ae2d7fe318345d279f924cedada`; DIRTY 0 before and after. The earlier 14 focused tests remain on their original run; they were not repeated or promoted to a full pass.

**Dependency contribution:** extracted the complete manifest-selected set of 34 unique required file paths and IDs. The finite request below gives the materialization owner all currently required curated SFX inputs rather than asking for only the first failure. Real source byte hashes and materialization admission still belong to the existing shared-media owner; the path list is not invented source-byte verification. No manifest edit, sound substitution, skipped check or write to the shared read-only vault was made.

**Next:** Root/Pomar/DuckTyper supply the same-case real 34-file closure with source content pins; verify it against `949a`, then run the unchanged full gate. A further demonstrated gap remains reportable. Source PR, renderer integration and both-brand product acceptance remain pending. No source commit or new review case is created by this checkpoint.

**Continuation:** install, links and gate have completed. No automatic retry or native wake is registered. This fresh checkout is retained pending filing/readiness and must be retired after evidence filing under the operator rule. The durable resume condition is actual input binding, not a timer.

- [f5-949a-media-input-comparison.json](../../../evidence/dt-comic-slides/enguk-f5-qualification-2026-10-26/f5-949a-media-input-comparison.json) — 621 bytes; SHA256 `27ed7ed5a728bda5dc18fd3b9839c42ec4991acdc10e8884b10eb5bf5eafe9d4`.
- [f5-949a-media-ready-install.log](../../../evidence/dt-comic-slides/enguk-f5-qualification-2026-10-26/f5-949a-media-ready-install.log) — 3710 bytes; SHA256 `e3240729046585415c5fed68c54e61c83228661ba7db4296b6bc690a11dc660d`.
- [f5-949a-media-link-provision.log](../../../evidence/dt-comic-slides/enguk-f5-qualification-2026-10-26/f5-949a-media-link-provision.log) — 401 bytes; SHA256 `7f2a38aa4c85c26c84deeabec24194045dfe2b54d185214666a91c3edded4d62`.
- [f5-949a-make-verify-media-ready.log](../../../evidence/dt-comic-slides/enguk-f5-qualification-2026-10-26/f5-949a-make-verify-media-ready.log) — 2261 bytes; SHA256 `ae271fed5b73a644c7249df94338126493e3f4937b8b573bd381703714aa9abf`.
- [f5-949a-required-sfx-inputs.json](../../../evidence/dt-comic-slides/enguk-f5-qualification-2026-10-26/f5-949a-required-sfx-inputs.json) — 6258 bytes; SHA256 `4f5975d81fe571c5ce2c9ab5c42322451f508342f1a5be82650c59ce1369e17a`.
