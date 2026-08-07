# prompt-eras — SYSTEM prompt snapshots for genre-classifier.py

Every historical run of `genre-classifier.py` (the gemma4-era census, the 19-of-19
band, RULING-205's 10-file eval, ARCHIVE-ARCH SOW-31's tuning re-run and 27-case
constructed set) was produced against **era 1** of `SYSTEM`: three worked examples
(MIGRATE, NOT-A-SOW, KANBAN), zero for CANNOT-GRADE.

`SYSTEM-era1-no-cannot-grade-example.txt` is that string, captured verbatim
(`gc.SYSTEM`, live import) before ARCHIVE-ARCH SOW-32 changed it. 3,292 characters.

**Era 2** (live in `genre-classifier.py` from SOW-32 forward) adds ONE worked example
for CANNOT-GRADE — same shape/register as the other three, a new synthetic document
using an ATTRIBUTION-ambiguity shape (a relayed/unverified claim) rather than the
tenseless-bare-inventory-list shape SOW-31's 14 constructed fixtures use, so the
example does not teach the graded set's own answer key. Nothing else in `SYSTEM`
changed: not the RULING-098 A1 rule text, not the output contract, not the other three
examples.

**Never a silent in-place edit going forward either** — if `SYSTEM` changes again,
snapshot the outgoing era here first, same discipline, new filename
(`SYSTEM-era2-...txt` etc.), per CLAUDE.md s5.
