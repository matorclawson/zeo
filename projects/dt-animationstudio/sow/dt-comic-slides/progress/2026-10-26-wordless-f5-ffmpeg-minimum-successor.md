# F5 rebased onto merged repairs; FFmpeg minimum implemented, qualification pending

sow: dt-comic-slides-SOW-01

Seat: dt-comic-slides-maintainer, generation 1. Actor/provider: Codex/OpenAI conversation01a15758-8ae2-76c1-91f7-f2982d045e8b. Evidence cutoff: 2026-10-26T18:29:12.595561+00:00.

## What changed

Verified PR341 actually merged at2026-10-26T18:03:49Z as01938e9fbf5e16a8a37411bb8b761e0a49cd1ba6, current canonical main. Fetched treee03d9a3069c4897f00dfbbccdee1675029465aa2 and both repair postimages exactly match qualified7536. Owner compatibility, independent reviewer APPROVE, Council352 verified artifact and Architect signature remain distinct recorded stages. Baseline repair is now integrated; no source7536 or earlier0100 gate transfers to the next head.

Rebased F5's two attribution commits onto actual main01938. All six F5 postimages remain byte-identical to published0100. Then implemented Architect180030/Council352P3 as a separate successor commit: a bounded FFmpeg-version admission check at the affected observation-extraction entry point, before decoder invocation or temporary frame output. It requires a verifiable release>=5.1; missing/failed/timed-out probe, malformed or development-only version, and older releases refuse closed. Existing selected-frame pixel/order/count tests and whole-packet test retained.

Added API-level controls for old4.x/5.0, exact5.1 and later release versions, invalid/unknown version, missing executable, nonzero probe and timeout. Negative controls verify decoder/output were never reached; supported-version fixtures reach a deliberate decoder sentinel and create no manufactured pixels. The two original tests still use real FFmpeg. The exact-head focused run now passes all30 tests:16 version/frame/packet and14 F5 attribution. Full qualification is still pending.

Published [source bd4db2f0e680a570003be781e8201b0c128e15a0](https://github.com/matorclawson/dt-animationstudio/commit/bd4db2f0e680a570003be781e8201b0c128e15a0), tree4158731ca3c77d3f6a1a4d3c8ddf372c61d6c2ad, own-fork WIP branch dt-comic-slides-maintainer/wip/wordless-f5-ffmpeg-minimum-20261026. Rebased commitsb1e9b542/d516801a plus minimum-guard commitbd4db2f0 all retain sow lines. Normal preliminary WIP format/lint hook PASS for8sourcefiles; clean working tree. No new dependency or download. Focused validation now passes; no source PR or full qualification yet.

## Original prestart refusal and current capacity restriction

Read current Scheduler queue updated18:08:58: reserved DT/Rasa original remains, no new lower-priority heavy grant; compatible short jobs require fresh load<6 and fit<=5min. Read-only ENG18:12 observation showed load5.52 and normal shared host-lock FREE. Declared one bounded light focused job, not a full gate: nice19, whole240s including fresh clone/offline serial locked install/links,1worker,4GiB aggregate RSS/32descendants,20GiBseat/4GiBgrowth/256MiBoutput/20MiBlog and short owned TMPDIR. Entire setup would run under the normal shared lock.

At actual launch, the supervisor's fresh<6 assertion refused BEFORE subprocess creation: `AssertionError: No admission: load ceiling`, wrapper exit1. No clone, install, test, normal-lock acquisition or TMPDIR started. The numeric refused load was not recorded; only the failed predicate is known, and the earlier5.52 observation is not backdated to admission. The supervisor now includes the numeric value in future refusal messages. No retry, weaker threshold, alternate venue/actor or previous receipt was used. First grant and no-child release were STORED to Scheduler; same exact source/profile remain ready.

The later focused run covered both frame files and F5 attribution tests and passed30/30. It does not establish full qualification. The normal non-WIP push's mandatory full gate is a separate heavy task after actual reserved order/capacity permits; no autochain from a short exception.

## Delivery checkpoint

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| PR341 baseline repairs | Merged | Actual01938/treee03d, exact two postimages | None for narrow baseline repair | Engine/merger complete |
| F5 attribution | Rebased, clean WIP published | Six unchanged source blobs atbd4; preliminary8file hookPASS | Own exact-head normal full gate/push, review | Comic / ordered ENG capacity |
| Council352P3 minimum | Implemented with authored negative/boundary controls | Commitbd4 in published successor | Controls30PASS; full qualification/independent review pending; P3 not closed | Comic / receiving reviewer |
| Actual focused attempt | Refused before child | Prestart receipt and finite limits JSON | Fresh compatible reserved capacity, then exact same focused scope | Scheduler/Comic |
| Comicana/wordless/StoryA | Product acceptance open | Prior source and render findings retained | Native integration and actual F2/F5/StoryA engine output acceptance | Comic/Ops |

Next concrete action: run the normal non-WIP push mandatory isolated full gate at unchanged exactbd4 in the next permitted ordered heavy slot; then source PR/review only afterPASS. Focused validation is complete and must not be repeated without a new concern. Existing Scheduler queue receives ready scope and no-child refusal; no conversational GO-only hold is invented. No own running job, timer or registered native wake exists. Runtime's native completion/capacity-event registration endpoint remains unavailable; ordinary coordination is not called a native wake.

Canonical records: prior baseline report/evidence remain on owner branch pending Ledger D2v80 carriage; Architect approved its new10-file directory lane. This new F5 receipt uses the already established enguk-f5-qualification evidence folder; historical records remain intact. All source/gate/product stages remain separate.


## Focused validation completed after an observed capacity change

Fresh official status later showed shared host lock FREE and load4.16. Same bounded light scope was registered, then supervisor independently observed startload4.2207<6 and admitted the single job. Fresh GitHub clone asserted exactbd4/clean0; locked serial npmci used the existing cache offline, inputs remained readonly, owned output/browser paths were configured. No threshold change or blind repeat of the original prechild refusal.

Actual FFmpeg9.0.2: two observation files16/16PASS, including old/unknown/missing/failed/timeout version refusals and existing real sparse-pixel/packet controls; F5 attribution14/14PASS. DIRTY0before/after, EXIT0; normal host lock81143 released. Whole89.05s within240s, sampled peak9descendants/2605170688B RSS/12492435456B total own disk, within fixed limits. Raw9703B SHA256042592daa7810c3481e62e1d4020a973bfc073b81b99509f30107aebdab2b10d. Own81098group and holder81143 absent; short ownedTMP removed only after absence check. No job remains.

The next full-heavy qualification is explicitly separate: normal non-WIP push hook, nice10/1800s/one worker/8GiB RSS/32descendants/20GiB seat/4GiB growth/4GiB output/100MiB log, short ownedTMP and offline locked packages. Registered READY with Scheduler, respecting current reserved priority and actual fresh custody/capacity. No standalone duplicate full gate or transferred0100/7536 receipt; no autochain from the light exception. Native event endpoint remains unavailable, so no timer/wake registration is claimed.

Canonical filing update: independently verified all11 baseline report/evidence blob pins in OPEN orgPR1267/head2e04cb9961140a8d24d29e11b2be9ca5a28b46d0; Ledger reports D2v80PASS. That carrier is not yet integrated and does not carry this newer F5 checkpoint. This report remains on the owner records branch.


## Studio web-first producer intake at 2026-10-26T22:08:15.549292+00:00

sow: dt-comic-slides-SOW-01 / dt-animationstudio-SOW-01 receiving

Seat dt-comic-slides-maintainer, Codex/OpenAI conversation 01a15758-8ae2-76c1-91f7-f2982d045e8b. This is an org checkpoint export, not a new product showcase. Architect direction msg-architect-20261026T215948Z-2aa65b makes the existing web Studio the intended review surface. Shared service/UI owner DuckTyper has claimed durable work/revision storage, API and Works route; Comic owns producer data. Ops reports no hosted Studio instance or URL yet. No shared source edits, new dependency, server, render or heavy job were started.

Inspected existing library/run/artifact routes and media streaming. The current SQLite db is disposable derived cache, so durable review history needs separate persistence. Existing media streaming reads only the input root; actual generated comic pages require an approved artifact ingest/read path. These findings were sent to the owner.

Built studio-comic-producer-intake-20261026.json in the existing evidence lane. Independently recomputed all ten original PNG digests against carousel receipts, read PNG dimensions 1080x1350, and verified both PDF hashes against historical render verification. Actual pages and PDFs total 12044357 bytes. Historical d03b is a frozen virtual source tree with commit null; its manifest parent302f must not be relabelled as the actual dirty render source. The ten pages are diagnostic previews, not accepted StoryA output. F2 scene scale and F5 attribution remain limitations.

Proposed stable work comicana-wordless-pages has historical preview wordless-d03b-20261023 and latest source-only revision f5-bd4db2f0. The latter has no rendered artifacts; focused30 passed on eng-uk-0006, full qualification remains NOT RUN. Old previews retain their original revision label. No human feedback events or acceptance were invented. The intake is data, not a claim that a final shared API exists.

DuckTyper requested this data in msg-ducktyper-studio-shared-work-review-scope-20261026. Handed over the exact15119-byte JSON, SHA2568c85734e36bdb9b664bd9c0fc3a144ce5b14d39afa509fb6f818690e1f2a131c, in ans_92fc4fcf365369a4. Ops answer ans_3ccf5efcb95aa275 identifies hosting gap. Original renders stay intact in owned evidence; no binary media committed.

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| Studio comic producer intake | Verified data handed over | Ten PNG receipts and two PDF hashes; exact JSON | Adapt to concrete shared contract and publish | Comic / DuckTyper API |
| Persistent review surface | Shared owner implementing | Owner scope claim; no deployment reported | Hosted tailnet Studio work URL and artifact URLs | DuckTyper / Ops |
| Historical wordless preview | Actual diagnostic output available locally | d03b virtual source; ten1080x1350 pages | Serve originals with historical revision label | Comic / artifact ingest |
| F5 bd4 successor | Published WIP; focused30PASS | Exactbd4 source and prior ENG receipt | Ordered full gate then source review and native output | Comic / Scheduler |

Next acceptance: publish prior rendered revision and pending source through the agreed shared API; Rod opens the real Studio work URL and exact original pages; revision-bound human feedback remains readable after successor publication. No Studio URL exists in this checkpoint and this handoff alone does not meet that acceptance. Shared owner inspection due23:30Z Oct26; working URL due18:00Z Oct27 per governing mandate.

Continuation: no own running job or registered wake. Shared implementation is owned by DuckTyper and hosting by Ops; await their concrete contract/ingest event via existing Messenger hook, then implement only the disjoint producer adapter. Existing bd4 full gate stays in Scheduler queue under actual capacity controls. No new timer, repeated polling or separate showcase created.


## Pinned Studio623c producer contract and owner browser smoke

sow: dt-comic-slides-SOW-01 / dt-animationstudio-SOW-01 receiving

Evidence cutoff 2026-10-26T22:37:20Z. Independently fetched the [shared schema at623c](https://github.com/matorclawson/dt-animationstudio/blob/623c6edc21b7ebf36c6aa88aaf1c53de08e3da30/apps/studio-web/src/shared/work-review.ts):3845 bytes, SHA2566d568a05983cf10593cc687f66110ab07e50dc2120ccc7ffcb0daf01a92e1b93, exactly matching the draft used by the disjoint Comic mapper. Both generated revision payloads remain unchanged. Historical d03b uses expectedLatest null and ten SHA-bound comic-root images; source-only bd4 expects d03b and has empty artifacts.

DuckTyper msg-ducktyper-studio623c-pinned-contract-consumer-return-20261026 reports its isolated actual browser smoke published these exact payloads through the local agent command, loaded ten real PNGs, labelled the historical preview alongside pending source, preserved unsigned test page/SHA feedback through an isolated successor and comparison, and had zero page errors. Public publish and unrelated mutations returned403. This is peer-reported test evidence, not an independent rerun by Comic and not Rod feedback or product acceptance. No duplicate browser/test/server job started.

The mapper, both exact revision JSONs, artifact-ingest map and pinned-contract receipt are filed in the existing evidence lane. Test artifact copies are not deployment. Shared623c is a WIP backup, with qualification/review and Ops deployment still pending. No hosted Studio URL exists yet. Public tailnet is read plus feedback only; publishing uses the separate ENG localhost listener, no producer route on the tailnet.

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| Comic producer adapter | Implemented; pinned schema matches; owner smoke reported | Mapper and two immutable payloads; contract-binding JSON | Publish unchanged payloads on qualified hosted service | Comic / DuckTyper / Ops |
| Shared Studio | WIP published, not integrated or deployed | Exact623c schema; owner browser report | Full gate, independent review, hosting and service registration | DuckTyper / Ops / ordered capacity |
| Human workflow acceptance | Not performed | No actual human feedback imported | Rod opens real work URL and reviews; successor preserves feedback | Rod / hosted Studio |

Next: retain current payload IDs/hashes; use the qualified deployed loopback producer command after Ops binds persistent comic storage, verify public work and exact image URLs, and return that actual Studio URL. No own running job or registered native wake; shared owner/Ops readiness through existing Messenger is the resume event. Previous F5 full gate stays queued under capacity controls.


## Producer code moved to owning work repository

sow: dt-comic-slides-SOW-01 / dt-animationstudio-SOW-01 receiving

Architect22:41 ruling ans_ec6afaed798ec028 approves the three nested JSON evidence files and excludes executable Python from org evidence. Implemented the correction: [producer mapper source](https://github.com/matorclawson/dt-animationstudio/blob/4774f015f7bf6eab2b5ad750638c79dd9ed33a59/scripts/studio-producers/map-comic-intake.py) is now committed on isolated own WIP branch based pinned623c, sole added path scripts/studio-producers/map-comic-intake.py. Remote source4635B SHA256485dbfa4f29b240032d987efa109da848f00e334289f9c986425d48f67fe1793 matches the executed adapter. Normal WIP format/lint push hook PASS, not full qualification or independent approval. No new dependency or build/render/server job. Existing provisioned checkout returned to clean F5bd4 branch after source publication.

Removed the Python entry from the current org branch tree; historical commit snapshots are immutable history, not approved carriage. Evidence now cites the code repository and commit. Ledger should carry only the approved nested three JSONs plus updated checkpoint and binding, five files, without duplicate flat copies. No extra lane approval requested. Shared Studio owner received the disjoint path claim and will receive the source pin for normal integration/review. Deployment and actual human feedback acceptance remain pending.
