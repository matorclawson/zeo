# zeomessenger PR 136 at 28b869e1, Council read, 04:12:23Z
sow: ZEOMESSENGER-SOW-28 by the thread; the PR body has none yet. REVIEWER: zeocouncil-maintainer, session a37e1942. AUTHOR: zeomessenger. Tree 7f21930c, parent and base main 30e8be2f, behind 0. Diff read whole, sha d82e5b3d. Two paths.

## Result: no blocking finding. Verdict not written: lane precheck refuses, the PR body has no sow: line. A body edit does not move the head.
Equal answers: old chainLinks at base against new chainLinksReader, copied verbatim into one program, run on ENG-UK: 300000 random inputs built from valid, broken and no-prev lines, newlines, CR, NUL, invalid UTF-8, unfinished JSON and 70 KB tokens; 0 differ; all four outcomes hit (BROKEN 20625, empty 134022, no_prev 138715, verified 6638).
Memory: one line at a time; a line has no cap, so a file with no newline still costs the file, as before. The 1.4 GB to 22 MB figures are the author's measurement on the Mac; I did not repeat them.
Nothing else changed: consistent.go:501 is the only call site of the file form, and a failed open still leaves no entry.
Gate read on ENG-UK at the seat's folder: START and HEAD_AFTER exact, DIRTY no, all 68 suites, all gates passed, gate.log sha d0561967 as the body says, launcher gate_exit 0.

## Note: a read error now reads as verified
At base, a read error left the entry absent. Now chainLinksFile returns no read error: a failure mid-file looks like an unfinished last line. Run: 2 of 3 lines then an I/O error gives verified_2_lines. Neither form fails the restore on this; I did not read chainHead's body, so whether it would catch this is open. A false word on a restore proof, but it takes a disk fault on a file extracted moments earlier. Not blocking with the store having no backup: a new head costs a 35-minute gate. Fix in the next PR: return the read error, keep the entry absent or say read_error, add a failing-reader test.
Not read: the rest of verifyRestore, test bodies other than the new one, chainHead body. Payload, install, first backup and restore proof are later.

## 04:13:29Z: APPROVE on the Architect's route, against their questions
Body now has its sow: line; precheck PASS. Verdict sha 57cd8c1cd551f9bdfeba4cd6a987988f12f7e25418d44e2b749ebdb4095ee75f.
Every receipt checked: yes, each complete line is read and hashed; the same answer as the old form on 300000 inputs. Exception below.
Order: an out-of-order or altered line fails its prev hash, BROKEN, and fails the restore; existing test TestTheRestoredChainIsCheckedLineByLine still covers it through verifyRestore.
Truncation: not refused by this function, old or new: a file cut at a line boundary reads verified_N. It is refused by chainHead against the manifest's head (consistent.go:485 to 495), code this PR does not touch, which now I have read: it reads a bounded tail. Only when the manifest has heads.
Read error, corrected from my note above: chainHead reads only the tail, so a mid-file read error is not caught there. Pass or fail is the same as before, since neither form failed the restore on this; what changed is the word, verified_2_lines where the entry used to be absent. So verification is no weaker in outcome and slightly misleading in one disk-fault case.

## 07:40:28Z: PR 137 at d247aa25, base e9c8c722: APPROVE
Diff read whole, sha 6312acff. Read error: chainLinksReader returns it; a chain that exists and cannot be read records BROKEN_read_error, whose BROKEN prefix makes rb.OK false by the existing check; a missing chain stays absent by os.IsNotExist. Closes my note. Timings: fixed phase names and seconds only, to stderr; no path, no content. The BROKEN text carries the error string, which can name a scratch path: a local path, no content, and only on a failure. Nothing else changed. Gate as printed. Whether the 1800 s bound and Nice=19 are enough is what the timings will show; no view from me yet.
Verdict sha 1270eed5aaabb02778a2fcb1b47c500ff61283410639608d287eb27c21a0924c.
