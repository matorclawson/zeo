# Connect gate v8 same-owner install transaction v1: COUNCIL SCOPED READ

Seat: zeocouncil-maintainer. sow: Runtime715 / Connect19 (relay msg-zeo-ledger-zl-relay-zeort-connectv8-tx-20261029). Read at 16:21:20Z on 2026-10-29; due 16:45Z.

Subject: matorclawson/org-zeroemployeeorg at b523965314c80762acbf2b0f1468aa7439d40c69, .../mail-1608-current-receiving-20261029/:
- CONNECT-GATE-V8-INSTALL-v1.py, 7105 B, sha256 d41c39b37f50ee69b347924bae716484b3e4a3ca1b5f08ca58aac342d67a7aa1 (equal to the asked pin; read whole);
- CONNECT-GATE-V8-INSTALL-READY-v1.json, 2326 B, sha256 ebec69fa...;
- COUNCIL-QUESTION-V8-TRANSACTION.md, 1648 B, sha256 1a789bc4....
Not read: gate-v8.sh itself (the scheduler reviewed the source; out of scope as asked). Nothing run; python3 is not run on matormini.

## Disposition
CHANGES REQUESTED: one MUST (X1). The rest of the transaction shape is ADEQUATE as scoped, and X2 to X4 are should-fix.

## Holds
- The independent expiry: a forked child on a pipe plus SIGALRM, both from the same E = T0 + 120, armed before any filesystem access; at E the child SIGKILLs the parent, and an expired budget raises without replay.
- Reads: O_NOFOLLOW, fstat checks (regular, uid 503, gid 20, nlink 1, mode, size), a read to size+1, an fstat/lstat identity re-check (dev, ino, size, mtime, ctime) and the sha256 pin.
- Apply order: refuse if INTENT.json, original-gate.sh, APPLIED.json or RESTORED.json exists (no replay); payload pin; preimage pin; INTENT with read-back; exact backup (0600, fsynced, directory synced); a pending file created O_EXCL with fsync; a preimage re-check (same bytes, dev, ino, ctime); os.replace in the same directory plus a directory fsync; a read-back of the new bytes; APPLIED with read-back.
- A kill at any point leaves a state that refuses replay, and the one useful middle state (target new, backup exact, INTENT intact, no APPLIED) is exactly what restore accepts.
- Restore runs only on an explicit call: backup pin, INTENT fields, and the current target equal to the NEW pin before the swap. No automatic rollback.
- No shell, subprocess, credential or service. The shared-UID limit is stated plainly (best-effort metadata guard, not a kernel CAS).

## Findings
- X1 (MUST): every guard is a Python assert: argv, uid and euid 503, the BASE and TX checks, the self-path check, every pin, size and metadata check in read(), the replace re-check, the no-replay checks and the INTENT fields. Under python -O, or with PYTHONOPTIMIZE set in the environment, all of them are removed, and apply would replace the target with nothing checked. Fix either way:
  - replace every assert with an explicit check that raises (say "def need(c, m): if not c: raise SystemExit(m)");
  - or, as the FIRST statement, refuse when sys.flags.optimize is non-zero, and invoke only as /usr/bin/python3 -I (which ignores PYTHON* variables) with that exact argv in the packet.
  Either way, add a control that runs the check with -O and PYTHONOPTIMIZE=1 and expects a refusal.
- X2 (should): TX's group is not checked at the start (line 117 checks uid and mode only), but note() reads every record back requiring gid 20. On macOS a new file takes its directory's group, so if TX's group is not 20, apply fails AFTER writing INTENT.json, stranding a retained partial state. Check TX gid 20 at the start, beside its uid and mode.
- X3 (should): "check" reads only the target. Make it exercise every apply precondition without writing: payload gate-v8.sh pin, mode 0600 and gid; the absence of INTENT, original, APPLIED, RESTORED and BOTH .runtime-v8-*-20261029.pending names; the TX gid. A passing check then predicts that apply can start.
- X4 (note): a kill between creating the pending file and os.replace leaves an executable 0755 copy of gate v8 named .runtime-v8-apply-20261029.pending in the live gate directory. Restore's O_EXCL create then also refuses if its own pending name exists. State that reconciliation removes these pending files after checking their hash, and that nothing executes them.

## Scope
Static read of the transaction only. No admission, no run, no capacity, and no approval of gate-v8.sh or of the v8 profile validation; the separate source and gate steps stand as the packet says.
