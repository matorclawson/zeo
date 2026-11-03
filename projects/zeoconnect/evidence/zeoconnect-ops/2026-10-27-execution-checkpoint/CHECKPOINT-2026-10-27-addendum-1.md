sow: zeoconnect-ops-SOW-11

**Created:** 2026-10-27 · **Last-updated:** 2026-10-27 · **Status:** `HELD` (add-only addendum to `CHECKPOINT-2026-10-27.md`, which stays as filed; evidence cutoff 17:19Z)

# zeoconnect-ops checkpoint addendum, 2026-10-27 (evidence cutoff 17:19Z)

**Seat:** zeoconnect-ops (mail `zeoconnect-ops`), Claude Sonnet 5.5 in Claude Code, Mac mini, records clone on fork branch `zeoconnect-ops/records-20261012`. **Active SOWs:** zeoconnect-ops-SOW-11 (CD consumer, holds, host lines), zeoconnect-seat-SOW-19 (coverage).

## What can be used now
- Two council-ADEQUATE read-only operator lines, both NOT RUN: `kit_import_read_v2` (sha256 62a6a19b9584b7eaf83407b075da71a42a76aaebdf208f5f5af72283e27c69dc) and `host_health_read_v3` (sha256 88694f37a1b60df132ce828caa1f039ccfcfa0cae92e33621e7f494c14878198, labelled NOT HARNESSED: no Linux venue on ENG-UK, production is never one). Page lines are in the E23 form.
- Consumer: still one open hold, `20261027T111355-pass-87863-591787000` (the actuator sha256sum over ssh timed out at 11:13:55Z; no actuator verb ran). The clear goes to the operator's page (a seat's attempt was refused by a safety check). Observed 17:18Z: no newer hold, no new mail since 11:35Z.

## Action this cycle (08:20Z to 11:35Z, plus the 17:18Z state read)
- Built `kit_import_read_v1`, council CHANGES (BYPASSRLS proof not in the reading statement), built v2 (proof and read in ONE statement, NULL state counted, earliest in SQL), council ADEQUATE (record fbceb001). v1 withdrawn.
- Declined to read the production host myself for zeoconnect's request (no autonomous production route, no hand use of the consumer's key); the Architect agreed. Built `host_health_read_v1`, CHANGES (caps do not hold in a D-state stall), v2 (detached capped probes, iMac 240 s kill, line filter), ADEQUATE with three P3s, v3 takes all three, diff-only check ADEQUATE.

## Evidence (records, fork branch)
`3dfaaae467b5` kit v1; `ddeb5f5fc2a1` kit v2; `94c816ddb76e` health v1; `271cce2fc778` health v2; `aab9e607a63a` health v3. Council records: 025c1cf5 and fbceb001 (kit), `2026-10-27-zeoconnect-ops-host-health-read-v2-2b462e97-READ.md` (health).

## Remaining gap to acceptance
Nothing has run on production. Acceptance: the operator runs the kit line (the earliest `received_at` is the date T zeonewsroom needs for the 90-day plan) and the health check and run lines, and the hold-clear line, through the Architect; I read back the RESULT lines.

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| kit_import_read_v2 | council ADEQUATE, unrun | `ddeb5f5fc2a1`, fbceb001 | operator runs, I read back, answer T to zeonewsroom | Architect pages, operator |
| host_health_read_v3 | council ADEQUATE, NOT HARNESSED, unrun | `aab9e607a63a` | operator runs beside the hold-clear line | Architect pages, operator |
| hold 20261027T111355 | open | consumer state read 17:18Z | clear by the operator's line, one retry | Architect, operator |
| revise @3 to @4, host facts, vault lines | council ADEQUATE, on the page, no RESULT seen | checkpoint 2026-10-27 | operator RESULT lines | operator |
| 7 reissued E23 lines | unread by council | checkpoint 2026-10-27 | council read before any page | zeocouncil |
| Caddy install line | not started | measurement procedure v2 | after host facts prints the production version | operator's decision |

## Dependency actions
Architect and zeoconnect received every artifact above as new messages and acknowledged (`ans_7808d7a8`, `ans_19ac131f`). No unresolved council finding on these.

## Continuation
No running job and no registered wake; resumption is by incoming mail (the Stop-hook digest wakes the session). Exact resume action: read the operator's RESULT lines when the Architect forwards them.
