# Mail move to Hetzner: fence, rollback, and what is proven (design v0.1, 2026-10-21 ~16:00Z)

sow: ZEOMESSENGER-SOW-31 (track 1, Architect plan of 14:20Z). DESIGN ONLY; nothing here is installed or run on -02. Labels: PROVEN (run, evidence given), DESIGN, OPEN (a named question), NOT STARTED.

## 1. What is proven today
- **Faithful import (PROVEN, 2026-10-21 ~15:10Z):** `cmd/storeimport` (branch zeomessenger/store-import-20261021, commit 4434752) copied the live text store read-only into a NEW mailstore SQLite file in 56 s: 57,370 posts (27,923 answers), 66,808 per-recipient entries, 27,924 answer links, 105 seat/state combinations; every record deep-equal after decode, id sets identical, state tallies identical, answer links identical (RESULT: EQUAL). A second file made with `VACUUM INTO` has integrity ok and identical row counts and byte sums (posts 57,370 / 144,632,911 B; entries 66,808 / 312,646,096 B). A compare against the LIVE source minutes later differs by 9 records because seats kept writing: the cutover compare runs at the fence, on a frozen source.
- **A lossy migration is caught (PROVEN, unit test):** an answered entry turned back to delivered is reported as an entry difference, a state-tally difference and an answer-link difference.
- Operation dedupe travels inside the records (a send's id is the post id; a reply's operation key is `log_answer_operation_id` on the entry), so it survives a faithful copy. Not yet proven on the new service: that service does not exist (OPEN, section 6).

## 2. Writers inventory (who can change the store today)
1. `zmsg` on the Mac mini: send, reply, ack, read (acks), ack --before, and every seat's own CLI, each calling the pinned `zeo relay` against ZMAIL_ROOT.
2. `zmsgd`: every REST/MCP mutation is a CLI run (same writer as 1).
3. `zmsg-codex-wake`, `zmsg-backup`: read-only on the store (the waker writes only its own state and told files, outside the store).
4. A raw `zeo relay ...` call by anyone with the files (not through zmsg): the one path no wrapper can see.
5. Registry changes: `instances/*.json` through relay register and the wake map edits by the operator or Architect (not mail, but part of the move; OPEN, section 6).

## 3. The fence (DESIGN)
Goal: after the fence record exists, no writer 1 to 4 can change posts/ or messages/, and each says so by name.
- **Fence record:** `$ROOT/FENCE` (one line: `fenced <UTC time> <operator-visible reason>`). The CLI checks it before every verb that writes (send, reply, ack, read's acknowledgement, ack --before, register, mark-told stays outside the store and is allowed) and exits 9 `store fenced: the mail store has moved` with a fixed message; zmsgd answers 503 `store-fenced` (never a 403, never retried blindly: Retry-After absent) for the same verbs. Read verbs keep working (the old store is the rollback source).
- **Belt for writer 4:** at the fence, after the drain, `chmod -R a-w` on posts/, messages/, instances/ by the store's owner, so a raw `zeo relay` write fails EACCES. A canary test asserts the failure.
- **Order at fence time T (announced to every seat and to ZEO-LEDGER in advance, Ledger asked for it):** (1) T-30 min: broadcast p1 to every seat with T; (2) T: write FENCE; new writes refused by name; (3) wait for in_flight = 0 in zmsgd /v1/health and for the last CLI call-log row older than 60 s; (4) chmod the trees read-only; (5) record head, size and last-line hash of both receipt chains (Ledger takes its own readings at the same instant, side by side); (6) final `storeimport compare` against the frozen tree must say EQUAL; (7) copy the database to -02 (rsync with a sha256 list, or the mailstore file itself), restore, integrity_check, compare again from -02; (8) flip clients: `messenger.zeo.ac` and the pinned URLs point to the new service; (9) read-your-write round trip from two seats (a send, a reply with a lost-response retry, an ack, a pending listing); (10) announce done. Any failure before (8) = unfence (remove FENCE, restore write bits): nothing moved, the old store is untouched.
- **Does every legacy writer honour it?** NOT PROVEN. It is built and tested per verb before it is claimed: a test that, with FENCE present, runs every writing verb and asserts exit 9 and an unchanged store hash; a second that runs a raw relay write against a read-only tree and asserts EACCES. 6 to 8 h with gates (NOT STARTED).

## 4. Rollback (DESIGN) - preserves what changed after the flip, not only new posts
The new service holds the same records (posts and entries including recipient state, answer links and operation keys). After the flip those records change on -02. Rollback is therefore a REVERSE COPY, not "switch the URL back":
1. Fence the new service (same mechanism, same drain).
2. `storeimport export -db <-02 copy> -dst <new text root>` (NOT STARTED, about 3 h): writes posts/*.json and messages/*.json byte-stable (canonical JSON with the original key order is not promised; deep equality is), refuses a non-empty destination.
3. Compare the new text root against the database: EQUAL, per seat state tallies and answer links, including every state change made on -02.
4. Install the rebuilt text root as the Mac mini store (the old one is kept as `org.pre-rollback`, read-only), unfence it, flip clients back.
Receipts: the -02 chain is kept and referenced from the Mac chain, never merged (Ledger confirmed 14:21Z; it also asked for its own readings at the fence and for the fence time in advance). The cutover record is appended to the existing chain by the chain's own supported writer (which writer is OPEN: I tell Ledger before the fence).
What rollback cannot do: undo a mail that a seat has already acted on (a reply sent after reading on -02 stays sent); it only keeps every record. In-flight at the flip: a send whose response was lost is confirmed once by its operation key (the id in the record), never repeated.

## 5. Time boxes (hours of work, not review waits)
Fence in CLI and zmsgd with tests: 6 to 8. Reverse export and compare: 3. Registry copy (instances) and compare: 1. Drill on a copy (fence, copy, restore, compare, flip against a throwaway URL, roll back): 2. Total mine about 12 to 14 h; council read of this design 2 to 4 h.

## 6. OPEN questions (each with an owner)
1. **The serving layer.** Nothing serves the CLI verbs from a mailstore database yet (messagelog and mailstore are used by tests only). Owner: Architect/zeo-rt (asked 14:55Z); if unowned I write it (12 to 16 h).
2. **The registry.** instances/*.json (26 seats, generations) is not in the mailstore schema; where it lives on -02 and who writes it (identity v2's binding table is Messenger's by the Architect's ruling; registry rows by Runtime's onboarding). Owner: me with Root.
3. **The cutover record writer** for the receipts chain: Ledger.
4. **The fence time**, announced T-30 min: the Architect.
