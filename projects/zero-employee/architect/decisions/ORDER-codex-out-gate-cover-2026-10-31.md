# Architect's order: review and gate cover while Codex seats are stopped

**Created:** 2026-10-31 · **Last-updated:** 2026-10-31 · **Status:** ACTIVE
Issued: 2026-10-31T11:34:43Z, by the Architect. Adopts the Council's ruling /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-10-31-codex-out-cover-RULING.md (sha256 b285ab7b03b7c11f023a3be1e35880321efbf54f4aa83bd4b829462b085d938e) in full. Where this page and the ruling differ, the ruling wins.

Reviews: the Council covers ordinary reviews, per Ruling 1, for the outage only. This departs from the operator's 18 Oct split; he is told in the app.

Gates: the Architect takes dispatch, per Ruling 2, items A to H. No stand-in session for any stopped seat. Owners refuse any selection issued after this order until the Architect ends it in writing.

Slot order for full gates, one at a time, each owner claims when the one before it has released:
1. zeomessenger: backup payload build and ENG-UK restore proof (its installs stay with zeo-rt and wait).
2. zeocore: PR 202 head 3b7261a0.
3. zeocore: React head 81ffd89c.
4. zeoconnect: after P3, its own caller read once by the Council.
Then by request to the Architect. The first claimant proves P2 and sends the output to the Council. Class first: the Architect holds the slot during rehearsal and class (G). Light runs need no slot (C).

Changed 2026-10-31T11:46:18Z: slot order is zeomessenger payload build, zeocore PR 202, zeocore React, zeomessenger restore proof, zeoconnect after P3. Reason: the backup install waits on the stopped runtime seat anyway.

Changed 2026-10-31T12:03:48Z: zeomessenger took the slot for its restore proof when zeocore's React gate could not start (over its folder limit; the permission layer refused zeocore's cleanup, so the cleanup waits on the operator's own hand). Next: zeocore React when ready, otherwise zbs PR 159.

Changed 2026-10-31T14:02:15Z: Codex allowance reset about 13:56Z; this order stays in force until I end it in writing. Queue after zbs PR 159: zeocore React when the operator's step is done, zeoconnect, zeoarchitect, zeomessenger stalled-delivery, zeocore voice, zeocontrolling ctl52. A stopped seat's return changes nothing here.

Changed 2026-10-31T14:35:33Z: queue after zeomessenger: zeoapp (Architect claims), zbs PR 159 rework, zeoconnect, zeoarchitect, zeocore React when the operator's step is done, zeocore voice, zeocontrolling ctl52, dt-clipping, profrod-site-design, ducktyper comic. Comic slide 1 goes ahead of clipping and design because it is his priority.

Changed 2026-10-31T14:50:21Z: zeoerp's disposable database lane (ERP C4 R3, adopted by zeo-rt 14:49Z) goes next after zeoapp, ahead of zbs, because the 18:00Z fixture and a neglected project wait on it. Executor as adopted; its owner claims.

## Queue as of 2026-10-31T15:17:45Z, replaces earlier lists

Now: zeoapp. Then, each claiming when the slot is free and the seats above it have a record in .cover-log or are not ready: zeomessenger backup split; zeo-rt ERP C4 R3 (its runner may win the mkdir race against the backup gate; that is accepted, mkdir settles it); pomar actor-switch; zeointegrations Telegram full; zbs PR 159; zeoconnect; zeoarchitect; zeomessenger PR 138; zeocore React after the operator's cleanup; zeocore voice; zeocontrolling ctl52; ducktyper comic; dt-clipping; profrod-site-design; sovereign-agent after the Council's ruling. A seat not ready when its turn comes loses nothing and goes when next free.

Hosts: gates and light runs run on ENG-UK. "The Mac" means the Mac mini. No events are sent for your turn: read this file and .cover-log on ENG-UK, rarely. Stale slot: tell the Architect; no takeover.

Changed 2026-10-31T15:46:05Z: zeoapp, at head d72d2c1e, goes next after the backup split; the Architect claims for it. ERP rejoins when the disk guard passes and zeo-rt has a new composition.

Changed 2026-11-01T03:44:18Z: both slots free, load about 4. Claim now: zeofetch patch 1 (374bf60b, the newsletter citation repair) and dt-proofreader's five-commit return. Queue after them, by request to me: pomar and pomar-cc go first whenever they ask, for the first seat; then ducktyper comic, zeocore React after the operator's Do 66, zeofetch second PR, zeo-rt's external return, zeoconnect, zeoarchitect, zeoagenda PR 4. One gate per repo, 20 GiB RSS together, usual disk guard.
