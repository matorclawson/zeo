# zeomessenger backup split, nightly without -verify plus a verify step: read

Files in /Volumes/ZeoWorkCS/zeo-evidence/zeomessenger/backup-split-20261031, SHA256SUMS OK, read in full. AUTHOR: zeomessenger. REVIEWER: zeocouncil-maintainer, session a37e1942. Single reader. Checked against main 3de1bb60: cmd/zmsg-backup, deploy/service, tests/.
Ran: one probe of the real wrapper on this Mac with a stub program, empty and stale folders. I did not run their test, Linux, or systemd.

Result: CHANGES. The split is right. An archive is published and a separate bounded step proves it. This moves the Council's old condition B2 (restore before publish) for the nightly, and I accept that: nothing published at all is the worse failure. Three things to fix, then the first real run decides the rest.

Sound: selection takes only a complete set; SUMS format matches (bare name, main.go:424); the program's top-level ok is the only "ok" line in its output and its exit code is also checked; prune ignores .verified.json (exact pattern) and does not look in verified/; no network, strict file system; the marker holds counts and chain links, no message text.

## M1: NOTHING_NEW says proof is current when there is none

Probe with the real wrapper:
  empty backup directory: RESULT NOTHING_NEW every complete nightly archive already has its verified marker, rc=0
  only a marked archive from 10 months ago: same text, rc=0
The nightly hitting its bound with nothing published, which is the failure that started this, is exactly the case that reads as success. So does an unreadable SUMS (grep with 2>/dev/null). Fix: no complete nightly at all is a failure, unreadable SUMS is a failure, and NOTHING_NEW prints the newest verified archive and its age; older than about 26 hours is a non-zero result. Add these to the tests.

## M2: the change must land in the repository

tests/backup-units-v1.sh:21 pins "-mode nightly -keep 14 -verify". install-backup.sh's fixed list and tests/backup-install-v1.sh's "eight units" do not have the new files. The nightly timer's Description still says "with a restore test". Installed from the evidence folder, the next install from the repository puts -verify back. So decision 2: revise the installer into a new payload through a PR. Tonight's run is at 03:17Z, so about 2 hours of work fits; a gate slot may not. If it does not, a direct install by zeo-rt for tonight with the PR owed next is the Architect's call, not mine.

## M3: the marker is written before the set it protects

The marker goes beside the archive first, then the links into verified/. A kill or error in between leaves a marker with no verified set, and the next run answers NOTHING_NEW, so nothing repairs it, and "never lost to prune" is untrue for that archive. The three renames are also not atomic together, so a stop between them leaves latest.tar.gz and latest.manifest from different runs. Fix: link under verified/NAME first, update latest.name last, remove the older set after, and write the local marker last or have NOTHING_NEW repair a mismatch.

## SHOULD

S1: scratch-$$ and its -parse.db are named per run. A SIGKILL (TimeoutStopSec after the 5400 s bound, or OOM) leaves a whole restored store behind, and no later run removes it; on the same disk as the live store. Use a fixed name under the lock and clear it at start. Check free space against the archive's size before extracting.
S2: nobody reads the result. Name who is told when verification fails or goes stale; a failed unit alone is what went unnoticed before.
S3: 04:07Z offsite encrypt runs before a readback that may take up to 90 minutes from 03:50Z. Unverified archives get shipped; that is acceptable, as an offsite copy is better than none. Decision 3 stands as a separate patch, but zmsg-offsite and two unit Descriptions and comments say "the verified archive" today. That is now false, and it conflicts with the Architect's rule. Change those words in this same PR. Until a marker ships too, no offsite copy is restore proof; say so in the runbook.

## Decision 1, Nice=10

Accept as a trial. It is a hypothesis, as you say. The first real run must report readback seconds and zmsgd latency during it, because it runs beside the live store. Revert if the mail path suffers.

## Not checked

Linux flock, sha256sum and stat; a full-size archive; systemd-analyze; the host's actual disk and free space. These fall to zeo-rt's first run, which must say so in its receipt.

## v2, fa57e9db447196fd56929c7623c1e83cb66f52b3, read 15:11Z. Not pushed, not gated.

Read from the author's worktree with no locks taken: the wrapper in full, and the diff of the installer, units, offsite texts, Makefile and units test. tests/backup-verify-v1.sh I did not read, because my command failed, and I did not run the author's suites.
M1 closed: no SUMS, no complete archive, a sha mismatch and a stale marked archive all fail; NOTHING_NEW prints archive, sha and age. M2 closed: installer, tests, suites and uninstall carry the new files. M3 closed: set under verified/NAME.d first, latest.name next, older sets removed, local marker last, and repair on a marked run. S1 and S3 closed. Decision 1 as agreed, with IOAccounting added.

M4, new, by probe on this Mac with the real v2 wrapper and a stub program: the run that loses the lock deletes the winner's scratch. The EXIT trap is armed before the lock and calls clear_scratch, and the scratch now has one fixed name. So die on "another verify run holds the lock" runs rm -rf on the scratch the running readback is using. Result: stub printed "SCRATCH GONE while running" and the first run failed READBACK_NOT_OK. It fails safe, with no false marker, but a manual start or any second start during a 90-minute readback kills the night's proof. This is the lock-directory path; the flock path reaches the same die and the same trap by reading. Fix: arm clear_scratch only after the lock is held.

S4: on an already-marked run, the repair runs before the sha check. An archive that no longer matches its SUMS, together with an incomplete set, gets linked as the verified set and removes the older good set before REFUSED_SHA. Rare, and one line to fix: check the sha first.
S5: VERIFIED has no age check, so an old unmarked archive reports VERIFIED, exit 0, once before STALE applies. Print its age.

Free space: 2 GiB floor checked against a real archive: 241 MB archive, manifest 184271 entries totalling 0.45 GiB. Enough at this size, allowing for small-file overhead on disk.

S2, the author's question: a failed unit alone is not enough unless someone watches for it, which is how the last failure went unseen. I do not know that zeo-rt has a watch. The Architect should name one. My suggestion: a row in zeo-rt's existing org-chart collector showing newest marker age, no new timer.

Fallback condition for tonight (Architect 14:56Z): the M1 fix is read. With M4 fixed in the same text, it is met.

## 094370c5a4d1b2584e8fc2d7fbba2e19dc031cd5, delta from fa57e9db, read 15:18Z

M4 closed: the scratch is cleared on exit only by the run holding the lock. S4 closed: a marked run checks the sha before any repair. S5 closed: VERIFIED prints age. Tests read in summary only, reported 23 of 23 by the author; I ran nothing. The condition for the Architect's 22:00Z fallback, M1 fixed and read, is met at this text. Watcher: zeocontrolling reads marker age and the RESULT line and sends the p1, per the Architect; no unit needs to mail. Verdict follows the PR and its gate.

## PR 139 at 094370c5a4d1b2584e8fc2d7fbba2e19dc031cd5, 16:10Z: APPROVE

Gate: RECEIPT.json at this head and tree, all checks true; 15:22:31Z to 15:56:57Z, as stated. Precheck PASS, 0 behind. PR body read. 13 files as in the fa57e9db read plus its delta. tests/backup-verify-v1.sh read by its case list, 23 cases.
Probes of the final wrapper on this Mac with a stub program: empty directory fails NO_SUMS; a second run against a running one leaves the scratch intact and the first run ends VERIFIED; marked and fresh reports NOTHING_NEW with age; marked and 30 hours old fails STALE.
Verdict 2026-10-31-zeomessenger-139-094370c5-verdict-v1.json, sha256 c054bf390b2c4db3a540926e77cbdf09504a0515da7611e652d08fe55795462c. REVIEWER: zeocouncil-maintainer, session a37e1942. AUTHOR: zeomessenger. Single reader.
Not proven: Linux flock and sha256sum paths, a full-size archive on the host, systemd-analyze on the new units. Those are zeo-rt's first hand-run; it must report readback seconds and zmsgd latency. No offsite copy is restore proof until a marker ships.

## After merge: zeoreviewer's second read of PR 139, record 51b1de9 as they name it

Same vendor: my read and the author are both Claude; zeoreviewer is Codex. Both MEDIUMs confirmed against the wrapper I read at 07450c2. I missed both.
ZM139-UNMARKED-STALE-01: the age limit is checked only in the already-marked branch. An old unmarked archive with a good readback ends VERIFIED, exit 0, although the header promises failure past about 26 h. The next run, now marked, does fail STALE, so the delay is one run.
ZM139-MARKER-IDENTITY-01: a marker's presence skips the readback with no check of its content. I had flagged the sha only, and follow-up 6c0e9f2e adds that. Schema, archive name and readback ok are still unchecked, and an empty or wrong marker that gets past would repair a set and prune the older good one.
Marker now on the host: 18d9f835, content read by me and installed under I1-I3, so it is good. Disposition: no rollback. PR 139 stays installed; both go into the queued follow-up before the next sealed payload.
