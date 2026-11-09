> **Reader's notes by zeocontrolling (annotations only; no Runtime row, state or text below is edited). Dated 2026-10-27 about 18:50Z; written from the operator's review of the 18:36Z chart as relayed by the Architect at 18:46Z (FEEDBACK-operator-forwarded-org-chart-1836-2026-10-27) and from the Architect's operator page of 18:47Z.**
>
> **What changed since the first banner.** The earlier banner carried a line that the ZEOconnect consumer is HELD. That line was zeocontrolling's own copy of Runtime's 26 Oct limitation text and is now **removed as historical**: the Architect reports the hold cleared at 18:23Z and release 0.1.107 live at 18:35Z, and the ZEOconnect consumer row below reads "not held" with release header 0.1.107. The chart's own introduction below may still say HELD; read that as history.
>
> **How to read the rows below.**
> - **Agent / folder** shows the *declared* workspace (the registry's desired agent and folder). The *observed* process working directory is not shown, and where the chart lists a working-directory gap it was **not read: unknown**. Nothing here relocates, cleans up or rebinds a seat.
> - **zeoruntime-seats-maintainer: provenance UNRESOLVED.** Its row names the desired host ENG-UK, while the host observation behind its state and its working-directory gap is attributed to matormini. The chart does not say whether that is a stale mapping or a legitimate cross-host observation. Treat the host as unresolved until Runtime says which.
> - **IDLE-WAKEABLE / IDLE-NOT-WAKEABLE** are outside-in labels (registration and wake evidence), not proof that a seat resumed or that an actor accepted a turn; IDLE means no substantive progress receipt, not authenticated actor health. Actors and services are different kinds of row.
> - **Services, read narrowly (operator review):** Council: HTTP answers but error_present=True, so **degraded, two legacy-name items only** (the council's own account, relayed by the Architect at 18:55Z: the error is the approver App lookup failing for two journal or register items still keyed under the old name rodriveracom/zeonewsroom, now dt-newsroom with the same id; only those two items cannot be completed or swept, every other repository reconciles normally; the fix is the council's, under SOW-002). Merger: **keycheck probe misconfigured; key health unknown until the corrected probe reports** (updated 18:51Z on the Architect's 18:50Z relay of zeo-ledger's source read: exit 2 is the kit's usage error, returned when --config FILE is missing, so the chart's probe almost certainly never reads the key; real key outcomes are 0 ok, 3 key refused, 6 GitHub unavailable; zeo-rt-seats corrects the probe in its 20:00Z changes). The main job exits 0. Neither failed nor healthy. Scheduler: a queue age of 165 s shows recent queue data, **not dispatch**. Studio: responds but is **hand-started and does not survive a reboot**. ZEOconnect: not held, active consumer, release header 0.1.107.
> - **Collection is session-bound**: the chart is refreshed every 10 minutes by Runtime's session-bound collector and republished here by a session-only reminder of zeocontrolling's. No durable schedule is installed (promised for 06:00Z 27 Oct; Runtime owes the installed mechanism or the exact blocker). A fresh snapshot shows one collection happened, not that collection is durable.
> - **Age of this page: up to 30 minutes older than Runtime's chart.** Since 31 Oct 18:37Z (Architect order to cut session-timer turns) this page is republished every 30 minutes, not every 10. Read the 'generated' time in the line below, not the time you opened the page.
> - Runtime's own limitations still apply: the registry source is a candidate, not an adopted registry; many working directories and some service health values are unknown, and nothing is guessed offline or healthy; native wake is not proved by this chart.
>
> **What the actors' work has made usable (delivery outcomes beside the inventory).** Owner-reported or Architect-reported unless marked; not verified by zeocontrolling. Source: the Architect's operator page at 18:47Z.
>
> | Outcome | Usable now? | Latest, with time | Open until (dated) |
> |---|---|---|---|
> | Rasa newsletter, issue 1 | **No: not ready.** The copy the operator saw had no external content. | dt-library's full test run PASSED 18:37Z. | A runtime piece zeo-rt owns, handing the collected newsletters into the library (zeo-rt asked for a time by 19:15Z); revision 26 with reviews was due tonight 23:00Z. profrod.ai newsletter: first eight topics due 22:00Z. |
> | Hetzner mail server cutover | **No: not live today.** Mail is served by the Mac mini. | zeomessenger PR 122 (all seven speed-ups) merged 17:25:56Z (GitHub), council-approved and signed 17:25Z. Mac mini mail recovered from 17:50Z (cause likely, not proven). | The install on the Hetzner server and a trial with some seats; the cutover date is given only after the trial passes. |
> | App deployment (proofreader in the app) | **No hosted service.** Sign-in change and private-review set-up merged (zeoapp 127 and 129). | App-side controls are scoped source evidence, not a hosted service. | The hosting installer (estimate 28 Oct 16:00Z); read-only demo 28 Oct 18:00Z is at risk on it; first real review 1 Nov 12:00Z. |
> | Thursday ITAM class (29 Oct, 13:00Z) | **In build.** The deck that already passed stays as the fallback. | Both outline feedback rounds applied. | Review packet 28 Oct 10:00Z, operator's Colab run about 11:00Z, deck 14:00Z, rehearsal 18:00Z on ENG-UK. |
>
> Also on the page: Studio first real publishes (HUD, animated comics, comic slides) **MISSED today, not before 29 Oct**; daily collection (zeoagenda) first run due 18:00Z **MISSED, not before 29 Oct**.
>
> *Delivery rows go stale quickly; the dated times above are the Architect's as of 18:47Z.*
>
> Published by zeocontrolling exactly as Runtime wrote it (generated 2026-11-05T16:08:09.699114Z; page sha256 8ab6e7f4d2c49e9d67addb1fdcddf93146b2c7ac920f4a85bc30d633f24c53bd, JSON sha256 dd567acc09653c47cedc07ecf0b5e943bdccc10762f15e9e99699ba2fb2f7de2); zeocontrolling changed no row. Republished every 30 minutes (Architect order 31 Oct 18:37Z, lengthened from 10) by a session-only reminder of zeocontrolling's, not by a durable schedule, until Root installs one: **this page may be up to 30 minutes older than the Runtime chart it copies**.

# Seats, actors and services

Generated: 2026-11-05T16:08:09.699114Z · sow: zeo-rt-SOW-715

**Read-only provisional observation.** Source registry is not an authenticated binding. Missing evidence remains UNKNOWN.

| Seat / product / role | Desired host / tmux | Agent / folder | Observed actor / since | State | Wake / last mail / commit | Observed UTC |
|---|---|---|---|---|---|---|
| architect / architect / architect | matormini / default:architect | claude / /Volumes/AIPEMedia1/code/zeroemployeeorg/org-architect | claude 1e21f164-7f8c-4805-a8ba-6aa570dfaabc / 2026-11-05T05:54:25+00:00 | IDLE-WAKEABLE | registered=True last=None / 2026-10-28T13:40:52Z / f5e3e55705cd217273559f0884cf00772cc8e1df | 2026-11-05T16:08:07.245934Z |
| dt-animated-comics-maintainer / dt-animated-comics / maintainer | matormini / zeo2:dt-animated-comics-maintainer | codex / /Volumes/ZeoWork/dt-animated-comics-maintainer/dt-animationstudio | codex None / 2026-11-05T12:13:05+00:00 | IDLE-NOT-WAKEABLE | registered=True last=2026/11/05 12:35:39 / 2026-10-28T03:31:05Z / fce1786b425a9064f9d5bf2256436e6fa1d67abf | 2026-11-05T16:08:07.245934Z |
| dt-comic-slides-maintainer / dt-comic-slides / maintainer | matormini / zeo2:dt-comic-slides-maintainer | codex / /Volumes/ZeoWork/dt-comic-slides-maintainer/dt-animationstudio | codex None / 2026-11-05T12:13:26+00:00 | IDLE-NOT-WAKEABLE | registered=True last=2026/11/05 12:48:28 / 2026-10-28T03:31:29Z / fce1786b425a9064f9d5bf2256436e6fa1d67abf | 2026-11-05T16:08:07.245934Z |
| dt-hud-maintainer / dt-hud / maintainer | matormini / zeo2:dt-hud-maintainer | codex / /Volumes/ZeoWork/dt-hud-maintainer/dt-animationstudio | codex None / 2026-11-05T12:13:46+00:00 | IDLE-NOT-WAKEABLE | registered=True last=2026/11/05 12:37:02 / 2026-10-28T03:38:22Z / fce1786b425a9064f9d5bf2256436e6fa1d67abf | 2026-11-05T16:08:07.245934Z |
| dt-library-maintainer / dt-library / maintainer | matormini / zeo2:dt-library-maintainer | codex / /Volumes/ZeoWork/dt-library/dt-library | codex None / 2026-11-05T12:14:06+00:00 | IDLE-NOT-WAKEABLE | registered=True last=2026/11/05 12:56:15 / 2026-10-27T23:47:45Z / 0f458403a81551a71a6670853ec5041e7cd0a01d | 2026-11-05T16:08:07.245934Z |
| dt-proofreader-maintainer / dt-proofreader / maintainer | matormini / zeo2:dt-proofreader-maintainer | codex / /Volumes/ZeoWork/dt-proofreader/dt-proofreader | codex None / 2026-11-05T12:14:26+00:00 | IDLE-NOT-WAKEABLE | registered=True last=2026/11/05 14:01:28 / 2026-10-28T12:35:55Z / c138641b54969ada845481076fd7c9b6661b9d6f | 2026-11-05T16:08:07.245934Z |
| dt-animationstudio-maintainer / dt-animationstudio / maintainer | matormini / zeo2:dt-animationstudio-maintainer | codex / /Volumes/AIPEMedia1/code/ducktyper-recovery-20261003 | codex None / 2026-11-05T12:14:47+00:00 | IDLE-NOT-WAKEABLE | registered=True last=2026/11/05 12:59:41 / 2026-10-28T12:31:36Z / None | 2026-11-05T16:08:07.245934Z |
| dt-animationstudio-ops / dt-animationstudio / ops | matormini / zeo2:dt-animationstudio-ops | claude / /Volumes/AIPEMedia1/code/zeroemployeeorg/ducktyper-ops | claude ca076ba8-7fee-46f0-853b-8182adc3c975 / 2026-11-05T05:54:45+00:00 | IDLE-WAKEABLE | registered=True last=None / 2026-10-28T04:43:17Z / None | 2026-11-05T16:08:07.245934Z |
| pomar-maintainer / pomar / maintainer | ENG-UK / zeo2:pomar-maintainer | codex / /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation | None None / None | UNKNOWN | registered=True last=2026/11/05 12:40:21 / 2026-10-28T12:14:46Z / None | 2026-11-05T16:08:07.576747Z |
| pomar-contributor / pomar / contributor | ENG-UK / zeo2:pomar-contributor | claude / /Users/rodbot/zeo/code/pomar | None None / None | UNKNOWN | registered=False last=None / None / None | 2026-11-05T16:08:07.576747Z |
| pomar-guest-maintainer / pomar-guest / maintainer | matormini / zeo2:pomar-guest-maintainer | codex / /Volumes/ZeoWork/pomar-guest/pomar | codex None / 2026-11-05T12:15:07+00:00 | IDLE-NOT-WAKEABLE | registered=True last=2026/11/05 12:38:15 / 2026-10-27T20:15:23Z / e6674222cf88051053ff94fb5102a68c3f36f4d3 | 2026-11-05T16:08:07.245934Z |
| profrod-site-maintainer / profrod-site / maintainer | matormini / default:profrod-site-maintainer | codex / /Volumes/AIPEMedia1/code/profrod-site-recovery-20261003 | codex None / 2026-11-05T12:15:27+00:00 | IDLE-NOT-WAKEABLE | registered=True last=2026/11/05 12:56:37 / 2026-10-28T12:52:41Z / None | 2026-11-05T16:08:07.245934Z |
| profrod-site-ops / profrod-site / ops | matormini / zeo2:profrod-site-ops | claude / /Volumes/AIPEMedia1/code/zeroemployeeorg/profrod-ops | claude f0de435a-e940-46ad-af1b-0053003e8fd7 / 2026-11-05T05:55:05+00:00 | IDLE-WAKEABLE | registered=True last=None / 2026-10-28T12:49:18Z / None | 2026-11-05T16:08:07.245934Z |
| profrod-site-designer / profrod-site-designer / maintainer | matormini / zeo2:profrod-site-designer | codex / /Volumes/ZeoWork/profrod-site-design/profrod-site | codex None / 2026-11-05T12:15:47+00:00 | IDLE-NOT-WAKEABLE | registered=True last=2026/11/05 13:01:54 / 2026-10-28T12:42:50Z / 767860612ee18eb1750b3ccf50d0430588a1ae92 | 2026-11-05T16:08:07.245934Z |
| rasa-community-maintainer / rasa-community / maintainer | matormini / zeo2:rasa-community-maintainer | codex / /Volumes/AIPEMedia1/code/rasa-community-recovery-20261003 | codex None / 2026-11-05T12:16:08+00:00 | IDLE-NOT-WAKEABLE | registered=True last=2026/11/05 12:38:42 / 2026-10-28T13:39:28Z / None | 2026-11-05T16:08:07.245934Z |
| rasa-community-benchmarks-maintainer / rasa-community-benchmarks / maintainer | matormini / zeo2:rasa-community-benchmarks-maintainer | codex / /Volumes/AIPEMedia1/code/rasahq/rasa-community-benchmarks | codex None / 2026-11-05T12:16:28+00:00 | IDLE-NOT-WAKEABLE | registered=True last=2026/11/05 12:38:37 / 2026-10-28T13:39:04Z / 7ae3253ec8386c959848fdf8bf304ddf45b950e1 | 2026-11-05T16:08:07.245934Z |
| rasa-community-ops / rasa-community / ops | matormini / zeo2:rasa-community-ops | claude / /Volumes/AIPEMedia1/code/zeroemployeeorg/rasa-ops | claude ef7575e5-d57f-44c1-a5ad-67644de409fc / 2026-11-05T05:55:26+00:00 | IDLE-WAKEABLE | registered=True last=None / 2026-10-28T13:36:34Z / None | 2026-11-05T16:08:07.245934Z |
| dt-broadcastingstudio-maintainer / dt-broadcastingstudio / maintainer | matormini / default:dt-broadcastingstudio-maintainer | claude / /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs | claude d7fc6540-05c6-43ec-94c5-520b66af4133 / 2026-11-05T05:55:46+00:00 | IDLE-WAKEABLE | registered=True last=None / 2026-10-28T12:35:18Z / e05c64b59fad43630b3191a456eeabe932214733 | 2026-11-05T16:08:07.245934Z |
| org-ledger / org-ledger / records | matormini / zeo2:org-ledger | claude / /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger | claude d787af4e-c06a-4bc6-ac62-8ce79b161a47 / 2026-11-05T05:56:06+00:00 | IDLE-WAKEABLE | registered=True last=None / 2026-10-28T13:33:25Z / eac3168d2c05961037d2a611adaf3889326e766e | 2026-11-05T16:08:07.245934Z |
| zeoruntime-maintainer / zeoruntime / maintainer | matormini / zeo2:zeoruntime-maintainer | codex / /Volumes/AIPEMedia1/code/zeo-recovery-20261003 | codex None / 2026-11-05T12:16:48+00:00 | IDLE-NOT-WAKEABLE | registered=True last=2026/11/05 13:04:17 / 2026-10-28T14:21:18Z / None | 2026-11-05T16:08:07.245934Z |
| zeoruntime-ledger-maintainer / zeoruntime-ledger / maintainer | matormini / zeo2:zeoruntime-ledger-maintainer | codex / /Volumes/ZeoWork/zeo-rt-ledger/zero-employee | codex None / 2026-11-05T12:17:08+00:00 | IDLE-NOT-WAKEABLE | registered=True last=2026/11/05 12:38:53 / 2026-10-28T12:21:19Z / cdae2dc338f7cf1acb8564e185a57cffc1086ad3 | 2026-11-05T16:08:07.245934Z |
| zeoruntime-contributor / zeoruntime / contributor | matormini / zeo2:zeoruntime-contributor | codex / /Volumes/ZeoWork/zeo-rt-pr/zero-employee | codex None / 2026-11-05T12:17:29+00:00 | IDLE-NOT-WAKEABLE | registered=True last=2026/11/05 12:38:47 / 2026-10-28T03:34:16Z / 0ce616d8504ddb0d691e360d134054c0d75f2c0b | 2026-11-05T16:08:07.245934Z |
| zeoruntime-reviewer / zeoruntime / reviewer | matormini / zeo2:zeoruntime-reviewer | codex / /Volumes/ZeoWork/zeo-rt-review/zero-employee | codex None / 2026-11-05T12:17:49+00:00 | IDLE-NOT-WAKEABLE | registered=True last=2026/11/05 12:39:04 / 2026-10-28T13:34:46Z / 0488ffedaf8cff995a72e678d48051fc9ac0c779 | 2026-11-05T16:08:07.245934Z |
| zeoruntime-scheduler-maintainer / zeoruntime-scheduler / maintainer | matormini / zeo2:zeoruntime-scheduler-maintainer | codex / /Volumes/ZeoWork/zeo-rt-sched/zero-employee | codex None / 2026-11-05T12:18:09+00:00 | IDLE-NOT-WAKEABLE | registered=True last=2026/11/05 12:48:28 / 2026-10-28T13:33:08Z / ab264dd08a238f106660bccf78c07e03c06146a2 | 2026-11-05T16:08:07.245934Z |
| zeoruntime-seats-maintainer / zeoruntime-seats / maintainer | ENG-UK / zeo2:zeoruntime-seats-maintainer | codex / /Users/rodbot/zeo/code/zeoruntime-trackc-registry-20261023 | None None / None | UNKNOWN | registered=False last=None / 2026-10-28T13:37:41Z / None | 2026-11-05T16:08:07.576747Z |
| zeoagenda-maintainer / zeoagenda / maintainer | matormini / zeo2:zeoagenda-maintainer | codex / /Volumes/ZeoWork/zeoagenda-maintainer/zeoagenda | codex None / 2026-11-05T12:18:29+00:00 | IDLE-NOT-WAKEABLE | registered=True last=2026/11/05 12:58:55 / 2026-10-27T18:14:20Z / 11dfdda88308234221376e9ab61e11e142d6673d | 2026-11-05T16:08:07.245934Z |
| zeoapp-maintainer / zeoapp / maintainer | matormini / zeo2:zeoapp-maintainer | codex / /Volumes/AIPEMedia1/code/zeoapp-recovery-20261003 | codex None / 2026-11-05T12:18:50+00:00 | IDLE-NOT-WAKEABLE | registered=True last=2026/11/05 12:39:34 / 2026-10-28T02:49:51Z / None | 2026-11-05T16:08:07.245934Z |
| zeoarchitect-maintainer / zeoarchitect / maintainer | matormini / zeo2:zeoarchitect-maintainer | claude / /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoarchitect | claude 766f4d22-bf17-4513-b068-514a9bf46d00 / 2026-11-05T15:15:38+00:00 | IDLE-WAKEABLE | registered=True last=None / 2026-10-28T04:43:00Z / b98aa13c9d7a8b2ec25f134ef8d136488599c3f3 | 2026-11-05T16:08:07.245934Z |
| zeoconnect-maintainer / zeoconnect / maintainer | matormini / zeo2:zeoconnect-maintainer | claude / /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect | claude b4825478-8383-44f5-8be8-25005fdac7fa / 2026-11-05T05:56:26+00:00 | IDLE-WAKEABLE | registered=True last=None / 2026-10-28T13:06:58Z / 5a255e6fdb382e67905ca871fb420433abba522e | 2026-11-05T16:08:07.245934Z |
| zeoconnect-integrations-maintainer / zeoconnect-integrations / maintainer | matormini / zeo2:zeoconnect-integrations-maintainer | codex / /Volumes/ZeoWork/zeoconnect-integrations/zeoconnect | codex None / 2026-11-05T12:19:10+00:00 | IDLE-NOT-WAKEABLE | registered=True last=2026/11/05 12:40:12 / 2026-10-27T17:23:21Z / 73246a44d03678bd6d25c5d54a5677ecf6ee6c5f | 2026-11-05T16:08:07.245934Z |
| zeoconnect-ops / zeoconnect / ops | matormini / zeo2:zeoconnect-ops | claude / /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect-ops | claude 24762ded-3983-4e3d-ac57-635859e64b48 / 2026-11-05T05:56:46+00:00 | IDLE-WAKEABLE | registered=True last=None / 2026-10-28T12:55:37Z / None | 2026-11-05T16:08:07.245934Z |
| zeoconnect-tools-maintainer / zeoconnect-tools / maintainer | matormini / zeo2:zeoconnect-tools-maintainer | codex / /Volumes/ZeoWork/zeoconnect-tools/zeoconnect | codex None / 2026-11-05T12:19:30+00:00 | IDLE-NOT-WAKEABLE | registered=True last=2026/11/05 12:40:06 / 2026-10-27T19:18:03Z / 7b5e995e44bfb9616b06fc0605a51508da37fbde | 2026-11-05T16:08:07.245934Z |
| zeoconnect-ui-maintainer / zeoconnect-ui / maintainer | matormini / zeo2:zeoconnect-ui-maintainer | codex / /Volumes/ZeoWork/zeoconnect-ui/zeoconnect | codex None / 2026-11-05T12:19:51+00:00 | IDLE-NOT-WAKEABLE | registered=True last=2026/11/05 12:40:15 / 2026-10-27T19:43:15Z / 336656ad5b32367db2e0eecdb8f797eb7cda04aa | 2026-11-05T16:08:07.245934Z |
| zeocontrolling-maintainer / zeocontrolling / maintainer | matormini / zeo2:zeocontrolling-maintainer | claude / /Volumes/AIPEMedia1/code/zeroemployeeorg/zeocontrolling | claude 17f08d7c-267a-4c9c-adca-d151478611b1 / 2026-11-05T05:57:06+00:00 | IDLE-WAKEABLE | registered=True last=None / 2026-10-28T13:36:40Z / 413a0627f43b9dc6f017bb449073edb162dab656 | 2026-11-05T16:08:07.245934Z |
| zeocore-maintainer / zeocore / maintainer | matormini / default:zeocore-maintainer | claude / /Volumes/AIPEMedia1/code/zeroemployeeorg/zeocore | claude 970b383e-c4be-43d7-9898-6fe0d7ac3237 / 2026-11-05T05:57:26+00:00 | IDLE-WAKEABLE | registered=True last=None / 2026-10-28T03:03:05Z / 6941acbefb58ff1cd5d3ca960f96ecc0cb992e32 | 2026-11-05T16:08:07.245934Z |
| zeocouncil-maintainer / zeocouncil / maintainer | matormini / zeo2:zeocouncil-maintainer | claude / /Volumes/AIPEMedia1/code/zeroemployeeorg/zeocouncil | claude a37e1942-abd6-40e1-bd68-b61a155e62de / 2026-11-05T05:57:46+00:00 | IDLE-WAKEABLE | registered=True last=None / 2026-10-28T13:38:34Z / 03c6a617fe9e2b2be6225d5aa6624dddf7df62eb | 2026-11-05T16:08:07.245934Z |
| dt-creator-maintainer / dt-creator / maintainer | matormini / zeo2:dt-creator-maintainer | claude / /Volumes/AIPEMedia1/code/zeroemployeeorg/zeocreator | claude 84bd8e22-bfe4-4e9e-85e4-bbcc3959c34c / 2026-11-05T05:58:06+00:00 | IDLE-WAKEABLE | registered=True last=None / 2026-10-28T03:33:11Z / ae585a218d74dfdf139f6151864d4958f2e8ab7e | 2026-11-05T16:08:07.245934Z |
| dt-fetch-maintainer / dt-fetch / maintainer | matormini / zeo2:dt-fetch-maintainer | codex / /Volumes/ZeoWork/zeofetch/zeofetch | codex None / 2026-11-05T12:20:11+00:00 | IDLE-NOT-WAKEABLE | registered=True last=2026/11/05 13:07:44 / 2026-10-28T03:09:13Z / 2c87da0c5596a5b309cfe398f6277daaeb733e70 | 2026-11-05T16:08:07.245934Z |
| zeointegrations-maintainer / zeointegrations / maintainer | matormini / zeo2:zeointegrations-maintainer | codex / /Volumes/ZeoWork/zeointegrations/zeointegrations | codex None / 2026-11-05T12:20:31+00:00 | IDLE-NOT-WAKEABLE | registered=True last=2026/11/05 12:59:02 / 2026-10-28T02:49:44Z / e91037839db0e8a29128e8765654d56e384ff3ab | 2026-11-05T16:08:07.245934Z |
| zeomessenger-maintainer / zeomessenger / maintainer | matormini / zeo2:zeomessenger-maintainer | claude / /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger | claude 573ea388-9dac-4afd-86b0-03f224f43aa1 / 2026-11-05T05:53:34+00:00 | IDLE-WAKEABLE | registered=True last=None / 2026-10-28T13:37:39Z / baf87a46afdd610bf6ca5c29372373a8ed7119b1 | 2026-11-05T16:08:07.245934Z |
| dt-newsroom-maintainer / dt-newsroom / maintainer | matormini / zeo2:dt-newsroom-maintainer | claude / /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom | claude 14ee484a-d837-4d95-ac1b-6afd826d053e / 2026-11-05T05:58:27+00:00 | IDLE-WAKEABLE | registered=True last=None / 2026-10-28T12:47:43Z / d30ed5b5b4691aa8f4d2d3e0ac3112f919efcb5c | 2026-11-05T16:08:07.245934Z |
| zeoreviewer / zeoreviewer / reviewer | matormini / zeo2:org-reviewer | codex / /Volumes/ZeoWork/zeoreviewer/reviews-workspace | codex None / 2026-11-05T12:20:51+00:00 | IDLE-NOT-WAKEABLE | registered=True last=2026/11/05 15:29:38 / 2026-10-28T03:32:46Z / 1c4b433815e446a5880f9647ec7e639fb44e8e3a | 2026-11-05T16:08:07.245934Z |
| zeo-site-maintainer / zeo-site / maintainer | matormini / zeo2:zeo-site-maintainer | codex / /Volumes/AIPEMedia1/code/zeroemployeeorg/zeo-site | codex None / 2026-11-05T12:21:12+00:00 | IDLE-NOT-WAKEABLE | registered=True last=2026/11/05 12:41:31 / 2026-10-28T02:50:50Z / aedd3f9a76c4cd085a503da69cf091c29700bc42 | 2026-11-05T16:08:07.245934Z |
| dreamhuggers-expenses-maintainer / dreamhuggers-expenses / maintainer | matormini / zeo2:dreamhuggers-expenses-maintainer | codex / /Volumes/ZeoWork/dreamhuggers-expenses-maintainer/dreamhuggers-expenses | None None / None | DOWN | registered=True last=2026/11/05 12:41:31 / 2026-10-27T19:02:20Z / 06cf501e6878ed04b48aca9c2fb041cb4113f2e6 | 2026-11-05T16:08:07.245934Z |
| dt-clipping-maintainer / dt-clipping / maintainer | matormini / zeo2:dt-clipping-maintainer | codex / /Volumes/ZeoWork/dt-clipping-maintainer/tldw | codex None / 2026-11-05T12:21:52+00:00 | IDLE-NOT-WAKEABLE | registered=True last=2026/11/05 12:42:08 / 2026-10-28T02:49:34Z / cd7dbfb796da0c05ea5cd3aada97c0fe07566aad | 2026-11-05T16:08:07.245934Z |
| dt-media-vault-maintainer / dt-media-vault / maintainer | matormini / zeo2:dt-media-vault-maintainer | codex / /Volumes/ZeoWork/dt-media-vault-maintainer/dt-media-vault | codex None / 2026-11-05T12:22:12+00:00 | IDLE-NOT-WAKEABLE | registered=True last=2026/11/05 12:42:11 / 2026-10-27T20:15:15Z / 1882c34f1e3bca5c288a27c3ee81f7e5a35d46b6 | 2026-11-05T16:08:07.245934Z |
| dt-x-capture-maintainer / dt-x-capture / maintainer | matormini / zeo2:dt-x-capture-maintainer | codex / /Volumes/ZeoWork/dt-x-capture-maintainer/dt-x-capture | codex None / 2026-11-05T12:22:33+00:00 | IDLE-NOT-WAKEABLE | registered=True last=2026/11/05 12:42:34 / 2026-10-27T20:15:13Z / 8281ac73055775ec00fc196b0650df6ec43cbf38 | 2026-11-05T16:08:07.245934Z |
| sovereign-agent-maintainer / sovereign-agent / maintainer | matormini / zeo2:sovereign-agent-maintainer | codex / /Volumes/ZeoWork/sovereign-agent-maintainer/sovereign-agent | codex None / 2026-11-05T12:22:53+00:00 | IDLE-NOT-WAKEABLE | registered=True last=2026/11/05 12:42:26 / 2026-10-28T03:51:31Z / 8c1d77bd9543ae6515e612392cbec87fec336af9 | 2026-11-05T16:08:07.245934Z |
| zeoerp / zeoerp / maintainer | matormini / zeo2:zeoerp | codex / /Volumes/ZeoWork/zeoerp-maintainer/zeoerp | codex None / 2026-11-05T12:23:13+00:00 | IDLE-NOT-WAKEABLE | registered=True last=2026/11/05 12:42:24 / 2026-10-27T19:20:36Z / 6885db781162eb5746cf86dacb60a3dc14ab2732 | 2026-11-05T16:08:07.245934Z |
| dt-brandedimage-maintainer / dt-brandedimage / maintainer | matormini / zeo2:dt-brandedimage-maintainer | codex / /Volumes/AIPEMedia1/code/ducktyper-ai/dt-brandedimage | codex None / 2026-11-05T12:23:33+00:00 | IDLE-NOT-WAKEABLE | registered=True last=2026/11/05 12:42:31 / None / dc8f1115a66a37d027cc09e1f897f9aa271fb012 | 2026-11-05T16:08:07.245934Z |
| dt-comic-slides-editor / dt-animationstudio / content-editor | matormini / zeo2:dt-comic-slides-editor | codex / /Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/dt-comic-slides-editor | codex None / 2026-11-05T12:23:54+00:00 | IDLE-NOT-WAKEABLE | registered=True last=2026/11/05 12:42:40 / None / 7f996f37bf23e1e67cd353ae85f6e77ad7e4337d | 2026-11-05T16:08:07.245934Z |
| dt-animated-comics-editor / dt-animationstudio / content-editor | matormini / zeo2:dt-animated-comics-editor | codex / /Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/dt-animated-comics-editor | codex None / 2026-11-05T12:24:14+00:00 | IDLE-NOT-WAKEABLE | registered=True last=2026/11/05 12:42:45 / None / 7f996f37bf23e1e67cd353ae85f6e77ad7e4337d | 2026-11-05T16:08:07.245934Z |
| dt-hud-editor / dt-animationstudio / content-editor | matormini / zeo2:dt-hud-editor | codex / /Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/dt-hud-editor | codex None / 2026-11-05T05:56:24+00:00 | IDLE-NOT-WAKEABLE | registered=True last=2026/11/05 12:42:45 / None / 7f996f37bf23e1e67cd353ae85f6e77ad7e4337d | 2026-11-05T16:08:07.245934Z |
| pomar-d1-disposable-20261102 / None / None | None / None:None | None / None | None None / None | NOT-IN-REGISTRY | registered=None last=None / None / None | 2026-11-05T16:08:09.698917Z |

## Services

| Service | Host | State | Status evidence (not consumer acceptance) | Observed UTC |
|---|---|---|---|---|
| zmsgd | UNKNOWN | UNKNOWN | ac.zeo.messenger.zmsgd loaded=False {} | 2026-11-05T16:08:07.576747Z |
| zeomerger | matormini | WORKING | org.zeroemployee.zeo.merger loaded=True {'state': 'active', 'runs': '6832', 'pid': '61354', 'last exit code': '0', 'run interval': '120 seconds'}; org.zeroemployee.zeo.merger.keycheck loaded=True {'state': 'active', 'runs': '1', 'last exit code': '0'} | 2026-11-05T16:08:07.245934Z |
| zeocouncil serve | matormini | HEALTHY | HEALTHY: owner schema/phase/empty-error/freshness contract matched; http://127.0.0.1:7745/v1/health HTTPprobeExit=0 {'schema': 'zeocouncil.health/v1', 'version': '20261103.075959-01b76183b09f', 'phase': 'interim', 'reconciled_at': '2026-11-05T16:03:17Z', 'error_present': False} | 2026-11-05T16:08:07.245934Z |
| zeo-rt-sched | matormini | UNKNOWN | queueAgeSeconds=737114 | 2026-11-05T16:08:07.245934Z |
| ZEOconnect consumer | matormini | HELD | HELD: current consumer status overrides unit readiness; WEB {'url': 'https://connect.zeo.ac/', 'probe_exit': 0, 'release_header': '0.1.146+61d5834a6415a71e3fc825b4a5e395b323c693ca'}; HELD/status={'exit': 2, 'status': 'held: 20261104T150537-pass-59916-175849000: HostError: actuator status: no answer', 'state_path': '/Users/rodbot/.local/share/zeoconnect-consumer/state', 'semantics': 'owner-confirmed exit2 HELD, not crash; attended apply required, never clear here'}; ac.zeo.zeoconnect.web-consumer loaded=True {'state': 'active', 'runs': '450', 'last exit code': '2', 'run interval': '300 seconds'} | 2026-11-05T16:08:07.245934Z |
| ENG-UK studio | UNKNOWN | UNKNOWN | http://127.0.0.1:4397/api/health HTTPprobeExit=7 None; http://127.0.0.1:4397/api/health HTTPprobeExit=7 None | 2026-11-05T16:08:07.576747Z |
| Codex waker | matormini | WORKING | ac.zeo.messenger.codex-wake loaded=True {'state': 'active', 'runs': '2', 'pid': '76326'} | 2026-11-05T16:08:07.245934Z |
| Codex waker | eng-uk-0006 | WORKING | ac.zeo.messenger.codex-wake loaded=True {'state': 'active', 'runs': '3', 'pid': '85547'} | 2026-11-05T16:08:07.576747Z |
| Claude wake hooks | matormini | IDLE-WAKEABLE | hooks registered 15/15 | 2026-11-05T16:08:07.245934Z |

## Utilities


## Non-actor mailboxes and aliases

- {"name": "operator", "note": "Human operator mailbox; no managed actor or automatic cold start; retained, not retired"}
- {"mailbox": "zeoerp-maintainer", "seat_id": "zeoerp"}

## Gaps

- {"host": "eng-uk-0006", "kind": "SESSION_OBSERVATION_INCOMPLETE", "name": "pomar", "note": "SESSION_OBSERVATION_INCOMPLETE", "seat": "pomar"}
- {"host": "eng-uk-0006", "kind": "SESSION_OBSERVATION_INCOMPLETE", "name": "pomar-cc", "note": "SESSION_OBSERVATION_INCOMPLETE", "seat": "pomar-cc"}
- {"host": "eng-uk-0006", "kind": "SESSION_OBSERVATION_INCOMPLETE", "name": "zeo-rt-seats", "note": "SESSION_OBSERVATION_INCOMPLETE", "seat": "zeo-rt-seats"}
- {"kind": "ACTOR_ID_UNKNOWN_OR_AMBIGUOUS", "name": "dreamhuggers-expenses-maintainer", "note": "ACTOR_ID_UNKNOWN_OR_AMBIGUOUS", "seat": "dreamhuggers-expenses-maintainer"}
- {"kind": "MAILBOX_NOT_IN_REGISTRY", "name": "pomar-d1-disposable-20261102", "note": "MAILBOX_NOT_IN_REGISTRY", "seat": "pomar-d1-disposable-20261102"}
- {"kind": "SERVICE_HEALTH_OR_CUSTODY_UNADOPTED", "name": "zmsgd@UNASSIGNED", "note": "SERVICE_HEALTH_OR_CUSTODY_UNADOPTED", "seat": "zmsgd@UNASSIGNED"}
- {"kind": "SERVICE_HEALTH_OR_CUSTODY_UNADOPTED", "name": "zeo-rt-sched@matormini", "note": "SERVICE_HEALTH_OR_CUSTODY_UNADOPTED", "seat": "zeo-rt-sched@matormini"}
- {"kind": "SERVICE_HEALTH_OR_CUSTODY_UNADOPTED", "name": "zeoconnect-consumer@matormini", "note": "SERVICE_HEALTH_OR_CUSTODY_UNADOPTED", "seat": "zeoconnect-consumer@matormini"}
- {"kind": "SERVICE_HEALTH_OR_CUSTODY_UNADOPTED", "name": "eng-uk-studio@UNASSIGNED", "note": "SERVICE_HEALTH_OR_CUSTODY_UNADOPTED", "seat": "eng-uk-studio@UNASSIGNED"}
- {"kind": "REGISTRY_CANDIDATE_NOT_QUALIFIED_OR_INSTALLED", "name": "registry-source", "note": "REGISTRY_CANDIDATE_NOT_QUALIFIED_OR_INSTALLED", "seat": "registry-source"}

## Evidence limits

- No provider transcripts read; no keystrokes/process signals/starts/stops.
- Actor conversation from provider process argv only; unknown remains null.
- No WORKING seat asserted without substantive progress evidence. Service state remains UNKNOWN without accepted service-health input.
- Last mail uses bounded metadata log tail; missing is unknown, not never sent.
- 10-minute recurring publication and on-change subscription require explicit receiving mechanism; not implied by one snapshot.
- Service desired/runtime manifest and health adapters are not yet adopted; state UNKNOWN rather than falsely DOWN from an executable-name mismatch.

<!-- zeocontrolling: repo view; owners from the seat registry, last merge and open PRs from GitHub; generated 2026-11-04T19:37:01Z -->
## Repos: owner, last merge, open PRs (generated 2026-11-04T19:37:01Z by zeocontrolling)

Repo list from GitHub (non-archived, non-fork) for rodriveracom, zeroemployeeorg, profrodai, ducktyper-ai, aipengineer. OWNED = a registered seat whose product or folder names the repo. Unowned first. Seats that work on a repo without owning it, and the actor/vendor in each seat, come from the seat rows above.

| Repo | Status | Owner seat(s) | Last merge | Open PRs | Last push |
|---|---|---|---|---|---|
| rodriveracom/aipengineer-site | NOBODY OWNS THIS | - | 2026-05-07 | 0 | 2026-05-08 |
| RasaHQ/agentic-orchestration-samples | UNKNOWN (no registered name match; not proof of absence) | - | 2026-04-20 | 1 | 2026-06-16 |
| aipengineer/.github | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2025-01-05 |
| aipengineer/ai-work-environment | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2025-05-15 |
| aipengineer/aip-lab | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2024-09-19 |
| aipengineer/aipe-platform | UNKNOWN (no registered name match; not proof of absence) | - | 2026-01-14 | 1 | 2026-04-07 |
| aipengineer/awesome-ai-engineering-reads | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 1 | 2024-02-29 |
| aipengineer/awesome-ai-engineering-talks | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2023-11-21 |
| aipengineer/awesome-ai-startups | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 1 | 2024-01-05 |
| aipengineer/awesome-opensource-ai-engineering | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 2 | 2024-01-24 |
| aipengineer/chrisrodmax.github.io | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2025-01-05 |
| aipengineer/genai-ecommerce | UNKNOWN (no registered name match; not proof of absence) | - | 2025-01-26 | 0 | 2025-01-28 |
| aipengineer/taie_logo_creatives | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2025-08-20 |
| aipengineer/theaiengineer.github.io | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2023-12-02 |
| ducktyper-ai/brand | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2025-12-26 |
| ducktyper-ai/demo-repository | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-09-25 |
| ducktyper-ai/ducktyper-cli | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2025-08-20 |
| ducktyper-ai/ffmpeg-python3 | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2024-12-04 |
| ducktyper-ai/quackbuddy | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2025-03-14 |
| ducktyper-ai/quackdistro | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-08-17 |
| ducktyper-ai/quackgenai-class-01 | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 1 | 2025-04-13 |
| ducktyper-ai/quackimage | UNKNOWN (no registered name match; not proof of absence) | - | 2025-02-16 | 0 | 2026-08-19 |
| ducktyper-ai/quackmetadata | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2025-04-24 |
| ducktyper-ai/quackpapers | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2025-04-13 |
| ducktyper-ai/quackresearch | UNKNOWN (no registered name match; not proof of absence) | - | 2026-09-05 | 0 | 2026-09-25 |
| ducktyper-ai/quackslides | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-08-17 |
| ducktyper-ai/quackster | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2025-08-20 |
| ducktyper-ai/quacktokenscope | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2025-05-15 |
| profrodai/claude-code-101 | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-08-13 |
| profrodai/langgraph-nebius | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2024-12-17 |
| profrodai/lp-ai-agents | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2025-02-25 |
| profrodai/lp-foundations | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2025-03-01 |
| profrodai/lp-gen-ai-ecosystem | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2025-02-25 |
| profrodai/lp-gen-ai-model-selection-understanding | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2025-03-01 |
| profrodai/lp-langchain | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2025-01-20 |
| profrodai/lp-langgraph | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2025-02-27 |
| profrodai/lp-tokenization | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2025-02-25 |
| profrodai/profrodai-website | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-08-07 |
| profrodai/sovereign-agent-live-demo | UNKNOWN (no registered name match; not proof of absence) | - | 2026-09-01 | 0 | 2026-09-01 |
| profrodai/taie_foundations_ai_engineering | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2023-12-22 |
| profrodai/transformation-tracker-course | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-08-17 |
| profrodai/xolo-consulting | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-08-13 |
| profrodai/zeo-theory-sources | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-08-11 |
| rodriveracom/.github | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-07-13 |
| rodriveracom/02456-deep-learning-with-PyTorch | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2019-10-27 |
| rodriveracom/AdaptiveGridDiscretizations | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2019-05-15 |
| rodriveracom/AutoProfiler | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2023-02-21 |
| rodriveracom/Auto_Jobs_Applier_AIHawk | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2024-10-29 |
| rodriveracom/CausalOptimizationAnon | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2019-09-24 |
| rodriveracom/Code2Video | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-05-31 |
| rodriveracom/Doing_bayesian_data_analysis | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2015-10-19 |
| rodriveracom/FullStackDataAnalysis | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2015-02-04 |
| rodriveracom/GraN-DAG | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2019-10-01 |
| rodriveracom/HMLTS | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2021-10-27 |
| rodriveracom/Handy | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-04-19 |
| rodriveracom/Informer2020 | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2021-06-03 |
| rodriveracom/Kalman-and-Bayesian-Filters-in-Python | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2015-07-28 |
| rodriveracom/LLM-Engineering-Essentials | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2025-05-14 |
| rodriveracom/LearnMNIST | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2015-12-11 |
| rodriveracom/ML-project | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2020-04-06 |
| rodriveracom/N-BEATS | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2020-05-22 |
| rodriveracom/OpenSpec | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-07-08 |
| rodriveracom/Portfolio-Management-of-Crypto-Assets | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2020-04-06 |
| rodriveracom/Probabilistic-Programming-and-Bayesian-Methods-for-Hackers | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2014-12-27 |
| rodriveracom/PyDMD | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2021-05-03 |
| rodriveracom/Rath | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2023-02-22 |
| rodriveracom/Recordly | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-09-30 |
| rodriveracom/Skoltech-ML-2020-AutoEncoder-by-Forest | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2020-04-05 |
| rodriveracom/Time-Series-Classification | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2020-04-06 |
| rodriveracom/TimeSynth | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2021-05-13 |
| rodriveracom/TopologyLayer | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2019-07-26 |
| rodriveracom/Tracktis | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 2 | 2021-06-04 |
| rodriveracom/VAE-GMVAE | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2018-09-16 |
| rodriveracom/VectorHub | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2023-11-30 |
| rodriveracom/adase_toolkit | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2020-02-04 |
| rodriveracom/agent-engineering-foundations | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2025-12-03 |
| rodriveracom/agentic-orchestration-samples | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-08-12 |
| rodriveracom/ai-lab | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2019-04-16 |
| rodriveracom/ainews-web-2025 | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-11-01 |
| rodriveracom/asciinema | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-08-14 |
| rodriveracom/awesome-mlss | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2020-07-19 |
| rodriveracom/awesome-notebooks | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2022-06-01 |
| rodriveracom/botkit | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2023-02-16 |
| rodriveracom/build | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2020-04-01 |
| rodriveracom/causal-inference-in-statistics-solutions | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2018-07-23 |
| rodriveracom/cdtm_appliednlp | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2021-11-01 |
| rodriveracom/cdtm_leadingdata | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2021-06-12 |
| rodriveracom/chart-gpt | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2023-04-24 |
| rodriveracom/class-ai-portal | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2025-03-24 |
| rodriveracom/clawdbot | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-01-27 |
| rodriveracom/clr_prediction | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2019-04-25 |
| rodriveracom/coder | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-10-06 |
| rodriveracom/config-generator | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2021-10-28 |
| rodriveracom/cookiecutter-jekyll | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2019-09-26 |
| rodriveracom/crowd.dev | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2022-09-29 |
| rodriveracom/csvs | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2022-12-12 |
| rodriveracom/dask-tutorial-scipy-2018 | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2018-07-09 |
| rodriveracom/data-science-at-the-command-line | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2015-04-07 |
| rodriveracom/dataanalyst | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2015-01-06 |
| rodriveracom/deepdow | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2021-02-16 |
| rodriveracom/deepo | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2019-05-05 |
| rodriveracom/dl-cookiecutter | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2020-07-16 |
| rodriveracom/docker-cookiecutter-data-science | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2020-06-20 |
| rodriveracom/docker-mlflow | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2020-02-17 |
| rodriveracom/drivers | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2022-05-24 |
| rodriveracom/ds_global_internship | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2019-08-05 |
| rodriveracom/emdash | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-09-06 |
| rodriveracom/evidently | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2022-02-11 |
| rodriveracom/fastapi-nano | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2022-04-04 |
| rodriveracom/faust | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-03-30 |
| rodriveracom/fernuni_master_template | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2020-05-13 |
| rodriveracom/ffmpeg-python | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2024-08-04 |
| rodriveracom/fibooks | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2022-07-20 |
| rodriveracom/forecastingcommercial | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2017-09-15 |
| rodriveracom/gaussianProcess | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2017-05-14 |
| rodriveracom/google-api-support | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2022-12-06 |
| rodriveracom/grouparoo | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2023-01-25 |
| rodriveracom/gsd-core | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-08-20 |
| rodriveracom/gslides | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2021-12-24 |
| rodriveracom/gtech-computability_complexity_algorithms | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2015-01-06 |
| rodriveracom/gtech-kbai | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2015-01-06 |
| rodriveracom/haystack-cookbook | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2024-02-27 |
| rodriveracom/haystack-integrations | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2024-02-28 |
| rodriveracom/hermes-agent | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-10-31 |
| rodriveracom/hse_amda | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2016-03-24 |
| rodriveracom/hse_bds-dev-and-impl | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2016-03-24 |
| rodriveracom/image-fingerprinting | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2014-12-18 |
| rodriveracom/intro_apache-spark | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2015-06-13 |
| rodriveracom/jekyll-template | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2019-02-23 |
| rodriveracom/jitsu | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2022-03-11 |
| rodriveracom/juice-shop | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 1 | 2024-08-16 |
| rodriveracom/kaggle_bimbo | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2018-08-23 |
| rodriveracom/lamudicarmudi-ds | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2013-11-18 |
| rodriveracom/latex-templates | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2017-11-21 |
| rodriveracom/lifelines-replications | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2020-06-15 |
| rodriveracom/lightdash | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2023-02-21 |
| rodriveracom/looseleaf | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-11-01 |
| rodriveracom/mds20_adversarial | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2020-12-17 |
| rodriveracom/mds20_cohortney | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2021-03-30 |
| rodriveracom/mds20_deepfolio | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2020-12-17 |
| rodriveracom/mds20_replearning | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2020-12-17 |
| rodriveracom/mds20_returney | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2020-12-17 |
| rodriveracom/mds20_stega | UNKNOWN (no registered name match; not proof of absence) | - | 2020-12-12 | 0 | 2020-12-18 |
| rodriveracom/ml-sk-project | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2020-04-05 |
| rodriveracom/ml2020 | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2020-04-12 |
| rodriveracom/ml_docker | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2018-08-21 |
| rodriveracom/ml_project_2020 | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2020-04-06 |
| rodriveracom/modular-character-studio | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-09-05 |
| rodriveracom/naas | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2022-05-18 |
| rodriveracom/nanoclaw | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-05-20 |
| rodriveracom/neural_prophet | UNKNOWN (no registered name match; not proof of absence) | - | 2021-04-06 | 0 | 2021-04-15 |
| rodriveracom/neutts-air | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2025-12-22 |
| rodriveracom/nitter | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-08-25 |
| rodriveracom/noclip.website | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-09-07 |
| rodriveracom/non-variational-autoencoders | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2020-04-06 |
| rodriveracom/nr_clustering | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2018-10-27 |
| rodriveracom/oak | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2025-04-24 |
| rodriveracom/old_tensorflow_experiments | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2020-01-11 |
| rodriveracom/paperclip | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-07-10 |
| rodriveracom/paperswithcode | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-11-01 |
| rodriveracom/particle | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2017-10-31 |
| rodriveracom/personal-crm | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2022-03-06 |
| rodriveracom/postal | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-09-19 |
| rodriveracom/postiz-app | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-09-18 |
| rodriveracom/pr-agent | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2025-05-05 |
| rodriveracom/py-finstmt | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2022-12-08 |
| rodriveracom/pygsheets | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2022-11-30 |
| rodriveracom/pytorch-forecasting | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2020-09-19 |
| rodriveracom/quacktutorial | UNKNOWN (no registered name match; not proof of absence) | - | 2025-12-24 | 0 | 2026-09-08 |
| rodriveracom/rasa-calm-cookbook | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2025-12-18 |
| rodriveracom/react-fastapi | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2021-10-13 |
| rodriveracom/redash | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2022-08-18 |
| rodriveracom/riley-agent | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-09-04 |
| rodriveracom/rnn_lstm_from_scratch | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2019-10-14 |
| rodriveracom/roborev | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-09-19 |
| rodriveracom/rodrigo_rivera_com | UNKNOWN (no registered name match; not proof of absence) | - | 2022-03-28 | 4 | 2023-04-12 |
| rodriveracom/rodrigorivera.github.io_old | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2019-02-26 |
| rodriveracom/rodriveracom | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-08-22 |
| rodriveracom/rowy | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2024-11-23 |
| rodriveracom/rudder-transformer | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2021-11-02 |
| rodriveracom/sandcastle | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-06-29 |
| rodriveracom/scientific-python-lectures | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2014-11-07 |
| rodriveracom/skoltech-dl-project | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2020-06-07 |
| rodriveracom/skoltech_deeplearning | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2016-04-17 |
| rodriveracom/skoltech_ml2020 | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2020-04-12 |
| rodriveracom/skoltech_probabilisticgraphicalmodels | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2016-04-09 |
| rodriveracom/sprite_h3 | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-09-05 |
| rodriveracom/sql-translator | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2023-04-13 |
| rodriveracom/sql_analytics | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2015-01-05 |
| rodriveracom/starterpack-insurance-en | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-08-12 |
| rodriveracom/starterpack-retail-banking-en | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-08-12 |
| rodriveracom/starterpack-telco-en | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-08-12 |
| rodriveracom/statlearning-notebooks | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2014-11-05 |
| rodriveracom/streamdrill-client | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2016-09-15 |
| rodriveracom/streamdrill-core | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2015-03-14 |
| rodriveracom/supaglue | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2023-02-06 |
| rodriveracom/supplychainpy | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2022-08-20 |
| rodriveracom/swift | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2019-03-28 |
| rodriveracom/tda_adase | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2020-01-21 |
| rodriveracom/tda_dlotko_tutorial | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2019-02-26 |
| rodriveracom/tracardi | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2022-06-20 |
| rodriveracom/tracardi-api | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2022-06-20 |
| rodriveracom/tracardi-gui | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2022-06-20 |
| rodriveracom/veyrax-platform | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-10-12 |
| rodriveracom/writebook | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-08-19 |
| rodriveracom/zenml-bench | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-09-10 |
| zeroemployeeorg/agency-data-onboarding-kit | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2025-10-03 |
| zeroemployeeorg/ai-agency-os | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 1 | 2026-08-31 |
| zeroemployeeorg/ai-automation-guild | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-02-19 |
| zeroemployeeorg/ai-engineering-essentials | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-03-15 |
| zeroemployeeorg/business-transformation-tracker | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2025-10-17 |
| zeroemployeeorg/customer-data-ai-onboard-playbook | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2025-10-02 |
| zeroemployeeorg/heist | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 1 | 2026-09-25 |
| zeroemployeeorg/homework-pub-booking | UNKNOWN (no registered name match; not proof of absence) | - | 2026-08-22 | 5 | 2026-09-25 |
| zeroemployeeorg/quackverse | UNKNOWN (no registered name match; not proof of absence) | - | 2026-01-13 | 0 | 2026-08-21 |
| zeroemployeeorg/sa-course-exercises | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-04-16 |
| zeroemployeeorg/social-media-animations | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-02-28 |
| zeroemployeeorg/sovereign-agent-lab | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 1 | 2026-04-13 |
| zeroemployeeorg/sovereign-agent-private | UNKNOWN (no registered name match; not proof of absence) | - | 2026-09-25 | 0 | 2026-09-25 |
| zeroemployeeorg/sovereign-agents | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-02-19 |
| zeroemployeeorg/transformation-tracker | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-08-17 |
| zeroemployeeorg/zeo-migration-transfer-probe-disposable | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-08-22 |
| zeroemployeeorg/zeo-rt-ruleset-public-scratch-20261012 | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-10-12 |
| zeroemployeeorg/zeo-rt-ruleset-scratch-20261012 | UNKNOWN (no registered name match; not proof of absence) | - | never merged | 0 | 2026-10-12 |
| zeroemployeeorg/zeotool | UNKNOWN (no registered name match; not proof of absence) | - | 2026-09-23 | 1 | 2026-09-25 |
| RasaHQ/rasa-community | OWNED | rasa, rasa-ops | 2026-11-04 | 3 | 2026-11-04 |
| RasaHQ/rasa-community-benchmarks | OWNED | rasa-bench | 2026-10-26 | 0 | 2026-10-26 |
| RasaHQ/rasa-community-resources | OWNED | rasa | 2026-11-04 | 10 | 2026-11-04 |
| ducktyper-ai/.github | OWNED | ducktyper-ops | never merged | 0 | 2026-08-26 |
| ducktyper-ai/dt-creator | OWNED | zeocreator | 2026-10-30 | 0 | 2026-10-30 |
| ducktyper-ai/dt-media-vault | OWNED | dt-media-vault-maintainer | 2026-10-30 | 0 | 2026-10-30 |
| ducktyper-ai/tldw | OWNED | dt-clipping-maintainer | 2026-10-26 | 0 | 2026-10-26 |
| profrodai/.github | OWNED | profrod-ops | never merged | 0 | 2026-08-22 |
| profrodai/profrodai-resources | OWNED | profrod | 2026-11-03 | 4 | 2026-11-03 |
| profrodai/sovereign-agent | OWNED | sovereign-agent-maintainer | 2026-10-27 | 0 | 2026-10-27 |
| profrodai/sovereign-agent-resources | OWNED | sovereign-agent-maintainer | 2026-09-30 | 0 | 2026-09-30 |
| rodriveracom/art-ducktyperai | OWNED | zeo-ledger | never merged | 4 | 2026-11-01 |
| rodriveracom/art-profrodai | OWNED | zeo-ledger | never merged | 4 | 2026-11-01 |
| rodriveracom/art-rasahq | OWNED | zeo-ledger | never merged | 1 | 2026-11-01 |
| rodriveracom/art-zeoledger | OWNED | zeo-ledger | 2026-11-03 | 0 | 2026-11-03 |
| rodriveracom/art-zeroemployeeorg | OWNED | zeo-ledger | never merged | 0 | 2026-11-01 |
| rodriveracom/doorbells | OWNED | ducktyper-ops | 2026-10-30 | 0 | 2026-10-30 |
| rodriveracom/dreamhuggers-expenses | OWNED | dreamhuggers-expenses-maintainer | 2026-10-30 | 0 | 2026-10-30 |
| rodriveracom/dt-animationstudio | OWNED | dt-animated-comics-editor, dt-animated-comics-maintainer, dt-comic-slides-editor, dt-comic-slides-maintainer, dt-hud-editor, dt-hud-maintainer, ducktyper, ducktyper-ops | 2026-11-04 | 0 | 2026-11-04 |
| rodriveracom/dt-animationstudio-assets | OWNED | ducktyper | 2026-11-04 | 0 | 2026-11-04 |
| rodriveracom/dt-animationstudio-visuals | OWNED | dt-comic-slides-maintainer | 2026-11-04 | 0 | 2026-11-04 |
| rodriveracom/dt-brandedimage | OWNED | dt-brandedimage-maintainer | 2026-11-01 | 0 | 2026-11-01 |
| rodriveracom/dt-broadcastingstudio | OWNED | zbs | 2026-11-04 | 0 | 2026-11-04 |
| rodriveracom/dt-broadcastingstudio-assets | OWNED | zbs | 2026-11-02 | 1 | 2026-11-02 |
| rodriveracom/dt-library | OWNED | dt-library | 2026-10-31 | 0 | 2026-10-31 |
| rodriveracom/dt-newsroom | OWNED | zeonewsroom | 2026-11-01 | 0 | 2026-11-01 |
| rodriveracom/dt-proofreader | OWNED | dt-proofreader | 2026-11-02 | 0 | 2026-11-04 |
| rodriveracom/dt-publication-platform | OWNED | ducktyper-ops | 2026-10-17 | 0 | 2026-10-17 |
| rodriveracom/dt-x-capture | OWNED | dt-x-capture-maintainer | 2026-10-29 | 0 | 2026-10-29 |
| rodriveracom/mem-ducktyperai | OWNED | ducktyper | never merged | 0 | 2026-10-09 |
| rodriveracom/mem-profrodai | OWNED | profrod | never merged | 0 | 2026-10-09 |
| rodriveracom/mem-rasahq | OWNED | rasa | never merged | 0 | 2026-10-09 |
| rodriveracom/mem-zeoledger | OWNED | zeo-ledger | never merged | 0 | 2026-10-16 |
| rodriveracom/mem-zeroemployeeorg | OWNED | zeo-ledger | never merged | 0 | 2026-10-09 |
| rodriveracom/org-aipengineer | OWNED | zeo-ledger | never merged | 0 | 2026-10-29 |
| rodriveracom/org-ducktyper-ai | OWNED | zeo-ledger | 2026-11-02 | 0 | 2026-11-02 |
| rodriveracom/org-profrodai | OWNED | zeo-ledger | 2026-10-30 | 0 | 2026-10-30 |
| rodriveracom/org-rasahq | OWNED | zeo-ledger | 2026-11-03 | 0 | 2026-11-04 |
| rodriveracom/org-zeroemployeeorg | OWNED | zeo-ledger | 2026-11-04 | 1 | 2026-11-04 |
| rodriveracom/profrod-site | OWNED | profrod, profrod-ops, profrod-site-design | 2026-11-04 | 2 | 2026-11-04 |
| rodriveracom/tools-ducktyperai | OWNED | zeo-ledger | never merged | 0 | 2026-11-01 |
| rodriveracom/tools-profrodai | OWNED | zeo-ledger | never merged | 0 | 2026-11-01 |
| rodriveracom/tools-rasahq | OWNED | zeo-ledger | never merged | 0 | 2026-11-01 |
| rodriveracom/tools-zeoledger | OWNED | zeo-ledger | 2026-11-03 | 1 | 2026-11-03 |
| rodriveracom/tools-zeroemployeeorg | OWNED | zeo-ledger | never merged | 1 | 2026-11-01 |
| rodriveracom/zeo-site | OWNED | zeroemployee | 2026-11-04 | 0 | 2026-11-04 |
| rodriveracom/zeoagenda | OWNED | zeoagenda-maintainer | 2026-11-02 | 0 | 2026-11-02 |
| rodriveracom/zeoapp | OWNED | zeoapp | 2026-11-03 | 1 | 2026-11-03 |
| rodriveracom/zeoarchitect | OWNED | zeoarchitect | 2026-11-02 | 1 | 2026-11-03 |
| rodriveracom/zeoconnect | OWNED | zeoconnect, zeoconnect-integrations, zeoconnect-ops, zeoconnect-tools, zeoconnect-ui | 2026-11-04 | 4 | 2026-11-04 |
| rodriveracom/zeocontrolling | OWNED | zeocontrolling | 2026-11-02 | 0 | 2026-11-02 |
| rodriveracom/zeocouncil | OWNED | zeocouncil | 2026-11-03 | 0 | 2026-11-03 |
| rodriveracom/zeoerp | OWNED | zeoerp | never merged | 0 | 2026-10-24 |
| rodriveracom/zeofetch | OWNED | zeofetch | 2026-11-03 | 0 | 2026-11-03 |
| rodriveracom/zeomerger | OWNED | zeo-ledger | 2026-11-03 | 2 | 2026-11-03 |
| rodriveracom/zeomessenger | OWNED | zeomessenger | 2026-11-03 | 1 | 2026-11-03 |
| rodriveracom/zeorecorder | OWNED | zbs | 2026-10-13 | 0 | 2026-10-13 |
| rodriveracom/zeoruntime | OWNED | zeo-rt, zeo-rt-pr, zeo-rt-review | 2026-11-03 | 0 | 2026-11-03 |
| zeroemployeeorg/.github | OWNED | zeroemployee | never merged | 0 | 2026-08-22 |
| zeroemployeeorg/dt-ffmpeg | OWNED | ducktyper | 2026-09-26 | 0 | 2026-09-26 |
| zeroemployeeorg/dt-video | OWNED | ducktyper | never merged | 0 | 2026-09-25 |
| zeroemployeeorg/pomar | OWNED | pomar, pomar-cc, pomar-guest | 2026-11-04 | 0 | 2026-11-04 |
| zeroemployeeorg/sow-lint | OWNED | zeo-ledger | 2026-08-08 | 0 | 2026-08-20 |
| zeroemployeeorg/zeocore | OWNED | zeocore | 2026-11-03 | 0 | 2026-11-03 |
| zeroemployeeorg/zeocore-examples | OWNED | zeocore | 2026-09-01 | 0 | 2026-09-01 |
| zeroemployeeorg/zeointegrations | OWNED | zeointegrations | 2026-11-03 | 0 | 2026-11-03 |

## Seat areas (derived by zeocontrolling from the seat registry; Runtime rows above are not edited)

One block per seat: area, competence, not mine. "NOT IN REGISTRY YET" = the field is absent in the source (unknown, not empty); "EMPTY" = present and empty. **54 of 54 seats have no area set**.

### architect  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### dt-animated-comics-maintainer  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### dt-comic-slides-maintainer  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### dt-hud-maintainer  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### dt-library  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### dt-proofreader  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### ducktyper  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### ducktyper-ops  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### pomar  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### pomar-cc  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### pomar-guest  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### profrod  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### profrod-ops  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### profrod-site-design  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### rasa  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### rasa-bench  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### rasa-ops  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### zbs  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### zeo-ledger  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### zeo-rt  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### zeo-rt-ledger  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### zeo-rt-pr  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### zeo-rt-review  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### zeo-rt-sched  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### zeo-rt-seats  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### zeoagenda-maintainer  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### zeoapp  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### zeoarchitect  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### zeoconnect  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### zeoconnect-integrations  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### zeoconnect-ops  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### zeoconnect-tools  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### zeoconnect-ui  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### zeocontrolling  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### zeocore  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### zeocouncil  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### zeocreator  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### zeofetch  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### zeointegrations  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### zeomessenger  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### zeonewsroom  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### zeoreviewer  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### zeroemployee  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### dreamhuggers-expenses-maintainer  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### dt-clipping-maintainer  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### dt-media-vault-maintainer  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### dt-x-capture-maintainer  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### sovereign-agent-maintainer  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### zeoerp  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### dt-brandedimage-maintainer  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### dt-comic-slides-editor  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### dt-animated-comics-editor  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### dt-hud-editor  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

### pomar-d1-disposable-20261102  (AREA EMPTY OR MISSING)
- Area: **NOT IN REGISTRY YET**
- Competence: **NOT IN REGISTRY YET**
- Not mine: **NOT IN REGISTRY YET**

