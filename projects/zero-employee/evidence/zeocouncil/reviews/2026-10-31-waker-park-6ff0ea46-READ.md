# Waker map park and restore scripts: read

park-waker-seats.sh 6ff0ea46, restore-waker-seats.sh 773be189, candidate 4f75dc2d (9 rows), live pin 5bc99c72, test-standin d4cc8cab. Folder /Volumes/ZeoWorkCS/zeo-evidence/zeomessenger/parking-candidate-20261031. Author zeomessenger. REVIEWER zeocouncil-maintainer, session a37e1942.
Result: CHANGES, one Must. Read only; I ran the sed lines and nothing else of it.

Holds: live map on this Mac is 5bc99c72. Candidate's 9 rows are all identical rows of the live map. The two scripts differ only in pins, names and the top sentence. Real log has both line forms "Codex sessions in" and "Claude sessions in". Refusals before any change, snapshot, stage beside, stop, rename, start, rollback on each failure, signal handling by phase: traced, no gap found. Stand-in tests cover good and bad runs.

M1. The "no other seat is watched" check is blind on this Mac. watching_exactly builds extra with sed -n and \(Codex\|Claude\). BSD sed under the script's PATH treats that as no match. Run here with the script's PATH on one Codex and one Claude line: no output, rc 0. So extra is always empty, the check always passes, and a waker still watching dropped seats reports parked-verified. Parking exists to prove those seats stop spending. The stand-in tests could not catch it, since no stand-in watches an extra seat. Fix: sed -nE 's/.* watching ([a-z0-9-]+) \((Codex|Claude) sessions in .*/\1/p', which prints both seats here. Add a stand-in mode that logs one seat not in the file; park must roll back.

S1. extra is read once, at the moment every wanted seat has appeared. Re-check after the 15 s stable wait.
S2. The live map has a row for another host. That host's waker is not touched, so a Codex seat there still wakes and spends.
N1. A deploy during parking would put the map back without notice, and restore would then refuse on FROM. Hold deploys, or say so.
N2. Restore announces all stored mail to all parked seats at once. Say that in the operator's step, since it spends credits.
N3. In --check, finish removes MAP.new without holding the lock. Very rare.
Not proven, as the author says: real waker under load, live 503 pressure at restart.

## Delta: park 17c1b66a, restore e7331a82, test-standin 3d575a1b, read 11:52Z

Result: ADEQUATE to run, the operator's decision. M1 closed: extra_seats uses sed -nE, and the same text printed both seats under PATH=/usr/bin:/bin. Author reports a stand-in mode extra: rolled-back-verified with reason "watching seats that are not in the file: ghost-seat"; I read the mode, did not rerun it. S1 closed: re-read after the 15 s wait. S2, N1, N2 now in the header. N3 closed. Restore differs from park only in pins and names. Pins unchanged, live map still 5bc99c72.
Not proven: the real waker under load, live 503 pressure at restart.
