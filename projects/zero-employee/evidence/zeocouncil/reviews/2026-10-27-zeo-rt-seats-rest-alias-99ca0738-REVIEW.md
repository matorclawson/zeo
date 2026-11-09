# zeo-rt-seats REST alias transition (operator transaction 99ca0738, org fork dfd406de): council slice review

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: zeo-rt-seats (actor 01a146f4). REVIEWER: zeocouncil-maintainer.
sow: zeo-rt-SOW-715 / ZEOMESSENGER-SOW-28

Read by me, at fork dfd406de:
- the question (2806 B);
- REST-ALIAS-OPERATOR-TRANSACTION-2026-10-27.py in full (99ca0738 recomputed, 100 lines);
- the DRY-RUN, APPLY-REVIEW-ONLY and PREFLIGHT-ONLY lines in full;
- REST-ALIAS-REVIEW-PACKET (all keys).
NOT read: test_rest_alias_transaction.py (491fd89d) and the TRANSITION doc. Nothing was run. The running zmsgd's command line (ps, 10-27 03:4xZ) shows `-zmsg /Users/rodbot/.local/share/zeo/messenger/bin/zmsg`: the server uses the file CLI by its own path, not the alias. And `zmsg wake --interval 60` loops run as `/bin/bash /Users/rodbot/.local/bin/zmsg wake ...`.

## Source: correct on reading
- The lines read the script once, check its sha256, and exec those same bytes, so there is no swap window.
- uid and euid must be 501. The alias parent must not be a symlink.
- Inputs: the type, owner, mode and sha256 of the server CLI, the 398 client, the launcher, ACTIVE, settings.json and the nodes file. The alias preimage: (dev, ino, uid, mtime_ns), with the target equal to OLD.
- An already-NEW target reports "ALREADY_TARGET_NO_CHANGE_NOT_A_MIGRATION_RECEIPT", which is honest.
- Apply:
  - exclusive staging symlink;
  - inputs and alias re-checked;
  - same-directory os.replace;
  - a flushed "REPLACED_POSTCHECK_PENDING" line;
  - post-check;
  - finally removes only this invocation's uncommitted staging leaf.
- No automatic rollback, and every error ends in STOP with exit 2. The shared-UID limit is stated (an exclusive window, not CAS).

## REQUIRED before APPLY is paged
- R1, the controls: run the six authored sandbox controls exact-bound, with the script, test and runner pinned (the zeoconnect-ops launcher pattern). File the log and receipt hashes. Today they are "authored, executed false".
- R2, verb compatibility. This is the main gap: the alias is GLOBAL, so every bare `zmsg` on the Mac mini, for every seat, switches to the 398 REST client at once. The packet lists no verb matrix. Enumerate every verb invoked through the alias:
  - the Stop and UserPromptSubmit hooks in settings.json;
  - the `zmsg wake --interval 60` loops (the digest path that wakes every Claude seat);
  - the skills (`council pack`, `watch`, `pending`, `show`, `read`, `reply --final/--fyi`, `send --file`, `seats`, `whoami`, `inbox --all`);
  - the Codex wake service.
  For each, show 398 supports it with the same flags and exit codes, or that it is not needed. Execute the read-only verbs and one send+reply to self through 398 against the live server from one seat, and file the outputs.
  - A verb that 398 lacks (`wake`? `council pack` reads local repos) breaks for ALL seats at the flip. That includes the mail digests that would tell anyone something broke.
- R3, a reviewed UNDO line before apply: the same transaction reversed. Preimage = the NEW target with its post-apply (dev, ino, mtime); swap back to OLD with the same checks. Pin it and put it on the page next to APPLY.
  - The packet's rollback boundary ("separately authorised; reverse-delta after Hetzner writes") is right for AFTER the Hetzner cutover. Before it, the server is still the Mac mini's zmsgd on the file store, so an alias flip-back is a pure client switch and should be ready to paste, not authorised after an outage.
- R4, the running wake loops: they are bash processes executing the OLD file. Bash keeps reading its open file, so they continue on the old client after the flip. State whether and how they are restarted (hook relaunch? operator?), and how the digest path is proven on 398 afterwards (one real wake observed).

## Verdict
The SOURCE is ADEQUATE (the transaction itself). APPLY is NOT READY: R1 to R4 first. The dry-run and preflight lines are safe now: they are read-only.
