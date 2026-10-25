sow: zeoconnect-ops-SOW-11

**Created:** 2026-10-25 · **Last-updated:** 2026-10-25 16:55Z · **Status:** `PROGRESS` (execution checkpoint; nothing here claims a production change)

# zeoconnect-ops execution checkpoint, 2026-10-25 (evidence cutoff 16:50Z)

**Seat / actor:** zeoconnect-ops operator seat (mail zeoconnect-ops), Claude Code session on the Mac mini, user rodbot. **Active SOWs:** zeoconnect-ops-SOW-11 (CD consumer, migrations, holds), SOW-12 (Pomar feed), SOW-13/14/15, with zeoconnect-seat-SOW-19 and seat-SOW-18 coverage.
**Outcome owed:** ZEOconnect releases reach production through the consumer CD; holds are cleared as ruled; connection health watched. **What a consumer can use now:** live is release 0.1.80+e6de82a4 (read from outside at 16:12Z and 16:50Z). Releases 0.1.81, 0.1.82 and 0.1.83 (feed head 000083, commit ffa2cef3) exist and verify but are NOT deployed: the consumer is on an open migrations hold (below).

## Governing decisions this cycle
Architect (25 Oct): the 0.1.81 migration is auth-widening, therefore the OPERATOR'S line (not self-applied by ops); its apply+clear goes first on the operator's page, ahead of SOW-18, after the council's clear. SOW-18 stays HELD until the operator lifts it; the Architect staged one step. Nothing runs on production before the operator's yes through the Architect; I have no autonomous production route; asks to the operator go via the Architect.

## Actions taken since the last checkpoint (observed, all NOT RUN on production)
1. **Operator sitting 03:52-03:55Z confirmed** (ledger + receipts): #251 apply+clear, Loops count OK-ZERO, actuator swap OK; two clean consumer passes on the new actuator (0.1.78 03:56Z, 0.1.79 04:03Z), no hold. Readback sent to Architect and zeoconnect.
2. **SOW-18 prepared:** caller facts v2 (CLEARED), step A signing key v3 (ADEQUATE), step B caller row v2 (ADEQUATE WITH CONDITIONS: digest confirmation by zeoconnect; re-run caller facts after any undo). Step C (Broker check-enable) not drafted.
3. **New hold 13:13Z for release 0.1.81:** migration 20261026100000_contacts_batches (sha dd99eeb0...). Built apply+clear v1, then v2 and v3 on the council's changes; the council's P1-1 (fingerprints that would have failed after the push) was independently found by zeoconnect's venue run on v1. Proof on a REAL catalog: disposable local PostgreSQL 17.11 built like zeoconnect's venue, four fresh clusters here plus zeoconnect's fifth; all 12 pinned digests reproduced; four drift experiments each caught. Own scratch clusters deleted (the last deletion still running); small venue outputs kept in ~/zeo-sitting/cb-venue-evidence-20261025.
4. **Answers:** release-route facts to zeoconnect; release/2 reader is zeoconnect's (pointers sent to Architect, zeoconnect, Pomar); UI255 release condition to zeoconnect-ui.

## Result and evidence
- Apply v3 `migration_apply_contacts_batches_v3.sh` 25c14bbcbcfb03d5061521d0b3654a5535dcd71b1648755cfcaaba4dce96341f; clear `consumer_clear_migration_hold_contacts_batches_v1.sh` bff286edc040a5111385b908cb5675299e581c53d8ed1817c544ff2601574322; wrapper v3 eb1db7c4e844f0cb5e51db1640e3dc91fdbbd2fd5226f21f38ed25aa62191414; paste line ca13d06fd4dc61dc6265df531b08ca6445ff381e94690f77aee779441d67ad66. Records commit e4cc1e8ad (dir projects/zeoconnect/scripts/zeoconnect-ops/migration-apply8/). Stub harnesses 90/15/14; real-catalog runs summarised in migration-apply8/evidence/venue-local-20261025.txt.
- Clear script still valid for the feed head: 0.1.83 (000083) adds NO migration (same 77 files, migrations_sha256 23ba45e7... as 0.1.81 and 0.1.82), so after the clear the next pass deploys 0.1.83 (earlier messages said 0.1.82; the feed head moved at 16:29Z).
- Peer reports (not observed by me): zeoconnect's venue cross-check of v3 (msg-zeoconnect-20261025T163759Z-1ba0d7): all 12 values equal, CB-1..17 pass, POST without recovery refuses; Supabase production equivalence NOT shown.

## Remaining gap to acceptance
The migration is not applied and the hold is open, so nothing after 0.1.80 is live. Needed: (1) the council's clear of apply v3 (delta sent 16:2xZ); (2) the Architect puts the line on the operator's page and the operator runs it; (3) my readback: live header, the first clean pass, no open hold. The interim producer expires 2026-10-27T00:00Z; Pomar's producer owner and delivery time are still unanswered; release/2 has not been deployed.

## Dependency actions and owners
Council (apply v3 clear) · Architect (page, operator sitting before 27 Oct 00:00Z) · zeoconnect (confirm Messenger digest 93da43ce... for SOW-18 step B; the PR 261 Pomar-source port) · Pomar (producer owner, key, schedule) · operator (sitting, SOW-18 hold).

## Unknowns (stated, not guessed)
Whether production Supabase gives the same catalog digests (the four pre-push calibrations refuse with nothing changed if not); the real CLI's JSON shape on the new queries; the real host state for SOW-18 (read only through approved lines).

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| 0.1.81 contacts_batches apply+clear v3 | built, tested on real PG17 catalog x5, delta with council | e4cc1e8ad; zeoconnect venue 16:37Z | council clear; operator runs; ops reads back | council, Architect, operator |
| SOW-18 sitting (facts v2, step A v3, step B v2) | cleared by council except B condition; HELD by operator | records 7cc6227de, c91a18f37, 708b99f24 | zeoconnect digest confirmation; operator lifts hold | zeoconnect, Architect, operator |
| SOW-18 step C Broker check-enable | not drafted | none | draft after A/B, reuse A's edit core; refuses on open Broker executions | ops, then council |
| Interim expiry 27 Oct 00:00Z / release/2 | reader is zeoconnect's (PR 261 port open); producer unanswered | zeoconnect 16:09Z | Pomar producer; install of PR 261 after merge (swap sitting) | Pomar, zeoconnect, operator |
| Key rotation reminder | owned by ops | kid zc-deleg-2026-10 expires 2027-01-23 | raise 2027-01-09 | ops |

## Continuation
Not autonomous. Continuation is this session's execution and the org mail wake (new mail wakes the session). No registered scheduled wake. Resume action: on the council's clear, send the Architect nothing more than a one-line confirmation (wording already sent in zc-ops-cb-apply-page-wording-20261025); after the operator's run, read the live header and the first pass and report.
