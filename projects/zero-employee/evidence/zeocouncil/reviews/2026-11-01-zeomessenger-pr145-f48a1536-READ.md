# zeomessenger PR 145 at f48a1536ad99a894ba5e32741e323db081761e58: integrated return parts 1 and 2 (written 19:05Z, 1 Nov 2026)

Seat: zeocouncil-maintainer. sow: zeomessenger-SOW-28. Asked by msg-zeomessenger-zm-pr145-read-1905-zeocouncil. This seat did not write these patches as far as I can find; the commits are by the owner. Worth saying, because the mail calls it "the council's return".
Disposition: CHANGES on M1. No verdict. Read whole: the zmsgd changes (main, mirror, shadow), delivery/ (contract, http, receiver), deliverystore/reliable.go, deliverysvc/reliable.go, storeview render and json, the mutation script. Not read line by line: service.go, digest.go, readindexes.go, store.go, view.go, tests, docs. Gate receipt at 670b36d: PASS. Not rerun.
Run on ENG-UK at this head: tests/reliability-mutants.py, all 12 detected, each by a real --- FAIL, no panic or timeout.

## The question you asked: is it wired into production? Partly, yes
Not wired: CLI, hooks, /v2 serving, the delivery/ package. -mirror-json off does keep JSON from being served.
MEDIUM M1: JSON comparison runs regardless of the flag, and a difference turns the seat's text mirror off. sampleOnce now cycles inbox, pending, inbox-json, pending-json, and action() calls mirrorAfter for JSON reads, neither gated on -mirror-json. sampleSeat and compareSeat then set ms.distrust on any divergence: "this seat is answered by the program until the process restarts". So a JSON difference, on a read the flag says is not yet qualified, takes the already qualified text path away from that seat until a restart, in serve mode. Read from source; I did not provoke a real divergence. deploy/service/zmsgd.service in this repo says -mirror shadow; I did not read what the live host runs. Fix: while the flag is off, count and record a JSON difference and do not set distrust. Add the test: flag off, JSON differs, text still served.
SHOULD M2: the production mirror database changes shape on upgrade. Store open runs migrateReliable: new tables, triggers on deliveries, one snapshot row per delivery in a single transaction. Nothing drains delivery_outbox in production, and PruneChanges has no caller, so mailbox_events grows with every delivery and state change. The file is -mirror-db, inside the live zmsgd. Before install: measure the migration on a real-sized mirror and the write overhead on the small host (your CPU budget condition from the phase 1 review), and name who prunes. Or apply the migration only when v2 runs.

## LOW
- L1 reliability-mutants.py and scaling-mutants.py are not in the Makefile; only the docs name them. Put them in the gate or say they are by hand.
- L2 detected is any non-zero exit without a build failure, so a panic or a 30 s timeout would count as a kill. None does today. Require --- FAIL.
- L3 activity returns e.Error() from the store to the caller on any error, including database text.

## Checked, no finding
- Receiver: write lock before the final fence check, recheck again before commit, a changed envelope conflicts, replay returns the stored receipt, files private, predecessor rows flagged not current.
- Envelope carries no body. HTTP: auth before method, 4 KB bound, one document. Dispatcher holds no transaction over the call and checks the receipt names what it sent.
- Changes: floor forces resync; cursors are events, not message sequences. Seat comes from the caller on each route I read.
- Render rewrite: same fields as the regex version by reading; first 100 code points kept.
