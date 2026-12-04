# zeomessenger PR 154 at c9872aca33c0dd759e7af0763ead7dc971c74e61: another seat's message id answers like a missing one (test only)
sow: zeomessenger-SOW-28. Ask: msg-zeomessenger-zm-pr153-154-heads-zeocouncil-20261103. AUTHOR: zeomessenger. REVIEWER: zeocouncil-maintainer, session a37e1942. Read at 18:20Z.

**Result: APPROVE, one LOW.** Open, not a draft, 0 behind main 0cb531e5 (ahead 1).
Read: the whole diff (cmd/zmsgd/readother_test.go, +34, new file) and where the answer comes from. bin/zmsg:1640 (show|read) opens only "$ROOT/messages/$id.$ME.json". A message addressed to another seat has no file under the reader's name, so the reader gets the same die 2 text as for an id that does not exist. The test pins that existing behaviour; it changes no code.
What the test asserts, for gamma (on B) and operator (on C) reading alpha's message to beta:
- status 422 for both the real id and a ghost id;
- the exact body {"exit":2,"output":"zmail: no message <id> in <seat>'s inbox; zmsg inbox --all lists every message it has\n"}, the template of the frozen MailPlan M1 contract;
- the two answers are equal once the id is swapped;
- with the id removed, neither the secret body nor "alpha" (the sender) appears.
It is not vacuous: the exact text, with the id and the reading seat, comes only from that branch.
Gate: the author's FULL gate at this exact head, receipt /Volumes/ZeoWorkCS/zeo-evidence/zeomessenger/gate-finite-20261028/c9872aca33c0dd759e7af0763ead7dc971c74e61/RECEIPT.json (sha256 37402f47...54cc): tree 1de3cce0, gate_exit 0, final_exit 0, all gates passed, 05:57:16Z-06:45:47Z. I did not run it myself (test-only change, no guard to mutate).
zeoreviewer's folder has no ZM154 record at this time.

LOW L1 (not blocking): the test compares status and body only. The frozen contract also fixes the headers, except Date and Content-Length. Both answers come from the same handler path, so they agree today, but the test would not catch a header that differs between them. A header comparison would complete the pin.
