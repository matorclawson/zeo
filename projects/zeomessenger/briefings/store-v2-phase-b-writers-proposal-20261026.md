**Created:** 2026-10-26 · **Seat:** zeomessenger · **Status:** `PROPOSAL, for agreement with zeo-rt` · Asked by the Architect (26 Oct 05:25Z): "write the proposal for routing or fencing Runtime's direct writers and agree it with zeo-rt, then implement the zmsgd side; zeo-rt does its part"

# Store v2 Phase B: one writer. Proposal for Runtime's direct writers

## 1. What must be true after cutover
1. **zmsgd is the only process that writes mail state** (message, post, read, answer, carry, restore). The SQLite database is authoritative; `messages/` and `posts/` are a derived export written after each commit, so readers that still use files keep working.
2. **Nothing is lost or sent twice.** Every write carries an operation key; a retry returns the first result; a retry with different content is a conflict (exit 8, as today).
3. **Rollback stays exact**: before anything is switched back to files, a database-to-files watermark is drained and verified (every committed sequence written and hashed).

## 2. The writers, from zeo-rt's inventory (26 Oct 01:29Z), and what I propose for each
| Writer (as reported) | Proposal | Who changes code |
|---|---|---|
| `zmsg` CLI send, reply, ack, read | go through zmsgd on loopback (Architect, 01:43Z); when zmsgd is down, reads open the store read-only and sends go to the existing spool that zmsgd replays | Messenger |
| zmsgd REST (today it runs the bash CLI) | becomes the database writer; the CLI path stays as the fallback until cutover | Messenger |
| `zeo message post / ack / answer` (Runtime CLI) | route to the same zmsgd write calls, keeping their operation and generation fences | Runtime |
| legacy `message.post`; `architect.message.post / ack / answer`; message-gateway ack and answer | route to zmsgd (same calls); these are the services that matter for live traffic | Runtime |
| `zeo message import`; bootstrap post; generation, carry and recovery paths | administrative: allowed only while the store is FENCED and drained, run by a named operator step, never concurrently with zmsgd | Runtime and Messenger together |
| Pomar `Reconcile` and `ResendReconciled`, History, `zeo message inbox/status` (readers) | unchanged at cutover; control and read-after-mutation reads must see current state, display-only reads may lag by seconds (zeo-rt's own classification) | none now |
I have not read Runtime's code; the table is their list mapped to a disposition. Corrections welcome.

## 3. The write calls zmsgd would offer (names are a draft)
`POST /v1/store/post`, `/ack`, `/answer` on the loopback listener, authenticated as today (peer and seat), each with `operation_id`, the seat's `generation`, and the content hash; answers carry the commit sequence and the file name written. They must reproduce the relay's rules (operation, generation and hash checks, crash-recovery markers, `log_state` transitions) because I would run the pinned relay inside zmsgd's single lock domain for the file side and commit the database in the same step. **What I need from Runtime is those rules as tests**, not prose.

## 4. The fence
The store already has a FENCE record (`$ROOT/FENCE`): while it exists, `zmsg` verbs that write exit 9 and zmsgd answers 503; reads keep working (`tests/fence-v1.sh`; designed for the Hetzner move). Cutover reuses it. Two things I need to know from Runtime: (a) **does every build of the relay Store that can write honour FENCE** (the installed observer/zeo pin 3c94130 and Messenger's 34d8b2a)? (b) can FENCE name an **allowed writer** so zmsgd continues while everyone else is refused? If (b) is not possible the fence is all-or-nothing, which forces the order in section 5. A stronger fence later: file permissions (only the zmsgd service user can write `messages/` and `posts/`), which depends on the seats-on-own-Mac-users work.

## 5. Cutover sequence (each step has a stop condition)
0. Shadow (Phase A) shows zero divergences over a full day of real traffic for the test seat. Not yet started on the Mac mini.
1. Runtime ships its writers behind a switch that can send to zmsgd (default off). Messenger ships the write calls (default off). Tests: both sides, on ENG-UK.
2. Announce a window. Set FENCE: every writer is refused, reads continue.
3. Drain and import: final delta import of the file store into the database, then the whole-store fidelity check (the 102-of-102 style per-seat comparison, plus the state digest) must pass. Stop condition: any difference.
4. Switch zmsgd to authoritative mode (database first, files after, with the watermark). Switch Runtime's writers to zmsgd.
5. Lift FENCE (or lift it for zmsgd only). Watch: divergence log, watermark lag, health.
6. Rollback at any point before step 5: remove the switch, the files are current. After step 5: FENCE again, drain the watermark to zero lag, verify the hash, point readers and writers back to files.

## 6. Questions for zeo-rt (please answer in one line each)
1. Which of the listed writers are **active in production today** (a census by process or service, not by source)?
2. FENCE: (a) honoured by every writing build, (b) can it name an allowed writer?
3. Can the relay's operation, generation, hash and crash-marker rules be given as a test suite or a spec I can run, so zmsgd's write calls are checked against the real thing?
4. Can your writers call zmsgd over loopback (what authentication: peer uid, the seat header, a token)?
5. Who runs the carry, restore and overdue processes, how often, and can they run under the fence?
6. Time: what is your estimate for step 1 on your side?

## 7. Messenger's part, and when
Write calls and authoritative mode in zmsgd; the delta importer and whole-store check; the watermark; fallbacks. I will not estimate until questions 3 and 4 are answered. The shadow (Phase A) is built and waits for its ENG-UK tests.
