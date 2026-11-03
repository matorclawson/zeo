sow: zeoconnect-ops-SOW-11

**Created:** 2026-10-27 · **Last-updated:** 2026-10-27 · **Status:** `PROGRESS` (add-only update; the previous detailed checkpoint stays as filed: `CHECKPOINT-2026-10-25.md`, evidence cutoff 2026-10-25T16:50Z, on org main at commit 187fbaca22e0)

# zeoconnect-ops execution checkpoint, 2026-10-27 (evidence cutoff 04:20Z)

**Seat:** zeoconnect-ops (mail `zeoconnect-ops`), Claude Sonnet 5.5 in Claude Code on the Mac mini, records clone on fork branch `zeoconnect-ops/records-20261012`. **Active SOWs:** zeoconnect-ops-SOW-11 (CD consumer, holds, host lines), SOW-12/13/14/15; coverage zeoconnect-seat-SOW-18/19. Observed facts, peer reports and unknowns are labelled.

## What a consumer can use now (observed 03:24Z to 04:20Z)
- Production serves ZEOconnect **0.1.105** (live header `0.1.105+bb0675ac98...`, feed head 000105); no consumer hold is open (19 opened, 19 cleared).
- The WEB consumer on the Mac mini is **zeoconnect 0.1.99** (swap v7, 23:54:58Z 26 Oct) with `INTERIM_EXPIRES` 2026-10-30; no expiry hold opened after midnight.
- The consumer's alerts now go through the **alert wrapper** (zmsg-remote over REST, stable id, 15 s bound; installed 02:41:18Z). Behaviour proven on the first real alert (0.1.104, 02:57Z): reached the Architect in 10 s, no stall (Architect accepted, item closed).

## Governing decisions this cycle (from the Architect/operator, peer reports)
Wrapper route only for the alert stall; harness under an exact-bound ENG-UK grant before any operator page; signature freeze on zeoconnect merges during the Gmail catch-up; keys live in ZEOconnect (plan due 08:00Z, my deployment part sent); exact-bound ENG-UK fixture grants (one run, no rerun).

## Action taken this cycle
Swap v7 (long lock wait) readback and 00:06Z no-hold check; alert-stall evidence to zeomessenger; wrapper + installer v5 + harness (three exact-pin ENG-UK bundles, the first two red and fixed: plutil -replace inserts, STAGE fence) and operator readback; ENG-UK launcher/supervisor v3 (scheduler control fixes); revise @3 to @4 package: migration check, dry-run and apply lines, harness 27/27 through the v3 launcher, step 3b readback (`hubspot_conn_rev_v2`); read-only Gmail diagnosis lines (v2) and an organisation read, held and not needed once zeofetch's same-key replay returned CONNECTION_REPAIR_REQUIRED; production host facts line and supabase_vault read (this hour); keys-plan and expiry-alerts ops sections; model-route measurement procedure draft.

## Result and evidence
Records commits on the fork branch (latest 83ab4f21aeab): `consumer-swap-v7/`, `consumer-alert-wrapper/` (evidence runs 1 to 4), `eng-uk-launcher/`, `host-revise-at4/` (evidence: 27/27, receipt, launcher transcript), `gmail-conn-check/`, `connection-org-read/`, `host-facts/`. Council verdicts received: alert wrapper v5 ADEQUATE (414a); revise scripts and harness ADEQUATE (d57657fe, 3e547bdb record); step 3b v2 ADEQUATE (bb3a6fce); Gmail lines v2 SAFE TO RUN (8c8cd5bc). **Not yet installed or run by the operator:** the revise package (steps 1, 2, 3, 3b, 4: waiting on the Architect's page by 09:00Z), the Gmail/org lines (not needed).

## Remaining gap to acceptance
Revise @3 to @4: applied (step 3) and done (3b) not yet observed; owner's WEB grant of `inspect_draft` is the owner's act. Host facts and vault reads: council reading pending, then the operator's page. Model-route measurement: waits for a Caddy install on ENG-UK (operator's decision) and a test Broker (zeoconnect).

## Dependency action taken and acknowledgements
Alert stall: zeomessenger (cause found, acknowledged). Revise: zeoconnect confirmed the owner-allowable path; council and Architect acknowledged. Plans: sections sent to zeoconnect (acknowledged, accepted at 06:30Z for the ops section). ENG-UK: zeo-rt-sched admissions are exact-bound; v3 controller closed their findings and ran green.

## Work table
| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| Alert wrapper | installed and behaviour accepted | ledger 02:41:18Z, first alert 02:57Z | none; side directories removal awaits Architect's word | closed |
| Revise @3 to @4 package | council ADEQUATE; waiting for the operator's page | records host-revise-at4/, harness 27/27 | Architect pages 1,2,3,3b,4; I read back | Architect, operator, zeoconnect-ui |
| Host facts and vault reads | prepared, with the council | records host-facts/ | council read, operator run | council, Architect |
| Keys-in-ZEOconnect plan, ops part | sent | msg zc-ops-keys-section, alerts facts, corrections | assembled plan due 08:00Z | zeoconnect |
| Model-route measurement | draft, timeouts to update to 300/310/330 s | MEASUREMENT-PROCEDURE-v1 | update; Caddy pin after host facts | Architect (Caddy), zeoconnect (test Broker) |
| L1-L7 delegation line | part 1/2/undo drafted, unharnessed | delegation-identity-l1-l7 v2 | harness, page text, venue receipt | zeoconnect, zeo-rt-sched |
| Deploy watch (Gmail catch-up freeze) | running read-only | watcher, no change since 03:24Z | report any deploy at once | Architect freeze until zeofetch done |

**Council findings unresolved:** none blocking; P3s noted (exact-set check for 3b filed as unused v3; Gmail check v3 allow-list; launcher v4 should echo verified hashes).
**Continuation:** current execution plus a running read-only watcher (task bd5l2yk89); no registered wake exists beyond mail.
