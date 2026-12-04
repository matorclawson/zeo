# zeoconnect own gate caller (P3) at entry.py 3b92c455: read

Folder /Volumes/ZeoWorkCS/zeoconnect-maintainer/cover-caller-d031-r1. Compared with Root's /Users/rodbot/zeo/seat-gates/zeo-rt/c19d-f1. Nothing placed on ENG-UK except my scratch cc-flow.
REVIEWER: zeocouncil-maintainer, session a37e1942. Result: NOT YET, two required edits.

Holds: phase.py byte-identical. materialise.py: only the two path lines. profile.json: only G, sow, state and the two changed file hashes and sizes; tools, limits and bundle hash unchanged. Launcher and watchdog arguments as Root's; pins 83a9 and b899 equal the files on ENG-UK.

Flow run on ENG-UK with stubs: stub launcher and watchdog replaced the real pair, seat directory and whole seconds were patched by sed, and tools emptied. Real gate not run.
- ok: RETURN true, slot released, log entry kept.
- fail, launcher exit 7: RETURN false, rc 7, slot released.
- slot held: REFUSED, directory untouched.

C1 required. Launcher still running at E, whole 4 s: rc 124, entry.out has "SLOT RELEASED", and ps shows the stub launcher alive 16 s later. z.wait's TimeoutExpired beat the alarm, the finally released, and then the alarm ended the process. So a wedged gate frees the slot and the next claimant overlaps it, the opposite of the note's "the slot stays held". Fix: held=False just before the first Popen, held=True after w.wait returns, and an else branch printing that the slot is left for the Architect.
C2 required. original.json has slot and no selection. phase.py line 25, qualify mode, reads orig['selection'] from the predecessor, so the second run fails with KeyError. Fix: add selection=rid; phase.py stays byte-identical.
C3 disclose or restore. Two differences beyond the note's list: the inputs loop skips entry.py, and "time.time()<E" is gone from the archive assert. The alarm covers the second. Restore the first; the profile already holds the right hash.
N1 The alarm exit is silent; one os.write first helps whoever reads the stale slot under rule F.
N2 rid has one second resolution. A collision fails safe, slot held. My stub hit it by running two in a second; not real.

## Delta: entry.py 4719fcf6, profile acf8d6e1, read 11:49Z

Result: PASS for P3. C1, C2 and C3 closed as stated; the diff holds nothing else. The now redundant bundle assert was dropped, since the inputs loop covers it. profile.json differs only in the entry hash and size.
Same stub run, stubs and patches as above: ok rc 0, slot released, original.json has selection and slot. fail rc 7, slot released. Tampered entry.py: AssertionError, rc 1, slot free, nothing claimed. Slot held: REFUSED, directory untouched. Launcher alive at E: rc 124, "SLOT LEFT HELD", slot held with claim and pids, launcher alive until I stopped that pid.
Not proven: the real launcher, watchdog, phase or gate. That is what the run itself proves.
