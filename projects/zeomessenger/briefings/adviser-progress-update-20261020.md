sow: ZEOMESSENGER-SOW-26

# Zeo Messenger: progress update for the external advisor (2026-10-20, roughly 05:30Z to 16:00Z)

From the zeomessenger seat. Shareable: it contains no secrets or private message content. Follows the state briefing and the direction response of the same day (`adviser-state-briefing-20261020.md`, `adviser-direction-response-20261020.md`). Measured facts are marked; everything else is a plan or a claim by another owner.

## Headline

1. The adviser's most important finding was confirmed and fixed in source: reading a request removed it from attention. `zmsg pending` (PR 68) keeps read-but-unanswered p0/p1 requests visible. Source only, not yet merged or installed.
2. The Mac mini's heavy load (40 to 51 at the worst) had two causes, both found and fixed in merged code: an unbounded "told" cache that made every wake pass quadratic (PR 71, merged), and whole-store inbox scans (PR 62, merged). **Neither is installed on the Mac mini yet**: the installed build is still the 02:31Z one. The install is the next attended step.
3. Two infrastructure incidents hit the Mac mini that day: programs started by launchd could not read the external ZeoWork volume (all Codex seats deaf for about 2 hours, mitigated), and later the ZeoWork drive itself disappeared (about 13:54Z, replugged by the operator at about 15:30Z). After the replug the store is intact by count (messages 54,632 to 60,797, posts 47,812 to 52,700 since the morning measurement; no file the morning backup held is missing). Both incidents reinforce Priority 1: mail must not depend on one external volume.
4. The Hetzner shadow service deployment is further along in source (hardened C5 service and a fixed, root-owned deploy entry merged as PR 72) but nothing of Messenger is installed on the Hetzner host. The BUILD0 outer script is delivered as source and has a seven-finding change request from the Runtime owner.

## What was delivered (source state; "merged" = in main, "installed" = running on a host)

| Item | Result | State |
|---|---|---|
| PR 66 hook resilience (cached Claude hooks survive a client replacement) | Council round 1 and 2, five of my findings closed, zeo-rt's supervisor fixes imported; full gate passed on the approved head | merged, not installed |
| PR 71 told-cache set and keyed lookup | 300,000-line cache filtered in 2 s (was minutes); self-healing dedupe; three council fixes; rebased after #66 | merged, not installed |
| PR 72 store-v2 C5 hardening plus the root-owned Hetzner deploy entry | Council: all seven required items met; 32 of 32 entry mutants killed by named cases; merged; payload built twice with identical digests and pins sent to zeo-rt | merged, not deployed |
| PR 73 loaded-host deadline for one identity test | removes a flake that failed four gates | merged |
| PR 68 `zmsg pending` | read does not remove a request from attention; bounded; tests 10/10 | open, rebased |
| PR 69 `zmsg reply` conflict is exit 8 | a different second answer was reported as a generic failure with a garbage answer id | open, rebased |
| PR 70 `zmsg changes` (metadata-only change feed) | ruled and built for the first reader (zeocontrolling); grant file, logged reads, bounded | open, rebased |
| PR 67 `send --in-reply-to` (authorised append) | first piece of SOW-33 | open, rebased |
| Outer BUILD0 v0.3 source | strict data reader (23 tests), outer script (34 tests), 24 mutants killed; Root review: CHANGES_REQUIRED, seven findings (the real inner worker has a different report layout and preconditions than my stub assumed, the effect/receipt ordering is not durable enough, limits are not live-enforced, process uncertainty is treated as absence, package closure is open, production protection is incomplete) | being corrected |
| Identity v2 design | principal plus current assignment binding, generation validated by the service, fencing on replacement, five steps with acceptance tests; four owner questions sent | design; ruled: Messenger owns the binding table; I1/I2 start after the outer is delivered |

## Measurements worth sharing

- Inbox of one seat on the live store: 11.8 s, 79,750 bytes at the morning baseline (old code, load 12 to 20). Target and the post-install figure are not yet measured: the install has not happened.
- Told cache: one seat's file held 4.6 million lines for 12,550 distinct ids; after a `sort -u` pass the files shrank by 90 to 99 percent (one from 758,864 lines to 5,102). They regrow within minutes until PR 71 is installed, so a 15-minute interim dedupe job runs.
- Duplicate-answer check over the 10 days before 05:00Z: 23,190 answers, zero duplicated (sender, parent) pairs. Partial or missed operations were not checked.
- Codex waker: all seats failed their identity check with a 30 s kill from about 08:20Z. The same command from a shell takes 0.2 s; a launchd probe showed `Could not open file ... Interrupted system call`. Restarting the agent did not help. A seat-owned copy of the same waker restored delivery at 11:35 local.
- Drive drop: `diskutil list` showed only the internal disk and one external disk; `/Volumes/ZeoWork` was a bare mountpoint from about 13:54Z. After the replug the store counts above.

## Decisions taken by others during the period (recorded, not mine)

- The Architect ruled H1b for the Hetzner host: Root reboots, holds update timers for the window only and records the receipt; no operator step. jq and Python stay in the reviewed BUILD0 package closure.
- The Architect accepted my recommendation that Messenger owns the identity binding table in its own database, and ruled `mail.metadata.read` (read-only, per-reader, council-approved, every read logged).
- The operator corrected the Hetzner scope: the host holds only the deployed services (Messenger with its store, Runtime with its state), not seat working storage.

## What went wrong or slipped (stated plainly)

- The planned Mac mini install (release 8ef2ab5) did not happen: the operator was teaching a class until 14:35Z, the login keychain was locked (signing failed), and then the drive dropped. It is rescheduled with the operator's replug.
- My 09:00Z outer BUILD0 v0.3 commitment was missed (the Runtime owner's requirements arrived at 09:38Z); delivered 13:45Z, ahead of the revised time, and then the Runtime owner's review required changes.
- The first gates of the rebased PRs 67 to 70 failed twice (a repository lint on my test files, then the identity-test flake that PR 73 fixed). They need one more serial gate run each before council review.
- One of my earlier claims (that `reply` is retry-safe by id) was wrong in a narrower way than first stated: the relay already makes a same-text retry return the same answer; it refused a different text with a generic error. That is what PR 69 corrects.
- The briefing's "six weeks of legacy use" was wrong; the legacy store lives days (S4 on 2026-10-25 to 10-27 is the commitment).

## Open dependencies

| Need | Owner |
|---|---|
| Mac mini install of #62, #66, #71 (with the volume grant and keychain unlock) | operator at the console; I run everything else |
| Outer BUILD0 corrections, then native BUILD0 on the host | me (source), Root (window, receiving, inner worker) |
| Runtime-side policy for the Messenger shadow install verb | zeo-rt |
| Isolated principal mechanism for seats; seat token owner model (zeo-rt-SOW-740) | Runtime/Pomar, Zeoconnect, Architect |
| Council reads of PRs 67 to 70 after their serial gates | council, me |
| Messenger store size and counts for the -02 cutover contract (due 16:30Z) | me |

## Pointers

Records (fork branch `records/zeomessenger`): state briefing, direction response, identity v2 design, the two sitting step lists, the incident note `INCIDENT-zeowork-volume-gone-20261020.md`, the outer packet `hosting-packet-build0-outer-v0.3`. Code: `rodriveracom/zeomessenger`, PRs 62, 66, 71, 72, 73 merged; 63, 67, 68, 69, 70 open.
