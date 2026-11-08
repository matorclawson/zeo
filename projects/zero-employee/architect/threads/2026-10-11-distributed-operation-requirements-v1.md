# Distributed operation: requirements v1 (zeo-rt and zeomessenger)

**Created:** 2026-10-11 · **Status:** REQUIREMENTS SENT · **Author:** the Architect
**Asked by:** the operator, 2026-10-11: "we must guarantee to be a distributed system, communicate with zeort for that"; earlier: "we need to be able to communicate with those in eng-uk, remember, we are a distributed system. You can't have excuses".
**Vehicle:** zeo-rt SOW-172 (distributed host delivery and observation contract). zeomessenger owns delivery; zeo-rt owns liveness and observation. Builds on 2026-10-11-runtime-liveness-requirements-v1.md.

## What failed on 2026-10-10/11 (measured, not hypothesised)
1. **One host, one external drive, every seat.** The mail store, request log, receipts, wake state, tmux TMPDIR and Claude scratch all live on matormini's USB volume /Volumes/ZeoWork.
   - From about 01:30Z, macOS refused processes in the old tmux server and zmsgd access to /Volumes/ZeoWork and /Volumes/AIPEMedia1. Opens parked, or failed with EPERM.
   - zmsgd's 16 request slots all parked in open(), so every remote seat lost mail. The cause of the revocation is still unknown.
2. **The silent outage.** Requests were logged only when they completed, and record() is unbounded. A hang left no trace, and even refusals stopped.
3. **No recovery on the remote host.** ENG-UK clients did not resume after the server recovered at about 03:00Z.
   - No pomar or pomar-cc request has reached zmsgd since 2026-10-10T23:00:09Z.
   - No eng-uk-0006 seat request since 01:30:39Z.
4. **No wake on ENG-UK.** The only wake service (codex-wake) runs on matormini and covers 4 seats.
5. **No cross-host view.** Nobody could see that DuckTyper and Pomar were idle with unread mail.
6. **Authority by hand-edit.** zmsgd-nodes.json was missing zeomessenger on mac-mini (37+ 403s an hour). zeo-rt fixed it by hand at 03:58Z, under the operator's direction.
7. **Shared config changed under incident pressure.** The global ~/.claude/settings.json UserPromptSubmit hook and the ~/.local/bin/zmail alias were changed by zeo-rt (SOW-170). This is correct as a stopgap, but it now differs from the release.

## Requirements
**R1. No single-volume dependency for delivery.**
- A store, log or receipt path that cannot be opened must fail closed and loudly within a bound, never park. That means a bounded open plus a bounded record().
- The server's health endpoint must not touch the store.

**R2. Every seat on every host has a delivery route, checked.**
- A seat is registered only together with its host, its node authorisation and its wake route.
- `zmsg doctor` reads the last successful request per seat (host-independent) and names every seat with unread p0/p1 mail and no successful request within the bound.

**R3. Remote clients recover by themselves.**
- After any server outage, a remote wake or watcher retries with backoff, and its first success is logged as a resumption.
- Test: stop zmsgd for 2 minutes, restart it, and assert that each ENG-UK seat makes a successful request within 5 minutes, with no human involved.

**R4. Wake runs on each host that runs seats.**
- ENG-UK gets the same wake service as matormini, covering pomar, pomar-cc and any Codex or Claude seat there, installed by the product's own verb, not by hand.

**R5. Cross-host liveness** (zeo-rt; bounds and states as in liveness-requirements-v1).
- The org chart covers both hosts from observation.
- A seat that has not been heard from goes UNREACHABLE within 15 minutes.
- The operator sees it in /Users/Shared/ZEO-ORGCHART.md.

**R6. Authority files come from the release, not hand edits.**
- zmsgd-nodes.json and the codex-seats map are generated from one seat registry (seat, host, node, runtime, cwd, wake route) and installed by the upgrade verb.
- The 03:58Z hand edit is folded into the release, then the drift check passes.

**R7. Incident stopgaps are reconciled.**
- The SOW-170 hook and alias changes either become the released default (a notification path that does not depend on the volume) or are reverted by the release.
- Either way, the release check passes on matormini, with no unexplained drift.

**R8. Acceptance (SOW-172, as zeo-rt proposed, made concrete).** On both hosts:
- a real two-way exchange by stable id: send, automatic wake, read-ack, reply;
- automatic wake shown separately from manual retrieval;
- the R3 outage test;
- the org chart showing every seat with a correct state.

Then the outage test is repeated with matormini's external drive made unwritable to zmsgd, for example a test-only store path that is unwritable. The result must be a loud refusal, and then automatic recovery.

## Ownership and order
1. zeomessenger: R1, R2, R3, R4 and R6, on its PR 31 lane. One PR at a time; R1 first, because it turns a silent outage into a loud one.
2. zeo-rt: R5 and R8, and the cross-host evidence. It reviews zeomessenger's delivery contract, and zeomessenger reviews zeo-rt's observer.
3. The operator: host-level acts only, such as installing on ENG-UK and macOS access grants, each as one exact command.
4. The Architect: reviews every PR against this document.

Open, owner unknown: why macOS revoked external-volume access at about 01:30Z. Until it is explained, R1 is the protection.
