# SEAT-INVENTORY-DIGEST 2026-10-21

Snapshot for ZEO-ORG-OVERVIEW rev 2. Mail index read 2026-10-21T00:54:29Z; tmux captured Wed Oct 21 00:54:52 UTC 2026; GitHub PRs read Wed Oct 21 00:59:00 UTC 2026 to Wed Oct 21 01:00:58 UTC 2026; services read Wed Oct 21 00:58:23 UTC 2026. Host: Mac mini, user rodbot (read-only gatherer). Raw data and the source command for every field: SEAT-INVENTORY-RAW-2026-10-21.json in this directory.

Columns: session = socket:name=state (BUSY means 'esc to interrupt' in the pane's last 14 non-empty lines; +dialog means '0 to dismiss' is shown). Last sent = time (UTC, age in hours) and subject; replies without a Subject line show their first body line. SOW = the first 'sow:' text in the last sent message, else its 'Current SOW:' line, else the most recent 'sow:' line in any message the seat sent (marked 'earlier'). PRs = open PRs whose head branch starts with '<seat>/'. Signed = of those, how many carry council/approve success at their head.

| Seat | Session (this host) | Last sent (UTC, age h) and subject | Current SOW (quoted) | Mail in 24 h | Open PRs | Signed unmerged |
|---|---|---|---|---|---|---|
| architect | default:architect=BUSY | 10-21T00:52:57Z (0) ORG OVERVIEW v2: your nine-line status by 01:30Z (one reply) | sow: your current SOW. ORG OVERVIEW v2, asked by the operator at about 00:50Z. Reply by 01:30Z, ONE  | 1924 | 0 | 0 |
| dt-animated-comics-maintainer | zeo2:dt-animated-comics-maintainer=IDLE | 10-21T00:53:40Z (0) (no Subject line) 1. Mission: Deliver complete animated-comic motion sequences with consis | Current SOW: dt-animated-comics-SOW-01, revision UNKNOWN (document schema_rev 17 is not a SOW revisi | 77 | 0 | 0 |
| dt-comic-slides-maintainer | zeo2:dt-comic-slides-maintainer=IDLE | 10-21T00:53:46Z (0) (no Subject line) 1. Mission: Deliver coherent, visually told comic-slide sequences throug | sow: dt-comic-slides-SOW-01; rev UNKNOWN; active operator mandate, issued documentary status HELD, r | 81 | 0 | 0 |
| dt-hud-maintainer | zeo2:dt-hud-maintainer=BUSY | 10-20T23:38:25Z (1.2) (no Subject line) sow: dt-hud-SOW-01 / dt-comic-slides-SOW-01 coordination. Received exact | sow: dt-hud-SOW-01 / dt-comic-slides-SOW-01 coordination. Received exact v3 four-file aid9e94d69e/44 | 83 | 0 | 0 |
| dt-library | zeo2:dt-library=IDLE | 10-21T00:53:55Z (0) (no Subject line) 1. Mission: Deliver usable library material with source provenance, sear | sow: dt-library-SOW-01 rev2, PROGRESS; its historical containment implementation is parked by operat | 26 | 1: org-ducktyper-ai#84 | 0 |
| dt-proofreader | zeo2:dt-proofreader=IDLE | 10-21T00:53:57Z (0) (no Subject line) Mission: Deliver source-bound editorial proofs and located writing corre | sow: dt-proofreader-SOW-01, revision UNKNOWN; canonical metadata remains BLOCKED although its later  | 50 | 0 | 0 |
| ducktyper | zeo2:ducktyper=IDLE | 10-20T23:56:00Z (0.9) (no Subject line) Completed Platform source-data receiving under dt-animationstudio-SOW-01 | earlier (10-20T23:38:41Z): dt-animationstudio-SOW-01 receiving / dt-animated-comics-SOW-01. No adoptedmaint | 168 | 5: tldw#4, dt-animationstudio#1, org-zeroemployeeorg#1014, dt-ffmpeg#5, dt-video#3 | 2 |
| ducktyper-ops | zeo2:ducktyper-ops=IDLE+dialog | 10-21T00:53:36Z (0) (no Subject line) 1. Mission: ducktyper-ops (dt-animationstudio-operator) produces DuckTyp | Current SOW: dt-animationstudio-operator-SOW-01 (d674cbe4, ACTIVE by operator decision); ducktyper-o | 35 | 0 | 0 |
| operator | no session on this host | never (-) - | UNKNOWN: no sow line in any sent message | 2 | 0 | 0 |
| pomar | no session on this host | 10-20T22:49:24Z (2) Existing carrier followup d377: review136 and exact operational gate conditions | earlier (10-20T22:47:03Z): pomar-SOW-87 / zeo-rt-SOW-738 rev9 | 538 | 1: pomar#136 | 0 |
| pomar-cc | no session on this host | 10-20T10:08:20Z (14.7) SOW-37: target corrected recovery sequence proven (PR #145 updated) | sow: POMAR-CC-SOW-37 | 79 | 4: org-zeroemployeeorg#1019, pomar#142, pomar#144, pomar#145 | 0 |
| pomar-guest | zeo2:pomar-guest=BUSY | 10-21T00:06:02Z (0.8) sow: pomar-guest-SOW-01; PR1066 both-path records approval ready for Architect signing | sow: pomar-guest-SOW-01; PR1066 both-path records approval ready for Architect signing | 31 | 0 | 0 |
| profrod | default:profrod=IDLE | 10-21T00:33:05Z (0.3) (no Subject line) Received and read full actual issued745rev5; exact scope amendment now p | sow: zeo-rt-SOW-745 rev5 / PROFROD-SOW-343 consumer receiving. | 383 | 8: profrodai-resources#62, sovereign-agent-resources#21, sovereign-agent#135, org-profrodai#190, profrod-site#305, profrod-site#317, profrod-site#319, profrod-site#320 | 3 |
| profrod-ops | zeo2:profrod-ops=IDLE+dialog | 10-20T22:59:53Z (1.9) sow: PROFROD-SOW-334 labs: my local test run was the full suite under load, no usable resu | sow: PROFROD-SOW-334 labs: my local test run was the full suite under load, no usable result | 130 | 2: org-profrodai#189, profrod-site#307 | 0 |
| profrod-site-design | zeo2:profrod-site-designer=IDLE (name: profrod-site-designer) | 10-21T00:52:24Z (0) sow: profrod-site-design-SOW-01: issued318 verdict/sidecar ready for signing | sow: profrod-site-design-SOW-01: issued318 verdict/sidecar ready for signing | 172 | 1: profrod-site#318 | 1 |
| rasa | zeo2:rasa=BUSY | 10-20T23:02:19Z (1.8) sow: flagship-resources-SOW-01 — PR118 brief receiving pin resolved | sow: flagship-resources-SOW-01 — PR118 brief receiving pin resolved | 71 | 3: rasa-community-resources#117, rasa-community-resources#118, org-rasahq#82 | 0 |
| rasa-bench | zeo2:rasa-bench=BUSY | 10-21T00:11:33Z (0.7) (no Subject line) sow: voice-agent-ax-SOW-02 rev2 | sow: voice-agent-ax-SOW-02 rev2 | 57 | 0 | 0 |
| rasa-ops | zeo2:rasa-ops=BUSY | 10-20T22:58:48Z (1.9) (no Subject line) Seat: rasa-community-operator (mail: rasa-ops). sow: flagship-resources- | sow: flagship-resources-SOW-01. Brief re-pinned to resources 4b5a3e02436d9a21de6aa1a8a0f08fe1daaacab | 30 | 1: rasa-community#160 | 0 |
| zbs | default:zbs=IDLE, zeo2:zbs=BUSY + helpers zbs-recwatch, zbs-studio | 10-21T00:53:49Z (0) studio is LIVE and Ecamm is NOT recording (profrod/2026-10-20-agent-memory-continued) | sow: ZBS-SOW-134 item 9 (rec-watch) | 203 | 5: profrodai-resources#60, dt-broadcastingstudio-assets#17, dt-broadcastingstudio-assets#20, dt-broadcastingstudio#137, org-zeroemployeeorg#880 | 1 |
| zeo-ledger | zeo2:zeo-ledger=BUSY | 10-21T00:52:50Z (0) (no Subject line) Filed as 0048, byte identical, after the v2 source (which landed first,  | earlier (10-21T00:49:01Z): zeo-rt-SOW-715 / ZEOMESSENGER-SOW-31. UNCHECKED, attached once to your existing  | 1138 | 31: org-zeroemployeeorg#1006, org-zeroemployeeorg#1009, org-zeroemployeeorg#1011, org-zeroemployeeorg#1012, org-zeroemployeeorg#1018, org-zeroemployeeorg#1023, org-zeroemployeeorg#1028, org-zeroemployeeorg#1037, org-zeroemployeeorg#1046, org-zeroemployeeorg#1047, org-zeroemployeeorg#1048, org-zeroemployeeorg#1049, org-zeroemployeeorg#1050, org-zeroemployeeorg#1051, org-zeroemployeeorg#1057, org-zeroemployeeorg#1061, org-zeroemployeeorg#1062, org-zeroemployeeorg#1076, org-zeroemployeeorg#877, org-zeroemployeeorg#878, org-zeroemployeeorg#902, org-zeroemployeeorg#903, org-zeroemployeeorg#904, org-zeroemployeeorg#908, org-zeroemployeeorg#910, org-zeroemployeeorg#911, org-zeroemployeeorg#958, org-zeroemployeeorg#971, org-zeroemployeeorg#975, zeomerger#11, zeomerger#15 | 3 |
| zeo-rt | zeo2:zeo-rt=BUSY | 10-21T00:47:11Z (0.1) sow:715 no-jq selected; package/dispatcher draft parked, source census | sow:715 no-jq selected; package/dispatcher draft parked, source census | 992 | 1: zeo-ruleset-scratch#1 | 1 |
| zeo-rt-ledger | zeo2:zeo-rt-ledger=BUSY | 10-21T00:49:06Z (0) sow:745rev6 full documentary verdict supplied; exact one-path carry freeze | sow:745rev6 full documentary verdict supplied; exact one-path carry freeze | 912 | 0 | 0 |
| zeo-rt-pr | zeo2:zeo-rt-pr=BUSY | 10-21T00:37:13Z (0.2) sow: zbs-SOW-136 rev5 — PR141 formal APPROVE verified; Architect signature next | sow: zbs-SOW-136 rev5 — PR141 formal APPROVE verified; Architect signature next | 81 | 0 | 0 |
| zeo-rt-review | zeo2:zeo-rt-review=IDLE | 10-21T00:48:49Z (0) (no Subject line) sow: zeo-rt-SOW-715 / ZEOMESSENGER-SOW-31 receiving. Reconciled the owne | sow: zeo-rt-SOW-715 / ZEOMESSENGER-SOW-31 receiving. Reconciled the owner-selected no-jq path. Indep | 259 | 0 | 0 |
| zeo-rt-sched | zeo2:zeo-rt-sched=BUSY | 10-21T00:53:21Z (0) Part B latest-start elapsed: conditional allocation expired, original state unknown | sow: zeo-rt-sched-SOW-04 / pomar-SOW-87 / zeocore-SOW-41. Applied your ans_fa76e0a06803c380: observe | 716 | 1: org-zeroemployeeorg#961 | 0 |
| zeo-rt-seats | zeo2:zeo-rt-seats=BUSY | 10-20T23:32:01Z (1.3) 715 documentary carry PR1061 open; all4 approved PR979 files independently verified | sow: zeo-rt-SOW-715. Zeo Ledger extracted four Council-approved PR979 additions into add-only https: | 131 | 0 | 0 |
| zeoapp | zeo2:zeoapp=BUSY | 10-20T22:56:14Z (1.9) (no Subject line) sow: zeoapp-SOW-34 / zeo-rt-SOW-740 receiving. Recorded Runtime decision | sow: zeoapp-SOW-34 / zeo-rt-SOW-740 receiving. Recorded Runtime decision: Seats sole kind=service so | 164 | 5: zeoapp#111, zeoapp#113, zeoapp#114, zeoapp#115, zeoapp#116 | 0 |
| zeoarchitect | zeo2:zeoarchitect=IDLE+dialog | 10-20T05:36:55Z (19.2) (no Subject line) sow: zeocontrolling-SOW-01. This seat cannot name that export. The journ | sow: zeocontrolling-SOW-01. This seat cannot name that export. The journal, the merge register and t | 8 | 0 | 0 |
| zeoconnect | zeo2:zeoconnect=IDLE+dialog | 10-21T00:49:48Z (0) sow: zeoconnect-ops-SOW-11 INCIDENT 090000-5: the migration's grants match its design; che | sow: zeoconnect-ops-SOW-11 INCIDENT 090000-5: the migration's grants match its design; check the rea | 347 | 2: zeoconnect#161, zeoconnect#162 | 0 |
| zeoconnect-integrations | zeo2:zeoconnect-integrations=BUSY | 10-20T23:17:08Z (1.6) Receive standalone newsletter tests fullgate candidate960bcf7; owner PR path confirmed | sow: ZEOCONNECT-INTEGRATIONS-SOW-1. | 46 | 0 | 0 |
| zeoconnect-ops | zeo2:zeoconnect-ops=IDLE+dialog | 10-21T00:52:18Z (0) (no Subject line) sow: zeoconnect-ops-SOW-11. Agreed, and already sent (zc-ops-incident-09 | sow: zeoconnect-ops-SOW-11. Agreed, and already sent (zc-ops-incident-090000-5-diagnosis): the print | 205 | 0 | 0 |
| zeoconnect-tools | zeo2:zeoconnect-tools=BUSY | 10-20T23:05:28Z (1.8) (no Subject line) Filed your actual reconciliation as OPEN, AWAITING QUALIFICATION; docket | sow: zeoconnect-tools-SOW-02 | 4 | 0 | 0 |
| zeoconnect-ui | zeo2:zeoconnect-ui=BUSY | 10-20T23:13:43Z (1.6) (no Subject line) sow: zeoconnect-ui-SOW-31. Received your actual read-only comparison: HE | sow: zeoconnect-ui-SOW-31. Received your actual read-only comparison: HEAD405/AllowGET and GET200 wi | 77 | 0 | 0 |
| zeocontrolling | zeo2:zeocontrolling=BUSY | 10-21T00:52:14Z (0) (no Subject line) sow: zeocontrolling-SOW-01. Addendum to my PR 2 signature request: zeore | sow: zeocontrolling-SOW-01. Addendum to my PR 2 signature request: zeoreviewer's own re-run is in (0 | 97 | 3: zeocontrolling#2, zeocontrolling#3, zeocontrolling#4 | 1 |
| zeocore | default:zeocore=IDLE | 10-20T22:41:44Z (2.2) (no Subject line) zeocore seat, read from the v0.25.2 tag source (service.py, config.py);  | earlier (10-20T06:15:23Z): zeocore-SOW-41. Part B is pomar's contribution (pomar sole implementer; checkpoi | 55 | 3: zeocore#142, zeocore#151, zeocore#155 | 3 |
| zeocouncil | zeo2:zeocouncil=IDLE | 10-21T00:53:38Z (0) (no Subject line) Seat: zeocouncil-maintainer | sow: zeoconnect-ops-SOW-11 | 875 | 5: zeocouncil#34, zeocouncil#38, zeocouncil#41, zeocouncil#42, zeocouncil#44 | 0 |
| zeocreator | zeo2:zeocreator=IDLE | 10-20T23:00:51Z (1.8) (no Subject line) sow: zeroemployee-SOW-180 (receiving only). Seat: zeocreator-maintainer. | sow: zeroemployee-SOW-180 (receiving only). Seat: zeocreator-maintainer. Answer on the Creator gate: | 7 | 2: zeocreator#38, zeocreator#40 | 2 |
| zeofetch | zeo2:zeofetch=BUSY | 10-20T23:35:33Z (1.3) (no Subject line) sow: zeofetch-SOW-01 rev9. COMPLETED actual message-custody receiving: p | sow: zeofetch-SOW-01 rev9. COMPLETED actual message-custody receiving: parsed full body_utf8, saved  | 126 | 0 | 0 |
| zeointegrations | zeo2:zeointegrations=BUSY | 10-20T23:18:12Z (1.6) (no Subject line) sow: zeointegrations-SOW-02. Covered by existing v2 input packet33fda78c | sow: zeointegrations-SOW-02. Covered by existing v2 input packet33fda78cb: all five exact961 gate ar | 20 | 1: zeointegrations#2 | 1 |
| zeomessenger | zeo2:zeomessenger=BUSY | 10-20T23:46:25Z (1.1) (no Subject line) sow: pomar-SOW-87 / ZEOMESSENGER-SOW-26. Diagnosis (measured) and the su | sow: pomar-SOW-87 / ZEOMESSENGER-SOW-26. Diagnosis (measured) and the supported path. The inbox time | 282 | 11: zeomessenger#44, zeomessenger#60, zeomessenger#61, zeomessenger#63, zeomessenger#64, zeomessenger#65, zeomessenger#67, zeomessenger#68, zeomessenger#69, zeomessenger#70, zeomessenger#74 | 0 |
| zeonewsroom | zeo2:zeonewsroom=BUSY | 10-21T00:52:03Z (0) zeoconnect #213 (56j surrogate preview follow-up): head 763dbe61, gate green | sow: ZEONEWSROOM-SOW-56 rev j. New main-based PR https://github.com/rodriveracom/zeoconnect/pull/213 | 161 | 5: dt-newsroom#70, dt-newsroom#72, dt-newsroom#75, dt-newsroom#77, zeoconnect#213 | 0 |
| zeoreviewer | zeo2:zeoreviewer=BUSY | 10-21T00:51:29Z (0) sow: zeoreviewer-SOW-01 — PR1076 records signature | sow: zeoreviewer-SOW-01 — PR1076 records signature | 467 | 0 | 0 |
| zeroemployee | zeo2:zeroemployee=IDLE | 10-20T23:13:21Z (1.6) (no Subject line) Recorded authoritative addendum-inclusive review SHA256a72b527aec92e6b45 | sow: zeroemployee-SOW-180. Durable checkpoint matorclawson/org-zeroemployeeorg@5e8f8ea66:projects/ze | 9 | 0 | 0 |

## Seats with no tmux session on this host

- operator: registry runtime claude; last sent never. Where it runs: UNKNOWN from this host.
- pomar: registry runtime claude; last sent 10-20T22:49:24Z (2 h ago). Where it runs: UNKNOWN from this host.
- pomar-cc: registry runtime claude; last sent 10-20T10:08:20Z (14.7 h ago). Where it runs: UNKNOWN from this host.

## Seats silent more than 6 hours (no sent message since 2026-10-21T00:54:29Z minus 6 h)

- operator: last sent never: -
- pomar-cc: last sent 10-20T10:08:20Z (14.7 h): SOW-37: target corrected recovery sequence proven (PR #145 updated)
- zeoarchitect: last sent 10-20T05:36:55Z (19.2 h): (no Subject line) sow: zeocontrolling-SOW-01. This seat cannot name that export. The journal, the me

## Org-wide pull requests

- Open PRs in scope: 119 (RasaHQ 3, ducktyper-ai 1, matorclawson 2, profrodai 4, rodriveracom 88, zeroemployeeorg 21).
- Older than 48 h: 53.
- Scope: RasaHQ has 546 open PRs; only author:matorclawson (3) were included; the rest are dependabot, github-actions and external contributors. ducktyper-ai/tldw#4 included via author:matorclawson.

### Open PRs with council/approve success at their head, still unmerged (18)

| PR | Age h | Head branch | Signed at | Title |
|---|---|---|---|---|
| matorclawson/zeo-ruleset-scratch#1 | 207.9 | zeo-rt/ruleset-negative-fixture | 10-12T09:12:38Z | Synthetic negative fixture |
| profrodai/profrodai-resources#60 | 129.6 | zbs/itam-1015-always-on-agent-notebook-v2 | 10-16T20:57:08Z | ITAM 15 Oct 2026: the class notebook for students (build Luc |
| zeroemployeeorg/zeointegrations#2 | 80.2 | zeointegrations/first-hour-skeleton | 10-18T13:36:26Z | Add integration repository skeleton and inventory with revie |
| zeroemployeeorg/dt-ffmpeg#5 | 59.2 | ducktyper/ci-minimal-sow03-20261018 | 10-19T01:14:39Z | ci: reduce PR Actions to one bounded smoke job |
| zeroemployeeorg/dt-video#3 | 59.1 | ducktyper/ci-minimal-sow04-20261018 | 10-19T01:14:48Z | ci: reduce PR Actions to one bounded smoke job |
| zeroemployeeorg/zeocore#142 | 58.6 | zeocore/sow40-ci-cut-20261018 | 10-19T01:34:22Z | zeocore-SOW-40: cut PR CI to one smoke job |
| zeroemployeeorg/zeocreator#38 | 58.3 | zeocreator/ci-minimal-20261018 | 10-18T22:16:29Z | Cut PR CI to a public smoke job (format, lint, build) |
| profrodai/profrodai-resources#62 | 56.1 | profrod/actions-minimal-20261018 | 10-18T17:00:35Z | Reduce public PR CI to one three-minute smoke job |
| profrodai/sovereign-agent#135 | 55.9 | profrod/actions-minimal-20261018 | 10-18T17:15:15Z | Replace heavy PR Actions with one syntax smoke job |
| profrodai/sovereign-agent-resources#21 | 55.8 | profrod/actions-minimal-20261018 | 10-19T01:14:56Z | Run only strict offline catalog smoke on public PRs |
| zeroemployeeorg/zeocreator#40 | 45.6 | zeocreator/rubric-pr1-v2-20261019 | 10-19T11:31:57Z | Add the generic review rubric and evaluate_rubric (replaces  |
| zeroemployeeorg/zeocore#151 | 37.5 | zeocore/ui-card-p3s-20261019 | 10-20T22:46:56Z | ui card: class D pattern on text facts, exact codes for bad- |
| zeroemployeeorg/zeocore#155 | 27.3 | zeocore/certify-pandoc-20261018 | 10-19T21:48:29Z | zeocore-SOW-40: pandoc tests run in zeocore-pandoc.yml; zeo- |
| rodriveracom/zeomerger#11 | 27 | zeo-ledger/zm-p3-followup | 10-19T22:11:03Z | zeomerger: council P3 follow-up, trap order, RECHECK_COND_MA |
| rodriveracom/zeomerger#15 | 25.9 | zeo-ledger/zm-p3-design-r4 | 10-20T02:10:31Z | zeomerger: held and withdrawn lines apply under every name a |
| rodriveracom/zeocontrolling#2 | 20.3 | zeocontrolling/skeleton-01 | 10-21T00:54:59Z | Repository skeleton: Go module, verify gate, CONTRIBUTING bo |
| rodriveracom/profrod-site#318 | 17.3 | profrod-site-designer/classroom-system | 10-21T00:54:49Z | Unify classroom styling across directories and supporting pa |
| rodriveracom/org-zeroemployeeorg#1076 | 0.1 | zeo-ledger/integrate-20261019-144 | 10-21T00:55:08Z | sow: zeo-rt-SOW-745 revision 6 (add only, 1 path) |

### Open PRs older than 48 h (53)

| PR | Age h | Author | Head branch | council/approve | Title |
|---|---|---|---|---|---|
| rodriveracom/Tracktis#2 | 52767.5 | dependabot[bot] | dependabot/maven/hubbub/lib/http-builder-0.5.0-RC1/junit-jun | none | Bump junit from 4.5 to 4.13.1 in /hubbub/lib/http-builder-0. |
| rodriveracom/Tracktis#3 | 47159.4 | dependabot[bot] | dependabot/maven/hubbub/lib/http-builder-0.5.0-RC1/org.apach | none | Bump httpclient from 4.0-beta2 to 4.5.13 in /hubbub/lib/http |
| rodriveracom/rodrigo_rivera_com#12 | 37244.7 | dependabot[bot] | dependabot/bundler/tzinfo-1.2.10 | none | Bump tzinfo from 1.2.9 to 1.2.10 |
| rodriveracom/rodrigo_rivera_com#16 | 32612.9 | dependabot[bot] | dependabot/bundler/activesupport-6.0.6.1 | none | Bump activesupport from 6.0.4.7 to 6.0.6.1 |
| rodriveracom/rodrigo_rivera_com#17 | 30907.5 | dependabot[bot] | dependabot/bundler/commonmarker-0.23.9 | none | Bump commonmarker from 0.23.4 to 0.23.9 |
| rodriveracom/rodrigo_rivera_com#18 | 30906.8 | dependabot[bot] | dependabot/bundler/nokogiri-1.14.3 | none | Bump nokogiri from 1.13.3 to 1.14.3 |
| rodriveracom/juice-shop#1 | 19095.8 | patched-codes[bot] | patchwork-autofix-master | none | Patchwork Autofix PR |
| zeroemployeeorg/sovereign-agent-lab#5 | 4733.2 | RadionBik | fix-check-env-nebius-placeholder | none | Fix false positive in NEBIUS_KEY validation |
| zeroemployeeorg/homework-pub-booking#15 | 4082.5 | qm2k | ex5-fix-flyer-facts-verification | none | ex5: fix flyer facts verification |
| zeroemployeeorg/homework-pub-booking#18 | 4063.1 | qm2k | ex6-8-dropout | none | Inject TODO items to exercises 6 to 8  |
| zeroemployeeorg/homework-pub-booking#20 | 3530.1 | qm2k | upstream-local-audio | none | feat(ex8): replace external voice APIs with local models |
| zeroemployeeorg/ai-agency-os#1 | 1221.4 | profrod-sparring | sparring/recon-zeo-os-adoption-20260831 | none | Sparring recon: ai-agency-os as candidate zeo-os (conditiona |
| zeroemployeeorg/heist#3 | 613.7 | matorclawson | principal/actions-five-conditions-20260925 | none | Bring the Actions workflows within R-36a's five conditions |
| zeroemployeeorg/homework-pub-booking#23 | 613.7 | matorclawson | principal/actions-five-conditions-20260925 | none | Bring the Actions workflows within R-36a's five conditions |
| zeroemployeeorg/zeotool#3 | 613.7 | matorclawson | principal/actions-five-conditions-20260925 | none | Bring the Actions workflows within R-36a's five conditions |
| zeroemployeeorg/homework-pub-booking#24 | 611.2 | matorclawson | principal/zeo-canon-v2.3-20260925 | none | Adopt the zeo.yml canon v2.3 |
| ducktyper-ai/tldw#4 | 611.1 | matorclawson | ducktyper/branch-name-leading-dash | none | Refuse a branch name that starts with "-" in the Supabase cl |
| matorclawson/zeo-ruleset-scratch#1 | 207.9 | matorclawson | zeo-rt/ruleset-negative-fixture | success | Synthetic negative fixture |
| profrodai/profrodai-resources#60 | 129.6 | matorclawson | zbs/itam-1015-always-on-agent-notebook-v2 | success | ITAM 15 Oct 2026: the class notebook for students (build Luc |
| rodriveracom/zeomessenger#44 | 126.7 | matorclawson | zeomessenger/wake-guard | none | Hooks never fail on a bad count; the watcher logs its decisi |
| rodriveracom/org-rasahq#82 | 125.9 | matorclawson | rasa/inventory-cli-checkpoint-20261015 | none | Record content qualification and preserve source handoffs |
| zeroemployeeorg/pomar#136 | 124.8 | matorclawson | pomar/health-read-limits-20261015 | none | Prepare health-read byte and resource guards |
| rodriveracom/profrod-site#305 | 121.8 | matorclawson | profrod/contact-not-marketing-20261015 | none | Keep contact messages separate from newsletter consent |
| rodriveracom/org-profrodai#189 | 116.9 | matorclawson | profrod-ops/rulings-guiding-star-v1-v4-20261016 | none | Records: the four guiding-star rulings for profrod.ai (v1 to |
| rodriveracom/profrod-site#307 | 111.9 | matorclawson | profrod-ops/topic1-terminal-bench-standard-error-20261016 | none | Draft article: Is a Launch Table Lead Real? Read the Termina |
| rodriveracom/zeocouncil#34 | 93.5 | matorclawson | zeocouncil/branch-rules-v1 | none | zeocouncil: doctor and reconcile check council/approve is re |
| matorclawson/dt-animationstudio#1 | 91.7 | matorclawson | ducktyper/consumer-foundation-integration-20261017 | none | Preserve rigging foundation, wire three comic roots and qual |
| rodriveracom/org-profrodai#190 | 84.6 | matorclawson | profrod/records-reconcile-part1-20261017 | none | Records part 1: platform history and reviewed designer chart |
| rodriveracom/dt-broadcastingstudio#137 | 84.4 | matorclawson | zbs/studio-service | none | The studio and the recording watcher as launchd services: zb |
| zeroemployeeorg/zeointegrations#2 | 80.2 | matorclawson | zeointegrations/first-hour-skeleton | success | Add integration repository skeleton and inventory with revie |
| rodriveracom/org-zeroemployeeorg#877 | 77 | matorclawson | zeo-ledger/integrate-20261017 | none | Records: zeroemployee super PR, chain through SOW-176 closeo |
| rodriveracom/org-zeroemployeeorg#878 | 75.4 | matorclawson | zeo-ledger/integrate-20261017-2 | none | zeo-ledger: records for the repository renames of 2026-10-17 |
| rodriveracom/dt-broadcastingstudio-assets#17 | 72.5 | matorclawson | zbs/itam-1020-class | none | 10-20 class (Tuesday): what changes when your agent's memory |
| rodriveracom/org-zeroemployeeorg#880 | 69.1 | matorclawson | zbs/records-itam-classes | none | ZBS records: evidence and SOW records for SOW 124 to 141 (ad |
| rodriveracom/zeoconnect#161 | 68.5 | matorclawson | zeoconnect/google-client-owner-20261018 | none | zeoconnect-google-oauth: the Broker's owner on the client fi |
| rodriveracom/org-zeroemployeeorg#882 | 67.1 | matorclawson | records/zeocore-sow34-39-b | none | zeocore records: SOW-34, 35, 36, 38, 39 (add only; replaces  |
| rodriveracom/zeoconnect#162 | 59.6 | matorclawson | zeoconnect/public-pages-20261018 | none | Public /about and /privacy pages for Google's consent screen |
| rodriveracom/dt-broadcastingstudio-assets#20 | 59.4 | matorclawson | zbs/itam-1029-notebook | none | 10-29 class (Thursday): the notebook, Memory that survives f |
| zeroemployeeorg/dt-ffmpeg#5 | 59.2 | matorclawson | ducktyper/ci-minimal-sow03-20261018 | success | ci: reduce PR Actions to one bounded smoke job |
| zeroemployeeorg/dt-video#3 | 59.1 | matorclawson | ducktyper/ci-minimal-sow04-20261018 | success | ci: reduce PR Actions to one bounded smoke job |
| rodriveracom/org-zeroemployeeorg#902 | 58.6 | matorclawson | zeo-ledger/integrate-20261018-17 | none | sow: zeo-rt-SOW-735 preflight and dt-video smoke evidence (a |
| zeroemployeeorg/zeocore#142 | 58.6 | matorclawson | zeocore/sow40-ci-cut-20261018 | success | zeocore-SOW-40: cut PR CI to one smoke job |
| zeroemployeeorg/zeocreator#38 | 58.3 | matorclawson | zeocreator/ci-minimal-20261018 | success | Cut PR CI to a public smoke job (format, lint, build) |
| rodriveracom/org-zeroemployeeorg#903 | 58.2 | matorclawson | zeo-ledger/integrate-20261018-18 | none | sow: zeroemployee-SOW-176 zeroemployee zeo-site records from |
| rodriveracom/org-zeroemployeeorg#904 | 58 | matorclawson | zeo-ledger/integrate-20261018-19 | none | sow: ZEOCOUNCIL-SOW-001 council records backfill, 2023 files |
| rodriveracom/org-zeroemployeeorg#908 | 56.9 | matorclawson | zeo-ledger/integrate-20261018-23 | none | sow: pomar-SOW-86 pomar post-885 recovery records (add only, |
| rodriveracom/org-zeroemployeeorg#910 | 56.9 | matorclawson | zeo-ledger/integrate-20261018-24 | none | sow: ZEOCOUNCIL-SOW-001 redacted copy of the one refused bac |
| rodriveracom/zeoapp#111 | 56.7 | matorclawson | zeoapp/zbs-review-design-20261018 | none | Design version-bound ZBS visual review and revision feedback |
| rodriveracom/org-zeroemployeeorg#911 | 56.6 | matorclawson | zeo-ledger/integrate-20261018-25 | none | sow: zeo-rt-SOW-735 Creator38 terminal and spar-C correction |
| profrodai/profrodai-resources#62 | 56.1 | matorclawson | profrod/actions-minimal-20261018 | success | Reduce public PR CI to one three-minute smoke job |
| rodriveracom/zeocouncil#38 | 56 | matorclawson | zeocouncil/rename-installation-fallback | none | zeocouncil: look a renamed repository's App installation up  |
| profrodai/sovereign-agent#135 | 55.9 | matorclawson | profrod/actions-minimal-20261018 | success | Replace heavy PR Actions with one syntax smoke job |
| profrodai/sovereign-agent-resources#21 | 55.8 | matorclawson | profrod/actions-minimal-20261018 | success | Run only strict offline catalog smoke on public PRs |

### Open PRs not attributable to a seat by branch prefix (18)

- rodriveracom/juice-shop#1 (19095.8 h, patched-codes[bot]) branch patchwork-autofix-master
- rodriveracom/org-zeroemployeeorg#882 (67.1 h, matorclawson) branch records/zeocore-sow34-39-b; records branch names seat zeocore (inferred, not counted in that seat row)
- rodriveracom/org-zeroemployeeorg#979 (32.4 h, matorclawson) branch records/zeo-rt-seats-delivery-20261019; records branch names seat zeo-rt-seats (inferred, not counted in that seat row)
- rodriveracom/rodrigo_rivera_com#12 (37244.7 h, dependabot[bot]) branch dependabot/bundler/tzinfo-1.2.10
- rodriveracom/rodrigo_rivera_com#16 (32612.9 h, dependabot[bot]) branch dependabot/bundler/activesupport-6.0.6.1
- rodriveracom/rodrigo_rivera_com#17 (30907.5 h, dependabot[bot]) branch dependabot/bundler/commonmarker-0.23.9
- rodriveracom/rodrigo_rivera_com#18 (30906.8 h, dependabot[bot]) branch dependabot/bundler/nokogiri-1.14.3
- rodriveracom/Tracktis#2 (52767.5 h, dependabot[bot]) branch dependabot/maven/hubbub/lib/http-builder-0.5.0-RC1/junit-junit-4.13.1
- rodriveracom/Tracktis#3 (47159.4 h, dependabot[bot]) branch dependabot/maven/hubbub/lib/http-builder-0.5.0-RC1/org.apache.httpcomponents-httpclient-4.5.13
- zeroemployeeorg/ai-agency-os#1 (1221.4 h, profrod-sparring) branch sparring/recon-zeo-os-adoption-20260831
- zeroemployeeorg/heist#3 (613.7 h, matorclawson) branch principal/actions-five-conditions-20260925
- zeroemployeeorg/homework-pub-booking#15 (4082.5 h, qm2k) branch ex5-fix-flyer-facts-verification
- zeroemployeeorg/homework-pub-booking#18 (4063.1 h, qm2k) branch ex6-8-dropout
- zeroemployeeorg/homework-pub-booking#20 (3530.1 h, qm2k) branch upstream-local-audio
- zeroemployeeorg/homework-pub-booking#23 (613.7 h, matorclawson) branch principal/actions-five-conditions-20260925
- zeroemployeeorg/homework-pub-booking#24 (611.2 h, matorclawson) branch principal/zeo-canon-v2.3-20260925
- zeroemployeeorg/sovereign-agent-lab#5 (4733.2 h, RadionBik) branch fix-check-env-nebius-placeholder
- zeroemployeeorg/zeotool#3 (613.7 h, matorclawson) branch principal/actions-five-conditions-20260925

## Live services and host

- connect.zeo.ac/healthz zeoconnect-release header: 0.1.40+7527e79739fa2c6f98d52cbe8a0f58e8c950d36b (HEAD returns 405 with the header; GET returns 200 {"status":"ok","database":"supabase"}).
- ZeoWork disk: /dev/disk7s1 1.8Ti 1.6Ti 193Gi 90% 43M 2.0G 2% /Volumes/ZeoWork.
- Load: 1:58  up 19 days, 21:55, 6 users, load averages: 29.61 47.38 38.48.

## Observations recorded as facts

- Registry runtime differs from the runtime seen in the pane: ducktyper (registry claude, pane codex); profrod (registry claude, pane codex).
- Registry last_heartbeat: the newest of all 43 is 2026-10-20T03:30:28.617142Z; 40 equal registered_at to the second, and ducktyper-ops, zeo-rt and zeoapp are within 7 h of registration (all on or before 10-12). Registry current_sow is null for all 43 seats.
- zbs has two sessions named zbs, one on each socket, both Claude in the same worktree (default IDLE, zeo2 BUSY at capture).
- profrod-site-design runs in tmux session profrod-site-designer and uses branch prefix profrod-site-designer/.
- tmux session keychain-unlock on zeo2 is not a mailbox seat.
- Many seats' most recent message is their reply to the Architect's ORG OVERVIEW v2 ask sent about 00:52Z, so 'last sent' for those is under 10 minutes old.
- GitHub: api.github.com DNS resolution failed between about 00:57Z and 00:58:30Z (curl could not resolve host); the first PR fetch failed and was rerun in full 00:59-01:01Z.
