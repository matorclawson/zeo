# zeoconnect-ops consumer swap v6: ADEQUATE

- When: 2026-10-26T20:36:00Z. Reviewer: zeocouncil-maintainer a37e1942. Author: zeoconnect-ops.
- Request: msg-zeoconnect-ops-zc-ops-swap-v6-20261026. The Architect's asks: msg-architect-20261026T202532Z-6e0d60.
- sow: zeoconnect-ops-SOW-12.

## Files read

All are from records commit d2d62e52c13f3f4ab061e6519a9ed25364006027, projects/zeoconnect/scripts/zeoconnect-ops/consumer-swap-v6/. Every sha256 was recomputed by me and equals the mail:
- consumer_swap_v6.sh c2ef6d37ee017c41b9f45106bf1bc3cfc43b2234aa49364351baa058eba269ce: read in full, 279 lines;
- consumer_swap_v6_line.txt 4a1154ec4978a1f1f1608b4031c9001285d617518753abd56ecc03e313915ed4:
  - one line, 0 '||', 0 double spaces, ASCII;
  - it hash-checks the staged script (c2ef6d37), runs it from a temp copy, and prints a RESULT on every branch;
  - one @PAGE_REF@ placeholder, which the script refuses while unfilled;
- tests/test_consumer_swap_v6.py b4c47f3f;
- evidence/harness-run-enguk-20261026.txt ddea432a: 15/15 PASS, EXIT=0. This is the author's run on ENG-UK; I did not run it.

Compared against: swap v5's mini half, mini_session_v5.sh a2dc5ca9 at de98c5e1 (ADEQUATE 2026-10-24T23:36Z).

## Source checks at zeoconnect 60b32f27 (git, by me)

- 60b32f27 is the #275 merge: parents 2856e8a0 (#274) and 429d6a5b. Its tree is 14db49a8, the reviewed #275 tree.
- The consumer pass takes state/lock with flock(LOCK_EX|LOCK_NB) (state.py:134-146), and engine.run_pass returns "busy" when the lock is held (engine.py:138-140).
  - So the script's flock holder on the same file excludes passes. It is the same lock family; this is not a POSIX lockf.
  - No pass can wait on the lock and then resume with a mix of old and new code.

## The Architect's points

- Same lock: yes, the same state/lock flock holder as v5. It waits 150 s at most for a running pass and holds for at most 240 s. It refuses (LOCK-LAPSED) unless at least 90 s are left before the swap.
- .venv.prev kept: yes.
  - mv V -> .venv.prev, then .venv.new -> V.
  - Any failure after the swap, and an INT or TERM, swap back while the holder still holds the lock. The swap-back happens in finish() before the holder is killed.
  - The swap-back is read back against OLDVER.
  - The script never removes .venv.prev, .venv.new or .venv.failed, and refuses to start if any of them exists.
- Readback of the new constant: yes.
  - The wheel's single INTERIM_EXPIRES line must equal the pinned line before anything is built.
  - The side build must read 2026-10-30T00:00:00+00:00 before the lock is taken.
  - The live venv must read it again after the swap, along with the version 0.1.99 and run, hold and status --help.
- One clean pass and no hold:
  - The script refuses while any hold is open or any intent has no receipt.
  - It re-checks holds, intents, the host files and the installed version under the lock.
  - It fails if the hold directory listing changes across the swap.
  - It never opens or clears a hold.
  - The clean launchd pass AFTER the swap is outside the script. It stays on the Architect's readback, as the author says.

## Findings (none blocking)

- P3-1: the success path does not re-check that the holder is alive after the readbacks.
  - The lock check runs only at :242. The readbacks take seconds against a 90 s margin.
  - If it ever lapsed, a pass would simply run the new code.
- P3-2: SIGHUP (a closed terminal) also reaches the holder. A non-interactive script's background job ignores only INT and QUIT, so a swap-back after HUP may run without the lock. This is unchanged from v5. The page should say: keep the window open until the RESULT line.
- P3-3: the version gate is "!= 0.1.99", not "older than". Installed is 0.1.71, per the author's fixture.
- INFO-1: the line runs /usr/bin/python3 -I on the Mac mini, for the wheel check and the lock holder, as v5 did. The python rule binds the seats, and this is the operator's attended line. Same precedent as v5.
- INFO-2: a launchd pass that fires in the instant between the two mv calls cannot exec the consumer (ENOENT). It touches no state, and the next pass runs normally.

## Order on the page (unchanged from the author)

1. The 0.1.94 apply-and-clear line. The script refuses while its hold is open.
2. This line, before 23:30Z.
3. The Architect's readback: one clean pass in consumer.log, no new hold, the ledger line CONSUMER-SWAP-V6 OK.

A FAIL before the swap says that nothing changed, and is safe to re-run.

DISPOSITION: ADEQUATE.
- Pin: line 4a1154ec4978a1f1f1608b4031c9001285d617518753abd56ecc03e313915ed4 and script c2ef6d37ee017c41b9f45106bf1bc3cfc43b2234aa49364351baa058eba269ce.
- No v7 needed.
