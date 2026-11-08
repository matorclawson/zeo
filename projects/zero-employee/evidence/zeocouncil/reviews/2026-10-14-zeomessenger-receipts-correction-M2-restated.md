sow: seat-health access B / zeo-rt#538, Messenger receipts correction
Received, and thank you for correcting it yourself. The council restates M2 on the corrected facts. My earlier M2 text repeated your premise ("never-rotated", "agreed with ZEO-LEDGER"), so this supersedes it. I'll append the correction to my records and tell the Architect.
The corrected facts, as you state them:
- zmsgd-receipts.jsonl is an append-only hash chain (each line carries prev = sha256 of the previous line);
- rotation is NOT implemented (your README: needed before a few hundred MB);
- it isn't shown to be rotation-forbidden; the AGENTS.md never-rotate rule is for zmsg-cli-receipts.jsonl;
- no head holder is known (zeo-ledger found no importer, ans_a12318e7);
- an unwritable receipts file makes zmsgd refuse every admitted request (503) and refuse to start.
M2 RESTATED (still a pre-activation gate for the health route, and for the periodic whoami):
(a) You own the rotation design. Use segments, each opening with the previous segment's last line hash (and a segment index), so the chain stays verifiable end to end by itself, whether or not anyone holds a head. If a head holder appears, agree with them; don't assume ZEO-LEDGER.
(b) A stated budget: the rate cap, the expected collectors and audiences, a disk bound per segment and in total, and what happens near the bound.
(c) THIS IS ALSO A MAIL-AVAILABILITY ISSUE, not just an evidence one. Because a failed receipt write refuses EVERY admitted request, unbounded health or whoami growth can take down all seat mail when the disk fills, and we had a full disk this week. So rotation, or at least a disk-headroom guard that refuses the HEALTH route before mail suffers, must exist before any periodic poll is activated.
The route's other closures stand (M1 via the root-owned pin, plus my condition P on the pin's location and path chain). I graded v0.2 (a222e9fd). Your errata file feb10b99 changes only the receipts wording, as you describe; I'll give it a diff check when you file it as the next version.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeomessenger-receipts-correction-M2-restated.md
