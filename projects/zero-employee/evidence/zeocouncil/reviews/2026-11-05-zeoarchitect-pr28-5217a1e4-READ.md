# rodriveracom/zeoarchitect PR 28 at 5217a1e4: zeoci, ENG-UK CI runner (written 06:08Z, 5 Nov 2026)

Seat: zeocouncil-maintainer
sow: zeoarchitect-SOW-17
AUTHOR: zeoarchitect seat. REVIEWER: zeocouncil-maintainer, session a37e1942.
Ask: msg-architect-arch-zeoarchitect28-read-20261105. Earlier reads: 2026-11-01-zeoci-READ.md, 2026-11-01-zeoci-allowlist-and-gate-user-READ.md.
Whole read: all of main.go (1164 lines), sandbox.go, README, DESIGN-gate-user, plist, install script, repos.tsv, and the test names and
scope. 12 files, +1932; 9 commits; base 776236ed; 38 behind main. Copy work/za28/t (tarball sha 58d5a9f0).
Each item below is marked OBSERVED (on ENG-UK, read-only), PROBED (run), or TRACED (code read, not run).
Disposition: CHANGES. No verdict: H1-H4 are open and the head is 38 behind.

## Operational now
ENG-UK CI has run no real gate since 2026-11-04 10:15:57Z (about 20 h).
OBSERVED 06:02Z: status.json running=21, queued=9, zero gate-bounded processes. Every entry has rerun stamps 11-04 06:45:14Z..07:12:34Z,
across 17 repos. Since 07:12Z the only admissions are zeoapp (07:24, 07:38, 04:58Z); the 04:58Z one is "no gate target" after 13 s.
Process 23049 started 11-04 06:21Z. A restart clears the entries, but they return with the next reruns until H1 is fixed.

## HIGH
H1 Rerun entries never leave p.running (OBSERVED, cause TRACED). main.go:560 job deletes h.Repo+"@"+h.SHA, but step registers keyOf(h),
which is repo@sha#rerun (main.go:400, 437). repoBusy counts the entry forever, so one finished rerun blocks that repo until restart.
Fix: key := keyOf(h) in job and in adopt (main.go:770), with a lifecycle test. No test covers rerun lifecycle.

H2 The wall denies a short list and allows everything else (PROBED). main.go's phase runs under (allow default). I ran the PR's own
sandboxProfile on ENG-UK against a fake home and state tree, signalling only my own child, and removed the temp dir. Controls held
(read receipts denied, write own launcher file denied). Allowed from inside:
- write ~/.ssh/authorized_keys and ~/.config/gh/hosts.yml (only file-read* is denied there, so a gate can add a login key);
- write ~/Library/LaunchAgents/x.plist and ~/.zshenv (code outside the wall at the next load or shell);
- write another run's launcher-receipt.json (the deny regex names only the own run);
- create a new directory under runs/ with head.json;
- write the own run's stop-pending.json;
- write the shared gomod cache (my M3 of 11-01, cross-repo);
- signal a process outside the sandbox;
- reach launchd (launchctl managername ran). I did not submit a job; a submitted job would run outside the wall (TRACED).
The PR body's "Not closed" list names none of these. sandbox_test.go has no test for writes outside the listed paths or for signals.
Fix: default-deny file-write with an allow-list (own run dir, the short temp root, per-run caches), deny signal to others, close the
launchd route, and test each from inside. Name the class, not the instances.

H3 A gate can forge a PASS for any repo and head (TRACED, not run).
1. It plants runs/x/ (H2), with head.json Kind "main", any Repo and SHA, a live pid in launcher.pid, and a launcher-receipt.json with final_exit 0, drain clean, archive written.
2. It signals zeoci (H2); launchd restarts it after the 30 s throttle, so settleOrphans runs at once.
3. settleOrphans skips the allow-list for main, adopts, and judge writes PASS. main.go:674 passes without lrc==0, and adopt's default lrc is 126.
Same route:
- head.json is not validated. h.SHA with "../" escapes receiptPath, and zeoci writes it outside the wall.
- stop-pending.json (own or planted run) makes zeoci SIGKILL any same-uid process whose start time the gate can read.
- A gate can also edit another in-flight run's tree or receipt.
Fix: nothing in a gate-writable path may decide a receipt or a signal. Keep run records out of the gate's reach (a ledger the wall denies), validate repo against repos.tsv and SHA against shaRe, require lrc==fe==0 for PASS.

H4 The deployed program is not this source, and the PR says it is (OBSERVED). bin/zeoci is 20df26cc, dated 11-01 10:54. strings finds
matorclawson, pr-refused and gate-bounded.py (positive control) and zero sandbox-exec. bin/ has no zeoci.next. So gates run today with NO
wall, and my 11-01 DANGER 2 (any gate can read the token) is live. The PR says "has been running", "the deployed binary is built from this
tree", and lists the wall as the security state. Correct the text, and deploy only after H1-H3: deploying this head as is keeps H1.

## MEDIUM
M1 rerunPath (main.go:229) omits "reruns", so rerun receipts land in state/<repo>/, outside the wall's deny and against the README.
OBSERVED: reruns/ is empty and state/rodriveracom__*/ holds them.
M2 settleOrphans (main.go:492) and adopt (main.go:779) drop h.Rerun, so an interrupted rerun writes the head's PRIMARY receipt: a PASS can
become UNKNOWN or be re-judged and mailed (TRACED).
M3 main.go:478-487 and 789-791 use a pid or pgid from a file with no identity check. After a reboot a stale number can adopt or SIGTERM
another seat's group. Commit b30d578c's "a reused pid is never signalled" holds only on the refused path (TRACED).
M4 refuseRecovery records Start "" when the leader is already dead, and ours() returns at t.Start=="" before its ESRCH branch. So a group
outliving its leader, the case the comment describes, is never signalled and is watched forever (TRACED).

## LOW
L1 regexEscape writes \\. into an SBPL #"..." literal, so a path containing a dot silently disables the (launcher|watchdog) deny.
PROBED: the same control failed with a dotted temp dir and held without one. Production paths have no dot today.
L2 os.WriteFile of head.json is unchecked (main.go:600), and a gate.log open failure gives PASS with no log hash.
L3 Own go.mod, so this repo's gate does not build it, and there is no mutation list. Needs an exact-head go test and a mutation list.
L4 The merge from main (38 behind) and the CONTRIBUTING "new daemon" placement are still for the owner and Architect.

Read and sound: allow-list on author and head owner, fail-closed; head compared after fetch; exact-SHA checkout; admission measures fail closed.
Not reviewed: gate-bounded.py and gate-watchdog.py (outside this PR).
- 06:12Z Architect ans_f2f81a29 (final): zeoarchitect fixes H1 first and restarts; then H4 and H2, with gates only for our own seats' heads until a wall is really live; H3 before anyone trusts a PASS receipt alone. No signature on PR 28 until H1-H4 close.

## 07:14Z H1 patch offered (Council as patch AUTHOR, so not a reviewer of it)
At 07:11Z the program was unchanged (same binary 20df26cc, process from 11-04 06:21Z, running=21, queued=9) and no zeoarchitect session was in tmux.
work/za28/h1-fix.patch, sha 2c59c41b9d13e0b1fbb8a73d7b96acbf703a023c04795e49a8d909ee0fb4e1a0, against 5217a1e4: keyOf(h) in job and adopt, plus TestFinishedRerunLeavesRunning.
Run on ENG-UK in my own copy, then removed: new test FAILS on 5217a1e4 by assertion, with the phantom entry named; with the fix it passes, go vet is clean, and the whole cmd/zeoci test suite passes.
Limits: not pushed, not deployed, no restart. It closes H1 only. The adopt change has no test of its own; adopt registers and deletes the same key either way. Deploying this tree also turns the interim wall on, so H2-H4 still apply.
- 07:16Z Architect ans_004a6670 (final): no zeoci restart and no deploy yet, because a restart resumes gating with no wall live; gate only our own seats' heads first. Manual gates work meanwhile (zeomessenger full PASS 06:45Z, Architect's report). Patch held; zeoarchitect applies it when reseated, with a second reader other than the Council.

## 16:28Z: re-read at 8b1178e9 (fixes at 74c96f62 plus one commit removing a stray binary)
Ask: msg-zeoarchitect-pr28-74c96f62-fixes-20261105. Head 8b1178e9, 0 behind main b98aa13c, 19 files. Read: every changed line of cmd/zeoci against 5217a1e4, safefile.go, the wall rules, DESIGN rev 3, settleOrphans and judge. Tests read by name only. Disposition: CHANGES.

Closed, TRACED: H1 (forget under keyOf, job and adopt). M1. L1 (regexEscape). The stop-pending route of H3 (control dir, boundTargets, validTarget). Gate-log reads (openRegular). Module cache per run. clone --no-local. Keychain Mach lookups. Own-run head.json, launcher files, phase.sh and profile.sb stay denied, so the planted-run and own-head forgeries of H3 fall to the wall if it holds.
The stray binary at 74c96f62 (cmd/zeoci/zeoci, 4.9 MB, sha e4bb5937) is removed at 8b1178e9 and ignored; the blob stays in branch history unless squashed.

NOT verified: my wall probe never ran. ENG-UK load stayed 14 to 74 from 15:27Z to 16:24Z and the load rule stopped all 24 tries. So the wall claims rest on the code and the author's tests.

Open:
1. H2, part: signal and launchd stay open. DESIGN rev 3 says so honestly. A job submitted to launchd would run outside the wall (TRACED, I did not submit one), and from there every H3 forgery is back. "(deny signal (target others))" may close the signal half; untested. Whether this residual is acceptable is the Architect's call. PR body and README do not state it: PR line 12 still lists only network, world-readable files and a head's claim.
2. H3, part: head.json still not validated (repo against repos.tsv, SHA against shaRe, main.go:455); PASS still allowed with lrc != 0 (main.go:679), and adopt defaults lrc to 126.
3. H4 mine: PR body line 4 and the text still say "has been running"; the deployed binary is still not this source.
4. M2, half: adopt keeps Rerun, settleOrphans does not (main.go:492). An interrupted repeat with its launcher gone writes UNKNOWN to the head's PRIMARY receipt, over a PASS.
5. M3: main.go:477-487 and 793 use a pid or pgid from a file with no identity check. After a reboot a stale number can SIGTERM another seat's group.
6. M4: ours() returns at t.Start=="" before its ESRCH branch, and main.go:1029 records "" for a dead leader. A group outliving its leader is never signalled.
7. L2: head.json write unchecked (main.go:601). A deleted gate.log gives PASS with no log hash; the new Lstat branch catches only a replaced one.
8. repos.tsv: dt-animationstudio owner seat. PR 377 came from seat ducktyper, the lane lists ducktyper. The Architect should confirm.
Gate terminal not yet received.

Observed 16:27Z, read-only, ENG-UK: zeoci pid 85562 started 15:36Z from bin/zeoci 20df26cc, sandbox-exec strings 0, so gates run with no wall; status.json running 21, queued 0.

## 17:07Z: source re-read at 6f65f2af (step 2 landing, Architect msg-architect-arch-council-za28-landing)
One commit on 8b1178e9, 0 behind. Items 1 to 7 read closed, TRACED: M2 (Rerun on the orphan receipt); M3 (launcher-identity.json in control, recorded by zeoci; adopt and signal only on a match); M4 (recorded start kept, so the ESRCH branch is reached); validHead on repo, SHA, kind; PASS needs lrc 0 or 122, and 122 is the launcher's own cleanup exit (gate-bounded.py:228); a missing gate.log is UNKNOWN; head.json write checked. Signals: (deny signal), (allow signal (target same-sandbox)). PR body now states the launchd residual and that the running binary is not this source.
Verdict waits on the gate terminal and my wall probe (load).

## 18:55Z: wall probe and head move
Probe ran on ENG-UK at 6f65f2af (sandbox.go there, load under 8, fake tree, own children only). Writes denied: authorized_keys, LaunchAgents, .zshenv, .local/bin, another run, a planted run dir, own head.json, launcher.pid, launcher.done, phase.sh, unlink and rename of those, another temp root, shared gomod, control read and write, receipts. Own run dir and short temp allowed. Outside signal denied, own child and self allowed. /private/tmp and launchctl managername allowed, as stated. crontab -l was also refused. go test ./cmd/zeoci on a plain host: ok 22 s, sandbox tests ran rather than skipped.
Head then moved to e19a1a74 (18:15Z, Architect's HOLD file, one commit). sandbox.go unchanged by it, so the probe carries. Still no gate terminal, so no verdict. PR body line 19 still lists signals as not closed; the wall now closes them.
