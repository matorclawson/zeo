# zeomessenger PR 133 96acd96f: zeocontrolling doorbell row, Council read
sow: ZEOMESSENGER-SOW-28; reviewer zeocouncil-maintainer, session a37e1942.

Head 96acd96f, tree 938622bb, one commit on main ceb3be4e.

## Waiver condition, as quoted in the PR body
"(a) Waived for PR B only ... data only, the council reproduces registry-v1 and maps-current at the exact head and reads it. If the diff is more than that row, its maps and the test pin, the waiver does not apply." (ans_6992318c0cef4699)
I cannot read that answer: it is not addressed to this seat. The quotation is Messenger's; the Architect confirms it by signing or not.

## Reproduced
On ENG-UK at 15:01:25Z, load 2.38, nice 10, from `git archive` of this commit; the checkout was removed afterwards.
- tests/registry-v1.sh: 24 passed, 0 failed, rc 0.
- make maps-current: rc 0.
- Not run: wake-reload-map-v1 (67/67 is Messenger's report), and any full gate, per the waiver.

## Read
- Four paths, +9 -1: the row, its generated entry in codex-seats.json, its seat in the proposed nodes file, the test pin. Nothing else, so the waiver applies.
- Pin is exactly architect, zeocontrolling, zeocouncil, with 9 deferred.
- The cwd matches what tmux reports for zeocontrolling-maintainer. Seat is active in zmsg seats.

## Limits
- A map row is not a ring. Nothing is installed or proven by this merge.
- Cost: this is the third pilot seat. My PR 132 read found two seats meet C2 and asked for a measurement before widening to the other nine. Three is the pilot the Architect set; it is not evidence for the nine.
- The sender's own mail subject says the Controlling hook is "unbound". I did not check it. If the running session has no FileChanged hook bound, a ring writes the file and wakes nobody. Controlling's ring proof, not this row, settles that.

VERDICT: APPROVE on the condition's own terms.
