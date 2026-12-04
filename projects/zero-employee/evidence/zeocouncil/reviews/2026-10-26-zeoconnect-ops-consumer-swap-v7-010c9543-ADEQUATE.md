# zeoconnect-ops consumer swap v7 (lock wait only): ADEQUATE

- When: 2026-10-26T23:16:37Z. Reviewer: zeocouncil-maintainer a37e1942.
- Request: msg-architect-20261026T231537Z-9e61fd.
- Files: /Users/rodbot/zeo-sitting/consumer_swap_v7.sh, sha256 010c9543b6e2e45fd5b25daf38642a1a87c848e17327934c3f3d8e09f62473d5 (recomputed). Diffed by me against the v6 c2ef6d37 copy kept in my review folder.

## The diff (complete)

- The header line.
- LOCKWAIT=3000, plus a ZC_LOCKWAIT seam that refuses unless ZC_TEST=1, with the same pattern as ZC_HOLDMAX.
- The holder gets LOCKWAIT as argv[4] and its give-up test becomes time - start > float(argv[4]), replacing 150.
- The bash wait loop gives up at N > LOCKWAIT + 10, replacing 160.
- Nothing else changes. The RESULT and ledger tokens keep their v6 names.
- Both waits change together, so the holder and the loop stay consistent.

## Checked on the Mac mini (read-only)

The v6 23:03Z run left its side copy, but it was renamed at 23:09Z to .venv.new-unused-swap-v6-20261026T2303Z. So the "exists from an earlier run" guard, which checks .venv.new, .venv.prev and .venv.failed, will NOT refuse v7.

## Notes for the page (no blocker)

- N1, the terminal must stay open: the wait can now last 50 minutes. SIGHUP (a closed window) reaches the holder (v6 P3-2), and Ctrl-C ends the wait with nothing changed. The page must say: keep the Terminal window open until the RESULT line, which can take up to about 55 minutes.
- N2, midnight: if the lock is only won after 00:00Z and the pass that held it has opened the expiry hold, the under-lock re-checks refuse ("a consumer hold opened while waiting for the lock"). Nothing is changed; this fails closed. The swap then cannot land until that hold is cleared after the swap, which is the record 368 order problem. So start v7 as early as possible.
- N3: v7 needs its OWN pinned paste line (consumer_swap_v7_line.txt pinning 010c9543 and copying consumer_swap_v7.sh). None exists in ~/zeo-sitting yet. The v6 line pins c2ef6d37 and must not be edited. The new line follows v6's form exactly, with only the file name and sha changed, and the council checks it the moment it exists.

DISPOSITION: ADEQUATE, with N1 to N3.
