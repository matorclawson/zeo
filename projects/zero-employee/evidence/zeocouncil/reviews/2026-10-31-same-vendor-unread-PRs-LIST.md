# Council-read PRs by Claude authors, merged since 24 Oct, no zeoreviewer read found
Asked by the Architect 17:26Z, ans_1709914fffda2374. List only; the Architect decides what gets read.

Count: 261 PRs carry my approve verdict since 24 Oct, records carries excluded. 251 merged, 161 of those by a Claude author. 53 have a zeoreviewer hit at the merged head. 102 have no hit on any commit, and 6 have a hit only on an earlier commit: 108 listed (53 + 102 + 6 = 161). Groups below: 17 + 20 + 29 + 42 = 108.

How built, and its limits:
- Class: "my approve verdict" stands in for Council-class. It over-counts: group D below was mostly not Council-class. A PR that went to neither of us is not here.
- Claude author: "Generated with Claude Code" in the body or a Co-Authored-By: Claude commit trailer. A Claude commit with neither is missed.
- Read: the first 8 hex of each PR commit searched in zeoreviewer's evidence, reviews-workspace (both disks) and legacy evidence. A hit is not proof of a read, and no hit is not proof of none. Not searched: mail, legacy-preservation, progress-workspace, and records outside the evidence path.
- Rank: my judgement of what a fault could do, from titles, paths and sizes. I did not re-read any of these for this list. Fault text says what could go wrong, not that anything did.

## A. Read first: a fault reaches authority, keys, credentials or root (17)

| # | PR | Merged | Head | Size | What a fault could do |
|---|---|---|---|---|---|
| 1 | zeomerger#19 | 10-25 | 75b9349b | +1684 | Merges a head the rules refuse: every repository, no later gate |
| 2 | zeomerger#20 | 10-27 | fc18662e | +330 | Same path, using the workflows token |
| 3 | zeoconnect#278 | 10-26 | 53b6826f | +537 | Delegation signing-key generation: weak or exposed key |
| 4 | zeoconnect#277 | 10-26 | 0c26c05f | +2099 | Identity-only delegation: wrong person accepted. Not activated yet |
| 5 | zeomessenger#125 | 10-29 | 740e72ae | +3282 | Backup root installer with the upload role: mail store and offsite credential custody. Root chown finding already once here |
| 6 | zeomessenger#82 | 10-24 | 4e830179 | +1724 | Service installer run by root on the mail host |
| 7 | zeocore#197 | 10-26 | 3674d4a1 | +1324 | Release event authenticated by pinned key: forged release accepted |
| 8 | zeocore#190 | 10-25 | d80f0c5d | +995 | Same, by attestation |
| 9 | zeocore#185 | 10-24 | 465d0064 | +2342 | Signing digests from build inventory. Hit on an earlier commit only |
| 10 | zeocore#195 | 10-25 | 80ce516c | +222 | Release approval binding to repo, PR, head |
| 11 | zeocore#196 | 10-25 | 393219b9 | +112 | Same: approval times and base comparison |
| 12 | zeoconnect#261 | 10-25 | 0bc8b0d8 | +3321 | Broker release consumer reading Pomar's signed feed: code run as the Broker |
| 13 | zeoconnect#240 | 10-24 | 04aed33f | +349 | Actuator installs wheels by hash: same reach |
| 14 | zeoconnect#241 | 10-24 | d590a92b | +432 | Producer and verifier of those wheels |
| 15 | zeoconnect#226 | 10-25 | cef89b1f | +243 | Google OAuth client file ownership on the Broker |
| 16 | zeoconnect#272 | 10-26 | 12a62aa3 | +1378 | GitHub publishing connector, behind not_enrolled |
| 17 | zeoconnect#269 | 10-26 | 16713eb2 | +5471 | Contacts sent to an outside vendor with the customer's key |

## B. Next: mail correctness, the listener, other outside writes (20)

zeomessenger#124 #123 (zmsgd slots, whois flag, host names), #88 #114 #121 #122 #129 (reused and mirrored reads: a fault shows a seat wrong or stale mail), #110 #115 #116 (store v2), #93 #95 (group send), #118 (REST parity), #132 (outage alert), #136 #137 (restore check, the basis of backup proof). zeoconnect#235 #251 (Loops enrolment and draft writes), #273 #276 (GitHub connector hardening).

## C. Then: narrower reach (29)

zeoconnect#236 #237 #238 #246 #247 #248 #253 #256 #258 #262 #263 #264 #267 #271 #274 #275 #279 #287 #291. zeomessenger#90 #92 #65 #94 #98 #102 #111 #134. zeoarchitect#25. zeocontrolling#10.

## D. Last, mostly not Council-class (42)

Registry data: zeomessenger#91 #97 #126 #130 #131 #133 #135. Tests and small client: zeomessenger#89 #99 #105 #108 #112 #113 #117 #127. Content, class and app: profrodai-resources#60 #72 #78 #79 #80, dt-broadcastingstudio#145 #147 #148 #149 #151 #152, dt-broadcastingstudio-assets#23. zeocore#184 #186 #188 #189 #193 #198 #202. dt-creator#38 #41 #43 #46 #47. pomar#150 #155. zeointegrations#15.

## Full table
Tier here is a path-based first pass, before the hand ranking above. Columns: tier, PR, merged, head, size, files, flag, title.

    T1 identity/creds	zeoconnect#235	2026-10-24	d63902f0	+4203-16	39f		Loops: enrolment, account check, reads and five draft-campaign writes (no send, no schedule)
    T1 identity/creds	zeoconnect#236	2026-10-24	c264836a	+223-43	8f		Loops: the council's P3 follow-ups to #235 (quoted approval values, post-write checks, pin c
    T1 identity/creds	zeoconnect#237	2026-10-24	e7c9fd0a	+94-4	7f		Reserve the organisation name 'loops' (migration 20261024110000)
    T1 identity/creds	zeoconnect#238	2026-10-24	e9bfb9fa	+84-23	7f		Loops: scan filtered in SQL, and 'lowest id' wording (council P3 follow-ups)
    T1 identity/creds	zeoconnect#247	2026-10-24	4024eb4b	+106-27	6f		Loops enrolment: exactly one mailing list, shown by name and id; never auto-pick
    T1 identity/creds	zeoconnect#248	2026-10-24	302a5820	+648-6	13f		kit.newsroom@3: kit.subscribers.read_page, a bounded subscriber page that is never kept
    T1 identity/creds	zeoconnect#251	2026-10-25	c01ec1dd	+1911-58	16f		Loops: the person chooses one mailing list among several (explicit list choice, Step 2)
    T1 identity/creds	zeoconnect#256	2026-10-25	e2ff0ec2	+5167-0	54f		Contacts import slice 1, phase A: the pure core (normalisation, JCS, manifest and chunk chec
    T1 identity/creds	zeoconnect#258	2026-10-25	812222b3	+1013-3	17f		hubspot.newsletter.inspect_draft on hubspot.newsroom@4: read back one created draft (SOW-56)
    T1 identity/creds	zeoconnect#261	2026-10-25	0bc8b0d8	+3321-76	176f		Consumer: read Pomar's signed feed behind run --release-source pomar (default unchanged), an
    T1 identity/creds	zeoconnect#262	2026-10-25	600d8606	+661-81	4f		Return to the form's page after a stale sign-in asks to sign in again (Referer, same origin,
    T1 identity/creds	zeoconnect#263	2026-10-25	a17c57d0	+1735-7	10f		First successful use per application: a definer read for owners (all time, three aggregates)
    T1 identity/creds	zeoconnect#269	2026-10-26	16713eb2	+5471-82	38f		Contacts phase C: loops.contacts.import_chunk and inspect_batch, with owner_allowable_operat
    T1 identity/creds	zeoconnect#277	2026-10-26	0c26c05f	+2099-56	26f		Identity-only browser delegation (v1 rev 2), PR-A: code, tests, contract
    T1 identity/creds	zeoconnect#278	2026-10-26	53b6826f	+537-0	4f		Add the delegation signing-key generation script
    T1 identity/creds	zeoconnect#287	2026-10-28	d765e4ff	+6-1	2f		Loops connect page: make creating a mailing list the visible first step
    T1 merge/lane	zeoarchitect#25	2026-10-24	2377e431	+76-0	3f		githooks: pre-push clears git's local environment before make
    T1 merge/lane	zeomerger#19	2026-10-25	75b9349b	+1684-47	23f		zeomerger: ONE integration of PRs 16, 17 and 18 (blocked update rule, readable refusals with
    T1 merge/lane	zeomerger#20	2026-10-27	fc18662e	+330-0	5f		zeomerger: read mergeable_state with the workflows token for a workflows PR in Decide
    T2 host/CI	zeocontrolling#10	2026-10-24	51a5aa49	+69-5	3f	earlier-commit-hit	deploy+docs: prepared installation package (C1/C2), wrapper records unattended and its sl
    T2 host/CI	dt-creator#38	2026-10-25	5ff09f2d	+14-39	1f		Cut PR CI to a public smoke job (format, lint, build)
    T2 host/CI	dt-creator#41	2026-10-25	5f47453a	+49-48	18f		Point links at ducktyper-ai/dt-creator (rename in place)
    T2 host/CI	dt-creator#43	2026-10-25	ca26d9f9	+76-53	24f		Move the Zeocore pin to 0.28.0
    T2 host/CI	zeoconnect#226	2026-10-25	cef89b1f	+243-6	5f		zeoconnect-google-oauth: the Broker's owner on the client file, and no terminal on stdin (re
    T2 host/CI	zeoconnect#267	2026-10-25	2ea41dc9	+406-19	7f		A stuck feed entry is alerted once per episode (incomplete-<entry>-<first_seen>), with the s
    T2 host/CI	zeocore#190	2026-10-25	d80f0c5d	+995-10	8f		release: authenticate the published release event by GitHub attestation (M2) (sow: zeocore-S
    T2 host/CI	zeoconnect#275	2026-10-26	429d6a5b	+13-9	5f		Fix the stale 2026-10-26 interim expiry strings
    T2 host/CI	dt-creator#46	2026-10-27	8632350c	+3-0	2f		Do not persist the checkout token in the smoke job
    T2 host/CI	dt-creator#47	2026-10-27	8009db9d	+184-90	25f		Release 0.6.1: set up Node 24 in the publish path and prove it on pull requests
    T2 host/CI	zeoconnect#291	2026-10-30	fab1c0ab	+16-13	7f		Extend the interim release source to 2026-11-06 (incident: consumer held since 30 Oct)
    T2 mail server/host	zeomessenger#82	2026-10-24	4e830179	+1724-2	7f		service installer for messenger-service-install-v1 (SOW-31)
    T2 mail server/host	zeomessenger#88	2026-10-24	d6a94a57	+321-7	4f		zmsgd: a scan survives the client; one scan per seat and verb; reads reused 20 s
    T2 mail server/host	zeomessenger#91	2026-10-24	f190c95d	+9-2	3f		codex-seats: map dt-x-capture-maintainer
    T2 mail server/host	zeomessenger#93	2026-10-24	aba85e42	+749-5	10f		zmsg send to a group: @all, @host, @repo, @file; one message per seat, one receipt per seat
    T2 mail server/host	zeomessenger#95	2026-10-24	5ac50a08	+115-3	6f		send: an ordinary send takes at most 8 recipients (council condition on #93)
    T2 mail server/host	zeomessenger#97	2026-10-24	9aef61cc	+30-2	3f		codex-seats: map the four new seats (dt-clipping, sovereign-agent, dt-media-vault, dreamhugg
    T2 mail server/host	zeomessenger#102	2026-10-25	358f9286	+860-17	7f	earlier-commit-hit	per-seat own-mail index: zmsgd lists the messages directory once, seats read th
    T2 mail server/host	zeomessenger#110	2026-10-26	24a0c0c9	+422-3	2f		store v2: deliverystore pending view (owed/answered_at, partial index), migration, query-pla
    T2 mail server/host	zeomessenger#112	2026-10-26	395ae01c	+28-17	2f		deliverystore: a p0/p1 addressed to its own sender is pending (CLI contract; Architect rulin
    T2 mail server/host	zeomessenger#113	2026-10-26	e9ac3f0d	+194-56	16f		Portable tests, sqlite 3.54 waker fix, and three load-timed tests made deterministic
    T2 mail server/host	zeomessenger#114	2026-10-26	2a404bcd	+116-2	4f		zmsgd: a seat's own writes end the 20 s reuse of its inbox and pending answers
    T2 mail server/host	zeomessenger#115	2026-10-26	e596ac38	+1694-10	15f		Store v2 Phase A: flag-gated SQLite shadow of one seat, compared with the CLI text
    T2 mail server/host	zeomessenger#116	2026-10-26	7613d7c1	+1002-94	13f		Store v2 shadow hardening (council 361): counters, fresh reference, one comparison at a time
    T2 mail server/host	zeomessenger#118	2026-10-27	e2779791	+492-35	7f		REST --json parity: whoami, seats, inbox, pending, show, read, send, reply
    T2 mail server/host	zeomessenger#121	2026-10-27	89ef2b53	+311-8	3f		zmsgd: -scan-ttl and peer invalidation for inbox/pending answer reuse (replaces 119)
    T2 mail server/host	zeomessenger#122	2026-10-27	4c409206	+1167-9	11f		Unread path: inbox and notify cost what they show (SOW-28, seven commits)
    T2 mail server/host	zeomessenger#123	2026-10-28	e13af205	+2-1	2f		deploy: zmsgd unit accepts the server name (-host-names messenger.zeo.ac)
    T2 mail server/host	zeomessenger#124	2026-10-28	db606df7	+553-15	7f		zmsgd: bounded slot wait, write reserve, slot log, whois flag, spread wake polls (503 fix)
    T2 mail server/host	zeomessenger#125	2026-10-29	740e72ae	+3282-21	22f		backup: consistent store copy, protected installer with the upload role, offsite publish/enc
    T2 mail server/host	zeomessenger#126	2026-10-29	1db35eb6	+17-3	4f		registry: zeoagenda-maintainer and zeoerp (Codex, Mac mini), aipengineer-site-maintainer (Cl
    T2 mail server/host	zeomessenger#127	2026-10-29	dcf2af72	+284-14	7f		Mail skill: a p2 needs no answer; make install-skills installs the committed skill
    T2 mail server/host	zeomessenger#129	2026-10-30	b990f9a4	+1835-19	16f		C1: serve inbox/pending reads from a SQLite mirror (shadow), M1 fix; replaces PR 128
    T2 mail server/host	zeomessenger#130	2026-10-30	90a9ec81	+21-0	3f		registry: three Studio editor seats (dt-comic-slides-editor, dt-animated-comics-editor, dt-h
    T2 mail server/host	zeomessenger#131	2026-10-30	750ec1b3	+6-6	2f		registry: editor cwds move to linked worktrees (data only, gate waived)
    T2 mail server/host	zeomessenger#132	2026-10-30	f275ab1d	+776-23	11f		codex-wake and zmsgd: late-joiner outage alert, per-verb latency, rationed Claude doorbell; 
    T2 mail server/host	zeomessenger#133	2026-10-30	96acd96f	+9-1	4f		registry: zeocontrolling as the third Claude doorbell pilot seat (data only, gate waived)
    T2 mail server/host	zeomessenger#135	2026-10-30	5fcfb032	+7-0	3f		registry: dt-brandedimage-maintainer (Codex, Mac mini) in the wake map and the proposed node
    T2 mail server/host	zeomessenger#136	2026-10-31	28b869e1	+64-11	2f		zmsg-backup: the restore check reads a receipt chain line by line (1.4 GB to 22 MB peak)
    T2 mail server/host	zeomessenger#137	2026-10-31	d247aa25	+69-8	3f		zmsg-backup: per-phase timings; a mid-file read error fails the readback
    T3 sensitive paths	zeomessenger#92	2026-10-24	dc0121fe	+197-0	3f		zmsg-codex-wake: read CommandExecution records for session identity (Codex exec tool)
    T3 sensitive paths	zeocore#185	2026-10-24	465d0064	+2342-30	13f	earlier-commit-hit	signing: digests from a reviewed build inventory; a refusing port for the release e
    T3 sensitive paths	zeocore#193	2026-10-25	c905e19e	+87-3	5f		llms: a Moonshot reply that was sent but is unusable is a started attempt (sow: zeocore-SOW-
    T3 sensitive paths	zeocore#195	2026-10-25	80ce516c	+222-69	7f		release: bind the approval to this repository, PR and head, date and base repository (counci
    T3 sensitive paths	zeocore#196	2026-10-25	393219b9	+112-8	5f		release: parse approval times as RFC 3339, compare the base branch and repository id (counci
    T3 sensitive paths	zeocore#197	2026-10-26	3674d4a1	+1324-12	39f		release: authenticate a private repository's release event by a pinned key (verify-event pin
    T3 sensitive paths	zeocore#198	2026-10-26	0589758d	+13-1	2f		tests: the pandoc sandbox probe asserts what 3.10 and 3.11 were measured to do (sow: zeocore
    T3 sensitive paths	zeointegrations#15	2026-10-26	5654a433	+35050-0	150f		Move the zeocore Google integration (six services, YouTube) into zeo-integrations
    T3 sensitive paths	dt-broadcastingstudio#147	2026-10-27	d333f35c	+237-9	14f		Rasa agency series: talking head only (talk cues, no overlay, relaxed guard for spoken-wo
    T3 sensitive paths	dt-broadcastingstudio#151	2026-10-28	4e5e8e85	+60-16	10f		Fan removal and record gate follow-ups: per-Hz lump, tonal steadiness, fail-closed pause 
    T3 sensitive paths	profrodai-resources#79	2026-10-31	85460138	+5490-0	31f	earlier-commit-hit	Always-on agent starter project and Colab notebook for the ITAM class pro
    T3 service	zeoconnect#240	2026-10-24	04aed33f	+349-11	3f		Actuator: install vendored dependency wheels pinned by hash (Loops wheel route A, ops side)
    T3 service	zeoconnect#241	2026-10-24	d590a92b	+432-28	6f		Release/2: dependency wheels (producer and verifier half of the Loops wheel delivery)
    T3 service	zeoconnect#246	2026-10-24	683256b1	+83-9	4f		Release verifier: read requirements lines the way pip does (council N1)
    T3 service	zeomessenger#89	2026-10-24	2caaf646	+70-14	3f		zmsg-remote notify: the council's three cache fixes from PR 87
    T3 service	zeomessenger#90	2026-10-24	d8fee333	+567-0	5f		zmsg-codex-wake: at most one pending wake per seat thread (Codex queue cap)
    T3 service	zeomessenger#98	2026-10-24	b93e90a3	+106-1	5f		pre-push: clear git's repository variables (GIT_DIR leak) and route wip pushes to a quick ch
    T3 service	zeomessenger#99	2026-10-24	9efe9c18	+3-3	2f		tests: two load-timed baseline failures (long-turn wake cap, fetch-burst bound)
    T3 service	zeoconnect#253	2026-10-25	93da5ae8	+533-39	7f		Loops list choice: the council's P3 follow-ups (brackets, printable team name, tighter PG re
    T3 service	zeoconnect#264	2026-10-25	10b8603d	+766-30	4f		Pomar feed reader: check and read each feed file through one descriptor (FEED-FILE-CHECK-OPE
    T3 service	zeomessenger#105	2026-10-25	8f35524e	+193-12	7f		digest cap: 5 entries and 8 KiB per push, courtesy as counts (printing bound; collection bou
    T3 service	zeomessenger#65	2026-10-25	ffdcfbeb	+103-0	3f		zmsg wake: a running watcher adopts a newly installed script by re-exec
    T3 service	zeomessenger#94	2026-10-25	1fd7d159	+133-55	3f		notify cache: spool slots (never overwrite) and mkdir single flight (council P2s on #89)
    T3 service	zeoconnect#271	2026-10-26	d7b13211	+5608-18	12f		GitHub publishing stage B: recording GitHub double and 1.4.1 additions
    T3 service	zeoconnect#272	2026-10-26	12a62aa3	+1378-1	9f		GitHub publishing stage C: Broker connector behind not_enrolled
    T3 service	zeoconnect#273	2026-10-26	2710dcc8	+1527-56	8f		GitHub pre-enrolment hardening: client checks, ordered ladder, closed request schemas
    T3 service	zeoconnect#274	2026-10-26	3b40c7a5	+28-9	4f		Extend the interim release source expiry to 2026-10-30T00:00Z
    T3 service	zeoconnect#276	2026-10-26	6e325992	+278-16	8f		Harden the GitHub connector before enrolment, part 2: feed header and decoded publish size
    T3 service	zeomessenger#108	2026-10-26	466491c5	+36-3	3f		tests: each suite gets its own scratch TMPDIR, removed on pass and kept on failure (33 suite
    T3 service	zeomessenger#111	2026-10-26	5682b039	+128-2	4f		listing single flight: with no usable index the directory listing runs one at a time per hos
    T3 service	zeoconnect#279	2026-10-27	912643ac	+102-4	3f		Revision manifest: rasahq HubSpot @3 to @4, adding inspect_draft only
    T3 service	zeomessenger#117	2026-10-27	e82ace6b	+66-1	4f		zmsg --version and zmsg-remote --version: the client's identity with no seat, no mailbox, no
    T3 service	zeomessenger#134	2026-10-30	fd404894	+89-8	4f		codex-wake: WRONG SESSION refusal names the correcting command; a seat deaf before an outage
    T4 other	profrodai-resources#60	2026-10-24	87cf9a5d	+6783-0	4f		ITAM 15 Oct 2026: the class notebook for students (build Lucy's always-on agent)
    T4 other	zeocore#184	2026-10-24	dadcf5c7	+5-2	3f		release target: zeocreator's repository is ducktyper-ai/dt-creator (hold merge until the PyP
    T4 other	zeocore#186	2026-10-24	657281d4	+97-5	4f		pre-push: a push of only <seat>/wip/<topic> branches is not gated
    T4 other	zeocore#188	2026-10-25	c10d199a	+21452-1	26f		contracts: internal zeo.proof-report/v1 data contract (sow: zeocore-SOW-45; same sha as #187
    T4 other	zeocore#189	2026-10-25	b88ae889	+614-12	6f		llms: Moonshot (Kimi) via the OpenAI-compatible client, kimi-k3.1-pro (sow: zeocore-SOW-44)
    T4 other	pomar#150	2026-10-26	4a5282cc	+12-0	1f		.githooks/pre-push: unset GIT_DIR/GIT_WORK_TREE before make verify
    T4 other	pomar#155	2026-10-26	ed9bdb31	+562-0	3f		Prepare fixed Darwin Walking85 invocation data
    T4 other	profrodai-resources#72	2026-10-27	556dc9ec	+1212-4	29f		Move the ITAM class notebooks under courses/zeo-itam-autumn-2026/labs
    T4 other	dt-broadcastingstudio#145	2026-10-27	c345e04a	+109-6	2f		Ecamm bridge: ECAMM_SCAN_HOST finds Ecamm's new Remote Control port itself, never while conn
    T4 other	dt-broadcastingstudio#148	2026-10-27	82926dc6	+1-1	1f		Pin the content to def96d4c (assets #23: the Rasa agency series)
    T4 other	dt-broadcastingstudio-assets#23	2026-10-27	f666a028	+399-2	44f		Rasa agency series: the format and episode 1 (the agent frameworks compared), with the agenc
    T4 other	dt-broadcastingstudio#149	2026-10-28	9713ce8c	+194-72	11f		sow: zbs-SOW-142 record hotkey: R starts the recording, R twice stops it
    T4 other	dt-broadcastingstudio#152	2026-10-28	cf7e4a89	+15-2	1f		Fan tests: a loud flat floor is flat; a steady low rumble is removed only with the voice ver
    T4 other	profrodai-resources#78	2026-10-31	cfc01af6	+3878-0	41f	earlier-commit-hit	Lab 09: the three Tuesday 27 October document-processing notebooks
    T4 other	profrodai-resources#80	2026-10-31	ae36f36b	+1-1	1f		Starter notebook: download from the merged commit
    T4 other	zeocore#202	2026-10-31	3b7261a0	+2405-5	120f	earlier-commit-hit	Add the read-only message and approval situations to the intervention_card
