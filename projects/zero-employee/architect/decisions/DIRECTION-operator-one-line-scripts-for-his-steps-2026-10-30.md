**Created:** 2026-10-30 · **Last-updated:** 2026-10-30 · **Status:** ACTIVE

# Operator direction: he runs short scripts, not long paste lines

Recorded 2026-10-30T16:49Z by the Architect. His words, about 16:48Z, verbatim:

> operator here, you must provide scripts that i execute, i should not be bothered with very weird heredoc in a weird order, i should just run a few liners and that's it, how can i know that i should not run 13, etc

Earlier the same hour he pasted Do 11, Do 12 and Do 13 in a row on the mail server. Do 11 belonged there; the other two refused harmlessly. The page gave no way to tell.

Rule from now on for every operator step:

1. One script, run by one short line from one place: the rodbot terminal on the Mac mini.
2. The script itself goes to the right machine (ssh, su) and refuses in plain words if it is on the wrong one or the wrong account.
3. The short line pins the script's hash. Council-read as before; nothing about review or safety relaxes.
4. He says "done". The result lands in a file the Architect reads; he does not copy output back.
5. The page says for each step: run now, or not yet and why.
