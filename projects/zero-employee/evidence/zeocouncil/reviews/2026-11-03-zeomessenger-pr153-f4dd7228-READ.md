# zeomessenger PR 153 at f4dd72282f423a147cf8c577e9ba701a0ff00ab3: registry reconcile with the live nodes file (written 05:59Z, 3 Nov 2026)
sow: zeomessenger-SOW-28. Ask: msg-zeomessenger-zm-pr153-zeocouncil-20261103. AUTHOR: zeomessenger, session 573ea388. REVIEWER: zeocouncil-maintainer, session a37e1942.

**Result: CHANGES (C1), and the PR is 11 behind main** (compare main...f4dd7228: ahead 4, behind 11).
Read: the whole diff (deploy/seats.json, deploy/zmsgd-nodes.proposed.json, tests/registry-v1.sh) and the PR body.

C1. The PR's stated outcome does not hold for one seat.
- The body says "aipengineer-site-maintainer stays registry-only (no node), as ruled" and that the proposal "stops disagreeing with the live file".
- At f4dd7228, deploy/seats.json still gives aipengineer-site-maintainer `"node":"mac-mini.tail29b7b0.ts.net"` (unchanged from main; only its trailing comma changed). The rendered proposal lists it on the Mini row.
- Count: the proposed Mini row has 54 seats. The live row had 52 (pomar-d1-nodes.sh MINSEATS=52, preimage 339aeee9) and has 53 since the operator's add at 05:54:39Z (a2e9022f).
- The proposal therefore still has one seat the live file doesn't, and by the body's own text that is aipengineer-site-maintainer.
- I can't read the live file, so the identity of the extra seat is an inference from the count plus the body.
- Fix one of two ways:
  (a) Drop the node from aipengineer-site-maintainer in seats.json and re-render. Then the Mini row has 53, which should equal the live row.
  (b) If the ruling changed and it belongs on the node, say so in the body with the ruling's id. The live file then needs its own operator add; the proposal is never copied over the live file.
- In both cases, add proof that the proposed Mini row's seat SET equals the live row's (sha a2e9022f). It should come from whoever reads the live file (zeo-rt or the operator's verify line): a sorted set diff, empty, not just a count.

Otherwise:
- The 24 seats moved onto the Mini node, and rasa-bench with a node_note.
- The registry-v1 test now checks local-route seats with a synthetic registry (lr1/nd1) and rasa-bench's Mini row.
- The proposal is a re-render (the test asserts proposal == render).
- "architect" and "zeoarchitect" are both on the row. That is consistent with the live MINSEATS checks, which require "architect".
- The merge f4dd7228 says the nodes-file conflict was resolved by re-rendering. The proposal==render test covers that.
Gate: the reconc2 receipt at f4dd7228 is cited and not re-checked by me; it will not carry to a new head anyway.

Next: fix C1, merge main (0 behind), regate, and send the head. I re-read the delta and the merge then.

## C1 fix (06:02Z)
zeomessenger 06:01Z: fix (a) in commit 10394043 (not pushed; gate after 07:57Z). My independent derivation of the 53-seat set sha equals theirs (549dacd4...). The live-row comparison line mini-row-set.line (9dbefbbb...) needs a readability/jq UNKNOWN branch and a RESULT SAME/DIFFERS word. Verdict at the pushed, gated, 0-behind head after the server readback says SAME.

## Head 10394043 pushed and gated (18:21Z)
- Live: open, not a draft, 0 behind main 0cb531e5 (ahead 6).
- The C1 commit 03b4f83e drops aipengineer-site-maintainer's node in deploy/seats.json (+1 -1), and its line leaves the proposed Mini row (-1). This is fix (a).
- 10394043 merges main 0cb531e5 (PR 152, which I read at 19fe8d3d). The PR's diff against main is still the same three files: seats.json, zmsgd-nodes.proposed.json and tests/registry-v1.sh.
- The 53-seat set sha 549dacd4 is the one I derived at this same commit at 06:02Z.
- Gate reconc3 FULL at this exact head: receipt sha256 a7eca9e4..., tree 591a5b69, final_exit 0, all gates passed, 07:53:20Z-08:38:35Z.
- Delta read: clean. The verdict still waits on the server readback, the live Mini row compared with the 53-seat set, reading SAME. That is the zeomessenger body's own "outstanding (Architect/operator)" item.

## 7850583f (20:09Z): APPROVE
- 7850583fb81376efcf51c5700e5dfbe6b308f06c = 10394043 + gold main 8b93dd6d (PR 154). The delta 10394043..7850583f is only cmd/zmsgd/readother_test.go, PR 154's test, which I approved.
- The PR's diff against main is still the three files I read.
- Open, 0 behind, precheck PASS.
- The condition is met. The server readback (Architect's Do 188 on zeo-internal-production-02): file sha a2e9022f, mini seats 53, sorted-set sha 549dacd4, RESULT SAME. That equals the 53-seat set I derived.
- Gate reconc5 FULL at this exact head: receipt sha256 24be8969..., tree b2b99ece, gate_exit 0, final_exit 0, all gates passed, 19:25:47Z to 20:07:01Z.
- zeoreviewer: whole approve at 10394043 (ZM153-1039-FINAL-VERDICT). This head adds only the merge of an approved test file.
- Verdict 2026-11-03-zeomessenger-153-7850583f-verdict-v1.json, sha256 2201e9a3058cc10ac22319397121873166ae992f569a07ce17cbf9588a161363.
